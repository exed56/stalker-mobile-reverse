.class public Lru/stalker/soc/LauncherActivity;
.super Landroid/app/Activity;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/LauncherActivity$MetalPanel;
    }
.end annotation


# static fields
.field private static final ACCENT:I = -0x861fd0

.field private static final COND:Landroid/graphics/Typeface;

.field private static final COND_REG:Landroid/graphics/Typeface;

.field private static final CREAM:I = -0x131c38

.field private static final DIM:I = -0x65697c

.field private static final HEIGHTS:[I

.field private static final INK:I = -0xe5e5ec

.field static final PREFS:Ljava/lang/String; = "launcher"

.field private static final PREF_DIR_NONE:Ljava/lang/String; = "dir_none_at"

.field private static final REQ_MOD_ZIP:I = 0x1269

.field private static final REQ_PICK_IMAGE:I = 0x1267

.field private static final REQ_SAVES:I = 0x1268

.field private static final RES_STEPS:[I

.field private static final STICKER_DEFAULT:Ljava/lang/String; = "\ud83d\ude80 \u0423\u0441\u043a\u043e\u0440\u044c \u00ab\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e\u00bb \u0438 \u043c\u043e\u0434\u044b"

.field private static final TEXT:I = -0x171b28

.field static final TG_CHANNEL_URL:Ljava/lang/String; = "https://t.me/stalker_mobile_official"

.field static final VK_URL:Ljava/lang/String; = "https://vk.ru/club242532755"

.field private static final WARN:I = -0x6596


# instance fields
.field private amberBmp:Landroid/graphics/Bitmap;

.field private appVersion:Ljava/lang/String;

.field private autoplay:Z

.field private autoplayIntentUsed:Z

.field private autoplayPosted:Z

.field private backdrop:Lru/stalker/soc/ZoneBackdrop;

.field private bannerLine:Landroid/widget/TextView;

.field private betaLine:Landroid/widget/TextView;

.field private channelPill:Landroid/widget/TextView;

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

.field private donateLabel:Landroid/widget/TextView;

.field private donateStickerText:Landroid/widget/TextView;

.field private downloadPage:Landroid/view/View;

.field private fileCheckNumber:I

.field private forceUpdateDialog:Z

.field private foundDir:Ljava/io/File;

.field private fullerSearched:Z

.field private gameDir:Ljava/io/File;

.field private handedOff:Z

.field private helpTries:I

.field private home:Lru/stalker/soc/SocHome$Hud;

.field private hubArmed:Z

.field private hubAskedStorage:Z

.field private hubBackPage:Landroid/view/View;

.field private hubGoogleWait:Z

.field private hubMode:Z

.field private hubPendingPage:Ljava/lang/String;

.field private hubStatus:Landroid/widget/TextView;

.field private hubSub:Ljava/lang/String;

.field private hubWatching:Z

.field private importingMod:Z

.field private infoText:Landroid/widget/TextView;

.field private lastUpdate:Lru/stalker/soc/UpdateChecker$Info;

.field private launchGuide:Landroid/app/AlertDialog;

.field private layoutSlat:Landroid/widget/TextView;

.field private linkEdit:Landroid/widget/EditText;

.field private logSlat:Landroid/widget/TextView;

.field private mainExtras:Landroid/view/View;

.field private mainPage:Landroid/view/View;

.field private me404At:J

.field private final menuTiles:[Landroid/widget/TextView;

.field private metalBmp:Landroid/graphics/Bitmap;

.field private modsPage:Landroid/view/View;

.field private modsUi:Lru/stalker/soc/ModsPage;

.field private mpPage:Landroid/view/View;

.field private mpUi:Lru/stalker/soc/MpLobby;

.field private onlineBadge:Lru/stalker/soc/OnlineBadge;

.field private final onlinePoll:Ljava/lang/Runnable;

.field private pda:Lru/stalker/soc/SocHome$Hud;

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

.field private settingsSlat:Landroid/widget/TextView;

.field private settingsUi:Lru/stalker/soc/SettingsPage;

.field private shopCoin:Lru/stalker/soc/ShopPage$TokenDrawable;

.field private shopPacksCheckedAt:J

.field private volatile shopPacksRunning:Z

.field private shopPage:Landroid/view/View;

.field private shopSlat:Landroid/widget/TextView;

.field private shopUi:Lru/stalker/soc/ShopPage;

.field private socialBadge:I

.field private socialOnline:I

.field private socialPage:Landroid/view/View;

.field private socialSlat:Landroid/widget/TextView;

.field private socialUi:Lru/stalker/soc/SocialPage;

.field private starting:Z

.field private statusText:Landroid/widget/TextView;

.field private testArgs:Ljava/lang/String;

.field private final ticker:Landroid/os/Handler;

.field private updateDialogShownNow:Z

.field private updateLineShown:Z

.field private walletTouched:Z


# direct methods
.method public static synthetic $r8$lambda$-Y6nrdZgccuUKr2IrSv9Xaz5Rds(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->googleOwnProfile()V

    return-void
.end method

.method public static synthetic $r8$lambda$0aK-X0ynbgaaZta6pCfRoHSxC9c(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->googleUnlink()V

    return-void
.end method

.method public static synthetic $r8$lambda$1YF7ln4bLIFMta_EQ8b_Bcfvf9M(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->askReportsConsent()V

    return-void
.end method

.method public static synthetic $r8$lambda$GdmIOYmKT8hwmSS4hXc21ZIx6Jc(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->sendManual()V

    return-void
.end method

.method public static synthetic $r8$lambda$NPg2S-hSZRpH1gc4c9b6wCIHd7s(Lru/stalker/soc/LauncherActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPlace(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$mhhRSX1ucSNe---duBiyBWKurqc(Lru/stalker/soc/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->gameProcessAlive()Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$sFxu7AxZESlZ5G7Np-ZAfqgMVok(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->applyRemoteTexts()V

    return-void
.end method

.method public static synthetic $r8$lambda$zEW94dzCD81wq0s8BTi-BokoCFU(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetdownloadPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->downloadPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetgameDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethubStatus(Lru/stalker/soc/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastUpdate(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/UpdateChecker$Info;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->lastUpdate:Lru/stalker/soc/UpdateChecker$Info;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmainPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmodsPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->modsPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmpPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->mpPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmpUi(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/MpLobby;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->mpUi:Lru/stalker/soc/MpLobby;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonlineBadge(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/OnlineBadge;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->onlineBadge:Lru/stalker/soc/OnlineBadge;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetplayMode(Lru/stalker/soc/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/LauncherActivity;->playMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetprefs(Lru/stalker/soc/LauncherActivity;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsettingsPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->settingsPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopUi(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/ShopPage;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsocialPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsocialUi(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/SocialPage;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstarting(Lru/stalker/soc/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstatusText(Lru/stalker/soc/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetticker(Lru/stalker/soc/LauncherActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/LauncherActivity;->ticker:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputpickCb(Lru/stalker/soc/LauncherActivity;Ljava/util/function/Consumer;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/soc/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsocialBadge(Lru/stalker/soc/LauncherActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/soc/LauncherActivity;->socialBadge:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsocialOnline(Lru/stalker/soc/LauncherActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/soc/LauncherActivity;->socialOnline:I

    return-void
.end method

.method static bridge synthetic -$$Nest$maskDir(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->askDir()V

    return-void
.end method

.method static bridge synthetic -$$Nest$maskStorage(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->askStorage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbackToMain(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->backToMain()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchooseModZip(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->chooseModZip()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseShop(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->closeShop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdownloadDir(Lru/stalker/soc/LauncherActivity;)Ljava/io/File;
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgameProcessAlive(Lru/stalker/soc/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->gameProcessAlive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgoogleSignIn(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->googleSignIn()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monModeChanged(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->onModeChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenGiftShop(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/LauncherActivity;->openGiftShop(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenOtherGame(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->openOtherGame(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenUrl(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplay(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->play()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderHeight(Lru/stalker/soc/LauncherActivity;)I
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->renderHeight()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrenderSize(Lru/stalker/soc/LauncherActivity;I)[I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->renderSize(I)[I

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mscreenSize(Lru/stalker/soc/LauncherActivity;)[I
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->screenSize()[I

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mshowFirstLaunchGuide(Lru/stalker/soc/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->showFirstLaunchGuide()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowLog(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->showLog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowPage(Lru/stalker/soc/LauncherActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowUpdateDialog(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/UpdateChecker$Info;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showUpdateDialog(Lru/stalker/soc/UpdateChecker$Info;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mslat(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/soc/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartCoop(Lru/stalker/soc/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartModDownload(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/LauncherActivity;->startModDownload(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopDownload(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->stopDownload()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateDownload(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->updateDownload()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateSocialSlat(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->updateSocialSlat()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetRES_STEPS()[I
    .locals 1

    sget-object v0, Lru/stalker/soc/LauncherActivity;->RES_STEPS:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x2d0

    const/16 v1, 0x384

    const/16 v2, 0x438

    const/4 v3, 0x0

    .line 94
    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/soc/LauncherActivity;->HEIGHTS:[I

    const/4 v0, 0x1

    .line 103
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/LauncherActivity;->COND:Landroid/graphics/Typeface;

    .line 104
    invoke-static {v1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    const/16 v0, 0x10

    .line 135
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/soc/LauncherActivity;->RES_STEPS:[I

    return-void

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

    const/4 v0, 0x5

    .line 119
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    const/4 v0, -0x1

    .line 120
    iput v0, p0, Lru/stalker/soc/LauncherActivity;->socialOnline:I

    .line 127
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->ticker:Landroid/os/Handler;

    .line 128
    new-instance v0, Lru/stalker/soc/LauncherActivity$1;

    invoke-direct {v0, p0}, Lru/stalker/soc/LauncherActivity$1;-><init>(Lru/stalker/soc/LauncherActivity;)V

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->poll:Ljava/lang/Runnable;

    .line 267
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->appVersion:Ljava/lang/String;

    .line 1497
    new-instance v0, Lru/stalker/soc/LauncherActivity$4;

    invoke-direct {v0, p0}, Lru/stalker/soc/LauncherActivity$4;-><init>(Lru/stalker/soc/LauncherActivity;)V

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    return-void
.end method

.method private answerHelp(I)V
    .locals 2

    .line 2880
    const-string v0, "\u0418\u0434\u0451\u043c \u043d\u0430 \u043f\u043e\u043c\u043e\u0449\u044c \u2014 \u0432\u0441\u0442\u0443\u043f\u0430\u0435\u043c \u0432 \u043e\u0442\u0440\u044f\u0434\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2881
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda35;-><init>(Lru/stalker/soc/LauncherActivity;I)V

    const-string p1, "help-answer"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2902
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private applyRemoteTexts()V
    .locals 4

    .line 2607
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 2608
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopSlat:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->shopCoin:Lru/stalker/soc/ShopPage$TokenDrawable;

    if-eqz v1, :cond_1

    invoke-direct {p0, v1}, Lru/stalker/soc/LauncherActivity;->shopLabel(Lru/stalker/soc/ShopPage$TokenDrawable;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2609
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->settingsSlat:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const-string v1, "main.settings"

    const-string v2, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-static {p0, v1, v2}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2610
    :cond_2
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->layoutSlat:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const-string v1, "main.layout"

    const-string v2, "\u0420\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u043a\u043d\u043e\u043f\u043e\u043a"

    invoke-static {p0, v1, v2}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2611
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->logSlat:Landroid/widget/TextView;

    if-eqz v0, :cond_4

    const-string v1, "main.log"

    const-string v2, "\u0416\u0443\u0440\u043d\u0430\u043b \u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    invoke-static {p0, v1, v2}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2612
    :cond_4
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->donateLabel:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    const-string v1, "main.donate.title"

    const-string v2, "\u041f\u041e\u0414\u0414\u0415\u0420\u0416\u0410\u0422\u042c \u041f\u0420\u041e\u0415\u041a\u0422"

    invoke-static {p0, v1, v2}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2613
    :cond_5
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->donateStickerText:Landroid/widget/TextView;

    if-eqz v0, :cond_7

    .line 2614
    const-string v0, "main.donate.sticker"

    const-string v1, "\ud83d\ude80 \u0423\u0441\u043a\u043e\u0440\u044c \u00ab\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e\u00bb \u0438 \u043c\u043e\u0434\u044b"

    invoke-static {p0, v0, v1}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2615
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->donateStickerText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2616
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->donateStickerText:Landroid/widget/TextView;

    invoke-static {v0}, Lru/stalker/soc/RemoteConfig;->hidden(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    const/16 v0, 0x8

    goto :goto_0

    :cond_6
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2618
    :cond_7
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->channelPill:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    const-string v1, "main.channel.title"

    const-string v2, "\u041d\u041e\u0412\u041e\u0421\u0422\u0418 \u0418 \u0412\u0415\u0420\u0421\u0418\u0418"

    invoke-static {p0, v1, v2}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2619
    :cond_8
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->betaLine:Landroid/widget/TextView;

    if-eqz v0, :cond_9

    iget-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->updateLineShown:Z

    if-nez v1, :cond_9

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->appVersion:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0412\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2620
    :cond_9
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_a

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->updateMainButton()V

    :cond_a
    :goto_1
    return-void
.end method

.method private askDir()V
    .locals 3

    .line 2695
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2696
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {}, Lru/stalker/soc/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Download/Stalker"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2697
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041f\u0430\u043f\u043a\u0430 \u0441 gamedata.db0\u2026dbb"

    .line 2698
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2699
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda68;

    invoke-direct {v2, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda68;-><init>(Lru/stalker/soc/LauncherActivity;Landroid/widget/EditText;)V

    .line 2700
    const-string v0, "OK"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    .line 2710
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2711
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private askNotificationsOnce()V
    .locals 3

    .line 407
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "notif_asked"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 408
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 409
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 410
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lru/stalker/soc/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private askReportsConsent()V
    .locals 5

    .line 1009
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/soc/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1010
    :cond_0
    const-string v0, "Stalker Mobile \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0430 \u0441\u0442\u0430\u0434\u0438\u0438 \u0431\u0435\u0442\u0430-\u0442\u0435\u0441\u0442\u0430. \u041f\u043e\u0440\u0442 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d \u043d\u0430 \u043d\u0435\u043c\u043d\u043e\u0433\u0438\u0445 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445, \u0438 \u043d\u0430 \u0434\u0440\u0443\u0433\u0438\u0445 \u043c\u043e\u0434\u0435\u043b\u044f\u0445 \u0438\u0433\u0440\u0430 \u043c\u043e\u0436\u0435\u0442 \u0432\u044b\u043b\u0435\u0442\u0430\u0442\u044c. \u0418\u0441\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u044d\u0442\u043e \u043c\u043e\u0436\u043d\u043e, \u0442\u043e\u043b\u044c\u043a\u043e \u0443\u0432\u0438\u0434\u0435\u0432, \u0447\u0442\u043e \u0438\u043c\u0435\u043d\u043d\u043e \u0441\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c \u043d\u0430 \u0432\u0430\u0448\u0435\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435.\n\n\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0443 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443 \u043e\u0442\u0447\u0451\u0442 \u043f\u043e\u0441\u043b\u0435 \u043d\u0435\u0443\u0434\u0430\u0447\u043d\u043e\u0433\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430:\n\u2022 \u0442\u0435\u043a\u0441\u0442 \u043e\u0448\u0438\u0431\u043a\u0438 \u0438 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u0436\u0443\u0440\u043d\u0430\u043b\u0430 \u0434\u0432\u0438\u0436\u043a\u0430;\n\u2022 \u043c\u043e\u0434\u0435\u043b\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430, \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f, \u0432\u0435\u0440\u0441\u0438\u044e Android \u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430, \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430;\n\u2022 \u0438\u043c\u0435\u043d\u0430 \u0438 \u0440\u0430\u0437\u043c\u0435\u0440\u044b \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u0438\u0433\u0440\u044b.\n\u0418 \u043e\u0434\u0438\u043d \u0440\u0430\u0437 \u043d\u0430 \u043a\u0430\u0436\u0434\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e \u2014 \u043a\u043e\u0440\u043e\u0442\u043a\u0443\u044e \u043e\u0442\u043c\u0435\u0442\u043a\u0443, \u0447\u0442\u043e \u0438\u0433\u0440\u0430 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u043b\u0430\u0441\u044c, \u0447\u0442\u043e\u0431\u044b \u0437\u043d\u0430\u0442\u044c, \u043d\u0430 \u043a\u0430\u043a\u0438\u0445 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445 \u0432\u0441\u0451 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442.\n\n\u0412 \u043e\u0442\u0447\u0451\u0442\u0430\u0445 \u043d\u0435\u0442 \u043b\u0438\u0447\u043d\u044b\u0445 \u0434\u0430\u043d\u043d\u044b\u0445, \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u043e\u0432, \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u0433\u0440\u044b \u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439. \u041e\u043d\u0438 \u0445\u0440\u0430\u043d\u044f\u0442\u0441\u044f \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 stalker-mobile.ru \u043d\u0435 \u0434\u043e\u043b\u044c\u0448\u0435 90 \u0434\u043d\u0435\u0439 \u0438 \u043d\u0443\u0436\u043d\u044b \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u0438\u0441\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f \u043e\u0448\u0438\u0431\u043e\u043a. \u0420\u0435\u0448\u0435\u043d\u0438\u0435 \u043c\u043e\u0436\u043d\u043e \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445."

    const v1, -0x171b28

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v0, v2, v1}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41a00000    # 20.0f

    .line 1019
    invoke-direct {p0, v1}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v2, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1020
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1021
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1022
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u041f\u043e\u043c\u043e\u0433\u0438\u0442\u0435 \u0441 \u0431\u0435\u0442\u0430-\u0442\u0435\u0441\u0442\u043e\u043c"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1023
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 1024
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda91;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda91;-><init>(Lru/stalker/soc/LauncherActivity;)V

    .line 1025
    const-string v2, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u043e\u0442\u0447\u0451\u0442\u044b"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda92;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda92;-><init>(Lru/stalker/soc/LauncherActivity;)V

    .line 1030
    const-string v2, "\u041d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1035
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method private askStorage()V
    .locals 6

    .line 1368
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    const-string v3, "package:"

    if-lt v0, v1, :cond_0

    .line 1370
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1373
    :catch_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 1375
    :catch_1
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1378
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v4, "storage_asked"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    if-eqz v0, :cond_1

    .line 1379
    invoke-virtual {p0, v1}, Lru/stalker/soc/LauncherActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1382
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :goto_0
    return-void

    .line 1385
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1386
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lru/stalker/soc/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private static attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V
    .locals 16

    move-object/from16 v0, p0

    .line 1200
    invoke-static/range {p1 .. p1}, Lru/stalker/soc/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 1202
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "early.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1203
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

    invoke-static {v2, v6}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1204
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "openal.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1205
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

    invoke-static {v2, v6}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1206
    :cond_1
    new-instance v2, Ljava/io/File;

    const-string v3, "activity.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1207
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

    invoke-static {v2, v7}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1209
    :cond_2
    new-instance v2, Ljava/io/File;

    const-string v3, "frame_trace.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1210
    new-instance v3, Ljava/io/File;

    const-string v7, "hang.txt"

    invoke-direct {v3, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1211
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

    invoke-static {v3, v7}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_3
    move-object v3, v8

    .line 1212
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

    .line 1213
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
    invoke-static {v2, v10, v6}, Lru/stalker/soc/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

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

    .line 1215
    invoke-virtual {v0, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1216
    :cond_6
    :goto_2
    new-instance v2, Ljava/io/File;

    const-string v3, "signals.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1217
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    sub-long v13, p2, v4

    cmp-long v3, v11, v13

    if-ltz v3, :cond_7

    const-string v3, "signals"

    invoke-static {v2, v10}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1219
    :cond_7
    new-instance v2, Ljava/io/File;

    const-string v3, "stages.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1220
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    sub-long v12, p2, v4

    cmp-long v3, v10, v12

    if-ltz v3, :cond_8

    const-string v3, "stages"

    invoke-static {v2, v6, v6}, Lru/stalker/soc/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1221
    :cond_8
    new-instance v2, Ljava/io/File;

    const-string v3, "perf.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1222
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

    invoke-static {v2, v6}, Lru/stalker/soc/CrashReporter;->readPerf(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1223
    :cond_9
    new-instance v2, Ljava/io/File;

    const-string v3, "telemetry.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1224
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

    invoke-static {v2, v3, v4}, Lru/stalker/soc/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1226
    :cond_a
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-static/range {p1 .. p1}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const-string v4, "appdata"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "user.ltx"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1227
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_b

    const/high16 v2, 0x10000

    invoke-static {v1, v2}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v8

    :cond_b
    if-eqz v8, :cond_f

    .line 1229
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1230
    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_e

    aget-object v5, v2, v4

    .line 1231
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1232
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

    .line 1233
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

    .line 1234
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

    .line 1235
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

    .line 1236
    :cond_c
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_3

    .line 1238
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

    .line 1344
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->audioFallback()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 1347
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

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

    .line 1346
    :cond_1
    const-string v0, "null"

    return-object v0

    .line 1345
    :cond_2
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback_drivers"

    const-string v2, "opensl,null"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private audioFallback()I
    .locals 3

    .line 1339
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback_ver"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->versionCode()I

    move-result v1

    if-eq v0, v1, :cond_0

    return v2

    .line 1340
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private backToMain()V
    .locals 1

    .line 558
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->finish()V

    return-void

    .line 559
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method private betaText()Ljava/lang/String;
    .locals 3

    .line 2602
    const-string v0, "main.beta"

    const-string v1, "\u0411\u0435\u0442\u0430-\u0442\u0435\u0441\u0442 \u00b7 \u0432\u0435\u0440\u0441\u0438\u044f {version} \u00b7 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0432\u044b\u0445\u043e\u0434\u044f\u0442 \u043f\u043e\u0441\u0442\u043e\u044f\u043d\u043d\u043e \u2014 \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u0439\u0442\u0435 stalker-mobile.ru"

    invoke-static {p0, v0, v1}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "{version}"

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->appVersion:Ljava/lang/String;

    .line 2603
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private buildDownloadPage()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 2342
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 2343
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, -0x37f4f4f8

    .line 2344
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 2345
    invoke-direct {v0, v3}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v1, v3, v5, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2347
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 2348
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 2349
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2350
    const-string v8, "\u0417\u0410\u0413\u0420\u0423\u0417\u041a\u0410 \u0418\u0413\u0420\u042b"

    const/high16 v9, 0x41c00000    # 24.0f

    const v10, -0x131c38

    invoke-direct {v0, v8, v9, v10}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    .line 2351
    sget-object v9, Lru/stalker/soc/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v9, 0x3e0f5c29    # 0.14f

    .line 2352
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2353
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2354
    const-string v8, "\u041d\u0430\u0437\u0430\u0434"

    const/high16 v9, 0x42180000    # 38.0f

    invoke-direct {v0, v8, v5, v9}, Lru/stalker/soc/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v9, 0x41600000    # 14.0f

    .line 2355
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2356
    new-instance v13, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda11;

    invoke-direct {v13, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda11;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2357
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x43160000    # 150.0f

    invoke-direct {v0, v14}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v14

    invoke-direct {v13, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2358
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2360
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2361
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2362
    invoke-direct {v0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v3, v5, v8, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2363
    new-instance v8, Lru/stalker/soc/SocialViews$Scroll;

    invoke-direct {v8, v0}, Lru/stalker/soc/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    .line 2364
    invoke-virtual {v8, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2365
    invoke-virtual {v8, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2366
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v13, v14, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2370
    const-string v8, "\u0423\u0436\u0435 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043b\u0438 \u0438\u0433\u0440\u0443?"

    invoke-direct {v0, v3, v8}, Lru/stalker/soc/LauncherActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 2371
    const-string v13, ""

    const/high16 v15, 0x41500000    # 13.0f

    invoke-direct {v0, v13, v15, v10}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v14

    iput-object v14, v0, Lru/stalker/soc/LauncherActivity;->dlFound:Landroid/widget/TextView;

    const/4 v10, 0x4

    .line 2372
    invoke-direct {v0, v10}, Lru/stalker/soc/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2373
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2374
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2375
    const-string v14, "\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443"

    const/high16 v15, 0x42200000    # 40.0f

    invoke-direct {v0, v14, v5, v15}, Lru/stalker/soc/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v14

    .line 2376
    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2377
    new-instance v12, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda12;

    invoke-direct {v12, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v14, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2378
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x43480000    # 200.0f

    invoke-direct {v0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v6

    invoke-direct {v12, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v14, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2379
    const-string v6, "\u0418\u0441\u043a\u0430\u0442\u044c \u0441\u043d\u043e\u0432\u0430"

    invoke-direct {v0, v6, v5, v15}, Lru/stalker/soc/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v6

    .line 2380
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2381
    new-instance v12, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda13;

    invoke-direct {v12, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda13;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2382
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {v12, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2383
    invoke-direct {v0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    iput v2, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2384
    invoke-virtual {v10, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x6

    .line 2385
    invoke-direct {v0, v2}, Lru/stalker/soc/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v8, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2389
    const-string v6, "\u0412\u0438\u0434\u0435\u043e\u0438\u043d\u0441\u0442\u0440\u0443\u043a\u0446\u0438\u044f: \u043a\u0430\u043a \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u0442\u044c (2 \u043c\u0438\u043d)"

    invoke-direct {v0, v6, v5, v15}, Lru/stalker/soc/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v6

    .line 2390
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2391
    new-instance v10, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda14;

    invoke-direct {v10, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda14;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2392
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x43cc0000    # 408.0f

    invoke-direct {v0, v12}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v12

    invoke-direct {v10, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2393
    invoke-virtual {v6}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v6

    check-cast v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v8

    iput v8, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2396
    const-string v6, "\u0418\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 (\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a, \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a)"

    invoke-direct {v0, v3, v6}, Lru/stalker/soc/LauncherActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v6

    .line 2398
    const-string v8, "\u042d\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0432\u0430\u0448\u0443 \u0441\u043e\u0431\u0441\u0442\u0432\u0435\u043d\u043d\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b, \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u043d\u0443\u044e \u043d\u0430 \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0439 \u0434\u0438\u0441\u043a. \u041a\u0430\u043a \u0435\u0451 \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c:\n1. \u041d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u044b (\u0433\u0434\u0435 \u043b\u0435\u0436\u0430\u0442 \u0435\u0451 \u0444\u0430\u0439\u043b\u044b \u0438 \u043f\u0430\u043f\u043a\u0438).\n2. \u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u044d\u0442\u0443 \u043f\u0430\u043f\u043a\u0443 \u0446\u0435\u043b\u0438\u043a\u043e\u043c \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u0438\u043b\u0438 \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a.\n3. \u041d\u0430 \u0434\u0438\u0441\u043a\u0435 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f\u00bb \u2192 \u00ab\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443\u00bb.\n4. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u0441\u044e\u0434\u0430 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb. \u0411\u0435\u0437 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430: \u043c\u043e\u0436\u043d\u043e \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b \u0441 \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0438\u043b\u0438 \u0444\u043b\u0435\u0448\u043a\u0438 \u0438 \u0443\u043a\u0430\u0437\u0430\u0442\u044c \u0435\u0451 \u0432\u044b\u0448\u0435 \u043a\u043d\u043e\u043f\u043a\u043e\u0439 \u00ab\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443\u00bb."

    const/high16 v10, 0x41400000    # 12.0f

    const v12, -0x65697c

    invoke-direct {v0, v8, v10, v12}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    const/4 v14, 0x2

    .line 2404
    invoke-direct {v0, v14}, Lru/stalker/soc/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v6, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2405
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2406
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    .line 2407
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2408
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/4 v14, 0x1

    .line 2409
    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2410
    iget-object v10, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/16 v14, 0x11

    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setInputType(I)V

    .line 2411
    iget-object v10, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const v14, 0x10000002

    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 2412
    iget-object v10, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    new-instance v14, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda15;

    invoke-direct {v14, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda15;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 2413
    iget-object v10, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    iget-object v14, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "dl_link"

    invoke-interface {v14, v2, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v10, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2414
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const-string v10, "https://disk.yandex.ru/d/\u2026"

    invoke-virtual {v2, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2415
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const v10, -0x171b28

    invoke-virtual {v2, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2416
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v2, v12}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 2417
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    sget-object v14, Lru/stalker/soc/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, v14}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2418
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/high16 v14, 0x41700000    # 15.0f

    invoke-virtual {v2, v14}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2419
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v14, -0x33f4f4f8    # -3.6449312E7f

    .line 2420
    invoke-virtual {v2, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v14, 0x3f800000    # 1.0f

    .line 2421
    invoke-direct {v0, v14}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v12

    const v14, -0xa5a7b8

    invoke-virtual {v2, v12, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v12, 0x40800000    # 4.0f

    .line 2422
    invoke-direct {v0, v12}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v2, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2423
    iget-object v12, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v12, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2424
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/high16 v12, 0x41200000    # 10.0f

    move/from16 v16, v14

    invoke-direct {v0, v12}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v14

    invoke-direct {v0, v7}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v12}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v7}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v12

    invoke-virtual {v2, v14, v10, v4, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2425
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42280000    # 42.0f

    invoke-direct {v0, v10}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v10

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2426
    const-string v2, "\u0412\u0441\u0442\u0430\u0432\u0438\u0442\u044c"

    invoke-direct {v0, v2, v5, v15}, Lru/stalker/soc/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    .line 2427
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2428
    invoke-direct {v0, v9}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v4

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v0, v10}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v9}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v12

    invoke-direct {v0, v7}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v7

    invoke-virtual {v2, v4, v10, v12, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2429
    new-instance v4, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda16;

    invoke-direct {v4, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda16;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2430
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 2431
    invoke-direct {v0, v7}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2432
    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x6

    .line 2433
    invoke-direct {v0, v2}, Lru/stalker/soc/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2435
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2436
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    .line 2437
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2438
    const-string v4, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const/high16 v7, 0x42380000    # 46.0f

    const/4 v14, 0x1

    invoke-direct {v0, v4, v14, v7}, Lru/stalker/soc/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/soc/LauncherActivity;->dlButton:Landroid/widget/TextView;

    const/high16 v7, 0x41900000    # 18.0f

    .line 2439
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2440
    iget-object v4, v0, Lru/stalker/soc/LauncherActivity;->dlButton:Landroid/widget/TextView;

    new-instance v7, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda17;

    invoke-direct {v7, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda17;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2441
    iget-object v4, v0, Lru/stalker/soc/LauncherActivity;->dlButton:Landroid/widget/TextView;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x435c0000    # 220.0f

    invoke-direct {v0, v8}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v8

    invoke-direct {v7, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2442
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x1

    .line 2443
    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2444
    new-instance v7, Landroid/widget/ProgressBar;

    const/4 v8, 0x0

    const v10, 0x1010078

    invoke-direct {v7, v0, v8, v10}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const/16 v8, 0x3e8

    .line 2445
    invoke-virtual {v7, v8}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 2446
    iget-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const v8, -0x861fd0

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 2447
    iget-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const v8, -0x861fd0

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    .line 2448
    iget-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-static/range {v16 .. v16}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 2449
    iget-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v0, v10}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v10

    const/4 v12, -0x1

    invoke-direct {v8, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v7, -0x131c38

    const/high16 v8, 0x41500000    # 13.0f

    .line 2450
    invoke-direct {v0, v13, v8, v7}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    const/4 v8, 0x2

    .line 2451
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2452
    iget-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2453
    iget-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    invoke-direct {v0, v8}, Lru/stalker/soc/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v7, -0x171b28

    const/high16 v8, 0x41400000    # 12.0f

    .line 2454
    invoke-direct {v0, v13, v8, v7}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    const/4 v14, 0x1

    .line 2455
    invoke-virtual {v7, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2456
    iget-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2457
    iget-object v7, v0, Lru/stalker/soc/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lru/stalker/soc/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2458
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v7, v5, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2459
    invoke-direct {v0, v9}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v5

    iput v5, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2460
    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x8

    .line 2461
    invoke-direct {v0, v4}, Lru/stalker/soc/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v6, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, -0x6596

    const/high16 v8, 0x41500000    # 13.0f

    .line 2462
    invoke-direct {v0, v13, v8, v2}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/LauncherActivity;->dlError:Landroid/widget/TextView;

    .line 2463
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2464
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->dlError:Landroid/widget/TextView;

    const/4 v5, 0x6

    invoke-direct {v0, v5}, Lru/stalker/soc/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v6, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, -0x65697c

    const/high16 v8, 0x41400000    # 12.0f

    .line 2466
    invoke-direct {v0, v13, v8, v2}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    const/high16 v5, 0x40000000    # 2.0f

    .line 2467
    invoke-direct {v0, v5}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v0, v14}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    invoke-virtual {v2, v5, v8, v6, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 2468
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    invoke-direct {v0, v4}, Lru/stalker/soc/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private buildMainPage()Landroid/view/View;
    .locals 9

    .line 2147
    new-instance v1, Lru/stalker/soc/SocHome$Hud;

    invoke-direct {v1}, Lru/stalker/soc/SocHome$Hud;-><init>()V

    .line 2148
    new-instance v2, Lru/stalker/soc/LauncherActivity$11;

    invoke-direct {v2, p0}, Lru/stalker/soc/LauncherActivity$11;-><init>(Lru/stalker/soc/LauncherActivity;)V

    const v7, 0x7f010fd0

    const-string v8, "ru.stalker.cop"

    const-string v3, "\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e"

    const v4, 0x7f010fd1

    const-string v5, "ru.stalker.cs"

    const-string v6, "\u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438"

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lru/stalker/soc/SocHome;->build(Landroid/content/Context;Lru/stalker/soc/SocHome$Hud;Lru/stalker/soc/SocHome$Actions;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 2179
    iput-object v1, v0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    .line 2180
    iput-object v1, v0, Lru/stalker/soc/LauncherActivity;->pda:Lru/stalker/soc/SocHome$Hud;

    .line 2181
    iget-object v3, v1, Lru/stalker/soc/SocHome$Hud;->soc:Lru/stalker/soc/SocHome$GameCard;

    const-string v4, "ru.stalker.cs"

    invoke-direct {p0, v4}, Lru/stalker/soc/LauncherActivity;->isInstalled(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "\u0418\u0433\u0440\u0430\u0442\u044c"

    const-string v6, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    if-eqz v4, :cond_0

    move-object v4, v5

    goto :goto_0

    :cond_0
    move-object v4, v6

    :goto_0
    invoke-virtual {v3, v4}, Lru/stalker/soc/SocHome$GameCard;->setNote(Ljava/lang/String;)V

    .line 2182
    iget-object v3, v1, Lru/stalker/soc/SocHome$Hud;->cop:Lru/stalker/soc/SocHome$GameCard;

    const-string v4, "ru.stalker.cop"

    invoke-direct {p0, v4}, Lru/stalker/soc/LauncherActivity;->isInstalled(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move-object v5, v6

    :goto_1
    invoke-virtual {v3, v5}, Lru/stalker/soc/SocHome$GameCard;->setNote(Ljava/lang/String;)V

    .line 2183
    iget-object v3, v1, Lru/stalker/soc/SocHome$Hud;->play:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/soc/LauncherActivity;->playButton:Landroid/widget/TextView;

    .line 2184
    iget-object v3, v1, Lru/stalker/soc/SocHome$Hud;->permButton:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/soc/LauncherActivity;->permButton:Landroid/widget/TextView;

    .line 2185
    iget-object v3, v1, Lru/stalker/soc/SocHome$Hud;->perm:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/soc/LauncherActivity;->permText:Landroid/widget/TextView;

    .line 2186
    iget-object v3, v1, Lru/stalker/soc/SocHome$Hud;->status:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    .line 2187
    iget-object v3, v1, Lru/stalker/soc/SocHome$Hud;->info:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/soc/LauncherActivity;->infoText:Landroid/widget/TextView;

    .line 2188
    iget-object v3, v1, Lru/stalker/soc/SocHome$Hud;->banner:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/soc/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    .line 2189
    iget-object v3, v1, Lru/stalker/soc/SocHome$Hud;->beta:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/soc/LauncherActivity;->betaLine:Landroid/widget/TextView;

    .line 2190
    iget-object v1, v1, Lru/stalker/soc/SocHome$Hud;->menu:[Landroid/widget/TextView;

    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    array-length v4, v3

    const/4 v5, 0x0

    invoke-static {v1, v5, v3, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2191
    iget-object v1, v0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    new-instance v3, Lru/stalker/soc/LauncherActivity$12;

    invoke-direct {v3, p0}, Lru/stalker/soc/LauncherActivity$12;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-object v2
.end method

.method private buildUi()Landroid/view/View;
    .locals 12

    .line 1665
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v1, -0xf4f4f8

    .line 1666
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1667
    new-instance v1, Lru/stalker/soc/ZoneBackdrop;

    invoke-direct {v1, p0}, Lru/stalker/soc/ZoneBackdrop;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/soc/LauncherActivity;->backdrop:Lru/stalker/soc/ZoneBackdrop;

    .line 1668
    const-string v1, "soc"

    invoke-static {p0, v1}, Lru/stalker/hub/Skin;->backdrop(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1670
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 1671
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v2, 0x43a50000    # 330.0f

    .line 1672
    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x43eb0000    # 470.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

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

    .line 1673
    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x44430000    # 780.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v4

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1675
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->buildMainPage()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    .line 1676
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1677
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->backdrop:Lru/stalker/soc/ZoneBackdrop;

    new-instance v4, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda71;

    invoke-direct {v4, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda71;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v2, v4}, Lru/stalker/soc/ZoneBackdrop;->setListener(Lru/stalker/soc/ZoneBackdrop$Listener;)V

    .line 1680
    new-instance v2, Lru/stalker/soc/SettingsPage;

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->settingsHost()Lru/stalker/soc/SettingsPage$Host;

    move-result-object v4

    invoke-direct {v2, p0, v4}, Lru/stalker/soc/SettingsPage;-><init>(Landroid/content/Context;Lru/stalker/soc/SettingsPage$Host;)V

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->settingsUi:Lru/stalker/soc/SettingsPage;

    .line 1681
    iget-object v2, v2, Lru/stalker/soc/SettingsPage;->dirText:Landroid/widget/TextView;

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->dirText:Landroid/widget/TextView;

    .line 1682
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->settingsUi:Lru/stalker/soc/SettingsPage;

    invoke-virtual {v2}, Lru/stalker/soc/SettingsPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->settingsPage:Landroid/view/View;

    const/16 v4, 0x8

    .line 1683
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1684
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->settingsPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1687
    new-instance v2, Lru/stalker/soc/ShopPage;

    new-instance v5, Lru/stalker/soc/LauncherActivity$6;

    invoke-direct {v5, p0}, Lru/stalker/soc/LauncherActivity$6;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/soc/ShopPage;-><init>(Landroid/content/Context;Lru/stalker/soc/ShopPage$Host;)V

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    .line 1697
    invoke-virtual {v2}, Lru/stalker/soc/ShopPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    .line 1698
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1699
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1702
    new-instance v2, Lru/stalker/soc/ModsPage;

    new-instance v5, Lru/stalker/soc/LauncherActivity$7;

    invoke-direct {v5, p0}, Lru/stalker/soc/LauncherActivity$7;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/soc/ModsPage;-><init>(Landroid/content/Context;Lru/stalker/soc/ModsPage$Host;)V

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->modsUi:Lru/stalker/soc/ModsPage;

    .line 1716
    invoke-virtual {v2}, Lru/stalker/soc/ModsPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->modsPage:Landroid/view/View;

    .line 1717
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1718
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->modsPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1721
    new-instance v2, Lru/stalker/soc/SocialPage;

    new-instance v5, Lru/stalker/soc/LauncherActivity$8;

    invoke-direct {v5, p0}, Lru/stalker/soc/LauncherActivity$8;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/soc/SocialPage;-><init>(Landroid/content/Context;Lru/stalker/soc/SocialPage$Host;)V

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    .line 1741
    invoke-virtual {v2}, Lru/stalker/soc/SocialPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    .line 1742
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1743
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1746
    new-instance v2, Lru/stalker/soc/MpLobby;

    new-instance v5, Lru/stalker/soc/LauncherActivity$9;

    invoke-direct {v5, p0}, Lru/stalker/soc/LauncherActivity$9;-><init>(Lru/stalker/soc/LauncherActivity;)V

    iget-object v6, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {v2, p0, v5, v6}, Lru/stalker/soc/MpLobby;-><init>(Landroid/content/Context;Lru/stalker/soc/MpLobby$Host;Landroid/content/SharedPreferences;)V

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->mpUi:Lru/stalker/soc/MpLobby;

    .line 1756
    invoke-virtual {v2}, Lru/stalker/soc/MpLobby;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->mpPage:Landroid/view/View;

    .line 1757
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1758
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->mpPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1760
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 1761
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1762
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1763
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, -0x66f4f4f8

    const v10, -0x1ff4f4f8

    const v11, 0xb0b08

    filled-new-array {v11, v9, v10}, [I

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1765
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42600000    # 56.0f

    invoke-direct {p0, v8}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v9

    invoke-direct {v7, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1766
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->buildDownloadPage()Landroid/view/View;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v5, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1767
    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->downloadPage:Landroid/view/View;

    .line 1768
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1769
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->downloadPage:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v8}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v6

    add-int/2addr v1, v6

    const v6, 0x800005

    invoke-direct {v4, v1, v3, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1772
    new-instance v1, Lru/stalker/soc/OnlineBadge;

    invoke-direct {v1, p0}, Lru/stalker/soc/OnlineBadge;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/soc/LauncherActivity;->onlineBadge:Lru/stalker/soc/OnlineBadge;

    .line 1773
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const v3, 0x800033

    invoke-direct {v1, v2, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41d00000    # 26.0f

    .line 1774
    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v2, 0x41900000    # 18.0f

    .line 1775
    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1779
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1780
    :catch_0
    const-string v1, ""

    .line 1781
    :goto_0
    iput-object v1, p0, Lru/stalker/soc/LauncherActivity;->appVersion:Ljava/lang/String;

    .line 1782
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->betaLine:Landroid/widget/TextView;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0412\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object v0
.end method

.method private checkGameLanguage(Ljava/io/File;)Z
    .locals 6

    .line 915
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 918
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

    .line 920
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 921
    const-string v5, "StringTable: loaded"

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-gez v5, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 923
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

    .line 924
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

    .line 918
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

    .line 927
    :goto_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz v0, :cond_6

    .line 930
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

    .line 931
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

    .line 932
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    return v1

    .line 933
    :cond_5
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 934
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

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

    .line 935
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    .line 938
    invoke-virtual {p1, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 939
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return v2

    :catch_0
    :cond_6
    :goto_4
    return v1
.end method

.method private checkShopPacks()V
    .locals 6

    .line 2220
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->shopPacksRunning:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2221
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 2222
    iget-wide v2, p0, Lru/stalker/soc/LauncherActivity;->shopPacksCheckedAt:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_1

    sub-long v2, v0, v2

    const-wide/32 v4, 0x493e0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    goto :goto_0

    .line 2223
    :cond_1
    iput-wide v0, p0, Lru/stalker/soc/LauncherActivity;->shopPacksCheckedAt:J

    .line 2224
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2225
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-static {v0}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const-string v4, "appdata"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "shop"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2226
    invoke-static {p0}, Lru/stalker/soc/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 2227
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;

    invoke-direct {v4, p0, v1, v2, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    const-string v0, "shop-packs"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2251
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_0
    return-void
.end method

.method private chooseModZip()V
    .locals 3

    .line 3022
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 3023
    const-string v0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 3026
    :cond_0
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->importingMod:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 3030
    :cond_1
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043c\u043e\u0434 \u0438\u0437 ZIP"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 ZIP \u0441 \u043f\u0430\u043f\u043a\u043e\u0439 gamedata \u0434\u043b\u044f \u043e\u0431\u044b\u0447\u043d\u043e\u0439 \u0438\u0433\u0440\u044b. \u0421\u0442\u043e\u0440\u043e\u043d\u043d\u0438\u0435 \u043c\u043e\u0434\u044b \u043c\u043e\u0433\u0443\u0442 \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0440\u0435\u0439\u0442\u0438\u043d\u0433. \u0423\u0436\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044b\u0435 \u0438 \u0441\u043b\u0443\u0436\u0435\u0431\u043d\u044b\u0435 \u0444\u0430\u0439\u043b\u044b \u043f\u043e\u0440\u0442\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u0442\u0441\u044f."

    .line 3031
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda93;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda93;-><init>(Lru/stalker/soc/LauncherActivity;)V

    .line 3032
    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c ZIP"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    .line 3038
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 3027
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

    .line 950
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "cloner_ok"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->insideCloner(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 951
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0417\u0430\u043f\u0443\u0441\u043a \u0432 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0435-\u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0435"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041f\u043e\u0445\u043e\u0436\u0435, \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u044b-\u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430 (\u00ab\u0434\u0432\u043e\u0439\u043d\u044b\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f\u00bb, \u00ab\u0432\u0442\u043e\u0440\u043e\u0435 \u043f\u0440\u043e\u0441\u0442\u0440\u0430\u043d\u0441\u0442\u0432\u043e\u00bb). \u0423 \u043d\u0435\u0451 \u0441\u0432\u043e\u044f \u043f\u0430\u043c\u044f\u0442\u044c \u0432\u043c\u0435\u0441\u0442\u043e \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430: \u0438\u0433\u0440\u0430 \u043d\u0435 \u0432\u0438\u0434\u0438\u0442 \u0441\u0432\u043e\u0438\u0445 \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u043b\u0438 \u0432\u0438\u0434\u0438\u0442 \u043d\u0435 \u0442\u0435, \u043e\u0442\u0441\u044e\u0434\u0430 \u0432\u044b\u043b\u0435\u0442\u044b \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435.\n\n\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043e\u0431\u044b\u0447\u043d\u044b\u043c \u0441\u043f\u043e\u0441\u043e\u0431\u043e\u043c, \u0431\u0435\u0437 \u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430, \u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0439\u0442\u0435 \u0435\u0433\u043e \u0441\u043e \u0441\u0442\u043e\u043b\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430."

    .line 952
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v1, 0x0

    .line 955
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda77;

    invoke-direct {v0, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda77;-><init>(Lru/stalker/soc/LauncherActivity;)V

    .line 956
    const-string v1, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 960
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v2
.end method

.method private closeShop()V
    .locals 2

    .line 713
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 714
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/soc/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/soc/ShopPage$GiftSender;)V

    .line 715
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 717
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->backToMain()V

    return-void
.end method

.method static closedByUser(Ljava/lang/String;)Z
    .locals 1

    .line 1306
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1307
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

    .line 2872
    const-string v0, "game"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2873
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "soc"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 2874
    :cond_0
    invoke-static {p0}, Lru/stalker/soc/SocialPage;->gameIn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lru/stalker/soc/SocialPage;->gameOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2875
    invoke-static {v0}, Lru/stalker/soc/SocialPage;->gameOf(Ljava/lang/String;)Ljava/lang/String;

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

    .line 2816
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda18;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "coop-social-test"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2864
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private dialog()Landroid/app/AlertDialog$Builder;
    .locals 2

    .line 2675
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method private donateButton()Landroid/view/View;
    .locals 22

    move-object/from16 v1, p0

    const/high16 v0, 0x41980000    # 19.0f

    .line 1825
    invoke-direct {v1, v0}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    .line 1826
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 1827
    invoke-virtual {v6, v3}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1828
    invoke-virtual {v6, v3}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 1831
    new-instance v4, Landroid/view/View;

    invoke-direct {v4, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1832
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    int-to-float v7, v2

    .line 1833
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1834
    invoke-virtual {v5, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v8, 0x40000000    # 2.0f

    .line 1835
    invoke-direct {v1, v8}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v8

    const v9, -0x6f0cb6

    invoke-virtual {v5, v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1836
    invoke-virtual {v4, v5}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x0

    .line 1837
    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    .line 1838
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1840
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1841
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1842
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    .line 1843
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1844
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    sget-object v11, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v12, -0x5f099e

    const v13, -0x9527e4

    filled-new-array {v12, v13}, [I

    move-result-object v12

    invoke-direct {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1845
    invoke-virtual {v10, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v7, 0x3f800000    # 1.0f

    .line 1846
    invoke-direct {v1, v7}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v11

    const v12, -0x370060

    invoke-virtual {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1847
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v10, 0x41700000    # 15.0f

    .line 1848
    invoke-direct {v1, v10}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v10

    const/high16 v11, 0x40e00000    # 7.0f

    invoke-direct {v1, v11}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v11

    const/high16 v12, 0x41900000    # 18.0f

    invoke-direct {v1, v12}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v13

    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v1, v14}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v14

    invoke-virtual {v9, v10, v11, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1849
    const-string v10, "\u2665\ufe0e"

    const v11, -0x4fe1ec

    invoke-direct {v1, v10, v0, v11}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 1850
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 1851
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1852
    const-string v10, "main.donate.title"

    const-string v11, "\u041f\u041e\u0414\u0414\u0415\u0420\u0416\u0410\u0422\u042c \u041f\u0420\u041e\u0415\u041a\u0422"

    invoke-static {v1, v10, v11}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/high16 v11, 0x41780000    # 15.5f

    const v13, -0xe5e5ec

    invoke-direct {v1, v10, v11, v13}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v10

    .line 1853
    iput-object v10, v1, Lru/stalker/soc/LauncherActivity;->donateLabel:Landroid/widget/TextView;

    .line 1854
    sget-object v11, Lru/stalker/soc/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v11, 0x3dcccccd    # 0.1f

    .line 1855
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1856
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v13, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x41100000    # 9.0f

    .line 1857
    invoke-direct {v1, v15}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v15

    iput v15, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1858
    invoke-virtual {v9, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1859
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1861
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1862
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    sget-object v15, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v11, 0xffffff

    const v5, -0x66000001

    filled-new-array {v11, v5, v11}, [I

    move-result-object v5

    invoke-direct {v13, v15, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v10, v13}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1864
    invoke-virtual {v10, v12}, Landroid/view/View;->setRotation(F)V

    const v5, 0x3fe66666    # 1.8f

    .line 1865
    invoke-virtual {v10, v5}, Landroid/view/View;->setScaleY(F)V

    const/high16 v5, 0x42a00000    # 80.0f

    .line 1866
    invoke-direct {v1, v5}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v5

    neg-int v5, v5

    int-to-float v5, v5

    invoke-virtual {v10, v5}, Landroid/view/View;->setTranslationX(F)V

    .line 1867
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x42080000    # 34.0f

    invoke-direct {v1, v11}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v11

    invoke-direct {v5, v11, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1868
    new-instance v3, Lru/stalker/soc/LauncherActivity$10;

    invoke-direct {v3, v1, v2}, Lru/stalker/soc/LauncherActivity$10;-><init>(Lru/stalker/soc/LauncherActivity;I)V

    invoke-virtual {v8, v3}, Landroid/widget/FrameLayout;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    const/4 v2, 0x1

    .line 1873
    invoke-virtual {v8, v2}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    const/high16 v3, 0x40400000    # 3.0f

    .line 1874
    invoke-direct {v1, v3}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v8, v3}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 1875
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1876
    invoke-virtual {v6, v2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1877
    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda64;

    invoke-direct {v2, v1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda64;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v6, v2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1880
    sget-object v2, Landroid/view/View;->SCALE_X:Landroid/util/Property;

    const/4 v3, 0x0

    .line 1881
    invoke-static {v3, v7}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v16

    const v3, 0x3fa8f5c3    # 1.32f

    const v5, 0x3dcccccd    # 0.1f

    invoke-static {v5, v3}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v17

    const v3, 0x3e4ccccd    # 0.2f

    .line 1882
    invoke-static {v3, v7}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v18

    const v3, 0x3e99999a    # 0.3f

    const v5, 0x3f9c28f6    # 1.22f

    invoke-static {v3, v5}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v19

    const v3, 0x3ed70a3d    # 0.42f

    .line 1883
    invoke-static {v3, v7}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v20

    invoke-static {v7, v7}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v21

    filled-new-array/range {v16 .. v21}, [Landroid/animation/Keyframe;

    move-result-object v3

    .line 1880
    invoke-static {v2, v3}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    .line 1884
    invoke-virtual {v2}, Landroid/animation/PropertyValuesHolder;->clone()Landroid/animation/PropertyValuesHolder;

    move-result-object v3

    .line 1885
    sget-object v5, Landroid/view/View;->SCALE_Y:Landroid/util/Property;

    invoke-virtual {v3, v5}, Landroid/animation/PropertyValuesHolder;->setProperty(Landroid/util/Property;)V

    .line 1886
    filled-new-array {v2, v3}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v0

    const-wide/16 v2, 0x514

    .line 1887
    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const/4 v2, -0x1

    .line 1888
    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1889
    invoke-virtual {v0}, Landroid/animation/ObjectAnimator;->start()V

    const/4 v0, 0x2

    .line 1892
    new-array v0, v0, [F

    fill-array-data v0, :array_0

    invoke-static {v0}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v7

    const-wide/16 v11, 0xdac

    .line 1893
    invoke-virtual {v7, v11, v12}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 1894
    invoke-virtual {v7, v2}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 1895
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v7, v0}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 1896
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda65;

    move-object v5, v8

    move-object v3, v9

    move-object v2, v10

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda65;-><init>(Lru/stalker/soc/LauncherActivity;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/widget/FrameLayout;)V

    invoke-virtual {v7, v0}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 1927
    invoke-virtual {v7}, Landroid/animation/ValueAnimator;->start()V

    return-object v6

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private donateSticker()Landroid/view/View;
    .locals 10

    .line 1933
    const-string v0, "main.donate.sticker"

    const-string v1, "\ud83d\ude80 \u0423\u0441\u043a\u043e\u0440\u044c \u00ab\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e\u00bb \u0438 \u043c\u043e\u0434\u044b"

    invoke-static {p0, v0, v1}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41480000    # 12.5f

    const v2, -0xe5e5ec

    invoke-direct {p0, v0, v1, v2}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    .line 1934
    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->donateStickerText:Landroid/widget/TextView;

    .line 1935
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/soc/RemoteConfig;->hidden(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1936
    :cond_0
    sget-object v1, Lru/stalker/soc/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1937
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v2, -0x5f00a4

    .line 1938
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v2, 0x40800000    # 4.0f

    .line 1939
    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1940
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41100000    # 9.0f

    .line 1941
    invoke-direct {p0, v1}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v1

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {p0, v3}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v1, -0x3f800000    # -4.0f

    .line 1942
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setRotation(F)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 1943
    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setElevation(F)V

    .line 1944
    sget-object v2, Landroid/view/View;->ROTATION:Landroid/util/Property;

    const/4 v3, 0x0

    .line 1945
    invoke-static {v3, v1}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v4

    const v3, 0x3d75c28f    # 0.06f

    const/high16 v5, -0x40400000    # -1.5f

    invoke-static {v3, v5}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v5

    const v3, 0x3df5c28f    # 0.12f

    const/high16 v6, -0x3f500000    # -5.5f

    .line 1946
    invoke-static {v3, v6}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v6

    const v3, 0x3e3851ec    # 0.18f

    const/high16 v7, -0x3fc00000    # -3.0f

    invoke-static {v3, v7}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v7

    const v3, 0x3e75c28f    # 0.24f

    .line 1947
    invoke-static {v3, v1}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v8

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v1}, Landroid/animation/Keyframe;->ofFloat(FF)Landroid/animation/Keyframe;

    move-result-object v9

    filled-new-array/range {v4 .. v9}, [Landroid/animation/Keyframe;

    move-result-object v1

    .line 1944
    invoke-static {v2, v1}, Landroid/animation/PropertyValuesHolder;->ofKeyframe(Landroid/util/Property;[Landroid/animation/Keyframe;)Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    .line 1948
    filled-new-array {v1}, [Landroid/animation/PropertyValuesHolder;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/animation/ObjectAnimator;->ofPropertyValuesHolder(Ljava/lang/Object;[Landroid/animation/PropertyValuesHolder;)Landroid/animation/ObjectAnimator;

    move-result-object v1

    const-wide/16 v2, 0x1068

    .line 1949
    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    const-wide/16 v2, 0x4b0

    .line 1950
    invoke-virtual {v1, v2, v3}, Landroid/animation/ObjectAnimator;->setStartDelay(J)V

    const/4 v2, -0x1

    .line 1951
    invoke-virtual {v1, v2}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1952
    invoke-virtual {v1}, Landroid/animation/ObjectAnimator;->start()V

    return-object v0
.end method

.method private downloadDir()Ljava/io/File;
    .locals 3

    .line 2338
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lru/stalker/soc/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    const-string v2, "Download/Stalker"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private dp(F)I
    .locals 2

    .line 1553
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getResources()Landroid/content/res/Resources;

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

    .line 804
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 806
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_1

    aget-object v4, v0, v1

    .line 807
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

    .line 1139
    :cond_0
    const-string v1, "OpenXRay STALL: no frame progress"

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    .line 1140
    const-string v2, "OpenXRay STALL ended"

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    if-le v1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method private fotoPrivate()Z
    .locals 2

    .line 985
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "soc/foto_private"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x1

    return v0

    :catch_0
    const/4 v0, 0x0

    return v0
.end method

.method private gameProcessAlive()Z
    .locals 5

    .line 973
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 974
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 976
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

    .line 977
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":game_soc"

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

    .line 2025
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/soc/SocHome$GoogleChip;->state()I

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
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->borrowed(Landroid/content/Context;)Z

    move-result v1

    .line 2026
    iget-object v4, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v4, v4, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v4}, Lru/stalker/soc/SocHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v4

    .line 2027
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 2028
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x2

    if-eqz v0, :cond_1

    .line 2030
    const-string v8, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2031
    new-instance v8, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda96;

    invoke-direct {v8, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda96;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2032
    const-string v8, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2033
    new-instance v8, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda97;

    invoke-direct {v8, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda97;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2034
    :cond_1
    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v8, v8, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v8}, Lru/stalker/soc/SocHome$GoogleChip;->state()I

    move-result v8

    if-ne v8, v7, :cond_2

    .line 2035
    const-string v8, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2036
    new-instance v8, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda98;

    invoke-direct {v8, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda98;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 2038
    :cond_2
    const-string v8, "\u041f\u0440\u0438\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2039
    new-instance v8, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda99;

    invoke-direct {v8, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda99;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    if-eqz v1, :cond_3

    .line 2042
    const-string v1, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2043
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda100;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda100;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2045
    :cond_3
    const-string v1, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2046
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v1, v1, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v1}, Lru/stalker/soc/SocHome$GoogleChip;->state()I

    move-result v1

    if-ne v1, v7, :cond_4

    goto :goto_2

    :cond_4
    move v2, v3

    .line 2047
    :goto_2
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda101;

    invoke-direct {v1, p0, v0, v2}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda101;-><init>(Lru/stalker/soc/LauncherActivity;ZZ)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2048
    const-string v1, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_6

    .line 2050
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

    .line 2051
    :cond_6
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/soc/SocHome$GoogleChip;->state()I

    move-result v0

    if-ne v0, v7, :cond_7

    const-string v0, "\u041f\u0440\u043e\u0444\u0438\u043b\u044f \u043d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0435\u0449\u0451 \u043d\u0435\u0442: \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u043f\u0440\u0435\u0436\u043d\u0438\u0439 \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b \u0438\u043b\u0438 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u0441 \u043d\u0443\u043b\u044f."

    goto :goto_3

    .line 2052
    :cond_7
    const-string v0, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u043a \u044d\u0442\u043e\u043c\u0443 \u043f\u0440\u043e\u0444\u0438\u043b\u044e \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d."

    .line 2053
    :goto_3
    new-array v1, v3, [Ljava/lang/String;

    invoke-interface {v5, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda102;

    invoke-direct {v2, v6}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda102;-><init>(Ljava/util/List;)V

    const-string v3, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b"

    invoke-static {p0, v3, v0, v1, v2}, Lru/stalker/soc/SocHome;->menu(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    return-void
.end method

.method private googleOwnProfile()V
    .locals 2

    .line 2119
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->useOwnProfile(Landroid/content/Context;)V

    .line 2120
    invoke-static {}, Lru/stalker/soc/CloudSaves;->profileChanged()V

    .line 2121
    invoke-static {}, Lru/stalker/soc/SocialApi;->pokePresence()V

    .line 2122
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/soc/SocialPage;->profileChanged()V

    .line 2123
    :cond_0
    const-string v0, "\u041e\u0442\u043a\u0440\u044b\u0442 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2124
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refreshGoogle()V

    .line 2125
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubDone()V

    return-void
.end method

.method private googleRun(Ljava/lang/String;Z)V
    .locals 7

    .line 2062
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    if-nez v0, :cond_0

    goto :goto_1

    .line 2063
    :cond_0
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/soc/SocHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v6

    .line 2064
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/soc/SocHome$GoogleChip;->state()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-static {p0}, Lru/stalker/soc/SocialApi;->borrowed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    move v4, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    move v4, v0

    .line 2065
    :goto_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v0, v1}, Lru/stalker/soc/SocHome$GoogleChip;->setBusy(Z)V

    .line 2066
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda95;

    move-object v2, p0

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda95;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;ZZLjava/lang/String;)V

    invoke-static {p0, p1, v1}, Lru/stalker/soc/GoogleAuth;->start(Landroid/app/Activity;Ljava/lang/String;Lru/stalker/soc/GoogleAuth$Done;)V

    return-void

    :cond_2
    :goto_1
    move-object v2, p0

    return-void
.end method

.method private googleSignIn()V
    .locals 2

    .line 2019
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2020
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/soc/SocHome$GoogleChip;->state()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 2021
    :cond_1
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->googleMenu()V

    :cond_2
    :goto_0
    return-void
.end method

.method private googleSwitch(Ljava/lang/String;)V
    .locals 0

    .line 2095
    invoke-static {p0, p1}, Lru/stalker/soc/SocialApi;->useProfile(Landroid/content/Context;Ljava/lang/String;)V

    .line 2096
    invoke-static {}, Lru/stalker/soc/CloudSaves;->profileChanged()V

    .line 2097
    invoke-static {}, Lru/stalker/soc/SocialApi;->pokePresence()V

    .line 2098
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/soc/SocialPage;->profileChanged()V

    :cond_0
    return-void
.end method

.method private googleUnlink()V
    .locals 10

    .line 2129
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/soc/SocHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0413\u0443\u0433\u043b"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/soc/SocHome$GoogleChip;->email()Ljava/lang/String;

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

    new-instance v6, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda6;

    invoke-direct {v6, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda6;-><init>(Lru/stalker/soc/LauncherActivity;)V

    const/4 v8, 0x0

    const-string v9, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v3, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442?"

    const-string v5, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c"

    const/4 v7, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v9}, Lru/stalker/soc/SocHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private hasStorage()Z
    .locals 2

    .line 1363
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    return v0

    .line 1364
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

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

    .line 1150
    :try_start_0
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 1151
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    const-wide/16 v3, 0x7d0

    sub-long/2addr p2, v3

    cmp-long p2, v1, p2

    if-gez p2, :cond_0

    goto :goto_3

    :cond_0
    const p2, 0x64000

    .line 1152
    invoke-static {v0, p2}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_3

    .line 1157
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

    .line 1158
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

    .line 1159
    :goto_1
    const-string v2, "failed to compile"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "overlay_heal_ver"

    if-eqz p2, :cond_4

    :try_start_1
    iget-object p2, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->versionCode()I

    move-result v3

    if-eq p2, v3, :cond_4

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_2
    if-nez p3, :cond_5

    if-nez v0, :cond_5

    goto :goto_3

    .line 1161
    :cond_5
    iget-object p2, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->versionCode()I

    move-result p3

    invoke-interface {p2, v2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1163
    new-instance p2, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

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

    .line 1352
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 1353
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 1354
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1356
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 1357
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void
.end method

.method private hubDone()V
    .locals 4

    .line 685
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda76;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda76;-><init>(Lru/stalker/soc/LauncherActivity;)V

    const-wide/16 v2, 0x190

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private hubIdle()Z
    .locals 1

    .line 668
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->otherPageShown()Z

    move-result v0

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    if-eqz v0, :cond_0

    .line 669
    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_0
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplayPosted:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubGoogleWait:Z

    if-nez v0, :cond_2

    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    if-nez v0, :cond_2

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    .line 670
    invoke-virtual {v0}, Lru/stalker/soc/SocHome$GoogleChip;->busy()Z

    move-result v0

    if-nez v0, :cond_2

    :cond_1
    const/4 v0, 0x1

    return v0

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private hubLaunchScreen()V
    .locals 3

    .line 568
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    if-nez v1, :cond_0

    goto :goto_2

    .line 569
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->hubBackPage:Landroid/view/View;

    const/4 v2, 0x1

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    .line 570
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 571
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 572
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->length()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, "\u0417\u0430\u043f\u0443\u0441\u043a \u0438\u0433\u0440\u044b\u2026"

    :goto_1
    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 573
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubWatching:Z

    if-eqz v0, :cond_3

    goto :goto_2

    .line 574
    :cond_3
    iput-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->hubWatching:Z

    .line 575
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    new-instance v1, Lru/stalker/soc/LauncherActivity$2;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$2;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private hubReturn()Z
    .locals 2

    .line 584
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubBackPage:Landroid/view/View;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 586
    iput-object v1, p0, Lru/stalker/soc/LauncherActivity;->hubBackPage:Landroid/view/View;

    .line 587
    invoke-direct {p0, v1}, Lru/stalker/soc/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 588
    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    const/4 v0, 0x1

    return v0
.end method

.method private hubWait(Ljava/lang/CharSequence;)V
    .locals 6

    if-nez p1, :cond_0

    .line 595
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 598
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 599
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/16 v1, 0x11

    .line 600
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 601
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const-string v2, "sans-serif-condensed"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 602
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const v2, -0xd152d

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 603
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 604
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const v2, 0x3d23d70a    # 0.04f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 605
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, -0x1a000000

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 606
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 609
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_3

    :cond_2
    return-void

    .line 610
    :cond_3
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 611
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private static hungAtFirstMenu(Ljava/io/File;J)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 775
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

    .line 776
    :cond_0
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 777
    const-string p1, "GL thread: on"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 778
    :cond_1
    const-string p1, "first menu render frame"

    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_2

    return v0

    .line 780
    :cond_2
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 781
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    const/16 p2, 0x28

    if-ge p1, p2, :cond_3

    .line 782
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

    .line 783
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

    .line 793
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

    .line 794
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, p1

    const-wide/32 p1, 0x15f90

    cmp-long p1, v1, p1

    if-gez p1, :cond_1

    return v0

    .line 795
    :cond_1
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 796
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0xc8

    if-ge p1, p2, :cond_2

    goto :goto_0

    .line 797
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

    .line 798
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

    .line 965
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    .line 966
    const-string v1, "/"

    if-nez v0, :cond_0

    const/4 v2, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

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

    .line 968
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

    .line 969
    :cond_2
    invoke-static {}, Lru/stalker/soc/GameFiles;->storageRoot()Ljava/io/File;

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

    .line 3042
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 3043
    iget-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->importingMod:Z

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v2, :cond_1

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->gameProcessAlive()Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz v2, :cond_0

    goto :goto_0

    .line 3047
    :cond_0
    iput-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->importingMod:Z

    .line 3048
    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u043c \u0430\u0440\u0445\u0438\u0432 \u0438 \u0443\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0435\u043c \u043c\u043e\u0434\u2026"

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 3049
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda75;

    invoke-direct {v2, p0, p1, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda75;-><init>(Lru/stalker/soc/LauncherActivity;Landroid/net/Uri;Ljava/io/File;)V

    const-string p1, "game-zip-mod"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3068
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void

    .line 3044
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

    .line 1324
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

    .line 1325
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

    .line 1311
    const-string v0, "Can\'t open section"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Can\'t find variable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Can\'t find model file"

    .line 1312
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Error reading end tag"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "all.spawn"

    .line 1313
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

    .line 1314
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Duplicate section"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Cannot find THM chunk"

    .line 1315
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "LoadImmunities"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Shader folder not found"

    .line 1316
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "failed to get start game callback"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Game material"

    .line 1317
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "not found"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    const-string v0, "item not found, id"

    .line 1318
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "GetById"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_1
    const-string v0, "Can\'t find specified xml file"

    .line 1319
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Shader file doesnt exist"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "cross_table doesn\'t correspond"

    .line 1320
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

    .line 997
    const-string v0, "#00 libhwui"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "libhwui"

    .line 998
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

    .line 1788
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

    .line 1790
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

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

.method static synthetic lambda$googleMenu$43(Ljava/util/List;I)V
    .locals 0

    .line 2053
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$shopPacksBeforeStart$55(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V
    .locals 3

    const-string v0, "wallet?w="

    .line 2265
    :try_start_0
    invoke-static {p0}, Lru/stalker/soc/ShopPacks;->known(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 2266
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 2267
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/soc/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p0

    .line 2268
    invoke-virtual {p0}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "soc"

    iget-object v0, p0, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "game"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 2269
    :cond_1
    iget-object p0, p0, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p1, "orders"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p2, v1, p0}, Lru/stalker/soc/ShopPacks;->needed(Ljava/io/File;Ljava/util/List;Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0

    .line 2270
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

.method static synthetic lambda$showPage$58(Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x8

    .line 2325
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$showText$71(Landroid/widget/ScrollView;)V
    .locals 1

    const/16 v0, 0x82

    .line 2747
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method static synthetic lambda$showText$72(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2749
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private lp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1615
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 1616
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method static makeSlat(Landroid/content/Context;Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 3

    .line 1596
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1597
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    .line 1598
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1599
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1600
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    .line 1601
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 p1, 0x11

    .line 1602
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1603
    sget-object p1, Lru/stalker/soc/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_0

    const/high16 p1, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x41800000    # 16.0f

    .line 1604
    :goto_0
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_1

    const p1, 0x3e23d70a    # 0.16f

    goto :goto_1

    :cond_1
    const p1, 0x3df5c28f    # 0.12f

    .line 1605
    :goto_1
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1606
    const-string p1, "soc"

    invoke-static {v1, p2, p1}, Lru/stalker/hub/Skin;->styleButton(Landroid/widget/TextView;ZLjava/lang/String;)V

    .line 1607
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1608
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setFocusable(Z)V

    mul-float/2addr p3, v0

    .line 1609
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p0, 0x41e00000    # 28.0f

    mul-float/2addr p0, v0

    .line 1610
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

.method private onBroadcasts(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/soc/Broadcasts$Item;",
            ">;)V"
        }
    .end annotation

    .line 297
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 299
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

    check-cast v3, Lru/stalker/soc/Broadcasts$Item;

    .line 300
    iget-object v4, v3, Lru/stalker/soc/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "banner"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-nez v1, :cond_2

    move-object v1, v3

    .line 301
    :cond_2
    iget-object v4, v3, Lru/stalker/soc/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "dialog"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, v3, Lru/stalker/soc/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "important"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_3
    if-nez v2, :cond_1

    invoke-static {p0, v3}, Lru/stalker/soc/Broadcasts;->isDue(Landroid/content/Context;Lru/stalker/soc/Broadcasts$Item;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v2, v3

    goto :goto_0

    .line 303
    :cond_4
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    const/4 v3, 0x0

    if-eqz v0, :cond_7

    if-eqz v1, :cond_6

    .line 306
    iget-object v4, v1, Lru/stalker/soc/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, v1, Lru/stalker/soc/Broadcasts$Item;->body:Ljava/lang/String;

    goto :goto_1

    :cond_5
    iget-object v4, v1, Lru/stalker/soc/Broadcasts$Item;->title:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 307
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 308
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    new-instance v4, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda72;

    invoke-direct {v4, p0, v1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda72;-><init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/Broadcasts$Item;)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 317
    invoke-static {p0, v1}, Lru/stalker/soc/Broadcasts;->isDue(Landroid/content/Context;Lru/stalker/soc/Broadcasts$Item;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {p0, v1}, Lru/stalker/soc/Broadcasts;->markShown(Landroid/content/Context;Lru/stalker/soc/Broadcasts$Item;)V

    goto :goto_2

    :cond_6
    const/16 v1, 0x8

    .line 319
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_7
    :goto_2
    if-eqz v2, :cond_8

    .line 322
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->updateDialogShownNow:Z

    if-nez v0, :cond_8

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/soc/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_3

    :cond_8
    move v0, v3

    :goto_3
    if-eqz v0, :cond_9

    .line 323
    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->showBroadcastDialog(Lru/stalker/soc/Broadcasts$Item;)V

    .line 324
    :cond_9
    iput-boolean v3, p0, Lru/stalker/soc/LauncherActivity;->updateDialogShownNow:Z

    .line 327
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 328
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/Broadcasts$Item;

    iget-object v3, v2, Lru/stalker/soc/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v4, "notification"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 329
    :cond_b
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    goto :goto_5

    .line 331
    :cond_c
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 332
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda73;

    invoke-direct {v3, p0, p1, v1, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda73;-><init>(Lru/stalker/soc/LauncherActivity;Landroid/content/Context;Ljava/util/List;Z)V

    const-string p1, "broadcast-notify"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 341
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_d
    :goto_5
    return-void
.end method

.method private onModeChanged()V
    .locals 1

    .line 2573
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->settingsUi:Lru/stalker/soc/SettingsPage;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/soc/SettingsPage;->reload()V

    .line 2574
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refreshModeLabel()V

    .line 2575
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    return-void
.end method

.method private onUpdateInfo(Lru/stalker/soc/UpdateChecker$Info;)V
    .locals 6

    .line 275
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 276
    :cond_0
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity;->lastUpdate:Lru/stalker/soc/UpdateChecker$Info;

    .line 277
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 278
    iput-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->updateLineShown:Z

    .line 279
    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->version:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 280
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->update:Lru/stalker/soc/SocHome$GlowButton;

    iget-object v3, p1, Lru/stalker/soc/UpdateChecker$Info;->version:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0434\u043e "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lru/stalker/soc/SocHome$GlowButton;->setText(Ljava/lang/CharSequence;)V

    .line 281
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->update:Lru/stalker/soc/SocHome$GlowButton;

    invoke-virtual {v0, v1}, Lru/stalker/soc/SocHome$GlowButton;->setVisibility(I)V

    .line 282
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refreshModeLabel()V

    .line 284
    :cond_1
    iget-object v0, p1, Lru/stalker/soc/UpdateChecker$Info;->version:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v4, 0x0

    const-string v5, "upd_dialog_shown"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 285
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->forceUpdateDialog:Z

    if-eqz v0, :cond_3

    :cond_2
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/soc/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_3

    .line 286
    iput-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->forceUpdateDialog:Z

    .line 287
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p1, Lru/stalker/soc/UpdateChecker$Info;->version:Ljava/lang/String;

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 288
    iput-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->updateDialogShownNow:Z

    .line 289
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showUpdateDialog(Lru/stalker/soc/UpdateChecker$Info;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 723
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    new-instance v0, Lru/stalker/soc/LauncherActivity$3;

    invoke-direct {v0, p0}, Lru/stalker/soc/LauncherActivity$3;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {p1, p2, v0}, Lru/stalker/soc/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/soc/ShopPage$GiftSender;)V

    .line 734
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method private openHubPage(Ljava/lang/String;)V
    .locals 12

    .line 615
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_19

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 619
    :cond_0
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "no_dir"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "buttons"

    const-string v3, "aim"

    const-string v4, "google"

    const-string v5, "gamepad"

    const-string v6, "controls"

    const-string v7, "download"

    const-string v8, "shop"

    const/4 v9, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 620
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    move v0, v2

    goto :goto_1

    :cond_3
    :goto_0
    move v0, v9

    .line 621
    :goto_1
    iget-object v10, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v10, :cond_4

    iget-boolean v10, p0, Lru/stalker/soc/LauncherActivity;->dirSearching:Z

    if-eqz v10, :cond_4

    if-nez v0, :cond_4

    .line 622
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    .line 623
    const-string p1, "\u0418\u0449\u0435\u043c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b\u2026"

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    const/4 v0, 0x0

    .line 626
    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 628
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v10

    const/4 v11, -0x1

    sparse-switch v10, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string v1, "settings"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_2

    :cond_5
    const/16 v11, 0xd

    goto/16 :goto_2

    :sswitch_1
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_2

    :cond_6
    const/16 v11, 0xc

    goto/16 :goto_2

    :sswitch_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto/16 :goto_2

    :cond_7
    const/16 v11, 0xb

    goto/16 :goto_2

    :sswitch_3
    const-string v1, "saves"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto/16 :goto_2

    :cond_8
    const/16 v11, 0xa

    goto/16 :goto_2

    :sswitch_4
    invoke-virtual {p1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto/16 :goto_2

    :cond_9
    const/16 v11, 0x9

    goto/16 :goto_2

    :sswitch_5
    const-string v1, "mods"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto/16 :goto_2

    :cond_a
    const/16 v11, 0x8

    goto :goto_2

    :sswitch_6
    const-string v1, "log"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_2

    :cond_b
    const/4 v11, 0x7

    goto :goto_2

    :sswitch_7
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_2

    :cond_c
    const/4 v11, 0x6

    goto :goto_2

    :sswitch_8
    const-string v1, "mp"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_2

    :cond_d
    const/4 v11, 0x5

    goto :goto_2

    :sswitch_9
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_2

    :cond_e
    const/4 v11, 0x4

    goto :goto_2

    :sswitch_a
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_2

    :cond_f
    const/4 v11, 0x3

    goto :goto_2

    :sswitch_b
    const-string v1, "social"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    goto :goto_2

    :cond_10
    const/4 v11, 0x2

    goto :goto_2

    :sswitch_c
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_2

    :cond_11
    move v11, v9

    goto :goto_2

    :sswitch_d
    const-string v1, "donate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_12

    goto :goto_2

    :cond_12
    move v11, v2

    :goto_2
    packed-switch v11, :pswitch_data_0

    goto/16 :goto_3

    .line 629
    :pswitch_0
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->settingsPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 631
    :pswitch_1
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 636
    :pswitch_2
    iput-boolean v9, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/soc/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "sheet"

    invoke-virtual {p1, v0, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 648
    :pswitch_3
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz p1, :cond_14

    iput-boolean v9, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    invoke-static {p0, p1}, Lru/stalker/soc/SavesActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x1268

    invoke-virtual {p0, p1, v0}, Lru/stalker/soc/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 630
    :pswitch_4
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_19

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    if-eqz v0, :cond_19

    invoke-virtual {v0, p1}, Lru/stalker/soc/ShopPage;->openSection(Ljava/lang/String;)V

    return-void

    .line 647
    :pswitch_5
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->modsPage:Landroid/view/View;

    if-eqz p1, :cond_14

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 638
    :pswitch_6
    iput-boolean v9, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->showLog()V

    return-void

    .line 637
    :pswitch_7
    iput-boolean v9, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/soc/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "tab"

    invoke-virtual {p1, v0, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 633
    :pswitch_8
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz p1, :cond_14

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mpUi:Lru/stalker/soc/MpLobby;

    if-eqz v0, :cond_14

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_19

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mpUi:Lru/stalker/soc/MpLobby;

    invoke-virtual {v0, p1}, Lru/stalker/soc/MpLobby;->openSection(Ljava/lang/String;)V

    return-void

    .line 635
    :pswitch_9
    iput-boolean v9, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/soc/GamepadActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 634
    :pswitch_a
    iput-boolean v9, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/soc/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 632
    :pswitch_b
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz p1, :cond_14

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_13

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    if-eqz v0, :cond_13

    invoke-virtual {v0, p1}, Lru/stalker/soc/SocialPage;->openSection(Ljava/lang/String;)V

    :cond_13
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 654
    :cond_14
    :goto_3
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez p1, :cond_15

    const-string p1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u043d\u0430\u0439\u0434\u0438\u0442\u0435 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u2014 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb"

    goto :goto_4

    :cond_15
    const-string p1, "\u0421\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    :goto_4
    invoke-static {p0, p1, v9}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 655
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->finish()V

    return-void

    .line 642
    :pswitch_c
    iput-boolean v9, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    .line 643
    iput-boolean v9, p0, Lru/stalker/soc/LauncherActivity;->hubGoogleWait:Z

    .line 644
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    if-eqz p1, :cond_17

    iget-object p1, p1, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    if-nez p1, :cond_16

    goto :goto_5

    .line 645
    :cond_16
    new-instance p1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda5;

    invoke-direct {p1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->refreshGoogle(Ljava/lang/Runnable;)V

    return-void

    .line 644
    :cond_17
    :goto_5
    iput-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->hubGoogleWait:Z

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubDone()V

    return-void

    .line 649
    :pswitch_d
    iput-boolean v9, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez p1, :cond_18

    goto :goto_6

    :cond_18
    new-instance v0, Ljava/io/File;

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {p1}, Lru/stalker/soc/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_6
    invoke-static {p0, v0}, Lru/stalker/soc/DonateActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    :cond_19
    :goto_7
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4f0bb591 -> :sswitch_d
        -0x49eca1c7 -> :sswitch_c
        -0x3577e893 -> :sswitch_b
        -0x21cab94a -> :sswitch_a
        -0xba8789f -> :sswitch_9
        0xda3 -> :sswitch_8
        0x17945 -> :sswitch_7
        0x1a344 -> :sswitch_6
        0x3339b1 -> :sswitch_5
        0x35daf6 -> :sswitch_4
        0x6826e96 -> :sswitch_3
        0xe62bf81 -> :sswitch_2
        0x551ac888 -> :sswitch_1
        0x5582bc23 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_d
        :pswitch_c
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

    .line 1799
    const-string v0, "ru.stalker.soc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "ru.stalker.cs"

    if-eqz v0, :cond_0

    const-string v0, "soc"

    goto :goto_0

    :cond_0
    const-string v0, "ru.stalker.cop"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "cop"

    goto :goto_0

    :cond_1
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "cs"

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_3

    .line 1801
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "hub_game"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1802
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "ru.stalker.hub.HubActivity"

    invoke-virtual {v0, p0, v2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v2, 0x24000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1804
    :catch_0
    :cond_3
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 1807
    :try_start_1
    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    .line 1811
    :catch_1
    :cond_4
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1812
    const-string p1, "https://stalker-mobile.ru/skachat/chistoe-nebo"

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void

    .line 1815
    :cond_5
    const-string p1, "https://stalker-mobile.ru/skachat/zov-pripyati"

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method private openUrl(Ljava/lang/String;)V
    .locals 3

    .line 1962
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 v0, 0x1

    .line 1964
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private otherPageShown()Z
    .locals 6

    .line 678
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->settingsPage:Landroid/view/View;

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->downloadPage:Landroid/view/View;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    iget-object v3, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    iget-object v4, p0, Lru/stalker/soc/LauncherActivity;->modsPage:Landroid/view/View;

    iget-object v5, p0, Lru/stalker/soc/LauncherActivity;->mpPage:Landroid/view/View;

    filled-new-array/range {v0 .. v5}, [Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x6

    if-ge v2, v3, :cond_1

    aget-object v3, v0, v2

    if-eqz v3, :cond_0

    .line 679
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return v1
.end method

.method private ownGameDir()Ljava/io/File;
    .locals 4

    const/4 v0, 0x0

    .line 1398
    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->getExternalFilesDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    if-nez v1, :cond_0

    return-object v0

    .line 1400
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "S.T.A.L.K.E.R. Shadow of Chernobyl"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1401
    invoke-static {v2}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v1

    const/16 v3, 0xc

    if-lt v1, v3, :cond_1

    return-object v2

    :cond_1
    return-object v0
.end method

.method private pasteLink()V
    .locals 2

    .line 2516
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_0

    .line 2517
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 2518
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2519
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private plate(Z)Lru/stalker/soc/PlateDrawable;
    .locals 2

    .line 1573
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const v0, 0x7f01102a

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    const v0, 0x7f01102b

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->amberBmp:Landroid/graphics/Bitmap;

    :cond_0
    if-eqz p1, :cond_1

    .line 1574
    new-instance p1, Lru/stalker/soc/PlateDrawable;

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->amberBmp:Landroid/graphics/Bitmap;

    const v1, 0x3e0a3d71    # 0.135f

    invoke-direct {p1, v0, v1}, Lru/stalker/soc/PlateDrawable;-><init>(Landroid/graphics/Bitmap;F)V

    return-object p1

    :cond_1
    new-instance p1, Lru/stalker/soc/PlateDrawable;

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    const v1, 0x3dae147b    # 0.085f

    invoke-direct {p1, v0, v1}, Lru/stalker/soc/PlateDrawable;-><init>(Landroid/graphics/Bitmap;F)V

    return-object p1
.end method

.method private play()V
    .locals 4

    .line 3072
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->importingMod:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 3073
    const-string v0, "\u0414\u043e\u0436\u0434\u0438\u0442\u0435\u0441\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043c\u043e\u0434\u0430"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 3076
    :cond_0
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 3077
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->clonerNotice(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->showLowRamGuide()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 3078
    :cond_2
    iput-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    .line 3079
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->playButton:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 3080
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->playButton:Landroid/widget/TextView;

    const v1, 0x3ee66666    # 0.45f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 3081
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    .line 3082
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->renderSize()[I

    move-result-object v1

    .line 3083
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const v3, -0x131c38

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3084
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430\u2026"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3085
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda79;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda79;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/io/File;[I)V

    const-string v0, "prepare"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3242
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_3
    :goto_0
    return-void
.end method

.method private profileStartFresh(ZZ)V
    .locals 8

    if-eqz p2, :cond_0

    .line 2108
    const-string p1, "\u0415\u0441\u043b\u0438 \u0440\u0430\u043d\u044c\u0448\u0435 \u0432\u044b \u0438\u0433\u0440\u0430\u043b\u0438 \u043f\u043e\u0434 \u0434\u0440\u0443\u0433\u0438\u043c \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u043c, \u0435\u0433\u043e \u043c\u043e\u0436\u043d\u043e \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0438 \u043f\u043e\u0442\u043e\u043c \u2014 \u00ab\u0412\u043e\u0439\u0442\u0438\u00bb \u2192 \u00ab\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b\u00bb."

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 2109
    const-string p1, "\u041d\u044b\u043d\u0435\u0448\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0441 \u0435\u0433\u043e \u0436\u0435\u0442\u043e\u043d\u0430\u043c\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0441\u044f: \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0435\u0433\u043e \u2014 \u00ab\u0413\u0443\u0433\u043b\u00bb \u2192 \u00ab\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u00bb."

    goto :goto_0

    .line 2110
    :cond_1
    const-string p1, "\u041d\u044b\u043d\u0435\u0448\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0413\u0443\u0433\u043b \u2014 \u043d\u0438 \u0435\u0433\u043e, \u043d\u0438 \u0435\u0433\u043e \u0436\u0435\u0442\u043e\u043d\u044b \u043f\u043e\u0442\u043e\u043c \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u0442\u044c. \u0415\u0441\u043b\u0438 \u043e\u043d \u043d\u0443\u0436\u0435\u043d, \u0441\u043d\u0430\u0447\u0430\u043b\u0430 \u043f\u0440\u0438\u0432\u044f\u0436\u0438\u0442\u0435 \u0430\u043a\u043a\u0430\u0443\u043d\u0442."

    :goto_0
    const-string p2, "\u041d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f \u043d\u043e\u0432\u044b\u0439 \u043f\u0443\u0441\u0442\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c: \u043d\u0438\u043a, \u0443\u0440\u043e\u0432\u0435\u043d\u044c, \u0434\u0440\u0443\u0437\u044c\u044f, \u043a\u043b\u0430\u043d \u0438 \u0436\u0435\u0442\u043e\u043d\u044b \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430 \u2014 \u0441 \u043d\u0443\u043b\u044f. \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438\u0433\u0440 \u043e\u0441\u0442\u0430\u044e\u0442\u0441\u044f \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435.\n\n"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda85;

    invoke-direct {v4, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda85;-><init>(Lru/stalker/soc/LauncherActivity;)V

    const/4 v6, 0x0

    const-string v7, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 2106
    const-string v1, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f?"

    const-string v3, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f"

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lru/stalker/soc/SocHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private refresh()V
    .locals 13

    .line 1405
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hasStorage()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->ownGameDir()Ljava/io/File;

    move-result-object v0

    .line 1406
    :goto_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hasStorage()Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_2

    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    move v2, v4

    goto :goto_2

    :cond_2
    :goto_1
    move v2, v3

    :goto_2
    if-eqz v0, :cond_3

    .line 1407
    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->foundDir:Ljava/io/File;

    .line 1408
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->permText:Landroid/widget/TextView;

    const/16 v5, 0x8

    if-eqz v2, :cond_4

    move v6, v5

    goto :goto_3

    :cond_4
    move v6, v4

    :goto_3
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1409
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->permButton:Landroid/widget/TextView;

    if-eqz v2, :cond_5

    move v6, v5

    goto :goto_4

    :cond_5
    move v6, v4

    :goto_4
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1411
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v2, :cond_6

    move v6, v4

    goto :goto_5

    :cond_6
    move v6, v5

    :goto_5
    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1412
    iput-object v1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    const/16 v0, 0xc

    if-eqz v2, :cond_e

    .line 1414
    iget-object v6, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "game_dir"

    invoke-interface {v6, v7, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_7

    move-object v8, v1

    goto :goto_6

    .line 1416
    :cond_7
    invoke-static {v6}, Lru/stalker/soc/GameFiles;->normalizeDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v8

    :goto_6
    if-eqz v8, :cond_8

    .line 1417
    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_8

    invoke-static {v8}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v9

    if-lez v9, :cond_8

    .line 1418
    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    .line 1419
    iget-object v9, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9, v7, v6}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_8
    if-eqz v8, :cond_9

    .line 1421
    invoke-static {v8}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v9

    if-lez v9, :cond_9

    iput-object v8, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    .line 1422
    :cond_9
    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v8, :cond_a

    invoke-static {v8}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v8

    goto :goto_7

    :cond_a
    move v8, v4

    .line 1425
    :goto_7
    iget-object v9, p0, Lru/stalker/soc/LauncherActivity;->foundDir:Ljava/io/File;

    if-eqz v9, :cond_b

    invoke-static {v9}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v9

    if-le v9, v8, :cond_b

    iget-object v9, p0, Lru/stalker/soc/LauncherActivity;->foundDir:Ljava/io/File;

    iput-object v9, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    .line 1426
    :cond_b
    iget-object v9, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v9, :cond_c

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_c

    iget-object v9, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v9}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v9

    if-lt v9, v0, :cond_c

    .line 1427
    iget-object v9, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    iget-object v10, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-virtual {v10}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v7, v10}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz v6, :cond_c

    if-lez v8, :cond_c

    .line 1429
    iget-object v6, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u041d\u0430\u0448\u043b\u0438 \u043f\u043e\u043b\u043d\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v6, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    .line 1433
    :cond_c
    iget-object v6, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v6, :cond_d

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->startDirSearch()V

    goto :goto_8

    .line 1434
    :cond_d
    iget-boolean v7, p0, Lru/stalker/soc/LauncherActivity;->fullerSearched:Z

    if-nez v7, :cond_e

    invoke-static {v6}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v6

    if-ge v6, v0, :cond_e

    .line 1436
    iput-boolean v3, p0, Lru/stalker/soc/LauncherActivity;->fullerSearched:Z

    .line 1437
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->startDirSearch()V

    .line 1441
    :cond_e
    :goto_8
    iget-object v6, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v6, :cond_f

    invoke-static {p0, v6}, Lru/stalker/soc/GameSettings;->undoForcedFx(Landroid/content/Context;Ljava/io/File;)Z

    .line 1442
    :cond_f
    iget-object v6, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    const-string v7, ""

    if-eqz v6, :cond_10

    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v9, "gpu_renderer"

    invoke-interface {v8, v9, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {p0, v6, v8}, Lru/stalker/soc/GameSettings;->migrateStaticLight(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_10

    .line 1443
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->showStaticLightNotice()V

    .line 1445
    :cond_10
    iget-object v6, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v6, :cond_11

    invoke-static {v6}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v6

    goto :goto_9

    :cond_11
    move v6, v4

    .line 1446
    :goto_9
    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v8, :cond_12

    iget-boolean v9, p0, Lru/stalker/soc/LauncherActivity;->dirSearching:Z

    if-eqz v9, :cond_12

    .line 1447
    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->dirText:Landroid/widget/TextView;

    const-string v9, "\u0438\u0449\u0443\u2026"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1448
    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->infoText:Landroid/widget/TextView;

    const-string v9, "\u0418\u0449\u0443 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0438\u0433\u0440\u043e\u0439\u2026"

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e

    :cond_12
    if-eqz v8, :cond_15

    .line 1450
    iget-object v9, p0, Lru/stalker/soc/LauncherActivity;->dirText:Landroid/widget/TextView;

    if-ge v6, v0, :cond_13

    const-string v10, " \u0438\u0437 12"

    goto :goto_a

    :cond_13
    move-object v10, v7

    :goto_a
    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u043d\u0430\u0439\u0434\u0435\u043d\u0430  \u00b7  \u0430\u0440\u0445\u0438\u0432\u043e\u0432: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\n"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1451
    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->infoText:Landroid/widget/TextView;

    if-ge v6, v0, :cond_14

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u0410\u0440\u0445\u0438\u0432\u043e\u0432 \u0438\u0433\u0440\u044b "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " \u0438\u0437 12 \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0438\u0433\u0440\u0443 \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_b

    :cond_14
    move-object v9, v7

    :goto_b
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_e

    .line 1453
    :cond_15
    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->dirText:Landroid/widget/TextView;

    if-eqz v2, :cond_16

    const-string v9, "\u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u2014 \u043d\u0443\u0436\u043d\u044b \u0430\u0440\u0445\u0438\u0432\u044b gamedata.db0\u2026dbb"

    goto :goto_c

    :cond_16
    const-string v9, "\u043d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    :goto_c
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1454
    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->infoText:Landroid/widget/TextView;

    if-eqz v2, :cond_17

    const-string v9, "\u041f\u0430\u043f\u043a\u0430 \u0441 \u0438\u0433\u0440\u043e\u0439 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445"

    goto :goto_d

    :cond_17
    move-object v9, v7

    :goto_d
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1456
    :goto_e
    sget-object v8, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-boolean v8, v8, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz v8, :cond_18

    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->infoText:Landroid/widget/TextView;

    invoke-virtual {v8, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1457
    :cond_18
    iget-object v7, p0, Lru/stalker/soc/LauncherActivity;->infoText:Landroid/widget/TextView;

    invoke-virtual {v7}, Landroid/widget/TextView;->length()I

    move-result v8

    if-nez v8, :cond_19

    goto :goto_f

    :cond_19
    move v5, v4

    :goto_f
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setVisibility(I)V

    if-lt v6, v0, :cond_1a

    .line 1459
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    if-nez v0, :cond_1a

    move v0, v3

    goto :goto_10

    :cond_1a
    move v0, v4

    :goto_10
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->playMode:Z

    .line 1460
    iget-boolean v5, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    if-eqz v5, :cond_1b

    iget-boolean v5, p0, Lru/stalker/soc/LauncherActivity;->autoplayPosted:Z

    if-nez v5, :cond_1b

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_1b

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_1b

    .line 1462
    iput-boolean v3, p0, Lru/stalker/soc/LauncherActivity;->autoplayPosted:Z

    .line 1463
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v5, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda53;

    invoke-direct {v5, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda53;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v0, v5}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 1472
    :cond_1b
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    if-eqz v0, :cond_1e

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplayPosted:Z

    if-nez v0, :cond_1e

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_1e

    if-nez v2, :cond_1c

    .line 1474
    const-string v0, "\u0411\u0435\u0437 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0444\u0430\u0439\u043b\u0430\u043c \u0438\u0433\u0440\u0443 \u043d\u0435 \u043d\u0430\u0439\u0442\u0438 \u2014 \u0440\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u0434\u043e\u0441\u0442\u0443\u043f \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 1475
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubAskedStorage:Z

    if-nez v0, :cond_1e

    .line 1476
    iput-boolean v3, p0, Lru/stalker/soc/LauncherActivity;->hubAskedStorage:Z

    .line 1477
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->askStorage()V

    goto :goto_11

    .line 1479
    :cond_1c
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->dirSearching:Z

    if-eqz v0, :cond_1d

    .line 1480
    const-string v0, "\u0418\u0449\u0435\u043c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b\u2026"

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    goto :goto_11

    .line 1481
    :cond_1d
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->playMode:Z

    if-nez v0, :cond_1e

    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    if-nez v0, :cond_1e

    .line 1482
    iput-boolean v4, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    .line 1483
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->showFirstLaunchGuide()Z

    move-result v0

    if-nez v0, :cond_1e

    const-string v0, "download"

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    .line 1486
    :cond_1e
    :goto_11
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->updateMainButton()V

    .line 1487
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->playMode:Z

    if-eqz v0, :cond_1f

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    :cond_1f
    invoke-static {v1}, Lru/stalker/soc/CloudSaves;->poke(Ljava/io/File;)V

    if-eqz v2, :cond_21

    .line 1488
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->playMode:Z

    if-eqz v0, :cond_20

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_21

    :cond_20
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_21

    goto :goto_12

    :cond_21
    move v3, v4

    .line 1489
    :goto_12
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->playButton:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1490
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v3, :cond_22

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_13

    :cond_22
    const v1, 0x3ee66666    # 0.45f

    :goto_13
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1492
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->settingsUi:Lru/stalker/soc/SettingsPage;

    if-eqz v0, :cond_23

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->settingsPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_23

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->settingsUi:Lru/stalker/soc/SettingsPage;

    invoke-virtual {v0}, Lru/stalker/soc/SettingsPage;->reload()V

    .line 1493
    :cond_23
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refreshModeLabel()V

    return-void
.end method

.method private refreshGoogle()V
    .locals 1

    const/4 v0, 0x0

    .line 1971
    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->refreshGoogle(Ljava/lang/Runnable;)V

    return-void
.end method

.method private refreshGoogle(Ljava/lang/Runnable;)V
    .locals 2

    .line 1975
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1976
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda67;

    invoke-direct {v1, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda67;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/Runnable;)V

    const-string p1, "google-state"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2005
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private refreshModeLabel()V
    .locals 5

    .line 2579
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    if-eqz v0, :cond_4

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->mode:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_3

    .line 2580
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/soc/GameFiles;->foto(Ljava/io/File;)Z

    move-result v0

    .line 2581
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v1, v1, Lru/stalker/soc/SocHome$Hud;->update:Lru/stalker/soc/SocHome$GlowButton;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v1, v1, Lru/stalker/soc/SocHome$Hud;->update:Lru/stalker/soc/SocHome$GlowButton;

    invoke-virtual {v1}, Lru/stalker/soc/SocHome$GlowButton;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 2582
    :goto_0
    iget-object v3, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v3, v3, Lru/stalker/soc/SocHome$Hud;->mode:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    const-string v4, "\u00b7  \u0421 \u041c\u041e\u0414\u041e\u041c \u00ab\u0424\u041e\u0422\u041e\u0413\u0420\u0410\u0424\u00bb"

    goto :goto_1

    :cond_2
    const-string v4, ""

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2583
    iget-object v3, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v3, v3, Lru/stalker/soc/SocHome$Hud;->mode:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    if-nez v1, :cond_3

    goto :goto_2

    :cond_3
    const/16 v2, 0x8

    :goto_2
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_4
    :goto_3
    return-void
.end method

.method private renderHeight()I
    .locals 5

    .line 2762
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "render_height"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    .line 2763
    :cond_0
    sget-object v0, Lru/stalker/soc/LauncherActivity;->HEIGHTS:[I

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    iget-object v3, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "height_idx"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 2764
    aget v0, v0, v1

    return v0
.end method

.method private renderSize()[I
    .locals 1

    .line 2769
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->renderHeight()I

    move-result v0

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->renderSize(I)[I

    move-result-object v0

    return-object v0
.end method

.method private renderSize(I)[I
    .locals 4

    .line 2773
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->screenSize()[I

    move-result-object v0

    const/4 v1, 0x0

    .line 2774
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

    .line 2776
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    and-int/lit8 v0, v0, -0x2

    .line 2777
    filled-new-array {v0, p1, v3}, [I

    move-result-object p1

    return-object p1

    .line 2775
    :cond_1
    :goto_0
    filled-new-array {v2, v0, v1}, [I

    move-result-object p1

    return-object p1
.end method

.method private reportLastRun()V
    .locals 9

    .line 813
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "launched_at"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-eqz v0, :cond_1d

    .line 814
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_1d

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_b

    .line 815
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 816
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v0, v4, v5}, Lru/stalker/soc/GameFiles;->tracedNote(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v0

    .line 817
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v1, v4, v5}, Lru/stalker/soc/GameFiles;->lastFailure(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v1

    .line 818
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/soc/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v4, v5}, Lru/stalker/soc/LauncherActivity;->hungAtFirstMenu(Ljava/io/File;J)Z

    move-result v2

    const/4 v3, 0x0

    const/16 v6, -0x6596

    const/4 v7, 0x1

    if-eqz v2, :cond_1

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "no_gl_thread"

    invoke-interface {v2, v8, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    .line 819
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v8, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 820
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v8, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0438\u0441 \u043d\u0430 \u043f\u0435\u0440\u0432\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u043f\u043e\u0439\u0434\u0451\u0442 \u0431\u0435\u0437 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e\u0433\u043e \u043f\u043e\u0442\u043e\u043a\u0430 \u0433\u0440\u0430\u0444\u0438\u043a\u0438 \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 821
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 823
    :cond_1
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/soc/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v4, v5}, Lru/stalker/soc/LauncherActivity;->hungBeforeMenu(Ljava/io/File;J)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dropDriverShaderCache()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 824
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v8, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0438\u0441 \u0434\u043e \u043c\u0435\u043d\u044e. \u041a\u044d\u0448 \u0433\u0440\u0430\u0444\u0438\u043a\u0438 \u0441\u0431\u0440\u043e\u0448\u0435\u043d \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 825
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 827
    :cond_2
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v2, v4, v5}, Lru/stalker/soc/LauncherActivity;->healOverlay(Ljava/io/File;J)V

    .line 828
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_3

    if-nez v1, :cond_3

    move v8, v7

    goto :goto_0

    :cond_3
    move v8, v3

    :goto_0
    invoke-direct {p0, v2, v4, v5, v8}, Lru/stalker/soc/LauncherActivity;->sendRunReport(Ljava/io/File;JZ)V

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 830
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a: \u0438\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430 \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 831
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 832
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->tracedExplanation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/soc/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/soc/LauncherActivity;)V

    :goto_1
    const-string v1, "\u0418\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430"

    invoke-direct {p0, v1, v0, v2}, Lru/stalker/soc/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_5
    if-nez v1, :cond_6

    .line 836
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->checkGameLanguage(Ljava/io/File;)Z

    return-void

    .line 839
    :cond_6
    invoke-static {v1}, Lru/stalker/soc/LauncherActivity;->isHwuiCrash(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->uiRender()Ljava/lang/String;

    move-result-object v0

    const-string v4, "sw"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 840
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "ui_render"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "ui_render_ver"

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->versionCode()I

    move-result v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 841
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u043e\u0439 \u043e\u0442\u0440\u0438\u0441\u043e\u0432\u043a\u0435 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 (\u0434\u0440\u0430\u0439\u0432\u0435\u0440 \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f\u0430). \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0441 \u0443\u043f\u0440\u043e\u0449\u0451\u043d\u043d\u043e\u0439 \u043e\u0442\u0440\u0438\u0441\u043e\u0432\u043a\u043e\u0439 \u043a\u043d\u043e\u043f\u043e\u043a \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_9

    .line 843
    :cond_7
    invoke-static {v1}, Lru/stalker/soc/LauncherActivity;->isAudioCrash(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 844
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->audioFallback()I

    move-result v0

    add-int/2addr v0, v7

    const/4 v3, 0x2

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 846
    const-string v3, "libwilhelm"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8

    const-string v3, "oboe,null"

    goto :goto_2

    :cond_8
    const-string v3, "opensl,null"

    .line 847
    :goto_2
    iget-object v4, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "audio_fallback"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "audio_fallback_drivers"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "audio_fallback_ver"

    .line 848
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->versionCode()I

    move-result v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-ne v0, v7, :cond_9

    .line 850
    const-string v0, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0437\u0432\u0443\u043a\u043e\u0432\u043e\u0439 \u0441\u0438\u0441\u0442\u0435\u043c\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u043f\u043e\u0439\u0434\u0451\u0442 \u0447\u0435\u0440\u0435\u0437 \u0437\u0430\u043f\u0430\u0441\u043d\u043e\u0439 \u0441\u043f\u043e\u0441\u043e\u0431 \u0432\u044b\u0432\u043e\u0434\u0430 \u0437\u0432\u0443\u043a\u0430 \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    goto :goto_3

    .line 851
    :cond_9
    const-string v0, "\u0417\u0432\u0443\u043a\u043e\u0432\u0430\u044f \u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0441\u043d\u043e\u0432\u0430 \u0443\u0440\u043e\u043d\u0438\u043b\u0430 \u0438\u0433\u0440\u0443. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0431\u0435\u0437 \u0437\u0432\u0443\u043a\u0430, \u0437\u0430\u0442\u043e \u0438\u0433\u0440\u0430 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f. \u0421 \u043d\u043e\u0432\u043e\u0439 \u0432\u0435\u0440\u0441\u0438\u0435\u0439 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430 \u0437\u0432\u0443\u043a \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0435\u0442\u0441\u044f \u0441\u043d\u043e\u0432\u0430.\n\n"

    :goto_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_9

    .line 853
    :cond_a
    const-string v0, "render_r1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v4, ""

    if-eqz v0, :cond_b

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    const-string v5, "renderer"

    invoke-static {p0, v0, v5, v4}, Lru/stalker/soc/GameSettings;->current(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v8, "renderer_r1"

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 855
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 856
    const-string v3, "renderer_rgl"

    invoke-interface {v0, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 857
    iget-object v3, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {p0, v3, v0}, Lru/stalker/soc/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    .line 858
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u043c \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0438. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0441 \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u043c \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437. \u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435: \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438 \u2192 \u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_9

    .line 860
    :cond_b
    const-string v0, "No space left on device"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1a

    const-string v0, "ENOSPC"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_8

    .line 863
    :cond_c
    const-string v0, "scopedStorage"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_19

    const-string v0, "/Android/obb/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_19

    const-string v0, "\\Android\\obb\\"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_7

    .line 869
    :cond_d
    const-string v0, "Main menu was not created"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 870
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0413\u043b\u0430\u0432\u043d\u043e\u0435 \u043c\u0435\u043d\u044e \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b\u043e\u0441\u044c: \u0435\u0433\u043e \u0441\u043a\u0440\u0438\u043f\u0442 \u0438\u0437 \u043c\u043e\u0434\u0430 \u0443\u043f\u0430\u043b \u0441 \u043e\u0448\u0438\u0431\u043a\u043e\u0439. \u0423\u0431\u0435\u0440\u0438\u0442\u0435 \u0438\u043b\u0438 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 \u043c\u043e\u0434, \u043a\u043e\u0442\u043e\u0440\u044b\u0439 \u043c\u0435\u043d\u044f\u0435\u0442 \u043c\u0435\u043d\u044e, \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437. \u041a\u0430\u043a\u043e\u0439 \u0444\u0430\u0439\u043b \u043c\u043e\u0434\u0430 \u0441\u043b\u043e\u043c\u0430\u043d \u2014 \u0432\u0438\u0434\u043d\u043e \u0432 \u0436\u0443\u0440\u043d\u0430\u043b\u0435 \u0438\u0433\u0440\u044b.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_9

    .line 872
    :cond_e
    const-string v0, "doesn\'t correspond to the spawn"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 873
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u042d\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0441\u0434\u0435\u043b\u0430\u043d\u043e \u0441 \u0434\u0440\u0443\u0433\u0438\u043c \u043d\u0430\u0431\u043e\u0440\u043e\u043c \u043c\u043e\u0434\u043e\u0432 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433\u0438\u043c\u0438 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b, \u0441 \u043d\u044b\u043d\u0435\u0448\u043d\u0438\u043c\u0438 \u043e\u043d\u043e \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442\u0441\u044f. \u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0438\u043b\u0438 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u043d\u043e\u0432\u0443\u044e \u0438\u0433\u0440\u0443. \u0415\u0441\u043b\u0438 \u0441\u0442\u0430\u0432\u0438\u043b\u0438 \u0438\u043b\u0438 \u0443\u0431\u0438\u0440\u0430\u043b\u0438 \u043c\u043e\u0434\u044b \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u0442\u043e\u0442 \u043d\u0430\u0431\u043e\u0440, \u0441 \u043a\u043e\u0442\u043e\u0440\u044b\u043c \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u043b\u0438\u0441\u044c.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_9

    .line 875
    :cond_f
    const-string v0, "GpuMemory"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 878
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0438\u0433\u0440\u0443: \u043e\u043d\u0430 \u0437\u0430\u043d\u044f\u043b\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u0432\u0438\u0434\u0435\u043e\u043f\u0430\u043c\u044f\u0442\u0438, \u0447\u0435\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0440\u0430\u0437\u0440\u0435\u0448\u0430\u0435\u0442 \u043e\u0434\u043d\u043e\u043c\u0443 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044e.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0432 \u00ab\u0413\u0440\u0430\u0444\u0438\u043a\u0435\u00bb \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u0434\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u043f\u0440\u043e\u0440\u0438\u0441\u043e\u0432\u043a\u0438, \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0442\u044f\u0436\u0451\u043b\u044b\u0435 \u043c\u043e\u0434\u044b \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_9

    .line 880
    :cond_10
    const-string v0, "Out of memory: can\'t allocate"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 881
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0435 \u043d\u0435 \u0445\u0432\u0430\u0442\u0438\u043b\u043e \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430. \u0427\u0430\u0449\u0435 \u0432\u0441\u0435\u0433\u043e \u0442\u0430\u043a \u0431\u044b\u0432\u0430\u0435\u0442 \u0441 \u0442\u044f\u0436\u0451\u043b\u044b\u043c\u0438 \u043c\u043e\u0434\u0430\u043c\u0438 \u0438\u043b\u0438 \u043a\u043e\u0433\u0434\u0430 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0432\u044b\u0448\u0435, \u0447\u0435\u043c \u0442\u044f\u043d\u0435\u0442 \u0442\u0435\u043b\u0435\u0444\u043e\u043d.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0437\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f, \u0432 \u00ab\u0413\u0440\u0430\u0444\u0438\u043a\u0435\u00bb \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435, \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0442\u044f\u0436\u0451\u043b\u044b\u0435 \u043c\u043e\u0434\u044b \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0441\u043d\u043e\u0432\u0430.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_9

    .line 883
    :cond_11
    const-string v0, "cannot read file from squashfs"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_18

    .line 887
    const-string v0, "gamedata\\"

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_13

    const/16 v4, 0xa

    .line 889
    invoke-virtual {v1, v4, v0}, Ljava/lang/String;->indexOf(II)I

    move-result v4

    if-le v4, v0, :cond_12

    goto :goto_4

    .line 890
    :cond_12
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v4

    :goto_4
    invoke-virtual {v1, v0, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 892
    :cond_13
    const-string v0, "\\textures\\"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, "\\meshes\\"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string v0, "\\sounds\\"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    :cond_14
    move v3, v7

    .line 893
    :cond_15
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "\u0444\u0430\u0439\u043b"

    goto :goto_5

    :cond_16
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "\u00ab"

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u00bb"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_5
    if-eqz v3, :cond_17

    .line 895
    const-string v3, "gamedata.sq_base (\u0441\u0430\u043c\u044b\u0439 \u0431\u043e\u043b\u044c\u0448\u043e\u0439 \u0444\u0430\u0439\u043b, \u0432 \u043d\u0451\u043c \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u044b, \u043c\u043e\u0434\u0435\u043b\u0438 \u0438 \u0437\u0432\u0443\u043a\u0438)"

    goto :goto_6

    .line 896
    :cond_17
    const-string v3, "\u0444\u0430\u0439\u043b\u044b gamedata.sq_*"

    :goto_6
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041e\u0434\u0438\u043d \u0438\u0437 \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u0433\u0440\u044b \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d: \u0438\u0433\u0440\u0430 \u043d\u0435 \u0441\u043c\u043e\u0433\u043b\u0430 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0438\u0437 \u043e\u0431\u0440\u0430\u0437\u0430 \u0441\u043e\u043b\u044f\u043d\u043a\u0438. \u0422\u0430\u043a \u0431\u044b\u0432\u0430\u0435\u0442, \u043a\u043e\u0433\u0434\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0430\u0441\u044c \u0438\u043b\u0438 \u0444\u0430\u0439\u043b \u0438\u0441\u043f\u043e\u0440\u0442\u0438\u043b\u0441\u044f \u043f\u0440\u0438 \u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0438, \u2014 \u0440\u0430\u0437\u043c\u0435\u0440 \u043f\u0440\u0438 \u044d\u0442\u043e\u043c \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u0432\u0435\u0440\u043d\u044b\u043c.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0443\u0434\u0430\u043b\u0438\u0442\u0435 "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e, \u0437\u0430\u0442\u0435\u043c \u0441\u043d\u043e\u0432\u0430 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb. \u0415\u0441\u043b\u0438 \u043a\u0430\u0447\u0430\u043b\u0438 \u043d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435 \u2014 \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0443 (\u0443 \u0442\u043e\u0440\u0440\u0435\u043d\u0442\u0430 \u2014 \u00ab\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c\u00bb).\n\n"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_9

    .line 898
    :cond_18
    invoke-static {v1}, Lru/stalker/soc/LauncherActivity;->isGameDataError(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 899
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0445\u043e\u0436\u0435, \u0434\u0435\u043b\u043e \u0432 \u0444\u0430\u0439\u043b\u0430\u0445 \u0438\u0433\u0440\u044b, \u0430 \u043d\u0435 \u0432 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438: \u0432 \u043a\u043e\u043f\u0438\u0438 \u043d\u0435\u0442 \u043d\u0443\u0436\u043d\u043e\u0433\u043e \u0440\u0430\u0437\u0434\u0435\u043b\u0430 \u0438\u043b\u0438 \u0444\u0430\u0439\u043b\u0430 \u043b\u0438\u0431\u043e \u0444\u0430\u0439\u043b \u0438\u0441\u043f\u043e\u0440\u0447\u0435\u043d. \u0422\u0430\u043a \u0431\u044b\u0432\u0430\u0435\u0442 \u0441 \u043c\u043e\u0434\u0430\u043c\u0438, \u00ab\u0441\u0431\u043e\u0440\u043a\u0430\u043c\u0438\u00bb \u0438\u0437 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 \u0438 \u043d\u0435\u043f\u043e\u043b\u043d\u044b\u043c\u0438 \u043a\u043e\u043f\u0438\u044f\u043c\u0438.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u043c\u043e\u0434\u044b, \u0432\u043e\u0437\u044c\u043c\u0438\u0442\u0435 \u0441\u0432\u043e\u044e \u0447\u0438\u0441\u0442\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b \u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u0432\u0441\u0435 \u0435\u0451 \u0444\u0430\u0439\u043b\u044b gamedata.db0 \u2026 gamedata.dbb. \u0415\u0441\u043b\u0438 \u043a\u043e\u043f\u0438\u044f \u0442\u043e\u0447\u043d\u043e \u0447\u0438\u0441\u0442\u0430\u044f \u2014 \u043f\u0440\u0438\u0448\u043b\u0438\u0442\u0435 \u044d\u0442\u043e\u0442 \u0442\u0435\u043a\u0441\u0442.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_9

    .line 866
    :cond_19
    :goto_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0445\u043e\u0436\u0435, \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u044b-\u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430 (\u00ab\u0434\u0432\u043e\u0439\u043d\u044b\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f\u00bb, \u00ab\u0432\u0442\u043e\u0440\u043e\u0435 \u043f\u0440\u043e\u0441\u0442\u0440\u0430\u043d\u0441\u0442\u0432\u043e\u00bb). \u0412 \u043d\u0435\u0439 \u0443 \u0438\u0433\u0440\u044b \u0441\u0432\u043e\u044f \u0437\u0430\u043a\u0440\u044b\u0442\u0430\u044f \u043f\u0430\u043f\u043a\u0430, \u0438 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0445\u043e\u0434\u044f\u0442\u0441\u044f. \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043e\u0431\u044b\u0447\u043d\u044b\u043c \u0441\u043f\u043e\u0441\u043e\u0431\u043e\u043c \u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0439\u0442\u0435 \u0435\u0433\u043e \u0441 \u0440\u0430\u0431\u043e\u0447\u0435\u0433\u043e \u0441\u0442\u043e\u043b\u0430.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_9

    .line 861
    :cond_1a
    :goto_8
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    .line 862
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

    .line 904
    :cond_1b
    :goto_9
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0441\u044f \u0441 \u043e\u0448\u0438\u0431\u043a\u043e\u0439"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 905
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 906
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/soc/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_1c

    goto :goto_a

    :cond_1c
    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/soc/LauncherActivity;)V

    :goto_a
    const-string v0, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430"

    invoke-direct {p0, v0, v1, v2}, Lru/stalker/soc/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_1d
    :goto_b
    return-void
.end method

.method private res(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 1566
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    .line 1567
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1568
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private resumeRunningGame()V
    .locals 4

    .line 415
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 416
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 418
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

    .line 419
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":game_soc"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 420
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/soc/GameActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x20000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private screenSize()[I
    .locals 3

    .line 2755
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 2756
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 2757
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

    .line 1622
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1623
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1624
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    const v2, 0x7f011029

    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    .line 1625
    :cond_0
    new-instance v2, Lru/stalker/soc/LauncherActivity$MetalPanel;

    iget-object v3, p0, Lru/stalker/soc/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v2, v3, v4, v5}, Lru/stalker/soc/LauncherActivity$MetalPanel;-><init>(Landroid/graphics/Bitmap;FF)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1626
    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x861fd0

    .line 1627
    invoke-direct {p0, p2, v2, v3}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    .line 1628
    sget-object v2, Lru/stalker/soc/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1629
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const v1, 0x3e6147ae    # 0.22f

    .line 1630
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1631
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1632
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    const/16 p2, 0x8

    :goto_0
    invoke-direct {p0, p2}, Lru/stalker/soc/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private sendManual()V
    .locals 6

    .line 1247
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1248
    invoke-direct {p0, v1}, Lru/stalker/soc/LauncherActivity;->sendManual(Ljava/lang/String;)V

    return-void

    .line 1251
    :cond_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1252
    const-string v2, "\u0427\u0442\u043e \u0441\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c? \u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: \u0432\u044b\u043b\u0435\u0442 \u043f\u0440\u0438 \u043f\u0435\u0440\u0435\u0445\u043e\u0434\u0435 \u043d\u0430 \u042f\u043d\u0442\u0430\u0440\u044c"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    .line 1253
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setMinLines(I)V

    const/4 v2, 0x5

    .line 1254
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    const/4 v2, 0x1

    .line 1255
    new-array v2, v2, [Landroid/text/InputFilter;

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/16 v4, 0x1f4

    invoke-direct {v3, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 1256
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1257
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1258
    div-int/lit8 v5, v2, 0x2

    invoke-virtual {v3, v2, v5, v2, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1259
    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1260
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443"

    .line 1261
    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1262
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda103;

    invoke-direct {v3, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda103;-><init>(Lru/stalker/soc/LauncherActivity;Landroid/widget/EditText;)V

    .line 1263
    const-string v0, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda104;

    invoke-direct {v2, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda104;-><init>(Lru/stalker/soc/LauncherActivity;)V

    .line 1265
    const-string v3, "\u0421\u043d\u0438\u043c\u043e\u043a \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 1266
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1267
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private sendManual(Ljava/lang/String;)V
    .locals 3

    .line 1271
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 1272
    const-string p1, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u0430 \u2014 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u043d\u0435\u0447\u0435\u0433\u043e."

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1276
    :cond_0
    const-string v1, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e \u0436\u0443\u0440\u043d\u0430\u043b\u2026"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 1277
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda36;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/io/File;Ljava/lang/String;)V

    const-string p1, "manual-report"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1299
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private sendRunReport(Ljava/io/File;JZ)V
    .locals 8

    .line 1042
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/soc/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v5

    if-nez v5, :cond_1

    if-eqz p4, :cond_0

    .line 1043
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_1

    :cond_0
    return-void

    .line 1044
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;

    move-object v2, p0

    move-object v7, p1

    move-wide v3, p2

    move v6, p4

    invoke-direct/range {v1 .. v7}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;-><init>(Lru/stalker/soc/LauncherActivity;JZZLjava/io/File;)V

    const-string p1, "run-report"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1134
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private settingsHost()Lru/stalker/soc/SettingsPage$Host;
    .locals 1

    .line 1638
    new-instance v0, Lru/stalker/soc/LauncherActivity$5;

    invoke-direct {v0, p0}, Lru/stalker/soc/LauncherActivity$5;-><init>(Lru/stalker/soc/LauncherActivity;)V

    return-object v0
.end method

.method private shopLabel(Lru/stalker/soc/ShopPage$TokenDrawable;)Ljava/lang/CharSequence;
    .locals 4

    .line 2595
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity;->shopCoin:Lru/stalker/soc/ShopPage$TokenDrawable;

    .line 2596
    new-instance v0, Landroid/text/SpannableStringBuilder;

    const-string v1, "main.shop"

    const-string v2, "\u041c\u0410\u0413\u0410\u0417\u0418\u041d"

    invoke-static {p0, v1, v2}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u25cf  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 2597
    new-instance v1, Lru/stalker/soc/ShopPage$CenteredImageSpan;

    invoke-direct {v1, p1}, Lru/stalker/soc/ShopPage$CenteredImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x1

    const/16 v2, 0x21

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, p1, v2}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    return-object v0
.end method

.method private shopPacksBeforeStart(Ljava/io/File;)V
    .locals 5

    .line 2260
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2261
    invoke-static {p0}, Lru/stalker/soc/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 2262
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2263
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda43;

    invoke-direct {v4, v0, v1, p1, v2}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda43;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V

    const-string v0, "shop-packs-ask"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2273
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    const-wide/16 v0, 0xbb8

    .line 2274
    :try_start_0
    invoke-virtual {v3, v0, v1}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2276
    monitor-enter v2

    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2277
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/soc/ShopPacks$Pack;

    .line 2278
    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda44;

    invoke-direct {v2, p0, v1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda44;-><init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/ShopPacks$Pack;)V

    invoke-virtual {p0, v2}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2280
    :try_start_2
    new-instance v2, Lru/stalker/soc/LauncherActivity$14;

    invoke-direct {v2, p0, v1}, Lru/stalker/soc/LauncherActivity$14;-><init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/ShopPacks$Pack;)V

    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p0, p1, v1, v2, v3}, Lru/stalker/soc/ShopPacks;->ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/soc/ShopPacks$Pack;Lru/stalker/soc/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 2276
    :try_start_3
    monitor-exit v2
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1

    :catch_1
    :cond_0
    return-void
.end method

.method private showBroadcastDialog(Lru/stalker/soc/Broadcasts$Item;)V
    .locals 6

    .line 345
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 346
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 347
    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 348
    iget-object v2, p1, Lru/stalker/soc/Broadcasts$Item;->image:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 349
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 350
    iget-object v3, p1, Lru/stalker/soc/Broadcasts$Item;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 351
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const/high16 v3, 0x435c0000    # 220.0f

    .line 352
    invoke-direct {p0, v3}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 353
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 354
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 355
    invoke-direct {p0, v4}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 356
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 358
    :cond_0
    iget-object v2, p1, Lru/stalker/soc/Broadcasts$Item;->body:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 359
    iget-object v2, p1, Lru/stalker/soc/Broadcasts$Item;->body:Ljava/lang/String;

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0x171b28

    invoke-direct {p0, v2, v3, v4}, Lru/stalker/soc/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 360
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setAutoLinkMask(I)V

    .line 361
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 362
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 363
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 365
    :cond_1
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 366
    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 367
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 368
    iget-object v2, p1, Lru/stalker/soc/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p1, Lru/stalker/soc/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 369
    :cond_2
    iget-object v2, p1, Lru/stalker/soc/Broadcasts$Item;->buttons:Ljava/util/List;

    .line 370
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 371
    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda80;

    invoke-direct {v2, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda80;-><init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/Broadcasts$Item;)V

    const-string v3, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    .line 373
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_6

    .line 374
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/soc/Broadcasts$Button;

    .line 375
    new-instance v5, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda81;

    invoke-direct {v5, p0, v4, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda81;-><init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/Broadcasts$Button;Lru/stalker/soc/Broadcasts$Item;)V

    if-nez v3, :cond_4

    .line 380
    iget-object v4, v4, Lru/stalker/soc/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    :cond_4
    if-ne v3, v1, :cond_5

    .line 381
    iget-object v4, v4, Lru/stalker/soc/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    .line 382
    :cond_5
    iget-object v4, v4, Lru/stalker/soc/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 386
    :cond_6
    :goto_2
    iget-object v2, p1, Lru/stalker/soc/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v3, "important"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 387
    invoke-static {p0, p1}, Lru/stalker/soc/Broadcasts;->markShown(Landroid/content/Context;Lru/stalker/soc/Broadcasts$Item;)V

    .line 388
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showCoopEnded(Ljava/lang/String;)V
    .locals 2

    .line 2721
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2722
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda49;

    invoke-direct {v0, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda49;-><init>(Lru/stalker/soc/LauncherActivity;)V

    .line 2723
    const-string v1, "\u041a \u043e\u0442\u0440\u044f\u0434\u0430\u043c"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v1, 0x0

    .line 2724
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method private showFirstLaunchGuide()Z
    .locals 6

    .line 2975
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "setup_guide_seen"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    if-nez v0, :cond_4

    .line 2976
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hasStorage()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 2977
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 2982
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_2

    invoke-static {}, Lru/stalker/soc/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    .line 2983
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_3

    .line 2984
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

    .line 2985
    invoke-direct {p0, v2}, Lru/stalker/soc/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 2986
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "\u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u00b7 "

    const-string v5, "\u0422\u0435\u043d\u044c \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f"

    invoke-virtual {v4, v5}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "1. "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-string v5, "\u041d\u0443\u0436\u043d\u044b \u0430\u0440\u0445\u0438\u0432\u044b \u0438\u0437 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u00ab\u0422\u0435\u043d\u0438 \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb 1.0004 \u0438\u043b\u0438 1.0006. \u041e\u043d\u0438 \u0437\u0430\u043d\u0438\u043c\u0430\u044e\u0442 \u043e\u043a\u043e\u043b\u043e 5,5 \u0413\u0411."

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\n2. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0441\u043f\u043e\u0441\u043e\u0431\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0443\u0436\u0435 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u043e\u0439.\n\n3. \u0412\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u043a \u043a\u043d\u043e\u043f\u043a\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb. \u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442 \u0444\u0430\u0439\u043b\u044b \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442 \u0438\u0433\u0440\u0443."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2987
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda22;

    invoke-direct {v3, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda22;-><init>(Lru/stalker/soc/LauncherActivity;)V

    .line 2990
    const-string v4, "\u0421\u043f\u043e\u0441\u043e\u0431\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438"

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda23;

    invoke-direct {v3, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda23;-><init>(Lru/stalker/soc/LauncherActivity;)V

    .line 2994
    const-string v4, "\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443"

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "\u041f\u043e\u0437\u0436\u0435"

    .line 2999
    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    :cond_4
    :goto_1
    return v1
.end method

.method private showLog()V
    .locals 3

    .line 2715
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    const-string v0, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u0430."

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/16 v1, 0x78

    invoke-static {v0, v1}, Lru/stalker/soc/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v0

    .line 2716
    :goto_0
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/soc/LauncherActivity;)V

    .line 2715
    :goto_1
    const-string v2, "\u0416\u0443\u0440\u043d\u0430\u043b \u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    invoke-direct {p0, v2, v0, v1}, Lru/stalker/soc/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showLowRamGuide()Z
    .locals 7

    .line 3005
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->testArgs:Ljava/lang/String;

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "low_ram_guide_seen"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3006
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 3007
    :cond_1
    invoke-static {p0}, Lru/stalker/soc/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_3

    const-wide v5, 0x100000000L

    cmp-long v0, v3, v5

    if-lez v0, :cond_2

    goto :goto_0

    .line 3009
    :cond_2
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041c\u0430\u043b\u043e \u043e\u043f\u0435\u0440\u0430\u0442\u0438\u0432\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041d\u0430 \u044d\u0442\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 \u0410\u043d\u0434\u0440\u043e\u0438\u0434 \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0442\u044c \u0438\u0433\u0440\u0443, \u043e\u0441\u043e\u0431\u0435\u043d\u043d\u043e \u043f\u043e\u0441\u043b\u0435 \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f. \u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u043b\u0438\u0448\u043d\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f. \u0415\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0442\u044c\u0441\u044f, \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0433\u0440\u0430\u0444\u0438\u043a\u0438."

    .line 3010
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda87;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda87;-><init>(Lru/stalker/soc/LauncherActivity;)V

    .line 3012
    const-string v3, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041f\u043e\u0437\u0436\u0435"

    const/4 v3, 0x0

    .line 3016
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    return v2

    :cond_3
    :goto_0
    return v1
.end method

.method private showPage(Landroid/view/View;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2292
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v2, :cond_0

    invoke-direct {v0}, Lru/stalker/soc/LauncherActivity;->checkShopPacks()V

    .line 2293
    :cond_0
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->downloadPage:Landroid/view/View;

    if-ne v1, v2, :cond_1

    invoke-direct {v0}, Lru/stalker/soc/LauncherActivity;->updateDownload()V

    invoke-direct {v0}, Lru/stalker/soc/LauncherActivity;->updateFound()V

    .line 2294
    :cond_1
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->settingsPage:Landroid/view/View;

    if-ne v1, v2, :cond_2

    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->settingsUi:Lru/stalker/soc/SettingsPage;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lru/stalker/soc/SettingsPage;->reload()V

    .line 2295
    :cond_2
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    if-eqz v2, :cond_4

    .line 2296
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    if-ne v1, v3, :cond_3

    invoke-virtual {v2}, Lru/stalker/soc/ShopPage;->onShow()V

    goto :goto_0

    .line 2297
    :cond_3
    invoke-virtual {v2}, Lru/stalker/soc/ShopPage;->onHide()V

    .line 2299
    :cond_4
    :goto_0
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    if-eqz v2, :cond_7

    .line 2300
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    if-ne v1, v3, :cond_5

    invoke-virtual {v2}, Lru/stalker/soc/SocialPage;->onShow()V

    goto :goto_1

    .line 2301
    :cond_5
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_6

    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    invoke-virtual {v2}, Lru/stalker/soc/SocialPage;->onHide()V

    .line 2302
    :cond_6
    :goto_1
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v2, :cond_7

    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    invoke-virtual {v2}, Lru/stalker/soc/SocialPage;->pollBadge()V

    .line 2304
    :cond_7
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->mpUi:Lru/stalker/soc/MpLobby;

    if-eqz v2, :cond_9

    .line 2305
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->mpPage:Landroid/view/View;

    if-ne v1, v3, :cond_8

    invoke-virtual {v2}, Lru/stalker/soc/MpLobby;->onShow()V

    goto :goto_2

    .line 2306
    :cond_8
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_9

    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->mpUi:Lru/stalker/soc/MpLobby;

    invoke-virtual {v2}, Lru/stalker/soc/MpLobby;->onHide()V

    .line 2308
    :cond_9
    :goto_2
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->mainExtras:Landroid/view/View;

    const-wide/16 v3, 0xa0

    const/4 v5, 0x0

    const-wide/16 v6, 0x78

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    if-eqz v2, :cond_b

    .line 2309
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2310
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v2, :cond_a

    .line 2311
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v2, v5}, Landroid/view/View;->setVisibility(I)V

    .line 2312
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_3

    .line 2314
    :cond_a
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v10, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda47;

    invoke-direct {v10, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda47;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v2, v10}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2317
    :cond_b
    :goto_3
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->onlineBadge:Lru/stalker/soc/OnlineBadge;

    if-eqz v2, :cond_e

    invoke-virtual {v2}, Lru/stalker/soc/OnlineBadge;->getVisibility()I

    move-result v2

    if-nez v2, :cond_e

    .line 2318
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->onlineBadge:Lru/stalker/soc/OnlineBadge;

    invoke-virtual {v2}, Lru/stalker/soc/OnlineBadge;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    iget-object v10, v0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v10, :cond_c

    move v10, v8

    goto :goto_4

    :cond_c
    move v10, v9

    :goto_4
    invoke-virtual {v2, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    iget-object v10, v0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v10, :cond_d

    move-wide v10, v3

    goto :goto_5

    :cond_d
    move-wide v10, v6

    :goto_5
    invoke-virtual {v2, v10, v11}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2319
    :cond_e
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->modsUi:Lru/stalker/soc/ModsPage;

    if-eqz v2, :cond_10

    .line 2320
    iget-object v10, v0, Lru/stalker/soc/LauncherActivity;->modsPage:Landroid/view/View;

    if-ne v1, v10, :cond_f

    invoke-virtual {v2}, Lru/stalker/soc/ModsPage;->onShow()V

    goto :goto_6

    .line 2321
    :cond_f
    invoke-virtual {v10}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_10

    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->modsUi:Lru/stalker/soc/ModsPage;

    invoke-virtual {v2}, Lru/stalker/soc/ModsPage;->onHide()V

    .line 2323
    :cond_10
    :goto_6
    iget-object v10, v0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    iget-object v11, v0, Lru/stalker/soc/LauncherActivity;->settingsPage:Landroid/view/View;

    iget-object v12, v0, Lru/stalker/soc/LauncherActivity;->downloadPage:Landroid/view/View;

    iget-object v13, v0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    iget-object v14, v0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    iget-object v15, v0, Lru/stalker/soc/LauncherActivity;->modsPage:Landroid/view/View;

    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->mpPage:Landroid/view/View;

    move-object/from16 v16, v2

    filled-new-array/range {v10 .. v16}, [Landroid/view/View;

    move-result-object v2

    move v10, v5

    :goto_7
    const/4 v11, 0x7

    if-ge v10, v11, :cond_13

    aget-object v11, v2, v10

    if-eqz v11, :cond_12

    if-eq v11, v1, :cond_12

    .line 2324
    invoke-virtual {v11}, Landroid/view/View;->getVisibility()I

    move-result v12

    if-eqz v12, :cond_11

    goto :goto_8

    .line 2325
    :cond_11
    invoke-virtual {v11}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v12

    invoke-virtual {v12, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v12

    invoke-virtual {v12, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v12

    new-instance v13, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda48;

    invoke-direct {v13, v11}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda48;-><init>(Landroid/view/View;)V

    invoke-virtual {v12, v13}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_12
    :goto_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_7

    .line 2327
    :cond_13
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_14

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v2

    cmpl-float v2, v2, v8

    if-nez v2, :cond_14

    return-void

    .line 2328
    :cond_14
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2329
    invoke-virtual {v1, v9}, Landroid/view/View;->setAlpha(F)V

    .line 2330
    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    .line 2331
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private showPlace(I)V
    .locals 3

    .line 2200
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->pda:Lru/stalker/soc/SocHome$Hud;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    sget-object v0, Lru/stalker/soc/ZoneBackdrop;->PLACES:[[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 2201
    :cond_0
    sget-object v0, Lru/stalker/soc/ZoneBackdrop;->PLACES:[[Ljava/lang/String;

    aget-object p1, v0, p1

    .line 2202
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->pda:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->place:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2203
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->pda:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->place:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/LauncherActivity;[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2207
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private showStaticLightNotice()V
    .locals 4

    .line 2679
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2680
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u2014 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435"

    .line 2681
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0427\u0442\u043e\u0431\u044b \u0438\u0433\u0440\u0430 \u0448\u043b\u0430 \u0431\u044b\u0441\u0442\u0440\u0435\u0435, \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u043d\u0430 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435: \u0441\u0432\u0435\u0442 \u0438\u0437 \u043a\u0430\u0440\u0442 \u0443\u0440\u043e\u0432\u043d\u044f, \u043a\u0430\u043a \u043d\u0430 \u0441\u043b\u0430\u0431\u044b\u0445 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430\u0445, \u2014 \u0432 \u043f\u043e\u043b\u0442\u043e\u0440\u0430\u2013\u0434\u0432\u0430 \u0440\u0430\u0437\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043a\u0430\u0434\u0440\u043e\u0432 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0443.\n\n\u0415\u0441\u043b\u0438 \u0432\u0430\u043c \u0434\u043e\u0440\u043e\u0436\u0435 \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u0435 \u0442\u0435\u043d\u0438 \u0438 \u0441\u0432\u0435\u0442 \u0444\u043e\u043d\u0430\u0440\u044f \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u043f\u0440\u0435\u0436\u043d\u0435\u0435. \u041f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u0438 \u043f\u043e\u0437\u0436\u0435: \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438 \u2192 \u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435."

    .line 2682
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0425\u043e\u0440\u043e\u0448\u043e"

    const/4 v3, 0x0

    .line 2685
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/io/File;)V

    .line 2686
    const-string v0, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u0435"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2691
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 2728
    invoke-direct {p0, p1, p2, v0}, Lru/stalker/soc/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 2734
    new-instance v0, Lru/stalker/soc/LauncherActivity$15;

    invoke-direct {v0, p0, p0}, Lru/stalker/soc/LauncherActivity$15;-><init>(Lru/stalker/soc/LauncherActivity;Landroid/content/Context;)V

    .line 2739
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41300000    # 11.0f

    .line 2740
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const p2, -0x171b28

    .line 2741
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2742
    sget-object p2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p2, 0x1

    .line 2743
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/high16 p2, 0x41400000    # 12.0f

    .line 2744
    invoke-direct {p0, p2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p2}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result p2

    invoke-virtual {v0, v1, v2, v3, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2745
    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2746
    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2747
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda51;

    invoke-direct {v0, p2}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda51;-><init>(Landroid/widget/ScrollView;)V

    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 2748
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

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

    .line 2749
    new-instance p2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda52;

    invoke-direct {p2, p3}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda52;-><init>(Ljava/lang/Runnable;)V

    const-string p3, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2750
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showUpdateDialog(Lru/stalker/soc/UpdateChecker$Info;)V
    .locals 13

    .line 392
    invoke-static {p0}, Lru/stalker/soc/UpdateChecker;->cancelNotification(Landroid/content/Context;)V

    .line 393
    iget-wide v0, p1, Lru/stalker/soc/UpdateChecker$Info;->size:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v1, p1, Lru/stalker/soc/UpdateChecker$Info;->size:J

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

    .line 395
    :goto_0
    iget-object v1, p1, Lru/stalker/soc/UpdateChecker$Info;->changelog:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/soc/UpdateChecker;->releaseNotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 396
    invoke-static {p0}, Lru/stalker/soc/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lru/stalker/soc/UpdateChecker$Info;->version:Ljava/lang/String;

    .line 397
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

    .line 400
    iget-object v0, p1, Lru/stalker/soc/UpdateChecker$Info;->version:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u0430 \u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda82;

    invoke-direct {v9, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda82;-><init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/UpdateChecker$Info;)V

    new-instance v11, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda83;

    invoke-direct {v11, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda83;-><init>(Lru/stalker/soc/LauncherActivity;)V

    const-string v12, "\u041f\u043e\u0437\u0436\u0435"

    const-string v8, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const-string v10, "\u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c"

    move-object v5, p0

    invoke-static/range {v5 .. v12}, Lru/stalker/soc/SocHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 2

    .line 1579
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1580
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 1581
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v1, 0x11

    .line 1582
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1583
    sget-object v1, Lru/stalker/soc/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_0

    const/high16 v1, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41800000    # 16.0f

    .line 1584
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_1

    const v1, 0x3e23d70a    # 0.16f

    goto :goto_1

    :cond_1
    const v1, 0x3df5c28f    # 0.12f

    .line 1585
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1586
    const-string v1, "soc"

    invoke-static {v0, p2, v1}, Lru/stalker/hub/Skin;->styleButton(Landroid/widget/TextView;ZLjava/lang/String;)V

    .line 1587
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1588
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1589
    invoke-direct {p0, p3}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p1, 0x41e00000    # 28.0f

    .line 1590
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result p2

    const/high16 p3, 0x40800000    # 4.0f

    invoke-direct {p0, p3}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result p3

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result p1

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, p2, p3, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 2931
    invoke-static {p1}, Lru/stalker/soc/LauncherActivity;->coopOtherGame(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 2933
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_1

    const-string p1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u0438\u0433\u0440\u0443"

    return-object p1

    .line 2934
    :cond_1
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-eqz v0, :cond_2

    const-string p1, "\u0418\u0433\u0440\u0430 \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u0442\u0441\u044f"

    return-object p1

    .line 2935
    :cond_2
    const-string v0, "gs"

    const-string v1, "mode"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p1, "\u042d\u0442\u043e\u0442 \u043e\u0442\u0440\u044f\u0434 \u0438\u0433\u0440\u0430\u0435\u0442 \u0441 \u043c\u043e\u0434\u043e\u043c, \u043a\u043e\u0442\u043e\u0440\u043e\u0433\u043e \u043d\u0435\u0442 \u0432 \u00ab\u0422\u0435\u043d\u0438 \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb"

    return-object p1

    .line 2936
    :cond_3
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2937
    const-string v2, "role"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "host"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_0

    :cond_4
    const-string v3, "guest"

    :goto_0
    const-string v2, "coop_role"

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2938
    const-string v2, "id"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "coop_room"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2939
    const-string v2, "key"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "coop_key"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2940
    const-string v2, "relay"

    const-string v3, "stalker-mobile.ru:5450"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2941
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v5}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    const-string v6, "appdata"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v5, "shop"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2942
    invoke-static {}, Lru/stalker/soc/ShopApi;->devDevice()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-static {v3}, Lru/stalker/soc/ShopApi;->base(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://stalker-mobile.ru/api/shop/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    const-string v2, "10.0.2.2:5450"

    .line 2943
    :cond_5
    const-string v3, "coop_relay"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2944
    const-string v2, "coop_nick"

    invoke-virtual {v0, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2945
    const-string p2, "coop_mode"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2947
    const-string p2, "battle"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 2949
    const-string p2, "variant"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2950
    const-string v1, "[a-z]{3,16}"

    invoke-virtual {p2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "arena_variant"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2951
    :cond_6
    const-string p2, "side"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    const/4 v1, 0x1

    if-eq p2, v1, :cond_7

    const/4 v1, 0x2

    if-ne p2, v1, :cond_8

    .line 2952
    :cond_7
    const-string v1, "arena_side"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2953
    :cond_8
    const-string p2, "a"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "b"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 2954
    const-string v1, "color"

    const-string v2, "name"

    const-string v3, "emblem"

    if-eqz p2, :cond_9

    .line 2955
    const-string v4, "arena_t1"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2956
    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_9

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

    :cond_9
    if-eqz p1, :cond_a

    .line 2959
    const-string p2, "arena_t2"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p2, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2960
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_a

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

    .line 2963
    :cond_a
    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 2965
    iget-boolean p1, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_d

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->mpPage:Landroid/view/View;

    goto :goto_1

    .line 2966
    :cond_b
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_c

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    goto :goto_1

    :cond_c
    move-object p1, p2

    :goto_1
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity;->hubBackPage:Landroid/view/View;

    .line 2967
    :cond_d
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    .line 2968
    iget-boolean p1, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    if-eqz p1, :cond_e

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubLaunchScreen()V

    .line 2969
    :cond_e
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->play()V

    return-object p2
.end method

.method private startDirSearch()V
    .locals 7

    .line 1520
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->dirSearching:Z

    if-nez v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/soc/LauncherActivity;->dirSearchedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v4, 0x3a98

    cmp-long v0, v0, v4

    const-wide/16 v4, 0x0

    if-gez v0, :cond_0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1521
    :cond_0
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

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

    .line 1522
    :goto_0
    iput-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->dirSearching:Z

    .line 1523
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda21;

    invoke-direct {v2, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda21;-><init>(Lru/stalker/soc/LauncherActivity;Z)V

    const-string v0, "find-game-dir"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1548
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_1
    return-void
.end method

.method private startDownload()V
    .locals 4

    .line 2524
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 2525
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hasStorage()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->askStorage()V

    return-void

    .line 2526
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2527
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 2528
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->dlError:Landroid/widget/TextView;

    const-string v1, "\u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2529
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->dlError:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 2532
    :cond_2
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "dl_link"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2533
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v1, v3, :cond_3

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v1}, Lru/stalker/soc/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_3

    .line 2535
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-virtual {p0, v1, v3}, Lru/stalker/soc/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 2537
    :cond_3
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lru/stalker/soc/DownloadService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "ru.stalker.soc.download.START"

    .line 2538
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v3, "link"

    .line 2539
    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 2540
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v3, "dir"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 2542
    sget-object v1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    const/4 v3, 0x1

    iput-boolean v3, v1, Lru/stalker/soc/DownloadService$State;->running:Z

    .line 2543
    sget-object v1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    const/4 v3, 0x0

    iput-object v3, v1, Lru/stalker/soc/DownloadService$State;->error:Ljava/lang/String;

    .line 2544
    sget-object v1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iput-boolean v2, v1, Lru/stalker/soc/DownloadService$State;->finished:Z

    .line 2545
    sget-object v1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    iput-object v2, v1, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    .line 2546
    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 2547
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->updateDownload()V

    return-void
.end method

.method private startFailToast()V
    .locals 2

    .line 2014
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 2015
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

    .line 2910
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    iget v0, p0, Lru/stalker/soc/LauncherActivity;->helpTries:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lru/stalker/soc/LauncherActivity;->helpTries:I

    const/16 v1, 0x3c

    if-ge v0, v1, :cond_0

    .line 2911
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda84;

    invoke-direct {v1, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda84;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 2914
    iput v0, p0, Lru/stalker/soc/LauncherActivity;->helpTries:I

    const/4 v1, 0x1

    .line 2916
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2917
    const-string p1, ""

    .line 2918
    const-string v3, "members"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 2919
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    :goto_0
    if-eqz v3, :cond_2

    .line 2920
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v0, v5, :cond_2

    .line 2921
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

    .line 2922
    :cond_2
    invoke-direct {p0, v2, p1}, Lru/stalker/soc/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 2923
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 2925
    :catch_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0432\u043e\u0439\u0442\u0438 \u0432 \u043e\u0442\u0440\u044f\u0434"

    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_3
    return-void
.end method

.method private startModDownload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 2552
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_2

    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2553
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 2555
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lru/stalker/soc/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 2557
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/soc/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ru.stalker.soc.download.START"

    .line 2558
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2559
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dir"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "mod"

    .line 2560
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "parts"

    .line 2561
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 2562
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    .line 2563
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iput-object p1, v0, Lru/stalker/soc/DownloadService$State;->mod:Ljava/lang/String;

    .line 2564
    sget-object p1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    const/4 v0, 0x0

    iput-object v0, p1, Lru/stalker/soc/DownloadService$State;->error:Ljava/lang/String;

    .line 2565
    sget-object p1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lru/stalker/soc/DownloadService$State;->finished:Z

    .line 2566
    sget-object p1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lru/stalker/soc/DownloadService$State;->total:J

    iput-wide v1, p1, Lru/stalker/soc/DownloadService$State;->done:J

    .line 2567
    sget-object p1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    const-string v0, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u0444\u0430\u0439\u043b\u043e\u0432 \u043c\u043e\u0434\u0430\u2026"

    iput-object v0, p1, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    .line 2568
    invoke-virtual {p0, p2}, Lru/stalker/soc/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_2
    :goto_0
    return-void
.end method

.method private stopDownload()V
    .locals 2

    .line 2587
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/soc/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ru.stalker.soc.download.STOP"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 2588
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    const-string v1, "\u041e\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u044e\u2026"

    iput-object v1, v0, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    return-void
.end method

.method private text(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 1557
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1558
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1559
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1560
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1561
    sget-object p1, Lru/stalker/soc/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private static tombstoneText(Landroid/app/ApplicationExitInfo;)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x0

    .line 1173
    :try_start_0
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getTraceInputStream()Ljava/io/InputStream;

    move-result-object p0

    if-nez p0, :cond_1

    if-eqz p0, :cond_0

    .line 1193
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :cond_0
    return-object v0

    .line 1175
    :cond_1
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x4000

    .line 1176
    new-array v2, v2, [B

    .line 1178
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

    .line 1179
    :cond_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 1180
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, -0x1

    move v6, v3

    move v5, v4

    .line 1182
    :goto_1
    array-length v7, v1

    if-gt v5, v7, :cond_9

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/16 v8, 0x6000

    if-ge v7, v8, :cond_9

    .line 1183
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

    .line 1188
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

    .line 1192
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

    .line 1193
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_b
    return-object v1

    :catchall_0
    move-exception v1

    if-eqz p0, :cond_c

    .line 1173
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

    .line 1003
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ui_render_ver"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->versionCode()I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ui_render"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    return-object v2
.end method

.method private updateDownload()V
    .locals 12

    .line 2636
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    .line 2637
    iget-boolean v1, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    .line 2638
    iget-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->dlWasRunning:Z

    if-eqz v2, :cond_0

    if-nez v1, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    .line 2639
    :cond_0
    iput-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->dlWasRunning:Z

    .line 2640
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->updateMainButton()V

    .line 2641
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlButton:Landroid/widget/TextView;

    if-nez v2, :cond_1

    return-void

    :cond_1
    if-eqz v1, :cond_2

    .line 2642
    const-string v3, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    goto :goto_0

    :cond_2
    const-string v3, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2643
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    xor-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 2644
    iget-boolean v2, v0, Lru/stalker/soc/DownloadService$State;->finished:Z

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    if-eqz v2, :cond_3

    .line 2645
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2646
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const/16 v6, 0x3e8

    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2647
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_3

    .line 2648
    :cond_3
    iget-wide v6, v0, Lru/stalker/soc/DownloadService$State;->total:J

    cmp-long v2, v6, v3

    if-lez v2, :cond_5

    .line 2649
    iget-wide v6, v0, Lru/stalker/soc/DownloadService$State;->done:J

    iget-wide v8, v0, Lru/stalker/soc/DownloadService$State;->total:J

    .line 2650
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2651
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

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

    .line 2652
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_3

    .line 2654
    :cond_5
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2655
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_6

    move v6, v5

    goto :goto_2

    :cond_6
    const/4 v6, 0x4

    :goto_2
    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2657
    :goto_3
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    iget-object v6, v0, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2658
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    const-string v6, ""

    if-eqz v1, :cond_7

    iget-wide v7, v0, Lru/stalker/soc/DownloadService$State;->total:J

    cmp-long v1, v7, v3

    if-lez v1, :cond_7

    invoke-static {v0}, Lru/stalker/soc/DownloadService;->describe(Lru/stalker/soc/DownloadService$State;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_7
    move-object v1, v6

    :goto_4
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2659
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->dlError:Landroid/widget/TextView;

    iget-object v2, v0, Lru/stalker/soc/DownloadService$State;->error:Ljava/lang/String;

    if-nez v2, :cond_8

    goto :goto_5

    :cond_8
    iget-object v6, v0, Lru/stalker/soc/DownloadService$State;->error:Ljava/lang/String;

    :goto_5
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2660
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->dlError:Landroid/widget/TextView;

    iget-object v0, v0, Lru/stalker/soc/DownloadService$State;->error:Ljava/lang/String;

    if-nez v0, :cond_9

    const/16 v5, 0x8

    :cond_9
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2661
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    .line 2671
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0413\u0434\u0435 \u0432\u0437\u044f\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443: \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043c\u044b \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u043c, \u0441\u0441\u044b\u043b\u043a\u0430 \u2014 \u043d\u0430 \u0432\u0430\u0448\u0443 \u0441\u043e\u0431\u0441\u0442\u0432\u0435\u043d\u043d\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u00ab\u0422\u0435\u043d\u0438 \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb (\u043a\u043b\u0430\u0441\u0441\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u0438\u0437\u0434\u0430\u043d\u0438\u0435 \u0434\u043b\u044f \u041f\u041a \u0432\u0435\u0440\u0441\u0438\u0438 1.0004 \u0438\u043b\u0438 1.0006). \u0415\u0441\u043b\u0438 \u0432 \u0432\u0430\u0448\u0435\u043c \u0438\u0437\u0434\u0430\u043d\u0438\u0438 \u0434\u0440\u0443\u0433\u043e\u0439 \u043d\u0430\u0431\u043e\u0440 \u0444\u0430\u0439\u043b\u043e\u0432, \u0432\u043e\u0437\u044c\u043c\u0438\u0442\u0435 \u043a\u043b\u0430\u0441\u0441\u0438\u0447\u0435\u0441\u043a\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e. \u041d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0444\u0430\u0439\u043b\u044b gamedata.db* \u0438\u0437 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b \u0432 \u043f\u0430\u043f\u043a\u0443 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435, \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u043e\u0441\u0442\u0443\u043f \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0435\u0451 \u0441\u044e\u0434\u0430. \u041f\u0440\u043e\u0449\u0435 \u0432\u0441\u0435\u0433\u043e \u2014 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u044d\u0442\u0438 \u0444\u0430\u0439\u043b\u044b \u043f\u043e \u043f\u0440\u043e\u0432\u043e\u0434\u0443 \u0432 \u043f\u0430\u043c\u044f\u0442\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430, \u0432 \u043f\u0430\u043f\u043a\u0443 Download/Stalker: \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043d\u0430\u0439\u0434\u0451\u0442 \u0438\u0445 \u0441\u0430\u043c, \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0435 \u043d\u0443\u0436\u043d\u0430. \u041d\u0435\u0442 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430 \u2014 \u043f\u043e\u043f\u0440\u043e\u0441\u0438\u0442\u0435 \u0442\u043e\u0433\u043e, \u0443 \u043a\u043e\u0433\u043e \u043e\u043d \u0435\u0441\u0442\u044c: \u0444\u0430\u0439\u043b\u044b \u0431\u0435\u0440\u0443\u0442\u0441\u044f \u0442\u043e\u043b\u044c\u043a\u043e \u0438\u0437 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u044b. \u0420\u0443\u0441\u0441\u043a\u0430\u044f \u043e\u0437\u0432\u0443\u0447\u043a\u0430 \u0438 \u0442\u0435\u043a\u0441\u0442 \u2014 \u0442\u043e\u043b\u044c\u043a\u043e \u0438\u0437 \u0440\u0443\u0441\u0441\u043a\u043e\u0433\u043e \u0438\u0437\u0434\u0430\u043d\u0438\u044f.\n\n\u041f\u043e\u0434\u0445\u043e\u0434\u044f\u0442: \u043f\u0430\u043f\u043a\u0430 \u0438\u043b\u0438 zip-\u0430\u0440\u0445\u0438\u0432 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435; zip-\u0430\u0440\u0445\u0438\u0432 \u043d\u0430 \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a\u0435 \u0441 \u0434\u043e\u0441\u0442\u0443\u043f\u043e\u043c \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435; \u043f\u0440\u044f\u043c\u0430\u044f \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 zip \u0438\u043b\u0438 \u043d\u0430 \u043f\u0430\u043f\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u0451\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0435. \u041d\u0443\u0436\u043d\u044b 12 \u0444\u0430\u0439\u043b\u043e\u0432 gamedata.db0\u2026gamedata.dbb \u0438\u0437 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u0438\u0433\u0440\u044b 1.0004 \u0438\u043b\u0438 1.0006 (\u0443 1.0006 \u0435\u0441\u0442\u044c \u0435\u0449\u0451 dbc \u0438 dbd \u2014 \u0438\u0445 \u0442\u043e\u0436\u0435) \u2014 \u043e\u043a\u043e\u043b\u043e 5,5 \u0413\u0411. \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0434\u0451\u0442 \u0432 \u0444\u043e\u043d\u0435 \u0438 \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u0440\u044b\u0432\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f. \u0424\u0430\u0439\u043b\u044b \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u044e\u0442\u0441\u044f \u0432 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2661
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateFound()V
    .locals 6

    .line 2477
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->dlFound:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 2479
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2481
    iget v2, p0, Lru/stalker/soc/LauncherActivity;->fileCheckNumber:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lru/stalker/soc/LauncherActivity;->fileCheckNumber:I

    if-eqz v1, :cond_1

    .line 2482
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

    .line 2483
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda94;

    invoke-direct {v4, p0, v1, v2, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda94;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/io/File;ILandroid/widget/TextView;)V

    const-string v0, "find-game"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2512
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private updateMainButton()V
    .locals 7

    .line 2625
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    .line 2626
    iget-wide v1, v0, Lru/stalker/soc/DownloadService$State;->done:J

    iget-wide v3, v0, Lru/stalker/soc/DownloadService$State;->total:J

    .line 2627
    iget-boolean v0, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz v0, :cond_1

    .line 2628
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->playButton:Landroid/widget/TextView;

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-lez v5, :cond_0

    const-wide/16 v5, 0x64

    mul-long/2addr v1, v5

    div-long/2addr v1, v3

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2630
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->playButton:Landroid/widget/TextView;

    iget-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->playMode:Z

    if-eqz v1, :cond_2

    const-string v1, "main.play"

    const-string v2, "\u0418\u0433\u0440\u0430\u0442\u044c"

    goto :goto_1

    :cond_2
    const-string v1, "main.download"

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0438\u0433\u0440\u0443"

    :goto_1
    invoke-static {p0, v1, v2}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateSocialSlat()V
    .locals 6

    .line 739
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    if-eqz v0, :cond_0

    .line 740
    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->community:Lru/stalker/soc/SocHome$CommunityCard;

    iget v1, p0, Lru/stalker/soc/LauncherActivity;->socialOnline:I

    invoke-virtual {v0, v1}, Lru/stalker/soc/SocHome$CommunityCard;->setOnline(I)V

    .line 741
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->community:Lru/stalker/soc/SocHome$CommunityCard;

    iget v1, p0, Lru/stalker/soc/LauncherActivity;->socialBadge:I

    invoke-virtual {v0, v1}, Lru/stalker/soc/SocHome$CommunityCard;->setBadge(I)V

    .line 743
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialSlat:Landroid/widget/TextView;

    if-nez v0, :cond_1

    return-void

    .line 744
    :cond_1
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 745
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    .line 746
    const-string v2, "\u25cf"

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 747
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f011249

    invoke-static {p0, v4}, Lru/stalker/soc/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const v3, -0xad2738

    .line 748
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/BitmapDrawable;->setTint(I)V

    const/high16 v3, 0x41980000    # 19.0f

    .line 749
    invoke-direct {p0, v3}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v3}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v4, v3}, Landroid/graphics/drawable/BitmapDrawable;->setBounds(IIII)V

    .line 750
    new-instance v3, Landroid/text/style/ImageSpan;

    const/4 v4, 0x2

    invoke-direct {v3, v2, v4}, Landroid/text/style/ImageSpan;-><init>(Landroid/graphics/drawable/Drawable;I)V

    add-int/lit8 v2, v1, 0x1

    const/16 v4, 0x21

    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 752
    const-string v1, "  \u0421\u0442\u0430\u043b\u043a\u0435\u0440\u044b"

    invoke-virtual {v0, v1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 753
    iget v1, p0, Lru/stalker/soc/LauncherActivity;->socialOnline:I

    if-ltz v1, :cond_2

    .line 754
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    .line 755
    const-string v2, "   \u25cf "

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    iget v3, p0, Lru/stalker/soc/LauncherActivity;->socialOnline:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    const-string v3, " \u0432 \u0441\u0435\u0442\u0438"

    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 756
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    const v3, -0x942395

    invoke-direct {v2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 757
    new-instance v2, Landroid/text/style/RelativeSizeSpan;

    const v3, 0x3f47ae14    # 0.78f

    invoke-direct {v2, v3}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 759
    :cond_2
    iget v1, p0, Lru/stalker/soc/LauncherActivity;->socialBadge:I

    if-lez v1, :cond_3

    .line 760
    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v1

    .line 761
    const-string v2, "  "

    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    iget v3, p0, Lru/stalker/soc/LauncherActivity;->socialBadge:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 762
    new-instance v2, Landroid/text/style/BackgroundColorSpan;

    const v3, -0x1aacc1

    invoke-direct {v2, v3}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v5

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 763
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    const/4 v3, -0x1

    invoke-direct {v2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 764
    new-instance v2, Landroid/text/style/RelativeSizeSpan;

    const v3, 0x3f4ccccd    # 0.8f

    invoke-direct {v2, v3}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v0}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 766
    :cond_3
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->socialSlat:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private versionCode()I
    .locals 4

    const/4 v0, 0x0

    .line 1330
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 1331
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
    invoke-static {p1}, Lru/stalker/soc/Stage;->config(Landroid/content/Context;)Landroid/content/res/Configuration;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 90
    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V

    :cond_0
    return-void
.end method

.method public finish()V
    .locals 2

    .line 154
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isTaskRoot()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_0

    .line 155
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "ru.stalker.hub.HubActivity"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 156
    :catch_0
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method synthetic lambda$answerHelp$76$ru-stalker-soc-LauncherActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 0
    if-nez p1, :cond_1

    if-nez p2, :cond_0

    .line 2897
    const-string p2, "\u041e\u0442\u0440\u044f\u0434 \u0443\u0436\u0435 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    :cond_0
    const/4 p1, 0x1

    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2900
    :cond_1
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$answerHelp$77$ru-stalker-soc-LauncherActivity(I)V
    .locals 7

    .line 2882
    const-string v0, "help"

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x3c

    const/4 v3, 0x0

    if-ge v1, v2, :cond_0

    .line 2885
    :try_start_0
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v2, :cond_0

    const-wide/16 v4, 0x1f4

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2886
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v1, :cond_1

    move-object v1, v3

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v4}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    const-string v5, "appdata"

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "shop"

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_1
    invoke-static {p0, v1}, Lru/stalker/soc/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 2887
    const-string v1, "action"

    const-string v2, "answer"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, v2, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/soc/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/soc/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 2888
    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "room"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_3

    .line 2889
    :cond_2
    invoke-static {p1}, Lru/stalker/soc/HelpCall;->errorText(Lru/stalker/soc/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 2891
    :catch_0
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    :goto_2
    move-object v6, v3

    move-object v3, p1

    move-object p1, v6

    .line 2895
    :goto_3
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda74;

    invoke-direct {v0, p0, p1, v3}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda74;-><init>(Lru/stalker/soc/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$askDir$69$ru-stalker-soc-LauncherActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2702
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/soc/GameFiles;->normalizeDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 2703
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p2

    if-lez p2, :cond_0

    .line 2704
    iget-object p2, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "game_dir"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 2706
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0412 "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u043d\u0435\u0442 \u0430\u0440\u0445\u0438\u0432\u043e\u0432 gamedata.db*"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2708
    :goto_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$askReportsConsent$21$ru-stalker-soc-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1026
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "reports"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1027
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->settingsUi:Lru/stalker/soc/SettingsPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/soc/SettingsPage;->reload()V

    .line 1028
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method synthetic lambda$askReportsConsent$22$ru-stalker-soc-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1031
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "reports"

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1032
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->settingsUi:Lru/stalker/soc/SettingsPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/soc/SettingsPage;->reload()V

    .line 1033
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$59$ru-stalker-soc-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2356
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->backToMain()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$60$ru-stalker-soc-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2377
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->askDir()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$61$ru-stalker-soc-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2381
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->updateFound()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$62$ru-stalker-soc-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2391
    const-string p1, "https://stalker-mobile.ru/gaydy/kak-ustanovit"

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$63$ru-stalker-soc-LauncherActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2412
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->startDownload()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildDownloadPage$64$ru-stalker-soc-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2429
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->pasteLink()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$65$ru-stalker-soc-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2440
    sget-object p1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->stopDownload()V

    return-void

    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->startDownload()V

    return-void
.end method

.method synthetic lambda$checkShopPacks$52$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/ShopPacks$Pack;)V
    .locals 3

    .line 2238
    iget-object v0, p1, Lru/stalker/soc/ShopPacks$Pack;->title:Ljava/lang/String;

    invoke-virtual {p1}, Lru/stalker/soc/ShopPacks$Pack;->gz()J

    move-result-wide v1

    invoke-static {v1, v2}, Lru/stalker/soc/ShopPacks;->mb(J)Ljava/lang/String;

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

.method synthetic lambda$checkShopPacks$53$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/ShopPacks$Pack;)V
    .locals 2

    .line 2244
    iget-object p1, p1, Lru/stalker/soc/ShopPacks$Pack;->title:Ljava/lang/String;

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

.method synthetic lambda$checkShopPacks$54$ru-stalker-soc-LauncherActivity(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V
    .locals 3

    .line 0
    const-string v0, "wallet?w="

    .line 2229
    :try_start_0
    invoke-static {p1}, Lru/stalker/soc/ShopPacks;->known(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 2230
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_1

    .line 2231
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/soc/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p1

    .line 2232
    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "soc"

    iget-object v0, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "game"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_1

    .line 2233
    :cond_1
    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "orders"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p3, v1, p1}, Lru/stalker/soc/ShopPacks;->needed(Ljava/io/File;Ljava/util/List;Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p1

    .line 2234
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    iget-boolean p2, p0, Lru/stalker/soc/LauncherActivity;->shopPacksRunning:Z

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    const/4 p2, 0x1

    .line 2235
    iput-boolean p2, p0, Lru/stalker/soc/LauncherActivity;->shopPacksRunning:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 p2, 0x0

    .line 2237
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

    check-cast v0, Lru/stalker/soc/ShopPacks$Pack;

    .line 2238
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda62;

    invoke-direct {v1, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda62;-><init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/ShopPacks$Pack;)V

    invoke-virtual {p0, v1}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2240
    :try_start_2
    new-instance v1, Lru/stalker/soc/LauncherActivity$13;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$13;-><init>(Lru/stalker/soc/LauncherActivity;)V

    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p0, p3, v0, v1, v2}, Lru/stalker/soc/ShopPacks;->ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/soc/ShopPacks$Pack;Lru/stalker/soc/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 2244
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda63;

    invoke-direct {v1, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda63;-><init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/ShopPacks$Pack;)V

    invoke-virtual {p0, v1}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 2248
    :cond_3
    :try_start_3
    iput-boolean p2, p0, Lru/stalker/soc/LauncherActivity;->shopPacksRunning:Z

    goto :goto_1

    :catchall_0
    move-exception p1

    iput-boolean p2, p0, Lru/stalker/soc/LauncherActivity;->shopPacksRunning:Z

    .line 2249
    throw p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    :cond_4
    :goto_1
    return-void
.end method

.method synthetic lambda$chooseModZip$82$ru-stalker-soc-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3033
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

    .line 3034
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lru/stalker/soc/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 3036
    :catch_0
    const-string p1, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u043d\u0435\u0442 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0434\u043b\u044f \u0432\u044b\u0431\u043e\u0440\u0430 \u0444\u0430\u0439\u043b\u0430"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$clonerNotice$20$ru-stalker-soc-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 957
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "cloner_ok"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 958
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$coopSocialTest$73$ru-stalker-soc-LauncherActivity()V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 2828
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    .line 2829
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$coopSocialTest$74$ru-stalker-soc-LauncherActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    .line 2858
    const-string p1, "\u043d\u0435\u0442 \u043e\u0442\u0440\u044f\u0434\u0430"

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, p2}, Lru/stalker/soc/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 2859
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

.method synthetic lambda$coopSocialTest$75$ru-stalker-soc-LauncherActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 25

    .line 0
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x3c

    .line 2818
    const-string v5, "StalkerCoop"

    if-ge v3, v4, :cond_0

    :try_start_0
    iget-object v4, v1, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v4, :cond_0

    const-wide/16 v6, 0x1f4

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2819
    :cond_0
    iget-object v3, v1, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v3, :cond_1

    .line 2820
    const-string v0, "test: \u043d\u0435\u0442 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_1
    const/4 v4, 0x0

    if-nez v3, :cond_2

    move-object v3, v4

    goto :goto_1

    .line 2823
    :cond_2
    new-instance v3, Ljava/io/File;

    new-instance v6, Ljava/io/File;

    iget-object v7, v1, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v7}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v7

    const-string v8, "appdata"

    invoke-direct {v6, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v7, "shop"

    invoke-direct {v3, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_1
    invoke-static {v1, v3}, Lru/stalker/soc/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 2824
    const-string v3, "me"

    const-string v6, "nick"

    const-string v8, "bio"

    const-string v9, ""

    const-string v10, "faction"

    const-string v11, "loner"

    const-string v12, "portrait"

    const/16 v16, 0x1

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    const-string v14, "w"

    invoke-static {v1}, Lru/stalker/soc/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v7, p1

    filled-new-array/range {v6 .. v15}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/soc/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v3, v6}, Lru/stalker/soc/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    .line 2825
    const-string v3, "solo"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2827
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda88;

    invoke-direct {v0, v1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda88;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v1, v0}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 2834
    :cond_3
    const-string v3, "host"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "id"

    const-string v7, "coop"

    const-string v8, "room"

    if-eqz v3, :cond_4

    .line 2835
    :try_start_1
    const-string v17, "action"

    const-string v18, "create"

    const-string v19, "open"

    invoke-static/range {v16 .. v16}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v20

    const-string v21, "mode"

    const-string v22, ""

    const-string v23, "proto"

    const/4 v2, 0x2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v24

    filled-new-array/range {v17 .. v24}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/soc/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v7, v2}, Lru/stalker/soc/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v2

    .line 2836
    invoke-virtual {v2}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v3

    if-eqz v3, :cond_d

    iget-object v2, v2, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_7

    :cond_4
    move v3, v2

    move-object v9, v4

    :goto_2
    const/16 v10, 0x5a

    const-wide/16 v11, 0x7d0

    .line 2838
    const-string v13, "&g=soc"

    const-string v14, "coop?me="

    if-ge v3, v10, :cond_8

    if-nez v9, :cond_8

    .line 2839
    :try_start_2
    invoke-static {v1}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v10

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lru/stalker/soc/SocialApi;->get(Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v10

    .line 2840
    invoke-virtual {v10}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v13

    if-eqz v13, :cond_5

    iget-object v10, v10, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v13, "open"

    invoke-virtual {v10, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    goto :goto_3

    :cond_5
    move-object v10, v4

    :goto_3
    if-eqz v10, :cond_7

    .line 2841
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-lez v13, :cond_7

    .line 2842
    const-string v9, "action"

    const-string v11, "join"

    invoke-virtual {v10, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    filled-new-array {v9, v11, v8, v10}, [Ljava/lang/Object;

    move-result-object v9

    invoke-static {v9}, Lru/stalker/soc/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v9

    invoke-static {v7, v9}, Lru/stalker/soc/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v9

    .line 2843
    invoke-virtual {v9}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v10

    if-eqz v10, :cond_6

    iget-object v9, v9, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    goto :goto_4

    :cond_6
    move-object v9, v4

    goto :goto_4

    .line 2844
    :cond_7
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :goto_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_8
    move v3, v2

    :goto_5
    const/16 v7, 0x96

    .line 2847
    const-string v8, "ready"

    if-ge v3, v7, :cond_b

    if-eqz v9, :cond_b

    :try_start_3
    const-string v7, "waitReady"

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_b

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_b

    .line 2848
    invoke-static {v11, v12}, Ljava/lang/Thread;->sleep(J)V

    .line 2849
    invoke-static {v1}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/soc/SocialApi;->get(Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v7

    .line 2850
    invoke-virtual {v7}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v8

    if-eqz v8, :cond_9

    iget-object v7, v7, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v8, "mine"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    goto :goto_6

    :cond_9
    move-object v7, v4

    :goto_6
    if-eqz v7, :cond_a

    move-object v9, v7

    :cond_a
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_b
    if-eqz v9, :cond_c

    .line 2853
    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    move/from16 v2, v16

    :cond_c
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "test guest: ready "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v4, v9

    :cond_d
    :goto_7
    if-nez v4, :cond_e

    .line 2856
    const-string v2, "no room"

    goto :goto_8

    :cond_e
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "test "

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 2857
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda89;

    move-object/from16 v7, p1

    invoke-direct {v0, v1, v4, v7}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda89;-><init>(Lru/stalker/soc/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 2862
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

.method synthetic lambda$donateButton$35$ru-stalker-soc-LauncherActivity(Landroid/view/View;)V
    .locals 2

    .line 1877
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/soc/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const-string v1, "shop"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_0
    invoke-static {p0, p1}, Lru/stalker/soc/DonateActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$donateButton$36$ru-stalker-soc-LauncherActivity(Landroid/view/View;Landroid/widget/LinearLayout;Landroid/view/View;Landroid/widget/FrameLayout;Landroid/animation/ValueAnimator;)V
    .locals 4

    .line 1897
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1898
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    if-lez v1, :cond_0

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    if-eq v1, v2, :cond_0

    .line 1899
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1900
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1902
    :cond_0
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 1903
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v1

    if-lez v1, :cond_2

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v2

    if-ne v1, v2, :cond_1

    iget v1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v2

    if-eq v1, v2, :cond_2

    .line 1904
    :cond_1
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v1

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 1905
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getHeight()I

    move-result p2

    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 1906
    invoke-virtual {p3, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1908
    :cond_2
    invoke-virtual {p5}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Float;

    invoke-virtual {p2}, Ljava/lang/Float;->floatValue()F

    move-result p2

    const p5, 0x3e851eb8    # 0.26f

    div-float p5, p2, p5

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1910
    invoke-static {v0, p5}, Ljava/lang/Math;->min(FF)F

    move-result p5

    mul-float v1, p5, p5

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr p5, v2

    const/high16 v2, 0x40400000    # 3.0f

    sub-float/2addr v2, p5

    mul-float/2addr v1, v2

    const/high16 p5, 0x42a00000    # 80.0f

    .line 1912
    invoke-direct {p0, p5}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result p5

    neg-int p5, p5

    int-to-float p5, p5

    invoke-virtual {p4}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v2

    const/high16 v3, 0x43200000    # 160.0f

    invoke-direct {p0, v3}, Lru/stalker/soc/LauncherActivity;->dp(F)I

    move-result v3

    add-int/2addr v2, v3

    int-to-float v2, v2

    mul-float/2addr v1, v2

    add-float/2addr p5, v1

    invoke-virtual {p1, p5}, Landroid/view/View;->setTranslationX(F)V

    const p1, 0x3e4ccccd    # 0.2f

    sub-float p1, p2, p1

    const p5, 0x3ecccccd    # 0.4f

    div-float/2addr p1, p5

    const/4 p5, 0x0

    cmpg-float v1, p1, p5

    if-ltz v1, :cond_4

    cmpl-float v1, p1, v0

    if-lez v1, :cond_3

    goto :goto_0

    :cond_3
    const p5, 0x3f666666    # 0.9f

    sub-float v1, v0, p1

    mul-float/2addr v1, p5

    .line 1918
    invoke-virtual {p3, v1}, Landroid/view/View;->setAlpha(F)V

    const p5, 0x3df5c28f    # 0.12f

    mul-float/2addr p5, p1

    add-float/2addr p5, v0

    .line 1919
    invoke-virtual {p3, p5}, Landroid/view/View;->setScaleX(F)V

    const p5, 0x3ee66666    # 0.45f

    mul-float/2addr p1, p5

    add-float/2addr p1, v0

    .line 1920
    invoke-virtual {p3, p1}, Landroid/view/View;->setScaleY(F)V

    goto :goto_1

    .line 1916
    :cond_4
    :goto_0
    invoke-virtual {p3, p5}, Landroid/view/View;->setAlpha(F)V

    :goto_1
    float-to-double p1, p2

    const-wide v1, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr p1, v1

    const-wide/high16 v1, 0x4000000000000000L    # 2.0

    mul-double/2addr p1, v1

    .line 1923
    invoke-static {p1, p2}, Ljava/lang/Math;->sin(D)D

    move-result-wide p1

    double-to-float p1, p1

    const p2, 0x3ccccccd    # 0.025f

    mul-float/2addr p1, p2

    add-float/2addr p1, v0

    .line 1924
    invoke-virtual {p4, p1}, Landroid/widget/FrameLayout;->setScaleX(F)V

    .line 1925
    invoke-virtual {p4, p1}, Landroid/widget/FrameLayout;->setScaleY(F)V

    return-void
.end method

.method synthetic lambda$googleMenu$39$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 2031
    const-string v0, "restore"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lru/stalker/soc/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$40$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 2036
    const-string v0, "restore"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/soc/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$41$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 2039
    const-string v0, "link"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/soc/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$42$ru-stalker-soc-LauncherActivity(ZZ)V
    .locals 0

    .line 2047
    invoke-direct {p0, p1, p2}, Lru/stalker/soc/LauncherActivity;->profileStartFresh(ZZ)V

    return-void
.end method

.method synthetic lambda$googleRun$44$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 2079
    const-string v0, "restore"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/soc/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleRun$45$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 2083
    const-string v0, "link"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/soc/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleRun$46$ru-stalker-soc-LauncherActivity(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 2067
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    if-eqz v2, :cond_0

    iget-object v2, v2, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lru/stalker/soc/SocHome$GoogleChip;->setBusy(Z)V

    :cond_0
    if-eqz p6, :cond_2

    .line 2068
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

    .line 2069
    :goto_1
    const-string v3, "restored"

    invoke-virtual {v3, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 "

    const/4 v5, 0x1

    if-eqz v3, :cond_4

    if-eqz p7, :cond_4

    .line 2070
    invoke-virtual {p7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2071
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

    .line 2073
    :cond_3
    invoke-direct {p0, p7}, Lru/stalker/soc/LauncherActivity;->googleSwitch(Ljava/lang/String;)V

    .line 2074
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

    .line 2076
    :cond_4
    const-string v1, "taken"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, ""

    if-eqz v1, :cond_6

    if-eqz p2, :cond_5

    .line 2078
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

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda19;-><init>(Lru/stalker/soc/LauncherActivity;)V

    const/4 v2, 0x0

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 2077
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

    invoke-static/range {p1 .. p8}, Lru/stalker/soc/SocHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    goto :goto_3

    .line 2080
    :cond_6
    const-string v1, "none"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    if-eqz p3, :cond_8

    .line 2082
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

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda20;-><init>(Lru/stalker/soc/LauncherActivity;)V

    const/4 v2, 0x0

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 2081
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

    invoke-static/range {p1 .. p8}, Lru/stalker/soc/SocHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    move-object v1, p8

    .line 2085
    invoke-static {p5, p8}, Lru/stalker/soc/GoogleAuth;->message(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 2086
    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2088
    :cond_9
    :goto_3
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refreshGoogle()V

    .line 2089
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubDone()V

    return-void
.end method

.method synthetic lambda$googleUnlink$48$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/ShopApi$Reply;)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 2136
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2137
    :cond_0
    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p1}, Lru/stalker/soc/SocialApi;->error(Lru/stalker/soc/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2138
    :cond_1
    const-string p1, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u043e\u0442\u0432\u044f\u0437\u0430\u043d"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2139
    :goto_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refreshGoogle()V

    .line 2140
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubDone()V

    return-void
.end method

.method synthetic lambda$googleUnlink$49$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 2133
    :try_start_0
    const-string v0, "google/unlink"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v1}, Lru/stalker/soc/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/soc/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 2135
    :goto_0
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda78;

    invoke-direct {v1, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda78;-><init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/ShopApi$Reply;)V

    invoke-virtual {p0, v1}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$googleUnlink$50$ru-stalker-soc-LauncherActivity()V
    .locals 3

    .line 2131
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/soc/LauncherActivity;)V

    const-string v2, "google-unlink"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2142
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$hubDone$19$ru-stalker-soc-LauncherActivity()V
    .locals 1

    .line 685
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->hasWindowFocus()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubIdle()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->finish()V

    :cond_0
    return-void
.end method

.method synthetic lambda$installModZip$83$ru-stalker-soc-LauncherActivity(ZLjava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 3064
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->importingMod:Z

    .line 3065
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 3066
    const-string p1, "\u041c\u043e\u0434 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    goto :goto_0

    :cond_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043c\u043e\u0434"

    :goto_0
    invoke-direct {p0, p1, p2}, Lru/stalker/soc/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$installModZip$84$ru-stalker-soc-LauncherActivity(Landroid/net/Uri;Ljava/io/File;)V
    .locals 4

    .line 0
    const-string v0, "\u0424\u0430\u0439\u043b\u043e\u0432 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u043e: "

    .line 3052
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    .line 3054
    :try_start_1
    new-instance v1, Ljava/io/File;

    const-string v2, "openxray"

    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lru/stalker/soc/LooseZipImport;->install(Ljava/io/InputStream;Ljava/io/File;Landroid/content/res/AssetManager;)I

    move-result v1

    .line 3055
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

    .line 3057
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

    .line 3053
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

    .line 3052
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

    .line 3058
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

    .line 3063
    :goto_4
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda8;-><init>(Lru/stalker/soc/LauncherActivity;ZLjava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onBroadcasts$4$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/Broadcasts$Item;Landroid/view/View;)V
    .locals 1

    .line 309
    iget-object p2, p1, Lru/stalker/soc/Broadcasts$Item;->buttons:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p1, Lru/stalker/soc/Broadcasts$Item;->buttons:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/soc/Broadcasts$Button;

    iget-object p2, p2, Lru/stalker/soc/Broadcasts$Button;->url:Ljava/lang/String;

    invoke-static {p2}, Lru/stalker/soc/Broadcasts;->resolveUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    if-eqz p2, :cond_1

    const/4 v0, 0x1

    .line 311
    invoke-static {p0, p1, v0}, Lru/stalker/soc/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/soc/Broadcasts$Item;Z)V

    .line 312
    invoke-direct {p0, p2}, Lru/stalker/soc/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void

    .line 313
    :cond_1
    iget-object p2, p1, Lru/stalker/soc/Broadcasts$Item;->body:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    .line 314
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showBroadcastDialog(Lru/stalker/soc/Broadcasts$Item;)V

    :cond_2
    return-void
.end method

.method synthetic lambda$onBroadcasts$5$ru-stalker-soc-LauncherActivity(Ljava/util/List;)V
    .locals 1

    .line 336
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 337
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/soc/Broadcasts$Item;

    .line 338
    invoke-static {p0, p1}, Lru/stalker/soc/Broadcasts;->markNotified(Landroid/content/Context;Lru/stalker/soc/Broadcasts$Item;)V

    .line 339
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showBroadcastDialog(Lru/stalker/soc/Broadcasts$Item;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onBroadcasts$6$ru-stalker-soc-LauncherActivity(Landroid/content/Context;Ljava/util/List;Z)V
    .locals 0

    .line 333
    invoke-static {p1, p2}, Lru/stalker/soc/Broadcasts;->notifyItems(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 334
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    goto :goto_0

    .line 335
    :cond_0
    new-instance p2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda45;

    invoke-direct {p2, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda45;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/util/List;)V

    invoke-virtual {p0, p2}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$0$ru-stalker-soc-LauncherActivity(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 0

    .line 192
    invoke-static/range {p0 .. p7}, Lru/stalker/soc/SocHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$1$ru-stalker-soc-LauncherActivity()V
    .locals 1

    .line 200
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/soc/CrashReporter;->gpu(Landroid/content/SharedPreferences;)Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$onNewIntent$2$ru-stalker-soc-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 247
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onNewIntent$3$ru-stalker-soc-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 253
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showCoopEnded(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$11$ru-stalker-soc-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 452
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$12$ru-stalker-soc-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 457
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showCoopEnded(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$13$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 464
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v1, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->showDogonTopup()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onResume$14$ru-stalker-soc-LauncherActivity()V
    .locals 1

    .line 470
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onResume$15$ru-stalker-soc-LauncherActivity()V
    .locals 1

    .line 475
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->modsPage:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onResume$16$ru-stalker-soc-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 490
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$17$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/UpdateChecker$Info;)V
    .locals 0

    .line 517
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->onUpdateInfo(Lru/stalker/soc/UpdateChecker$Info;)V

    return-void
.end method

.method synthetic lambda$openHubPage$18$ru-stalker-soc-LauncherActivity()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 645
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubGoogleWait:Z

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->googleSignIn()V

    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubDone()V

    return-void
.end method

.method synthetic lambda$play$85$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 3090
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    .line 3091
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    .line 3092
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0438\u0433\u0440\u0430\u0435\u0442 \u0431\u0435\u0437 \u043c\u043e\u0434\u043e\u0432 \u2014 \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u00ab\u0424\u043e\u0442\u043e\u0433\u0440\u0430\u0444\u00bb \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u041c\u043e\u0434\u044b\u00bb"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3093
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v1, -0x6596

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3094
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->startFailToast()V

    return-void
.end method

.method synthetic lambda$play$86$ru-stalker-soc-LauncherActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3113
    iget-object p2, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const/4 p3, 0x1

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3114
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$play$87$ru-stalker-soc-LauncherActivity([ZLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 3105
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    .line 3106
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    .line 3107
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    aget-boolean v2, p1, v0

    if-eqz v2, :cond_0

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u043d\u0430 \u043f\u0430\u043f\u043a\u0430 \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    goto :goto_0

    :cond_0
    const-string v2, "\u0412 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b \u043b\u0438\u0448\u043d\u0438\u0435 \u0430\u0440\u0445\u0438\u0432\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3108
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v2, -0x6596

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3109
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->startFailToast()V

    .line 3110
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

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

    .line 3111
    invoke-virtual {v1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v1, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 3112
    aget-boolean p1, p1, v0

    if-nez p1, :cond_2

    new-instance p1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda42;

    invoke-direct {p1, p0, p3}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda42;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    const-string p3, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e"

    invoke-virtual {p2, p3, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3116
    :cond_2
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$play$88$ru-stalker-soc-LauncherActivity(Ljava/lang/String;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 3123
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    .line 3124
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    .line 3125
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3126
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v1, -0x6596

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3128
    const-string v0, "\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u044b"

    invoke-direct {p0, v0, p1}, Lru/stalker/soc/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$play$89$ru-stalker-soc-LauncherActivity(Ljava/io/IOException;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 3137
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    .line 3138
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    .line 3139
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043c\u043e\u0434\u0430 \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430"

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lru/stalker/soc/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$play$90$ru-stalker-soc-LauncherActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3157
    iget-object p2, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "manual_spawn_confirmed"

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3158
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$play$91$ru-stalker-soc-LauncherActivity(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 3149
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    .line 3150
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    .line 3151
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3152
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041c\u043e\u0434 \u0437\u0430\u043c\u0435\u043d\u044f\u0435\u0442 \u0434\u0430\u043d\u043d\u044b\u0435 \u043c\u0438\u0440\u0430"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3153
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041d\u0430\u0439\u0434\u0435\u043d \u0444\u0430\u0439\u043b "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u043e\u0431\u044b\u0447\u043d\u043e\u0439 \u0438\u0433\u0440\u044b \u043c\u043e\u0433\u0443\u0442 \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c\u0441\u044f. \u0415\u0441\u043b\u0438 \u0445\u043e\u0442\u0438\u0442\u0435 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c \u0441\u0442\u0430\u0440\u0443\u044e \u0438\u0433\u0440\u0443, \u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u044d\u0442\u043e\u0442 \u0444\u0430\u0439\u043b."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c\u0441\u044f"

    const/4 v1, 0x0

    .line 3155
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda66;

    invoke-direct {v0, p0, p2}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda66;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    .line 3156
    const-string p2, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0441 \u043c\u043e\u0434\u043e\u043c"

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3159
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$play$92$ru-stalker-soc-LauncherActivity(Ljava/lang/String;)V
    .locals 1

    .line 3167
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$play$93$ru-stalker-soc-LauncherActivity(Ljava/lang/String;)V
    .locals 1

    .line 3167
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda46;

    invoke-direct {v0, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda46;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$play$94$ru-stalker-soc-LauncherActivity(Ljava/lang/Exception;)V
    .locals 3

    .line 3170
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0438: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3171
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v0, -0x6596

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3172
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->startFailToast()V

    const/4 p1, 0x0

    .line 3173
    iput-boolean p1, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    .line 3174
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$play$95$ru-stalker-soc-LauncherActivity(ZZLjava/io/File;[I)V
    .locals 23

    .line 0
    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 3181
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u0417\u0430\u043f\u0443\u0441\u043a \u0434\u0432\u0438\u0436\u043a\u0430\u2026"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3182
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "-shoc -nosplash -force_flushlog"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3183
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "no_gl_thread"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v3, " -no_gl_thread"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3184
    :cond_0
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "nointro"

    const/4 v6, 0x1

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    const-string v3, " -nointro"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3185
    :cond_1
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "gl_strict"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, " -gl_strict"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3187
    :cond_2
    const-string v3, " -sid "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3188
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "third_person"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, " -third_person"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3
    if-nez v1, :cond_4

    .line 3190
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "footstep_bob"

    invoke-interface {v3, v4, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_4

    .line 3191
    const-string v3, " -no_footstep_bob"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    if-eqz p2, :cond_5

    .line 3192
    const-string v3, " -modded"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    if-eqz v1, :cond_6

    .line 3193
    const-string v3, " -foto"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3194
    :cond_6
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v3, :cond_7

    const-string v4, "coop_role"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_7

    .line 3195
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const-string v7, "coop_nick"

    invoke-virtual {v4, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v7, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const-string v8, "coop_mode"

    .line 3196
    invoke-virtual {v7, v8}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 3195
    invoke-static {v0, v3, v4, v7}, Lru/stalker/soc/CoopApi;->engineArgs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3197
    :cond_7
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v3, :cond_8

    const-string v4, "arena_variant"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 3198
    const-string v3, " -arena_mode:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3199
    :cond_8
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v3, :cond_9

    const-string v4, "arena_side"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_9

    .line 3200
    const-string v3, " -arena_team:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3201
    :cond_9
    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->testArgs:Ljava/lang/String;

    if-eqz v3, :cond_a

    const/16 v3, 0x20

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lru/stalker/soc/LauncherActivity;->testArgs:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_a
    const/4 v3, 0x0

    .line 3202
    iput-object v3, v0, Lru/stalker/soc/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 3203
    new-instance v4, Landroid/content/Intent;

    const-class v7, Lru/stalker/soc/GameActivity;

    invoke-direct {v4, v0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3204
    invoke-static/range {p3 .. p3}, Lru/stalker/soc/GameFiles;->fsgameFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v7

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    const-string v8, "fsltx"

    invoke-virtual {v4, v8, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3205
    const-string v7, "ovlm"

    move-object/from16 v8, p3

    invoke-static {v0, v8}, Lru/stalker/soc/GameFiles;->overlayManifestPath(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v4, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3206
    const-string v7, "foto"

    invoke-virtual {v4, v7, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3207
    const-string v7, "args"

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3208
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v2, :cond_d

    .line 3209
    const-string v21, "arena_e2"

    const-string v22, "arena_c2"

    const-string v9, "coop_role"

    const-string v10, "coop_room"

    const-string v11, "coop_key"

    const-string v12, "coop_relay"

    const-string v13, "coop_nick"

    const-string v14, "coop_mode"

    const-string v15, "arena_variant"

    const-string v16, "arena_side"

    const-string v17, "arena_t1"

    const-string v18, "arena_t2"

    const-string v19, "arena_e1"

    const-string v20, "arena_c1"

    filled-new-array/range {v9 .. v22}, [Ljava/lang/String;

    move-result-object v2

    move v7, v5

    :goto_0
    const/16 v9, 0xe

    if-ge v7, v9, :cond_c

    aget-object v9, v2, v7

    .line 3210
    iget-object v10, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v10, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_b

    iget-object v10, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v10, v9}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v4, v9, v10}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_b
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 3211
    :cond_c
    iput-object v3, v0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 3213
    :cond_d
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "look_sens"

    const/16 v7, 0x64

    invoke-interface {v2, v3, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v9, 0x42c80000    # 100.0f

    div-float/2addr v2, v9

    invoke-virtual {v4, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 3214
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v2}, Lru/stalker/soc/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v2

    if-eqz v2, :cond_e

    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v2}, Lru/stalker/soc/CrashReporter;->installId(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "install_id"

    invoke-virtual {v4, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3215
    :cond_e
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "btn_scale"

    invoke-interface {v2, v3, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v9

    invoke-virtual {v4, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 3216
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/16 v3, 0x37

    const-string v7, "btn_alpha"

    invoke-interface {v2, v7, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v9

    invoke-virtual {v4, v7, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    const/4 v2, 0x2

    .line 3217
    aget v3, p4, v2

    if-eqz v3, :cond_f

    aget v3, p4, v5

    goto :goto_1

    :cond_f
    move v3, v5

    :goto_1
    const-string v7, "width"

    invoke-virtual {v4, v7, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3218
    aget v2, p4, v2

    if-eqz v2, :cond_10

    aget v2, p4, v6

    goto :goto_2

    :cond_10
    move v2, v5

    :goto_2
    const-string v3, "height"

    invoke-virtual {v4, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3219
    invoke-static {v8}, Lru/stalker/soc/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "crash_file"

    invoke-virtual {v4, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3220
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    invoke-static {v8}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v7

    const-string v8, "appdata"

    invoke-direct {v3, v7, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v7, "shop"

    invoke-direct {v2, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "shop_dir"

    invoke-virtual {v4, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3221
    invoke-direct {v0}, Lru/stalker/soc/LauncherActivity;->audioDrivers()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_11

    .line 3222
    const-string v3, "audio_drivers"

    invoke-virtual {v4, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3223
    :cond_11
    invoke-direct {v0}, Lru/stalker/soc/LauncherActivity;->uiRender()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_12

    .line 3224
    const-string v3, "ui_render"

    invoke-virtual {v4, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3225
    :cond_12
    iget-object v2, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "gpu_renderer"

    const-string v7, ""

    invoke-interface {v2, v3, v7}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "gpu"

    invoke-virtual {v4, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3227
    const-string v2, "help_off"

    invoke-virtual {v4, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3228
    const-string v1, "help_mode"

    invoke-virtual {v4, v1, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3229
    invoke-virtual {v0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_14

    invoke-virtual {v0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_3

    .line 3231
    :cond_13
    iget-object v1, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "launched_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-interface {v1, v2, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "launched_ver"

    .line 3232
    invoke-static {v0}, Lru/stalker/soc/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3236
    const-string v1, ", \u043f\u0435\u0440\u0432\u044b\u0439 \u0440\u0430\u0437 \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u2014 \u0434\u043e\u043b\u044c\u0448\u0435. \u042d\u043a\u0440\u0430\u043d \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u0442\u0451\u043c\u043d\u044b\u043c \u0438\u043b\u0438 \u0441\u0442\u043e\u044f\u0442\u044c \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 \u2014 \u044d\u0442\u043e \u043d\u043e\u0440\u043c\u0430\u043b\u044c\u043d\u043e, \u043d\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0438 \u043d\u0435 \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443."

    const-string v2, "\u00ab\u0422\u0435\u043d\u044c \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442\u0441\u044f \u0434\u043e \u043c\u0438\u043d\u0443\u0442\u044b"

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 3238
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 3239
    iput-boolean v6, v0, Lru/stalker/soc/LauncherActivity;->handedOff:Z

    .line 3240
    invoke-virtual {v0, v4}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 3229
    :cond_14
    :goto_3
    iput-boolean v5, v0, Lru/stalker/soc/LauncherActivity;->starting:Z

    return-void
.end method

.method synthetic lambda$play$96$ru-stalker-soc-LauncherActivity(Ljava/io/File;[I)V
    .locals 9

    .line 3087
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "coop_role"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lru/stalker/soc/GameFiles;->foto(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3088
    iput-object v1, p0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 3089
    new-instance p1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda54;

    invoke-direct {p1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda54;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 3100
    new-array v2, v0, [Z

    const/4 v3, 0x0

    aput-boolean v3, v2, v3

    .line 3101
    invoke-static {p1, v2}, Lru/stalker/soc/GameFiles;->checkMixed(Ljava/io/File;[Z)Ljava/lang/String;

    move-result-object v4

    .line 3102
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "mixed_ok_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    if-eqz v4, :cond_2

    .line 3103
    aget-boolean v6, v2, v3

    if-nez v6, :cond_1

    iget-object v6, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v6, v5, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_2

    .line 3104
    :cond_1
    new-instance p1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda55;

    invoke-direct {p1, p0, v2, v4, v5}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda55;-><init>(Lru/stalker/soc/LauncherActivity;[ZLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 3120
    :cond_2
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 3122
    new-instance p1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda56;

    invoke-direct {p1, p0, v2}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda56;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 3134
    :cond_3
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v4, "openxray"

    invoke-direct {v2, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    invoke-static {v2, v4}, Lru/stalker/soc/LooseZipImport;->finishPending(Ljava/io/File;Landroid/content/res/AssetManager;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 3144
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->foto(Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_4

    invoke-static {p1}, Lru/stalker/soc/GameFiles;->manualSpawn(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    :cond_4
    if-eqz v1, :cond_5

    .line 3146
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "|"

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3147
    iget-object v4, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "manual_spawn_confirmed"

    const-string v6, ""

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    .line 3148
    new-instance p1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda58;

    invoke-direct {p1, p0, v1, v2}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda58;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 3165
    :cond_5
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->shopPacksBeforeStart(Ljava/io/File;)V

    .line 3167
    :try_start_1
    aget v1, p2, v3

    aget v0, p2, v0

    new-instance v2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda59;

    invoke-direct {v2, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda59;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-static {p0, p1, v1, v0, v2}, Lru/stalker/soc/GameFiles;->prepare(Landroid/content/Context;Ljava/io/File;IILru/stalker/soc/GameFiles$Progress;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 3178
    invoke-static {p0, p1}, Lru/stalker/soc/CrashReporter;->hasMods(Landroid/content/Context;Ljava/io/File;)Z

    move-result v6

    .line 3179
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->foto(Ljava/io/File;)Z

    move-result v5

    .line 3180
    new-instance v3, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;

    move-object v4, p0

    move-object v7, p1

    move-object v8, p2

    invoke-direct/range {v3 .. v8}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;-><init>(Lru/stalker/soc/LauncherActivity;ZZLjava/io/File;[I)V

    invoke-virtual {p0, v3}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception v0

    move-object v4, p0

    move-object p1, v0

    .line 3169
    new-instance p2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda60;

    invoke-direct {p2, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda60;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_1
    move-exception v0

    move-object v4, p0

    move-object p1, v0

    .line 3136
    new-instance p2, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda57;

    invoke-direct {p2, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda57;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/io/IOException;)V

    invoke-virtual {p0, p2}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$profileStartFresh$47$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 2112
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->startFresh(Landroid/content/Context;)V

    .line 2113
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->googleOwnProfile()V

    .line 2114
    const-string v0, "\u041d\u043e\u0432\u044b\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c: \u0437\u0430\u0434\u0430\u0439\u0442\u0435 \u043d\u0438\u043a \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$refresh$32$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1464
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplayPosted:Z

    .line 1465
    iget-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1466
    :cond_0
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    .line 1467
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->play()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$refreshGoogle$37$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/ShopApi$Reply;Ljava/lang/Runnable;)V
    .locals 6

    .line 0
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p1, :cond_0

    if-eqz p2, :cond_0

    .line 1982
    const-string v2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-static {p0, v2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V

    .line 1983
    iput-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->hubGoogleWait:Z

    .line 1984
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubDone()V

    :cond_0
    if-eqz p1, :cond_b

    .line 1986
    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    if-nez v2, :cond_1

    goto/16 :goto_4

    .line 1987
    :cond_1
    iget v2, p1, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 v3, 0x194

    if-ne v2, v3, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    goto :goto_0

    :cond_2
    const-wide/16 v4, 0x0

    :goto_0
    iput-wide v4, p0, Lru/stalker/soc/LauncherActivity;->me404At:J

    .line 1988
    iget v2, p1, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/4 v4, 0x0

    if-ne v2, v3, :cond_5

    .line 1989
    iget-object v0, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "moved"

    const-string v3, ""

    invoke-virtual {v0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1990
    const-string v2, "[0-9a-f]{40}"

    invoke-virtual {v0, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-static {p0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 1991
    invoke-static {p0, v0}, Lru/stalker/soc/SocialApi;->useProfile(Landroid/content/Context;Ljava/lang/String;)V

    .line 1992
    invoke-static {}, Lru/stalker/soc/CloudSaves;->profileChanged()V

    .line 1993
    invoke-direct {p0, p2}, Lru/stalker/soc/LauncherActivity;->refreshGoogle(Ljava/lang/Runnable;)V

    return-void

    .line 1996
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "gon"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_4

    const/4 v1, 0x2

    :cond_4
    invoke-virtual {v0, v1, v4}, Lru/stalker/soc/SocHome$GoogleChip;->set(ILjava/lang/String;)V

    goto :goto_3

    .line 1997
    :cond_5
    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_a

    .line 1998
    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "google"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_9

    .line 1999
    const-string v2, "on"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_2

    .line 2000
    :cond_6
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object v1, v1, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    const-string v2, "linked"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_7

    const/4 v0, 0x3

    .line 2001
    :cond_7
    const-string v2, "email"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_8

    goto :goto_1

    :cond_8
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2000
    :goto_1
    invoke-virtual {v1, v0, v4}, Lru/stalker/soc/SocHome$GoogleChip;->set(ILjava/lang/String;)V

    goto :goto_3

    .line 1999
    :cond_9
    :goto_2
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->home:Lru/stalker/soc/SocHome$Hud;

    iget-object p1, p1, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    invoke-virtual {p1, v1, v4}, Lru/stalker/soc/SocHome$GoogleChip;->set(ILjava/lang/String;)V

    :cond_a
    :goto_3
    if-eqz p2, :cond_b

    .line 2003
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    :cond_b
    :goto_4
    return-void
.end method

.method synthetic lambda$refreshGoogle$38$ru-stalker-soc-LauncherActivity(Ljava/lang/Runnable;)V
    .locals 3

    .line 0
    const-string v0, "me?id="

    .line 1978
    :try_start_0
    invoke-static {p0}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/SocialApi;->get(Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 1980
    :goto_0
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, v0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/ShopApi$Reply;Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$sendManual$27$ru-stalker-soc-LauncherActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1263
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->sendManual(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sendManual$28$ru-stalker-soc-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1265
    const-string p1, "https://stalker-mobile.ru/?support=crash"

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sendManual$29$ru-stalker-soc-LauncherActivity(I)V
    .locals 2

    .line 0
    if-lez p1, :cond_0

    .line 1297
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041e\u0442\u0447\u0451\u0442 \u2116"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d. \u0415\u0441\u043b\u0438 \u043f\u0438\u0448\u0435\u0442\u0435 \u043e \u043f\u0440\u043e\u0431\u043b\u0435\u043c\u0435 \u043d\u0430 \u0444\u043e\u0440\u0443\u043c\u0435, \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u044d\u0442\u043e\u0442 \u043d\u043e\u043c\u0435\u0440."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1298
    :cond_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u2014 \u043d\u0435\u0442 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430? \u041e\u0442\u0447\u0451\u0442 \u0443\u0439\u0434\u0451\u0442 \u043f\u0440\u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430."

    :goto_0
    const/4 v0, 0x1

    .line 1296
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1298
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$sendManual$30$ru-stalker-soc-LauncherActivity(I)V
    .locals 1

    .line 1296
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda50;

    invoke-direct {v0, p0, p1}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda50;-><init>(Lru/stalker/soc/LauncherActivity;I)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$sendManual$31$ru-stalker-soc-LauncherActivity(Ljava/io/File;Ljava/lang/String;)V
    .locals 8

    .line 1278
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "manual"

    invoke-static {p0, v0, v1, p1}, Lru/stalker/soc/CrashReporter;->base(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz p2, :cond_0

    .line 1280
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "user_text"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1283
    :cond_0
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p2

    .line 1284
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 1285
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1286
    const-string v2, "crash_mtime"

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz v1, :cond_2

    .line 1287
    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    goto :goto_0

    .line 1290
    :cond_1
    const-string p2, "crash_stale"

    const/4 v2, 0x1

    invoke-virtual {v0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    :goto_0
    const v2, 0x8000

    .line 1288
    invoke-static {p2, v2}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 1289
    const-string v2, "crash"

    invoke-virtual {v0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    :goto_1
    const p2, 0x32000

    .line 1292
    invoke-static {v1, p2}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 1293
    const-string v1, "log_tail"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    const-wide/16 v1, 0x0

    .line 1294
    invoke-static {v0, p1, v1, v2}, Lru/stalker/soc/LauncherActivity;->attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1296
    :catch_0
    new-instance p1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda90;

    invoke-direct {p1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda90;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-static {p0, v0, p1}, Lru/stalker/soc/CrashReporter;->send(Landroid/content/Context;Lorg/json/JSONObject;Lru/stalker/soc/CrashReporter$Result;)V

    return-void
.end method

.method synthetic lambda$sendRunReport$23$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 1071
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_0

    .line 1072
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u0410\u043d\u0434\u0440\u043e\u0438\u0434 \u0437\u0430\u043a\u0440\u044b\u043b \u0438\u0433\u0440\u0443 \u0438\u0437-\u0437\u0430 \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0438 \u043e\u043f\u0435\u0440\u0430\u0442\u0438\u0432\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438. \u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0438\u043b\u0438 \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1073
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v1, -0x6596

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendRunReport$24$ru-stalker-soc-LauncherActivity(ZI)V
    .locals 2

    .line 1130
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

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

.method synthetic lambda$sendRunReport$25$ru-stalker-soc-LauncherActivity(Ljava/lang/String;ZI)V
    .locals 1

    .line 0
    if-lez p3, :cond_0

    .line 1129
    const-string v0, "ok"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    new-instance p1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda9;

    invoke-direct {p1, p0, p2, p3}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda9;-><init>(Lru/stalker/soc/LauncherActivity;ZI)V

    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendRunReport$26$ru-stalker-soc-LauncherActivity(JZZLjava/io/File;)V
    .locals 25

    .line 0
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p5

    .line 1048
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const-wide/16 v5, 0x7d0

    const/4 v7, 0x0

    const/4 v9, -0x1

    const/16 v10, 0x1e

    if-lt v4, v10, :cond_3

    .line 1050
    :try_start_0
    const-string v4, "activity"

    invoke-virtual {v0, v4}, Lru/stalker/soc/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager;

    .line 1051
    invoke-virtual {v0}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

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

    .line 1052
    invoke-virtual {v0}, Lru/stalker/soc/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":game_soc"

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

    .line 1053
    :cond_1
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 1054
    :try_start_1
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v9

    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getImportance()I

    move-result v12

    .line 1055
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

    .line 1059
    :try_start_5
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1f

    if-lt v6, v7, :cond_2

    const/4 v6, 0x5

    if-ne v4, v6, :cond_2

    .line 1060
    invoke-static {v11}, Lru/stalker/soc/LauncherActivity;->tombstoneText(Landroid/app/ApplicationExitInfo;)Ljava/lang/String;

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

    .line 1065
    invoke-static {v5}, Lru/stalker/soc/LauncherActivity;->closedByUser(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/4 v7, 0x1

    goto :goto_5

    :cond_4
    move/from16 v7, v17

    .line 1066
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

    .line 1070
    new-instance v10, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda24;

    invoke-direct {v10, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda24;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v0, v10}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_7
    if-nez p3, :cond_8

    return-void

    .line 1077
    :cond_8
    invoke-static {v3}, Lru/stalker/soc/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v10

    .line 1078
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    sub-long v13, v1, v18

    cmp-long v11, v11, v13

    if-ltz v11, :cond_9

    const v11, 0x8000

    invoke-static {v10, v11}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v10

    goto :goto_8

    :cond_9
    const/4 v10, 0x0

    .line 1079
    :goto_8
    invoke-static {v3}, Lru/stalker/soc/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v11

    if-eqz v11, :cond_a

    .line 1080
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

    .line 1081
    invoke-static {v11, v13}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v13

    goto :goto_a

    :cond_b
    const/4 v13, 0x0

    .line 1082
    :goto_a
    new-instance v14, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/soc/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v15

    const/16 v20, 0x1

    const-string v4, "early.txt"

    invoke-direct {v14, v15, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez v12, :cond_c

    .line 1083
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-virtual {v14}, Ljava/io/File;->lastModified()J

    move-result-wide v21

    sub-long v23, v1, v18

    cmp-long v4, v21, v23

    if-ltz v4, :cond_c

    const v4, 0xf000

    invoke-static {v14, v4}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_b

    :cond_c
    const/4 v4, 0x0

    .line 1084
    :goto_b
    invoke-static {v13}, Lru/stalker/soc/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result v14

    if-gez v14, :cond_e

    invoke-static {v4}, Lru/stalker/soc/GameFiles;->fatalAt(Ljava/lang/String;)I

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

    .line 1085
    invoke-static {v11}, Lru/stalker/soc/CrashReporter;->reachedMenu(Ljava/io/File;)Z

    move-result v11

    if-eqz v11, :cond_f

    move/from16 v11, v20

    goto :goto_e

    :cond_f
    move/from16 v11, v17

    .line 1088
    :goto_e
    new-instance v14, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/soc/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v15

    move/from16 p3, v4

    const-string v4, "frame_trace.txt"

    invoke-direct {v14, v15, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1089
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {v14}, Ljava/io/File;->lastModified()J

    move-result-wide v21

    sub-long v23, v1, v18

    cmp-long v4, v21, v23

    if-ltz v4, :cond_10

    const/high16 v4, 0x10000

    invoke-static {v14, v4}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_f

    :cond_10
    const/4 v4, 0x0

    .line 1090
    :goto_f
    invoke-static {v3, v1, v2}, Lru/stalker/soc/GameFiles;->tracedNote(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v14

    .line 1096
    new-instance v15, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/soc/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v21

    move-object/from16 p4, v4

    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    move/from16 v21, v7

    const-string v7, "status.txt"

    invoke-direct {v15, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1097
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-virtual {v15}, Ljava/io/File;->lastModified()J

    move-result-wide v22

    sub-long v18, v1, v18

    cmp-long v4, v22, v18

    if-ltz v4, :cond_11

    const/16 v4, 0x100

    invoke-static {v15, v4}, Lru/stalker/soc/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_10

    :cond_11
    const/4 v4, 0x0

    :goto_10
    if-eqz v4, :cond_15

    .line 1101
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    const-string v15, "\\s+"

    invoke-virtual {v7, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 1102
    array-length v15, v7

    move-object/from16 v18, v4

    const/4 v4, 0x2

    if-lt v15, v4, :cond_12

    const-string v4, "stall"

    aget-object v15, v7, v17

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 1103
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

    .line 1107
    invoke-static {v13}, Lru/stalker/soc/LauncherActivity;->endedStalled(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_14

    invoke-static/range {p4 .. p4}, Lru/stalker/soc/LauncherActivity;->endedStalled(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_13

    goto :goto_12

    .line 1110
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

    .line 1111
    const-string v7, "no_log"

    goto :goto_14

    :cond_1a
    if-nez v11, :cond_1b

    const-string v7, "no_menu"

    goto :goto_14

    :cond_1b
    const-string v7, "ok"

    .line 1115
    :goto_14
    iget-object v8, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0, v8, v7, v3}, Lru/stalker/soc/CrashReporter;->base(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v21, :cond_1c

    .line 1116
    :try_start_7
    const-string v11, "closed_by_user"

    move/from16 v12, v20

    invoke-virtual {v8, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 1118
    :catch_1
    :cond_1c
    :try_start_8
    iget-object v11, v0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v12, "launched_ver"

    const/4 v14, 0x0

    invoke-interface {v11, v12, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1d

    .line 1119
    const-string v12, "session_version"

    invoke-virtual {v8, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1d
    if-eqz v10, :cond_1e

    .line 1120
    invoke-virtual {v8, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1e
    if-eqz v13, :cond_1f

    .line 1121
    const-string v4, "log_tail"

    invoke-virtual {v8, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1f
    if-eqz v5, :cond_20

    .line 1122
    const-string v4, "exit_info"

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_20
    if-eqz v6, :cond_21

    .line 1123
    const-string v4, "tombstone"

    invoke-virtual {v8, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_21
    if-eqz v18, :cond_22

    .line 1124
    const-string v4, "status_line"

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1125
    :cond_22
    invoke-static {v8, v3, v1, v2}, Lru/stalker/soc/LauncherActivity;->attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V

    .line 1126
    const-string v3, "session_sec"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    const-wide/16 v1, 0x3e8

    div-long/2addr v4, v1

    invoke-virtual {v8, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    .line 1128
    :catch_2
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda25;

    invoke-direct {v1, v0, v7, v9}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda25;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;Z)V

    invoke-static {v0, v8, v1}, Lru/stalker/soc/CrashReporter;->send(Landroid/content/Context;Lorg/json/JSONObject;Lru/stalker/soc/CrashReporter$Result;)V

    return-void
.end method

.method synthetic lambda$shopPacksBeforeStart$56$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/ShopPacks$Pack;)V
    .locals 3

    .line 2278
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    iget-object p1, p1, Lru/stalker/soc/ShopPacks$Pack;->title:Ljava/lang/String;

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

.method synthetic lambda$showBroadcastDialog$7$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/Broadcasts$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 371
    invoke-static {p0, p1, p2}, Lru/stalker/soc/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/soc/Broadcasts$Item;Z)V

    return-void
.end method

.method synthetic lambda$showBroadcastDialog$8$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/Broadcasts$Button;Lru/stalker/soc/Broadcasts$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 376
    iget-object p1, p1, Lru/stalker/soc/Broadcasts$Button;->url:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/soc/Broadcasts;->resolveUrl(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 377
    :goto_0
    invoke-static {p0, p2, p3}, Lru/stalker/soc/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/soc/Broadcasts$Item;Z)V

    if-eqz p1, :cond_1

    .line 378
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->openUrl(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$showCoopEnded$70$ru-stalker-soc-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2723
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    invoke-virtual {p1}, Lru/stalker/soc/SocialPage;->openCoop()V

    :cond_0
    return-void
.end method

.method synthetic lambda$showFirstLaunchGuide$79$ru-stalker-soc-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2991
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "setup_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2992
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$showFirstLaunchGuide$80$ru-stalker-soc-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2995
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "setup_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2996
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->showPage(Landroid/view/View;)V

    .line 2997
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->askDir()V

    return-void
.end method

.method synthetic lambda$showLowRamGuide$81$ru-stalker-soc-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 3013
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "low_ram_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3014
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$showPage$57$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 2314
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mainExtras:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$showPlace$51$ru-stalker-soc-LauncherActivity([Ljava/lang/String;)V
    .locals 2

    .line 2204
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->pda:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->place:Landroid/widget/TextView;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2205
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->pda:Lru/stalker/soc/SocHome$Hud;

    iget-object v0, v0, Lru/stalker/soc/SocHome$Hud;->sub:Landroid/widget/TextView;

    const/4 v1, 0x1

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2206
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->pda:Lru/stalker/soc/SocHome$Hud;

    iget-object p1, p1, Lru/stalker/soc/SocHome$Hud;->place:Landroid/widget/TextView;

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

.method synthetic lambda$showStaticLightNotice$68$ru-stalker-soc-LauncherActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2687
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 2688
    const-string p3, "renderer"

    const-string v0, "renderer_rgl"

    invoke-interface {p2, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2689
    invoke-static {p0, p1, p2}, Lru/stalker/soc/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$10$ru-stalker-soc-LauncherActivity()V
    .locals 2

    .line 402
    const-string v0, "link.channel"

    const-string v1, "https://t.me/stalker_mobile_official"

    invoke-static {p0, v0, v1}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$9$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/UpdateChecker$Info;)V
    .locals 1

    .line 401
    invoke-static {p0, p1}, Lru/stalker/soc/UpdateChecker;->downloadApk(Landroid/content/Context;Lru/stalker/soc/UpdateChecker$Info;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p1}, Lru/stalker/soc/UpdateChecker$Info;->downloadUrl()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->openUrl(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$startDirSearch$33$ru-stalker-soc-LauncherActivity(ZLjava/io/File;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 1528
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->dirSearching:Z

    .line 1529
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/soc/LauncherActivity;->dirSearchedAt:J

    .line 1530
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_2

    .line 1531
    :cond_0
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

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

    .line 1532
    :cond_2
    iput-object p2, p0, Lru/stalker/soc/LauncherActivity;->foundDir:Ljava/io/File;

    if-eqz p2, :cond_3

    .line 1536
    invoke-static {p2}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p1

    const/16 v0, 0xc

    if-lt p1, v0, :cond_3

    .line 1537
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "game_dir"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1538
    :cond_3
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    :cond_4
    if-eqz p2, :cond_5

    .line 1540
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    invoke-virtual {p1}, Lru/stalker/soc/ShopPage;->onShow()V

    .line 1542
    :cond_5
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_6

    .line 1543
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    const/4 p2, 0x0

    .line 1544
    iput-object p2, p0, Lru/stalker/soc/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    .line 1545
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method synthetic lambda$startDirSearch$34$ru-stalker-soc-LauncherActivity(Z)V
    .locals 2

    .line 1525
    :try_start_0
    invoke-static {p0, p1}, Lru/stalker/soc/GameFiles;->findGameDir(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 1527
    :goto_0
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0, p1, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda34;-><init>(Lru/stalker/soc/LauncherActivity;ZLjava/io/File;)V

    invoke-virtual {p0, v1}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$startHelp$78$ru-stalker-soc-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 2911
    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$updateFound$66$ru-stalker-soc-LauncherActivity(ILandroid/widget/TextView;ZLjava/io/File;Ljava/lang/String;)V
    .locals 1

    .line 2505
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lru/stalker/soc/LauncherActivity;->fileCheckNumber:I

    if-ne p1, v0, :cond_2

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->dlFound:Landroid/widget/TextView;

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 2506
    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 p3, 0x0

    const-string v0, "game_dir"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 2507
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2508
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    .line 2510
    :cond_1
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity;->dlFound:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$updateFound$67$ru-stalker-soc-LauncherActivity(Ljava/io/File;ILandroid/widget/TextView;)V
    .locals 8

    .line 0
    const/16 v0, 0xc

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p1, :cond_0

    .line 2484
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v4

    if-lt v4, v0, :cond_0

    invoke-static {p1}, Lru/stalker/soc/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    if-eqz v4, :cond_1

    move-object v5, p1

    goto :goto_1

    .line 2485
    :cond_1
    invoke-static {p0, v3}, Lru/stalker/soc/GameFiles;->findGameDir(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v5

    :goto_1
    if-eqz p1, :cond_2

    .line 2486
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v6

    invoke-static {v5}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v7

    if-le v6, v7, :cond_2

    move-object v5, p1

    :cond_2
    if-eqz v5, :cond_3

    .line 2488
    invoke-static {v5}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v6

    if-lt v6, v0, :cond_3

    move v0, v2

    goto :goto_2

    :cond_3
    move v0, v3

    :goto_2
    if-eqz v0, :cond_4

    if-nez v4, :cond_4

    .line 2489
    invoke-static {v5}, Lru/stalker/soc/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :cond_4
    const/4 v4, 0x0

    :goto_3
    if-eqz v0, :cond_5

    if-nez v4, :cond_5

    goto :goto_4

    :cond_5
    move v2, v3

    :goto_4
    if-nez v5, :cond_6

    .line 2494
    invoke-static {}, Lru/stalker/soc/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "\u0424\u0430\u0439\u043b\u043e\u0432 \u00ab\u0422\u0435\u043d\u0438 \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb \u0432 \u043f\u0430\u043c\u044f\u0442\u0438 \u043d\u0435 \u043d\u0430\u0448\u043b\u0438. \u0415\u0441\u043b\u0438 \u0432\u044b \u0438\u0445 \u0443\u0436\u0435 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043b\u0438 \u2014 \u043d\u0443\u0436\u043d\u044b \u0444\u0430\u0439\u043b\u044b gamedata.db0\u2026gamedata.dbb \u0432 \u043e\u0434\u043d\u043e\u0439 \u043f\u0430\u043f\u043a\u0435, \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/Download/"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". \u041f\u0435\u0440\u0435\u0438\u043c\u0435\u043d\u043e\u0432\u044b\u0432\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0438 \u0432\u043d\u0443\u0442\u0440\u0438 \u043d\u0435 \u043d\u0443\u0436\u043d\u043e. \u0415\u0441\u043b\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043b\u0438 \u0432 \u0434\u0440\u0443\u0433\u043e\u0435 \u043c\u0435\u0441\u0442\u043e \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443\u00bb."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_5
    move-object v6, v4

    goto :goto_6

    :cond_6
    if-eqz v2, :cond_7

    .line 2497
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0418\u0433\u0440\u0430 \u043d\u0430\u0439\u0434\u0435\u043d\u0430: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ". \u0421\u0441\u044b\u043b\u043a\u0430 \u043d\u0435 \u043d\u0443\u0436\u043d\u0430 \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u043d\u0430\u0437\u0430\u0434 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_5

    :cond_7
    if-eqz v4, :cond_8

    goto :goto_5

    .line 2501
    :cond_8
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5}, Lru/stalker/soc/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v3

    .line 2502
    invoke-static {v5}, Lru/stalker/soc/GameFiles;->lackSummary(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u041d\u0430\u0448\u043b\u0438 \u043f\u0430\u043f\u043a\u0443 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \u043d\u043e \u0438\u0433\u0440\u0430 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u0430 \u043d\u0435 \u043f\u043e\u043b\u043d\u043e\u0441\u0442\u044c\u044e: \u043d\u0430\u0439\u0434\u0435\u043d\u043e \u0430\u0440\u0445\u0438\u0432\u043e\u0432: "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "). \u0414\u043e\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043d\u0435\u0434\u043e\u0441\u0442\u0430\u044e\u0449\u0435\u0435 \u0441 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430 \u0446\u0435\u043b\u0438\u043a\u043e\u043c (\u043d\u0435 \u043f\u043e \u043e\u0434\u043d\u043e\u043c\u0443 \u0444\u0430\u0439\u043b\u0443) \u2014 \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0435 \u043d\u0443\u0436\u043d\u0430. \u0415\u0441\u043b\u0438 \u043f\u043e\u043b\u043d\u0430\u044f \u043a\u043e\u043f\u0438\u044f \u043b\u0435\u0436\u0438\u0442 \u0432 \u0434\u0440\u0443\u0433\u043e\u043c \u043c\u0435\u0441\u0442\u0435 \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443\u00bb."

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_5

    .line 2504
    :goto_6
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda0;

    move-object v1, p0

    move-object v3, p3

    move v4, v2

    move v2, p2

    invoke-direct/range {v0 .. v6}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/LauncherActivity;ILandroid/widget/TextView;ZLjava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/soc/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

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

    invoke-direct {p0, p1}, Lru/stalker/soc/LauncherActivity;->installModZip(Landroid/net/Uri;)V

    return-void

    :cond_0
    const/16 v0, 0x1267

    if-ne p1, v0, :cond_2

    .line 73
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    .line 75
    iput-object v2, p0, Lru/stalker/soc/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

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

    iget-object p2, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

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

    iput-object p1, p0, Lru/stalker/soc/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 81
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->play()V

    :cond_3
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 690
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 691
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->closeShop()V

    return-void

    .line 694
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 695
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    invoke-virtual {v0}, Lru/stalker/soc/SocialPage;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->backToMain()V

    return-void

    .line 698
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 699
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mpUi:Lru/stalker/soc/MpLobby;

    invoke-virtual {v0}, Lru/stalker/soc/MpLobby;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->backToMain()V

    return-void

    .line 702
    :cond_2
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->modsPage:Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 703
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->modsUi:Lru/stalker/soc/ModsPage;

    invoke-virtual {v0}, Lru/stalker/soc/ModsPage;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->backToMain()V

    return-void

    .line 706
    :cond_3
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    if-nez v0, :cond_5

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubReturn()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    return-void

    .line 707
    :cond_5
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_6

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->backToMain()V

    return-void

    .line 708
    :cond_6
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 161
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    .line 164
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    .line 165
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "hub"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 166
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-nez p1, :cond_1

    .line 167
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "page"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "autoplay"

    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 168
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "coop_ended"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "mp"

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 171
    :cond_0
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "hub_game"

    const-string v1, "soc"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 172
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "ru.stalker.hub.HubActivity"

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x34000000

    .line 173
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 172
    invoke-virtual {p0, p1}, Lru/stalker/soc/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 174
    :catch_0
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 183
    const-string v1, "autoplay_intent_used"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v0

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    iput-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->autoplayIntentUsed:Z

    if-eqz p1, :cond_3

    .line 185
    const-string v1, "hub_armed"

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    :cond_3
    if-eqz p1, :cond_4

    .line 186
    const-string v1, "autoplay_pending"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 187
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    .line 188
    const-string v1, "autoplay_args"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/soc/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 189
    const-string v1, "autoplay_coop"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 191
    :cond_4
    const-string v1, "launcher"

    const/4 v3, 0x4

    invoke-virtual {p0, v1, v3}, Lru/stalker/soc/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    .line 192
    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda37;-><init>(Lru/stalker/soc/LauncherActivity;)V

    new-instance v3, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda38;

    invoke-direct {v3, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda38;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-static {p0, v1, v3}, Lru/stalker/soc/CloudSaves;->attach(Landroid/app/Activity;Lru/stalker/soc/CloudSaves$Dialogs;Ljava/util/function/BooleanSupplier;)V

    .line 194
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "foto_mode"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lru/stalker/soc/GameFiles;->fotoChosen:Z

    .line 195
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/soc/GameFiles;->migrateFpsUnlimited(Landroid/content/SharedPreferences;)V

    .line 196
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/soc/GameFiles;->migrateGlStrictOff(Landroid/content/SharedPreferences;)V

    .line 197
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->buildUi()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lru/stalker/soc/LauncherActivity;->setContentView(Landroid/view/View;)V

    .line 198
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hideBars()V

    .line 199
    invoke-static {p0}, Lru/stalker/soc/CrashReporter;->flushPending(Landroid/content/Context;)V

    .line 200
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda39;

    invoke-direct {v3, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda39;-><init>(Lru/stalker/soc/LauncherActivity;)V

    const-string v4, "gpu-probe"

    invoke-direct {v1, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 201
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/soc/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    new-instance v3, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda40;

    invoke-direct {v3, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda40;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 202
    :cond_5
    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    new-instance v3, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda41;

    invoke-direct {v3, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda41;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 203
    :goto_2
    invoke-static {p0}, Lru/stalker/soc/UpdateChecker;->schedule(Landroid/content/Context;)V

    .line 204
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "show_update"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    move v0, v2

    :goto_3
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->forceUpdateDialog:Z

    if-nez p1, :cond_7

    .line 207
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->resumeRunningGame()V

    :cond_7
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    .line 233
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 234
    const-string v1, "help_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_0

    .line 235
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 236
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 237
    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->answerHelp(I)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 240
    const-string v1, "help_room"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 242
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 243
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 244
    iput-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    const/4 p1, 0x0

    .line 245
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 246
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 247
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda69;

    invoke-direct {v0, p0, v2}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda69;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v1, 0x384

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 250
    const-string v1, "coop_ended"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 251
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 252
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 253
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v1, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda70;

    invoke-direct {v1, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda70;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v2, 0x258

    invoke-virtual {p1, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_2
    if-eqz p1, :cond_3

    .line 256
    const-string v1, "show_update"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    .line 257
    iput-boolean p1, p0, Lru/stalker/soc/LauncherActivity;->forceUpdateDialog:Z

    return-void

    .line 260
    :cond_3
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->resumeRunningGame()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 549
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 550
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 551
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 552
    invoke-static {}, Lru/stalker/soc/SocialApi;->stopPresence()V

    .line 553
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    invoke-virtual {v0}, Lru/stalker/soc/SocialPage;->onHide()V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 1393
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    return-void
.end method

.method protected onResume()V
    .locals 9

    .line 428
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 429
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->checkShopPacks()V

    :cond_0
    const/4 v0, 0x4

    .line 432
    const-string v1, "launcher"

    invoke-virtual {p0, v1, v0}, Lru/stalker/soc/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    .line 433
    invoke-static {p0}, Lru/stalker/soc/UpdateChecker;->schedule(Landroid/content/Context;)V

    .line 434
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hideBars()V

    .line 436
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->modsUi:Lru/stalker/soc/ModsPage;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->modsPage:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->modsUi:Lru/stalker/soc/ModsPage;

    invoke-virtual {v0}, Lru/stalker/soc/ModsPage;->onShow()V

    .line 438
    :cond_1
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->handedOff:Z

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 439
    iput-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->handedOff:Z

    .line 440
    iput-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->starting:Z

    .line 441
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, ""

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 442
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->statusText:Landroid/widget/TextView;

    const v3, -0x131c38

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 443
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubReturn()Z

    .line 445
    :cond_2
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "help_room"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 447
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 448
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 449
    iput-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    .line 450
    iput-object v3, p0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 451
    iput-object v3, p0, Lru/stalker/soc/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 452
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    new-instance v5, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda26;

    invoke-direct {v5, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda26;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v6, 0x384

    invoke-virtual {v4, v5, v6, v7}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 454
    :cond_3
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-wide/16 v4, 0x258

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v6, "coop_ended"

    invoke-virtual {v0, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 455
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 456
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 457
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v6

    invoke-virtual {v6}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v6

    new-instance v7, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda27;

    invoke-direct {v7, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda27;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {v6, v7, v4, v5}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 461
    :cond_4
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v6, "dogon_topup"

    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    .line 462
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 463
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v0, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda28;

    invoke-direct {v6, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda28;-><init>(Lru/stalker/soc/LauncherActivity;)V

    const-wide/16 v7, 0x2bc

    invoke-virtual {v0, v6, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 468
    :cond_5
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v6, "open_shop"

    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-static {}, Lru/stalker/soc/ShopApi;->devDevice()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 469
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 470
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v0, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda29;

    invoke-direct {v6, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda29;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v0, v6, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 473
    :cond_6
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v6, "open_mods"

    invoke-virtual {v0, v6, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {}, Lru/stalker/soc/ShopApi;->devDevice()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 474
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v6}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 475
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v6

    invoke-direct {v0, v6}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v6, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda30;

    invoke-direct {v6, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda30;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-virtual {v0, v6, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 478
    :cond_7
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "foto"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    .line 479
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lru/stalker/soc/GameFiles;->fotoChosen:Z

    .line 480
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v5, "foto_mode"

    sget-boolean v6, Lru/stalker/soc/GameFiles;->fotoChosen:Z

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 481
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 483
    :cond_8
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "page"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 484
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 485
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 486
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "sub"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/soc/LauncherActivity;->hubSub:Ljava/lang/String;

    .line 487
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 489
    iget-object v4, p0, Lru/stalker/soc/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v4, :cond_9

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    .line 490
    :cond_9
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    new-instance v5, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda31;

    invoke-direct {v5, p0, v0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda31;-><init>(Lru/stalker/soc/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 492
    :cond_a
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "help_id"

    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_b

    .line 493
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 494
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 495
    invoke-direct {p0, v0}, Lru/stalker/soc/LauncherActivity;->answerHelp(I)V

    .line 497
    :cond_b
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v4, 0x1

    if-eqz v0, :cond_e

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "autoplay"

    invoke-virtual {v0, v5, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplayIntentUsed:Z

    if-nez v0, :cond_e

    .line 498
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 499
    iput-boolean v4, p0, Lru/stalker/soc/LauncherActivity;->autoplayIntentUsed:Z

    .line 500
    iput-boolean v4, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    .line 501
    invoke-static {}, Lru/stalker/soc/ShopApi;->devDevice()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "args_extra"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_c
    move-object v0, v3

    :goto_0
    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 502
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "coop_role"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_d

    move-object v0, v3

    goto :goto_1

    :cond_d
    new-instance v0, Landroid/os/Bundle;

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    :goto_1
    iput-object v0, p0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 504
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "coop_social"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e

    .line 505
    invoke-static {}, Lru/stalker/soc/ShopApi;->devDevice()Z

    move-result v6

    if-eqz v6, :cond_e

    .line 506
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 507
    iput-boolean v2, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    .line 508
    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v5, "coop_nick"

    invoke-virtual {v2, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, v0, v2}, Lru/stalker/soc/LauncherActivity;->coopSocialTest(Ljava/lang/String;Ljava/lang/String;)V

    .line 511
    :cond_e
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_f

    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    if-eqz v0, :cond_f

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_f

    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubLaunchScreen()V

    .line 512
    :cond_f
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refresh()V

    .line 513
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->applyRemoteTexts()V

    .line 514
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda32;

    invoke-direct {v0, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda32;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-static {p0, v0}, Lru/stalker/soc/RemoteConfig;->refreshAsync(Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 515
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->reportLastRun()V

    .line 516
    new-instance v0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda33;

    invoke-direct {v0, p0}, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda33;-><init>(Lru/stalker/soc/LauncherActivity;)V

    invoke-static {p0, v0}, Lru/stalker/soc/UpdateChecker;->checkAsync(Landroid/content/Context;Lru/stalker/soc/UpdateChecker$Result;)V

    .line 520
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 521
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 522
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 523
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 524
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_10

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->shopUi:Lru/stalker/soc/ShopPage;

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage;->onResume()V

    .line 525
    :cond_10
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    if-eqz v0, :cond_14

    .line 526
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    const-string v2, "shop"

    const-string v5, "appdata"

    if-nez v0, :cond_11

    move-object v0, v3

    goto :goto_2

    :cond_11
    new-instance v0, Ljava/io/File;

    new-instance v6, Ljava/io/File;

    iget-object v7, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v7}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v7

    invoke-direct {v6, v7, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v0, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_2
    invoke-static {p0, v0}, Lru/stalker/soc/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 529
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_12

    sget-object v0, Lru/stalker/soc/SocialApi;->statsFile:Ljava/io/File;

    if-nez v0, :cond_12

    new-instance v0, Ljava/io/File;

    new-instance v6, Ljava/io/File;

    new-instance v7, Ljava/io/File;

    iget-object v8, p0, Lru/stalker/soc/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v8}, Lru/stalker/soc/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v8

    invoke-direct {v7, v8, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v6, v7, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "stats.json"

    invoke-direct {v0, v6, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lru/stalker/soc/SocialApi;->statsFile:Ljava/io/File;

    .line 530
    :cond_12
    invoke-static {v1, v3}, Lru/stalker/soc/SocialApi;->startPresence(Ljava/lang/String;Lru/stalker/soc/SocialApi$LevelSource;)V

    .line 531
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    invoke-static {p0, v0}, Lru/stalker/soc/CoopLog;->recover(Landroid/content/Context;Z)V

    .line 532
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    invoke-virtual {v0}, Lru/stalker/soc/SocialPage;->onShow()V

    goto :goto_3

    .line 533
    :cond_13
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->socialUi:Lru/stalker/soc/SocialPage;

    invoke-virtual {v0}, Lru/stalker/soc/SocialPage;->pollBadge()V

    .line 537
    :cond_14
    :goto_3
    iget-wide v0, p0, Lru/stalker/soc/LauncherActivity;->me404At:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-eqz v0, :cond_15

    sget-wide v0, Lru/stalker/soc/SocialApi;->profileChangedAt:J

    iget-wide v2, p0, Lru/stalker/soc/LauncherActivity;->me404At:J

    cmp-long v0, v0, v2

    if-gtz v0, :cond_15

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/soc/LauncherActivity;->me404At:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x927c0

    cmp-long v0, v0, v2

    if-lez v0, :cond_16

    :cond_15
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->refreshGoogle()V

    .line 539
    :cond_16
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->walletTouched:Z

    if-nez v0, :cond_17

    .line 540
    iput-boolean v4, p0, Lru/stalker/soc/LauncherActivity;->walletTouched:Z

    .line 541
    invoke-static {p0}, Lru/stalker/soc/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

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

    .line 141
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 142
    const-string v0, "autoplay_intent_used"

    iget-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->autoplayIntentUsed:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 143
    const-string v0, "hub_armed"

    iget-boolean v1, p0, Lru/stalker/soc/LauncherActivity;->hubArmed:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 144
    iget-boolean v0, p0, Lru/stalker/soc/LauncherActivity;->autoplay:Z

    if-eqz v0, :cond_0

    .line 145
    const-string v0, "autoplay_pending"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 146
    const-string v0, "autoplay_args"

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity;->testArgs:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 147
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v0, :cond_0

    const-string v1, "autoplay_coop"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 662
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 663
    invoke-direct {p0}, Lru/stalker/soc/LauncherActivity;->hubIdle()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/LauncherActivity;->finish()V

    :cond_0
    return-void
.end method
