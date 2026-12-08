.class public Lru/stalker/anomaly/LauncherActivity;
.super Landroid/app/Activity;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/LauncherActivity$MetalPanel;
    }
.end annotation


# static fields
.field private static final ACCENT:I = -0x267fc9

.field private static final COND:Landroid/graphics/Typeface;

.field private static final COND_REG:Landroid/graphics/Typeface;

.field private static final CREAM:I = -0x161d13

.field private static final DIM:I = -0x72655f

.field private static final DONATE_URL:Ljava/lang/String; = "https://pay.cloudtips.ru/p/0bc8dba7"

.field static final GAME_ARCHIVE_URL:Ljava/lang/String; = "https://stalker-mobile.ru/files/anomaly/Anomaly-1.5.3-Full.2.7z"

.field private static final HEIGHTS:[I

.field private static final INK:I = -0xe5e5ec

.field static final LINK_NEEDED:Ljava/lang/String; = "\u0410\u0440\u0445\u0438\u0432 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b: \u0430\u0440\u0445\u0438\u0432 .7z \u0438\u043b\u0438 .zip, \u043f\u0430\u043f\u043a\u0443 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435 \u0438\u043b\u0438 \u043d\u0430 \u0441\u0432\u043e\u0451\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0435. \u0418\u043b\u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u041e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432\u00bb."

.field static final NET:Z = true

.field static final PREFS:Ljava/lang/String; = "launcher_anomaly"

.field private static final PREF_DIR_NONE:Ljava/lang/String; = "dir_none_at"

.field static final REPORTS:Z = true

.field private static final REQ_PICK_ARCHIVE:I = 0x1268

.field private static final REQ_PICK_IMAGE:I = 0x1267

.field private static final REQ_PICK_MUSIC:I = 0x1269

.field private static final RES_STEPS:[I

.field static final SERVER:Z = false

.field static final SHOP:Z = true

.field static final SOCIAL:Z = true

.field private static final TEXT:I = -0x231b19

.field static final TG_CHANNEL_URL:Ljava/lang/String; = "https://t.me/stalker_mobile_official"

.field static final VK_URL:Ljava/lang/String; = "https://vk.ru/club242532755"

.field private static final WARN:I = -0x6596


# instance fields
.field private amberBmp:Landroid/graphics/Bitmap;

.field private arcWay:Landroid/widget/TextView;

.field private archiveCb:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field private autoplay:Z

.field private autoplayIntentUsed:Z

.field private autoplayPosted:Z

.field private backdrop:Lru/stalker/anomaly/ZoneBackdrop;

.field private bannerLine:Landroid/widget/TextView;

.field private betaLine:Landroid/widget/TextView;

.field private channelBadge:Lru/stalker/anomaly/CopWidgets$ChannelBadge;

.field private coopExtras:Landroid/os/Bundle;

.field private dirSearchedAt:J

.field private dirSearching:Z

.field private dirText:Landroid/widget/TextView;

.field private dlBar:Landroid/widget/ProgressBar;

.field private dlButton:Landroid/widget/TextView;

.field private dlDetail:Landroid/widget/TextView;

.field private dlError:Landroid/widget/TextView;

.field private dlHelp:Landroid/widget/TextView;

.field private dlStatus:Landroid/widget/TextView;

.field private dlWasRunning:Z

.field private donateBadge:Lru/stalker/anomaly/CopWidgets$DonateBadge;

.field private downloadPage:Landroid/view/View;

.field private forceUpdateDialog:Z

.field private foundDir:Ljava/io/File;

.field private fullerSearched:Z

.field private gameDir:Ljava/io/File;

.field private handedOff:Z

.field private home:Lru/stalker/anomaly/CsHome$Hud;

.field private hubArmed:Z

.field private hubAskedStorage:Z

.field private hubBackPage:Landroid/view/View;

.field private hubMode:Z

.field private hubPendingPage:Ljava/lang/String;

.field private hubStatus:Landroid/widget/TextView;

.field private hubSub:Ljava/lang/String;

.field private hubWatching:Z

.field private importingMusic:Z

.field private infoText:Landroid/widget/TextView;

.field private lastClock:Ljava/lang/String;

.field private lastUpdate:Lru/stalker/anomaly/UpdateChecker$Info;

.field private launchGuide:Landroid/app/AlertDialog;

.field private linkEdit:Landroid/widget/EditText;

.field private linkRow:Landroid/view/View;

.field private mainExtras:Landroid/view/View;

.field private mainPage:Landroid/view/View;

.field private me404At:J

.field private final menuTiles:[Landroid/widget/TextView;

.field private metalBmp:Landroid/graphics/Bitmap;

.field private modsPage:Landroid/view/View;

.field private modsUi:Lru/stalker/anomaly/ModsPage;

.field private mpPage:Landroid/view/View;

.field private mpUi:Lru/stalker/anomaly/MpLobby;

.field private musicTarget:Ljava/io/File;

.field private onlineBadge:Lru/stalker/anomaly/OnlineBadge;

.field private final onlinePoll:Ljava/lang/Runnable;

.field private p2pNote:Landroid/widget/TextView;

.field private p2pWay:Landroid/widget/TextView;

.field private pda:Lru/stalker/anomaly/CsHome$Hud;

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

.field private settingsUi:Lru/stalker/anomaly/SettingsPage;

.field private shopBalanceShown:Z

.field private shopPacksCheckedAt:J

.field private volatile shopPacksRunning:Z

.field private shopPage:Landroid/view/View;

.field private shopResume:Z

.field private shopTile:Lru/stalker/anomaly/CopWidgets$MenuTile;

.field private shopUi:Lru/stalker/anomaly/ShopPage;

.field private socialPage:Landroid/view/View;

.field private socialTile:Lru/stalker/anomaly/CopWidgets$SocialTile;

.field private socialUi:Lru/stalker/anomaly/SocialPage;

.field private starting:Z

.field private statusText:Landroid/widget/TextView;

.field private taglineText:Landroid/widget/TextView;

.field private testArgs:Ljava/lang/String;

.field private final ticker:Landroid/os/Handler;

.field private updateDialogShownNow:Z

.field private updateShown:Z

.field private walletTouched:Z


# direct methods
.method public static synthetic $r8$lambda$-B-8UJyKrf7CYzYZdQDiHtdvUrM(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->showMovedNotice()V

    return-void
.end method

.method public static synthetic $r8$lambda$BiEalTy8hcs0uOxLPw6jIk4JPWk(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->sendManual()V

    return-void
.end method

.method public static synthetic $r8$lambda$HubIrnFK3DtD56S9kR8lIc8y5-M(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method public static synthetic $r8$lambda$IhaibUkLX2vRFGGCzJ-5-je64io(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->googleUnlink()V

    return-void
.end method

.method public static synthetic $r8$lambda$LEWYLikUo2rcZwR0RweRN2-ojeE(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->askReportsConsent()V

    return-void
.end method

.method public static synthetic $r8$lambda$PnINPhyNEsPOUuuy5xyYAjATsQo(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->applyRemoteTexts()V

    return-void
.end method

.method public static synthetic $r8$lambda$Rhf272hKtXD2FKQLNJY7Vb9PSxk(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->googleOwnProfile()V

    return-void
.end method

.method public static synthetic $r8$lambda$ojkhJjstgKPiEg0SRNQi6UVLtek(Lru/stalker/anomaly/LauncherActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPlace(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetdownloadPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->downloadPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetgameDir(Lru/stalker/anomaly/LauncherActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethome(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/CsHome$Hud;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethubStatus(Lru/stalker/anomaly/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastUpdate(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/UpdateChecker$Info;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->lastUpdate:Lru/stalker/anomaly/UpdateChecker$Info;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmainPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmodsPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->modsPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmpPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->mpPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmpUi(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/MpLobby;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->mpUi:Lru/stalker/anomaly/MpLobby;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonlineBadge(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/OnlineBadge;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->onlineBadge:Lru/stalker/anomaly/OnlineBadge;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetplayMode(Lru/stalker/anomaly/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/LauncherActivity;->playMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetprefs(Lru/stalker/anomaly/LauncherActivity;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsettingsPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->settingsPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopUi(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/ShopPage;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsocialPage(Lru/stalker/anomaly/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsocialUi(Lru/stalker/anomaly/LauncherActivity;)Lru/stalker/anomaly/SocialPage;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstarting(Lru/stalker/anomaly/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstatusText(Lru/stalker/anomaly/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetticker(Lru/stalker/anomaly/LauncherActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/LauncherActivity;->ticker:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputarchiveCb(Lru/stalker/anomaly/LauncherActivity;Ljava/util/function/Consumer;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->archiveCb:Ljava/util/function/Consumer;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpickCb(Lru/stalker/anomaly/LauncherActivity;Ljava/util/function/Consumer;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    return-void
.end method

.method static bridge synthetic -$$Nest$maskDir(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->askDir()V

    return-void
.end method

.method static bridge synthetic -$$Nest$maskStorage(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->askStorage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbackToMain(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->backToMain()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseShop(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->closeShop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdownloadDir(Lru/stalker/anomaly/LauncherActivity;)Ljava/io/File;
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgameProcessAlive(Lru/stalker/anomaly/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->gameProcessAlive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgoogleSignIn(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->googleSignIn()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenGiftShop(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/LauncherActivity;->openGiftShop(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenOtherGame(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->openOtherGame(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenUrl(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpickMusic(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->pickMusic()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplay(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->play()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderHeight(Lru/stalker/anomaly/LauncherActivity;)I
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->renderHeight()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrenderSize(Lru/stalker/anomaly/LauncherActivity;I)[I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->renderSize(I)[I

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mscreenSize(Lru/stalker/anomaly/LauncherActivity;)[I
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->screenSize()[I

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$msetLanguage(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->setLanguage(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowFirstLaunchGuide(Lru/stalker/anomaly/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->showFirstLaunchGuide()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowLog(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->showLog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowPage(Lru/stalker/anomaly/LauncherActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowUpdateDialog(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/UpdateChecker$Info;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showUpdateDialog(Lru/stalker/anomaly/UpdateChecker$Info;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mslat(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartCoop(Lru/stalker/anomaly/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartModDownload(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/LauncherActivity;->startModDownload(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopDownload(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->stopDownload()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateDownload(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->updateDownload()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePda(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->updatePda()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mverifyArchives(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->verifyArchives()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetRES_STEPS()[I
    .locals 1

    sget-object v0, Lru/stalker/anomaly/LauncherActivity;->RES_STEPS:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    const/16 v0, 0x2d0

    const/16 v1, 0x384

    const/16 v2, 0x438

    const/4 v3, 0x0

    .line 120
    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/LauncherActivity;->HEIGHTS:[I

    const/4 v0, 0x1

    .line 129
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/LauncherActivity;->COND:Landroid/graphics/Typeface;

    .line 130
    invoke-static {v1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    const/16 v0, 0x10

    .line 164
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/anomaly/LauncherActivity;->RES_STEPS:[I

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

    const/4 v0, 0x4

    .line 139
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    .line 155
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->ticker:Landroid/os/Handler;

    .line 156
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$1;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LauncherActivity$1;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->poll:Ljava/lang/Runnable;

    .line 1472
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$4;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LauncherActivity$4;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    .line 1934
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->lastClock:Ljava/lang/String;

    return-void
.end method

.method private applyP2pWay()V
    .locals 9

    .line 2543
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->p2pWay:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 2544
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->p2pWay()Z

    move-result v0

    .line 2545
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->p2pWay:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->arcWay:Landroid/widget/TextView;

    filled-new-array {v1, v2}, [Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x2

    if-ge v3, v4, :cond_6

    aget-object v4, v1, v3

    .line 2546
    iget-object v5, p0, Lru/stalker/anomaly/LauncherActivity;->p2pWay:Landroid/widget/TextView;

    const/4 v6, 0x1

    if-ne v4, v5, :cond_1

    move v5, v6

    goto :goto_1

    :cond_1
    move v5, v2

    :goto_1
    if-ne v5, v0, :cond_2

    goto :goto_2

    :cond_2
    move v6, v2

    .line 2547
    :goto_2
    invoke-direct {p0, v6}, Lru/stalker/anomaly/LauncherActivity;->plate(Z)Lru/stalker/anomaly/PlateDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v6, :cond_3

    const v5, -0xe5e5ec

    goto :goto_3

    :cond_3
    const v5, -0x161d13

    .line 2548
    :goto_3
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz v6, :cond_4

    .line 2549
    invoke-direct {p0, v5}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v7

    goto :goto_4

    :cond_4
    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v7

    :goto_4
    int-to-float v7, v7

    invoke-direct {p0, v5}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    if-eqz v6, :cond_5

    const v6, 0x66e9c3fc

    goto :goto_5

    :cond_5
    const/high16 v6, -0x1000000

    :goto_5
    const/4 v8, 0x0

    invoke-virtual {v4, v7, v8, v5, v6}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2551
    :cond_6
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->linkRow:Landroid/view/View;

    if-eqz v0, :cond_7

    const/16 v2, 0x8

    :cond_7
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 2552
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->p2pNote:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    .line 2553
    const-string v0, "\u0418\u0433\u0440\u0430 \u043a\u0430\u0447\u0430\u0435\u0442\u0441\u044f \u0441\u0440\u0430\u0437\u0443 \u043e\u0442 \u0434\u0440\u0443\u0433\u0438\u0445 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0438 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430: \u0447\u0435\u043c \u0431\u043e\u043b\u044c\u0448\u0435 \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u0440\u044f\u0434\u043e\u043c, \u0442\u0435\u043c \u0431\u044b\u0441\u0442\u0440\u0435\u0435. 17,1 \u0413\u0411 \u2014 \u043f\u0430\u043f\u043a\u0430 db \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb 1.5.3 \u0443\u0436\u0435 \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u0430\u043d\u043d\u043e\u0439 (\u0430\u0440\u0445\u0438\u0432 \u043d\u0430 ModDB \u0432\u0435\u0441\u0438\u0442 9,7 \u0413\u0411 \u2014 \u043e\u043d \u0441\u0436\u0430\u0442, \u044d\u0442\u043e \u0442\u0430 \u0436\u0435 \u0438\u0433\u0440\u0430), \u043a\u0430\u0436\u0434\u044b\u0439 \u043a\u0443\u0441\u043e\u043a \u0441\u0432\u0435\u0440\u044f\u0435\u0442\u0441\u044f \u0441 \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u043e\u0439 \u0441\u0443\u043c\u043c\u043e\u0439. \u041f\u043e\u0441\u043b\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u0432\u0430\u0448 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0442\u043e\u0436\u0435 \u043f\u043e\u043c\u043e\u0433\u0430\u0435\u0442 \u0434\u0440\u0443\u0433\u0438\u043c (\u043f\u043e Wi-Fi, \u043f\u043e\u043a\u0430 \u043e\u0442\u043a\u0440\u044b\u0442 \u043b\u0430\u0443\u043d\u0447\u0435\u0440; \u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445)."

    goto :goto_6

    .line 2557
    :cond_8
    const-string v0, "\u0410\u0440\u0445\u0438\u0432 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f: \u0442\u044b\u0441\u044f\u0447\u0438 \u0437\u0430\u0433\u0440\u0443\u0437\u043e\u043a \u043f\u043e 9,7 \u0413\u0411 \u0437\u0430\u0431\u0438\u0432\u0430\u043b\u0438 \u043a\u0430\u043d\u0430\u043b, \u0438 \u0443 \u043c\u043d\u043e\u0433\u0438\u0445 \u043f\u0435\u0440\u0435\u0441\u0442\u0430\u0432\u0430\u043b \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0442\u044c\u0441\u044f \u0441\u0430\u0439\u0442. \u0418\u0433\u0440\u0443 \u0440\u0430\u0437\u0434\u0430\u044e\u0442 \u0441\u0430\u043c\u0438 \u0438\u0433\u0440\u043e\u043a\u0438 \u2014 \u00ab\u041e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432\u00bb. \u0421\u044e\u0434\u0430 \u2014 \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e: \u0430\u0440\u0445\u0438\u0432 .7z \u0438\u043b\u0438 .zip, \u043f\u0430\u043f\u043a\u0430 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435 \u0438\u043b\u0438 \u043d\u0430 \u0441\u0432\u043e\u0451\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0435."

    .line 2552
    :goto_6
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private applyRemoteTexts()V
    .locals 8

    const/4 v0, 0x0

    .line 2206
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2207
    :catch_0
    const-string v1, ""

    .line 2208
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->taglineText:Landroid/widget/TextView;

    if-eqz v2, :cond_0

    const-string v3, "main.tagline"

    const-string v4, "\u0420\u043e\u0434\u043d\u043e\u0439 \u043f\u043e\u0440\u0442 \u0434\u043b\u044f \u0410\u043d\u0434\u0440\u043e\u0438\u0434\u0430"

    invoke-static {p0, v3, v4}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2209
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->playMode:Z

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v2, :cond_1

    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-nez v2, :cond_1

    .line 2210
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->playButton:Landroid/widget/TextView;

    const-string v3, "main.play"

    const-string v4, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-static {p0, v3, v4}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2211
    :cond_1
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->shopTile:Lru/stalker/anomaly/CopWidgets$MenuTile;

    if-eqz v2, :cond_2

    .line 2212
    const-string v3, "main.shop"

    const-string v4, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d"

    invoke-static {p0, v3, v4}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/CopWidgets$MenuTile;->setLabel(Ljava/lang/String;)V

    .line 2213
    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->shopBalanceShown:Z

    if-nez v2, :cond_2

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->shopTile:Lru/stalker/anomaly/CopWidgets$MenuTile;

    const-string v3, "main.shop.note"

    const-string v4, "\u041e\u0440\u0443\u0436\u0438\u0435 \u00b7 \u0431\u0440\u043e\u043d\u044f"

    invoke-static {p0, v3, v4}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/CopWidgets$MenuTile;->setNote(Ljava/lang/String;)V

    .line 2216
    :cond_2
    const-string v2, "main.settings"

    const-string v3, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "main.mods"

    const-string v4, "\u041c\u043e\u0434\u044b"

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

    .line 2217
    :goto_1
    iget-object v4, p0, Lru/stalker/anomaly/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    array-length v5, v4

    if-ge v3, v5, :cond_4

    .line 2218
    aget-object v4, v4, v3

    if-eqz v4, :cond_3

    aget-object v5, v2, v3

    aget-object v6, v5, v0

    const/4 v7, 0x1

    aget-object v5, v5, v7

    invoke-static {p0, v6, v5}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2219
    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->donateBadge:Lru/stalker/anomaly/CopWidgets$DonateBadge;

    if-eqz v0, :cond_5

    .line 2220
    const-string v2, "main.donate.title"

    const-string v3, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u0430\u0442\u044c \u043f\u0440\u043e\u0435\u043a\u0442"

    invoke-static {p0, v2, v3}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "main.donate.sub"

    const-string v4, "\u043d\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0438 \u043d\u043e\u0432\u044b\u0435 \u043f\u043e\u0440\u0442\u044b"

    invoke-static {p0, v3, v4}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lru/stalker/anomaly/CopWidgets$DonateBadge;->setLines(Ljava/lang/String;Ljava/lang/String;)V

    .line 2221
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->channelBadge:Lru/stalker/anomaly/CopWidgets$ChannelBadge;

    if-eqz v0, :cond_6

    .line 2222
    const-string v2, "main.channel.title"

    const-string v3, "\u041d\u043e\u0432\u043e\u0441\u0442\u0438 \u0438 \u0432\u0435\u0440\u0441\u0438\u0438"

    invoke-static {p0, v2, v3}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "main.channel.sub"

    const-string v4, "\u043a\u0430\u043d\u0430\u043b \u0432 \u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c\u0435"

    invoke-static {p0, v3, v4}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lru/stalker/anomaly/CopWidgets$ChannelBadge;->setLines(Ljava/lang/String;Ljava/lang/String;)V

    .line 2223
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->tag:Landroid/widget/TextView;

    const-string v2, "main.pda.tag"

    const-string v3, "\u041a\u041f\u041a \u00b7 \u0441\u0432\u044f\u0437\u044c \u0441 \u0417\u043e\u043d\u043e\u0439"

    invoke-static {p0, v2, v3}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2224
    :cond_7
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->betaLine:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->updateShown:Z

    if-nez v2, :cond_8

    .line 2225
    const-string v2, "main.beta"

    const-string v3, "\u0412\u0435\u0440\u0441\u0438\u044f {version} \u00b7 \u0431\u0435\u0442\u0430"

    invoke-static {p0, v2, v3}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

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

    .line 2727
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2728
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {}, Lru/stalker/anomaly/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Download/S.T.A.L.K.E.R. Anomaly"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2729
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041f\u0430\u043f\u043a\u0430 \u0441 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0435\u0439\u00bb"

    .line 2730
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2731
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda42;

    invoke-direct {v2, p0, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda42;-><init>(Lru/stalker/anomaly/LauncherActivity;Landroid/widget/EditText;)V

    .line 2732
    const-string v0, "OK"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    .line 2743
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2744
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private askNotificationsOnce()V
    .locals 3

    .line 448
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

    .line 449
    :cond_0
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 450
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 451
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private askReportsConsent()V
    .locals 5

    .line 976
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/anomaly/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 977
    :cond_0
    const-string v0, "Stalker Mobile \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0430 \u0441\u0442\u0430\u0434\u0438\u0438 \u0431\u0435\u0442\u0430-\u0442\u0435\u0441\u0442\u0430. \u041f\u043e\u0440\u0442 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d \u043d\u0430 \u043d\u0435\u043c\u043d\u043e\u0433\u0438\u0445 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445, \u0438 \u043d\u0430 \u0434\u0440\u0443\u0433\u0438\u0445 \u043c\u043e\u0434\u0435\u043b\u044f\u0445 \u0438\u0433\u0440\u0430 \u043c\u043e\u0436\u0435\u0442 \u0432\u044b\u043b\u0435\u0442\u0430\u0442\u044c. \u0418\u0441\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u044d\u0442\u043e \u043c\u043e\u0436\u043d\u043e, \u0442\u043e\u043b\u044c\u043a\u043e \u0443\u0432\u0438\u0434\u0435\u0432, \u0447\u0442\u043e \u0438\u043c\u0435\u043d\u043d\u043e \u0441\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c \u043d\u0430 \u0432\u0430\u0448\u0435\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435.\n\n\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0443 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443 \u043e\u0442\u0447\u0451\u0442 \u043f\u043e\u0441\u043b\u0435 \u043d\u0435\u0443\u0434\u0430\u0447\u043d\u043e\u0433\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430:\n\u2022 \u0442\u0435\u043a\u0441\u0442 \u043e\u0448\u0438\u0431\u043a\u0438 \u0438 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u0436\u0443\u0440\u043d\u0430\u043b\u0430 \u0434\u0432\u0438\u0436\u043a\u0430;\n\u2022 \u043c\u043e\u0434\u0435\u043b\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430, \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f, \u0432\u0435\u0440\u0441\u0438\u044e Android \u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430, \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430;\n\u2022 \u0438\u043c\u0435\u043d\u0430 \u0438 \u0440\u0430\u0437\u043c\u0435\u0440\u044b \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u0438\u0433\u0440\u044b.\n\u0418 \u043e\u0434\u0438\u043d \u0440\u0430\u0437 \u043d\u0430 \u043a\u0430\u0436\u0434\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e \u2014 \u043a\u043e\u0440\u043e\u0442\u043a\u0443\u044e \u043e\u0442\u043c\u0435\u0442\u043a\u0443, \u0447\u0442\u043e \u0438\u0433\u0440\u0430 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u043b\u0430\u0441\u044c, \u0447\u0442\u043e\u0431\u044b \u0437\u043d\u0430\u0442\u044c, \u043d\u0430 \u043a\u0430\u043a\u0438\u0445 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445 \u0432\u0441\u0451 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442.\n\n\u0412 \u043e\u0442\u0447\u0451\u0442\u0430\u0445 \u043d\u0435\u0442 \u043b\u0438\u0447\u043d\u044b\u0445 \u0434\u0430\u043d\u043d\u044b\u0445, \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u043e\u0432, \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u0433\u0440\u044b \u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439. \u041e\u043d\u0438 \u0445\u0440\u0430\u043d\u044f\u0442\u0441\u044f \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 stalker-mobile.ru \u043d\u0435 \u0434\u043e\u043b\u044c\u0448\u0435 90 \u0434\u043d\u0435\u0439 \u0438 \u043d\u0443\u0436\u043d\u044b \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u0438\u0441\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f \u043e\u0448\u0438\u0431\u043e\u043a. \u0420\u0435\u0448\u0435\u043d\u0438\u0435 \u043c\u043e\u0436\u043d\u043e \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445."

    const v1, -0x231b19

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v0, v2, v1}, Lru/stalker/anomaly/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41a00000    # 20.0f

    .line 986
    invoke-direct {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v2, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 987
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 988
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 989
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u041f\u043e\u043c\u043e\u0433\u0438\u0442\u0435 \u0441 \u0431\u0435\u0442\u0430-\u0442\u0435\u0441\u0442\u043e\u043c"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 990
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 991
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda91;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda91;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    .line 992
    const-string v2, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u043e\u0442\u0447\u0451\u0442\u044b"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda92;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda92;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    .line 997
    const-string v2, "\u041d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1002
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method private askStorage()V
    .locals 6

    .line 1351
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    const-string v3, "package:"

    if-lt v0, v1, :cond_0

    .line 1353
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1356
    :catch_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 1358
    :catch_1
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1361
    :cond_0
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v4, "storage_asked"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    if-eqz v0, :cond_1

    .line 1362
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1365
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :goto_0
    return-void

    .line 1368
    :cond_1
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1369
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lru/stalker/anomaly/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private static attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V
    .locals 16

    move-object/from16 v0, p0

    .line 1171
    invoke-static/range {p1 .. p1}, Lru/stalker/anomaly/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 1173
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "early.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1174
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

    invoke-static {v2, v6}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1175
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "openal.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1176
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

    invoke-static {v2, v6}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1177
    :cond_1
    new-instance v2, Ljava/io/File;

    const-string v3, "activity.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1178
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

    invoke-static {v2, v7}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1180
    :cond_2
    new-instance v2, Ljava/io/File;

    const-string v3, "frame_trace.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1181
    new-instance v3, Ljava/io/File;

    const-string v7, "hang.txt"

    invoke-direct {v3, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1182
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

    invoke-static {v3, v7}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_3
    move-object v3, v8

    .line 1183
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

    .line 1184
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
    invoke-static {v2, v10, v6}, Lru/stalker/anomaly/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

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

    .line 1186
    invoke-virtual {v0, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1187
    :cond_6
    :goto_2
    new-instance v2, Ljava/io/File;

    const-string v3, "signals.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1188
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    sub-long v13, p2, v4

    cmp-long v3, v11, v13

    if-ltz v3, :cond_7

    const-string v3, "signals"

    invoke-static {v2, v10}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1190
    :cond_7
    new-instance v2, Ljava/io/File;

    const-string v3, "stages.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1191
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    sub-long v12, p2, v4

    cmp-long v3, v10, v12

    if-ltz v3, :cond_8

    const-string v3, "stages"

    invoke-static {v2, v6, v6}, Lru/stalker/anomaly/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1192
    :cond_8
    new-instance v2, Ljava/io/File;

    const-string v3, "perf.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1193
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

    invoke-static {v2, v6}, Lru/stalker/anomaly/CrashReporter;->readPerf(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1194
    :cond_9
    new-instance v2, Ljava/io/File;

    const-string v3, "telemetry.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1195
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

    invoke-static {v2, v3, v4}, Lru/stalker/anomaly/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1197
    :cond_a
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    invoke-static/range {p1 .. p1}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const-string v4, "appdata"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v3, "user.ltx"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1198
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_b

    const/high16 v2, 0x10000

    invoke-static {v1, v2}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v8

    :cond_b
    if-eqz v8, :cond_f

    .line 1200
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1201
    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_e

    aget-object v5, v2, v4

    .line 1202
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1203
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

    .line 1204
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

    .line 1205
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

    .line 1206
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

    .line 1207
    :cond_c
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_3

    .line 1209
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

    .line 1327
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->audioFallback()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 1330
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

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

    .line 1329
    :cond_1
    const-string v0, "null"

    return-object v0

    .line 1328
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback_drivers"

    const-string v2, "opensl,null"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private audioFallback()I
    .locals 3

    .line 1322
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback_ver"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->versionCode()I

    move-result v1

    if-eq v0, v1, :cond_0

    return v2

    .line 1323
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private backToMain()V
    .locals 1

    .line 597
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->finish()V

    return-void

    .line 598
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method private buildDownloadPage()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 2402
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 2403
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, -0x37f4f4f8

    .line 2404
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 2405
    invoke-direct {v0, v3}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v1, v3, v5, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2407
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 2408
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 2409
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2410
    const-string v8, "\u0417\u0410\u0413\u0420\u0423\u0417\u041a\u0410 \u0418\u0413\u0420\u042b"

    const/high16 v9, 0x41c00000    # 24.0f

    const v10, -0x161d13

    invoke-direct {v0, v8, v9, v10}, Lru/stalker/anomaly/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    .line 2411
    sget-object v9, Lru/stalker/anomaly/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v9, 0x3e0f5c29    # 0.14f

    .line 2412
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2413
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2414
    const-string v8, "\u0421 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430"

    const/high16 v9, 0x42180000    # 38.0f

    invoke-direct {v0, v8, v5, v9}, Lru/stalker/anomaly/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v13, 0x41600000    # 14.0f

    .line 2415
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2416
    new-instance v14, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda72;

    invoke-direct {v14, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda72;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2417
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x432a0000    # 170.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v15

    invoke-direct {v14, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2418
    const-string v8, "\u041d\u0430\u0437\u0430\u0434"

    invoke-direct {v0, v8, v5, v9}, Lru/stalker/anomaly/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    .line 2419
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2420
    new-instance v9, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda73;

    invoke-direct {v9, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda73;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2421
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x43160000    # 150.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v14

    invoke-direct {v9, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2422
    invoke-direct {v0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v14

    iput v14, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2423
    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2424
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2426
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2427
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2428
    invoke-direct {v0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v3, v5, v8, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2429
    new-instance v8, Lru/stalker/anomaly/SocialViews$Scroll;

    invoke-direct {v8, v0}, Lru/stalker/anomaly/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    .line 2430
    invoke-virtual {v8, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2431
    invoke-virtual {v8, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2432
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v9, v14, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2434
    const-string v8, "\u041e\u0442\u043a\u0443\u0434\u0430 \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0433\u0440\u0443"

    invoke-direct {v0, v3, v8}, Lru/stalker/anomaly/LauncherActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 2435
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2436
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2437
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2438
    const-string v15, "\u041e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432"

    const/high16 v14, 0x42200000    # 40.0f

    invoke-direct {v0, v15, v5, v14}, Lru/stalker/anomaly/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v15

    iput-object v15, v0, Lru/stalker/anomaly/LauncherActivity;->p2pWay:Landroid/widget/TextView;

    .line 2439
    invoke-virtual {v15, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2440
    iget-object v15, v0, Lru/stalker/anomaly/LauncherActivity;->p2pWay:Landroid/widget/TextView;

    new-instance v7, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda74;

    invoke-direct {v7, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda74;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v15, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2441
    iget-object v7, v0, Lru/stalker/anomaly/LauncherActivity;->p2pWay:Landroid/widget/TextView;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v7, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2442
    const-string v7, "\u0421\u0432\u043e\u044f \u0441\u0441\u044b\u043b\u043a\u0430"

    invoke-direct {v0, v7, v5, v14}, Lru/stalker/anomaly/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lru/stalker/anomaly/LauncherActivity;->arcWay:Landroid/widget/TextView;

    .line 2443
    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2444
    iget-object v7, v0, Lru/stalker/anomaly/LauncherActivity;->arcWay:Landroid/widget/TextView;

    new-instance v15, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda75;

    invoke-direct {v15, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda75;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2445
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2446
    invoke-direct {v0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v15

    iput v15, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2447
    iget-object v15, v0, Lru/stalker/anomaly/LauncherActivity;->arcWay:Landroid/widget/TextView;

    invoke-virtual {v9, v15, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v7, 0x6

    .line 2448
    invoke-direct {v0, v7}, Lru/stalker/anomaly/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v8, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v9, 0x41480000    # 12.5f

    .line 2449
    const-string v15, ""

    invoke-direct {v0, v15, v9, v10}, Lru/stalker/anomaly/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/anomaly/LauncherActivity;->p2pNote:Landroid/widget/TextView;

    const v10, 0x3f8ccccd    # 1.1f

    const/4 v4, 0x0

    .line 2450
    invoke-virtual {v9, v4, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2451
    iget-object v9, v0, Lru/stalker/anomaly/LauncherActivity;->p2pNote:Landroid/widget/TextView;

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2452
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2453
    iput-object v9, v0, Lru/stalker/anomaly/LauncherActivity;->linkRow:Landroid/view/View;

    .line 2454
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2455
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2456
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    .line 2457
    invoke-virtual {v10, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2458
    iget-object v10, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/16 v4, 0x11

    invoke-virtual {v10, v4}, Landroid/widget/EditText;->setInputType(I)V

    .line 2459
    iget-object v4, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const v10, 0x10000002

    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 2460
    iget-object v4, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    new-instance v10, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda76;

    invoke-direct {v10, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda76;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 2461
    iget-object v4, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v10, "dl_link"

    invoke-interface {v4, v10, v15}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 2462
    iget-object v10, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const-string v2, "https://stalker-mobile.ru/files/anomaly/Anomaly-1.5.3-Full.2.7z"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move-object v4, v15

    :cond_0
    invoke-virtual {v10, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2463
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const-string v4, "\u0421\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b: .7z, .zip, \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a"

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2464
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const v4, -0x231b19

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2465
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const v10, -0x72655f

    invoke-virtual {v2, v10}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 2466
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    sget-object v10, Lru/stalker/anomaly/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, v10}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2467
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/high16 v10, 0x41700000    # 15.0f

    invoke-virtual {v2, v10}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2468
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v10, -0x33f4f4f8    # -3.6449312E7f

    .line 2469
    invoke-virtual {v2, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2470
    invoke-direct {v0, v12}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v10

    const v4, -0xa5a7b8

    invoke-virtual {v2, v10, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v10, 0x40800000    # 4.0f

    move/from16 v16, v4

    .line 2471
    invoke-direct {v0, v10}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2472
    iget-object v4, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2473
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v11

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v10

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v4

    invoke-virtual {v2, v6, v11, v10, v4}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2474
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42280000    # 42.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v6

    invoke-direct {v4, v5, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2475
    const-string v2, "\u0412\u0441\u0442\u0430\u0432\u0438\u0442\u044c"

    invoke-direct {v0, v2, v5, v14}, Lru/stalker/anomaly/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    .line 2476
    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2477
    invoke-direct {v0, v13}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v4

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v13}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v7

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v10

    invoke-virtual {v2, v4, v6, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2478
    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda77;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda77;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2479
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v4, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 2480
    invoke-direct {v0, v6}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2481
    invoke-virtual {v9, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x6

    .line 2482
    invoke-direct {v0, v2}, Lru/stalker/anomaly/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v8, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2484
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2485
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 2486
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2487
    const-string v4, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const/high16 v6, 0x42380000    # 46.0f

    const/4 v7, 0x1

    invoke-direct {v0, v4, v7, v6}, Lru/stalker/anomaly/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/LauncherActivity;->dlButton:Landroid/widget/TextView;

    const/high16 v6, 0x41900000    # 18.0f

    .line 2488
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2489
    iget-object v4, v0, Lru/stalker/anomaly/LauncherActivity;->dlButton:Landroid/widget/TextView;

    new-instance v6, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda78;

    invoke-direct {v6, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda78;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2490
    iget-object v4, v0, Lru/stalker/anomaly/LauncherActivity;->dlButton:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x435c0000    # 220.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v7

    const/4 v9, -0x2

    invoke-direct {v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2491
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 2492
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2493
    new-instance v6, Landroid/widget/ProgressBar;

    const/4 v7, 0x0

    const v9, 0x1010078

    invoke-direct {v6, v0, v7, v9}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const/16 v7, 0x3e8

    .line 2494
    invoke-virtual {v6, v7}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 2495
    iget-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const v7, -0x267fc9

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 2496
    iget-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const v7, -0x267fc9

    invoke-static {v7}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    .line 2497
    iget-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-static/range {v16 .. v16}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 2498
    iget-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v9

    const/4 v10, -0x1

    invoke-direct {v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41500000    # 13.0f

    const v7, -0x161d13

    .line 2499
    invoke-direct {v0, v15, v6, v7}, Lru/stalker/anomaly/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    const/4 v7, 0x2

    .line 2500
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2501
    iget-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2502
    iget-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    invoke-direct {v0, v7}, Lru/stalker/anomaly/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41400000    # 12.0f

    const v9, -0x231b19

    .line 2503
    invoke-direct {v0, v15, v6, v9}, Lru/stalker/anomaly/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    const/4 v9, 0x1

    .line 2504
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2505
    iget-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2506
    iget-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2507
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v6, v5, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2508
    invoke-direct {v0, v13}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2509
    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x8

    .line 2510
    invoke-direct {v0, v4}, Lru/stalker/anomaly/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41500000    # 13.0f

    const/16 v5, -0x6596

    .line 2511
    invoke-direct {v0, v15, v2, v5}, Lru/stalker/anomaly/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->dlError:Landroid/widget/TextView;

    .line 2512
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2513
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->dlError:Landroid/widget/TextView;

    const/4 v5, 0x6

    invoke-direct {v0, v5}, Lru/stalker/anomaly/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41400000    # 12.0f

    const v5, -0x72655f

    .line 2515
    invoke-direct {v0, v15, v2, v5}, Lru/stalker/anomaly/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    const/high16 v5, 0x40000000    # 2.0f

    .line 2516
    invoke-direct {v0, v5}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v0, v12}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v8, -0x1000000

    const/4 v9, 0x0

    invoke-virtual {v2, v5, v9, v6, v8}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 2517
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    invoke-direct {v0, v4}, Lru/stalker/anomaly/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2518
    invoke-direct {v0}, Lru/stalker/anomaly/LauncherActivity;->applyP2pWay()V

    .line 2519
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    return-object v1
.end method

.method private buildMainPage()Landroid/view/View;
    .locals 9

    .line 2100
    new-instance v1, Lru/stalker/anomaly/CsHome$Hud;

    invoke-direct {v1}, Lru/stalker/anomaly/CsHome$Hud;-><init>()V

    .line 2101
    new-instance v2, Lru/stalker/anomaly/LauncherActivity$10;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/LauncherActivity$10;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const v7, 0x7f010072

    const-string v8, "ru.stalker.cop"

    const-string v3, "\u0422\u0435\u043d\u044c \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f"

    const v4, 0x7f010073

    const-string v5, "ru.stalker.soc"

    const-string v6, "\u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438"

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lru/stalker/anomaly/CsHome;->build(Landroid/content/Context;Lru/stalker/anomaly/CsHome$Hud;Lru/stalker/anomaly/CsHome$Actions;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 2140
    iput-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    .line 2141
    iput-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    .line 2142
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->lang:Lru/stalker/anomaly/CsHome$LangToggle;

    iget-object v4, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v5, "game_lang"

    const-string v6, "rus"

    invoke-interface {v4, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/CsHome$LangToggle;->setLang(Ljava/lang/String;)V

    .line 2143
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->soc:Lru/stalker/anomaly/CsHome$GameCard;

    const-string v4, "ru.stalker.soc"

    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->isInstalled(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "\u0418\u0433\u0440\u0430\u0442\u044c"

    const-string v6, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    if-eqz v4, :cond_0

    move-object v4, v5

    goto :goto_0

    :cond_0
    move-object v4, v6

    :goto_0
    invoke-virtual {v3, v4}, Lru/stalker/anomaly/CsHome$GameCard;->setNote(Ljava/lang/String;)V

    .line 2144
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->cop:Lru/stalker/anomaly/CsHome$GameCard;

    const-string v4, "ru.stalker.cop"

    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->isInstalled(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move-object v5, v6

    :goto_1
    invoke-virtual {v3, v5}, Lru/stalker/anomaly/CsHome$GameCard;->setNote(Ljava/lang/String;)V

    .line 2145
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->play:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->playButton:Landroid/widget/TextView;

    .line 2146
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->permButton:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->permButton:Landroid/widget/TextView;

    .line 2147
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->perm:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->permText:Landroid/widget/TextView;

    .line 2148
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->status:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    .line 2149
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->info:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->infoText:Landroid/widget/TextView;

    .line 2150
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->tagline:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->taglineText:Landroid/widget/TextView;

    .line 2151
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->banner:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    .line 2152
    iget-object v3, v1, Lru/stalker/anomaly/CsHome$Hud;->beta:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->betaLine:Landroid/widget/TextView;

    .line 2153
    iget-object v1, v1, Lru/stalker/anomaly/CsHome$Hud;->menu:[Landroid/widget/TextView;

    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    array-length v4, v3

    const/4 v5, 0x0

    invoke-static {v1, v5, v3, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2154
    iget-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$11;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/LauncherActivity$11;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-object v2
.end method

.method private buildUi()Landroid/view/View;
    .locals 12

    .line 1748
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v1, -0xf8f7f6

    .line 1749
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1750
    new-instance v1, Lru/stalker/anomaly/ZoneBackdrop;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/ZoneBackdrop;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->backdrop:Lru/stalker/anomaly/ZoneBackdrop;

    .line 1751
    const-string v1, "anomaly"

    invoke-static {p0, v1}, Lru/stalker/hub/Skin;->backdrop(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1753
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 1754
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v2, 0x43a50000    # 330.0f

    .line 1755
    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x43eb0000    # 470.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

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

    .line 1756
    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x44430000    # 780.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v4

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1758
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->buildMainPage()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    .line 1759
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1760
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->backdrop:Lru/stalker/anomaly/ZoneBackdrop;

    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda67;

    invoke-direct {v4, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda67;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v2, v4}, Lru/stalker/anomaly/ZoneBackdrop;->setListener(Lru/stalker/anomaly/ZoneBackdrop$Listener;)V

    .line 1763
    new-instance v2, Lru/stalker/anomaly/SettingsPage;

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->settingsHost()Lru/stalker/anomaly/SettingsPage$Host;

    move-result-object v4

    invoke-direct {v2, p0, v4}, Lru/stalker/anomaly/SettingsPage;-><init>(Landroid/content/Context;Lru/stalker/anomaly/SettingsPage$Host;)V

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->settingsUi:Lru/stalker/anomaly/SettingsPage;

    .line 1764
    iget-object v2, v2, Lru/stalker/anomaly/SettingsPage;->dirText:Landroid/widget/TextView;

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dirText:Landroid/widget/TextView;

    .line 1765
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->settingsUi:Lru/stalker/anomaly/SettingsPage;

    invoke-virtual {v2}, Lru/stalker/anomaly/SettingsPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->settingsPage:Landroid/view/View;

    const/16 v4, 0x8

    .line 1766
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1767
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->settingsPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1770
    new-instance v2, Lru/stalker/anomaly/ModsPage;

    new-instance v5, Lru/stalker/anomaly/LauncherActivity$6;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/LauncherActivity$6;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/anomaly/ModsPage;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ModsPage$Host;)V

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->modsUi:Lru/stalker/anomaly/ModsPage;

    .line 1795
    invoke-virtual {v2}, Lru/stalker/anomaly/ModsPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->modsPage:Landroid/view/View;

    .line 1796
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1797
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->modsPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1800
    new-instance v2, Lru/stalker/anomaly/ShopPage;

    new-instance v5, Lru/stalker/anomaly/LauncherActivity$7;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/LauncherActivity$7;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/anomaly/ShopPage;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ShopPage$Host;)V

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    .line 1810
    invoke-virtual {v2}, Lru/stalker/anomaly/ShopPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    .line 1811
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1812
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1815
    new-instance v2, Lru/stalker/anomaly/SocialPage;

    new-instance v5, Lru/stalker/anomaly/LauncherActivity$8;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/LauncherActivity$8;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/anomaly/SocialPage;-><init>(Landroid/content/Context;Lru/stalker/anomaly/SocialPage$Host;)V

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    .line 1834
    invoke-virtual {v2}, Lru/stalker/anomaly/SocialPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    .line 1835
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1836
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1839
    new-instance v2, Lru/stalker/anomaly/MpLobby;

    new-instance v5, Lru/stalker/anomaly/LauncherActivity$9;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/LauncherActivity$9;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {v2, p0, v5, v6}, Lru/stalker/anomaly/MpLobby;-><init>(Landroid/content/Context;Lru/stalker/anomaly/MpLobby$Host;Landroid/content/SharedPreferences;)V

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->mpUi:Lru/stalker/anomaly/MpLobby;

    .line 1848
    invoke-virtual {v2}, Lru/stalker/anomaly/MpLobby;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->mpPage:Landroid/view/View;

    .line 1849
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1850
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->mpPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1852
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 1853
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1854
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1855
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, -0x66f4f4f8

    const v10, -0x1ff4f4f8

    const v11, 0xb0b08

    filled-new-array {v11, v9, v10}, [I

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1857
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42600000    # 56.0f

    invoke-direct {p0, v8}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v9

    invoke-direct {v7, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1858
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->buildDownloadPage()Landroid/view/View;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v5, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1859
    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->downloadPage:Landroid/view/View;

    .line 1860
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1861
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->downloadPage:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v8}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v6

    add-int/2addr v1, v6

    const v6, 0x800005

    invoke-direct {v4, v1, v3, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1864
    new-instance v1, Lru/stalker/anomaly/OnlineBadge;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/OnlineBadge;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->onlineBadge:Lru/stalker/anomaly/OnlineBadge;

    .line 1865
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const v3, 0x800033

    invoke-direct {v1, v2, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41d00000    # 26.0f

    .line 1866
    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v2, 0x41900000    # 18.0f

    .line 1867
    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1872
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1873
    :catch_0
    const-string v1, ""

    .line 1874
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->betaLine:Landroid/widget/TextView;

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

.method private checkShopPacks()V
    .locals 6

    .line 2273
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopPacksRunning:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2274
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 2275
    iget-wide v2, p0, Lru/stalker/anomaly/LauncherActivity;->shopPacksCheckedAt:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_1

    sub-long v2, v0, v2

    const-wide/32 v4, 0x493e0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    goto :goto_0

    .line 2276
    :cond_1
    iput-wide v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopPacksCheckedAt:J

    .line 2277
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2278
    invoke-static {p0}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 2279
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda65;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda65;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "shop-packs"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2284
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_0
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

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->insideCloner(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 913
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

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

    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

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

    .line 741
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage;->giftMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 742
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/anomaly/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/anomaly/ShopPage$GiftSender;)V

    .line 743
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 745
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->backToMain()V

    return-void
.end method

.method static closedByUser(Ljava/lang/String;)Z
    .locals 1

    .line 1277
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1278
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

.method private coopSocialTest(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 2859
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "coop-social-test"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2895
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private copyMusic(Ljava/io/File;Landroid/net/Uri;)V
    .locals 2

    .line 1726
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    const/4 v1, 0x1

    if-nez v0, :cond_1

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-virtual {p1, v0}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1730
    :cond_0
    iput-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->importingMusic:Z

    .line 1731
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda43;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/io/File;Landroid/net/Uri;)V

    const-string p1, "import-anomaly-music"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1744
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void

    .line 1727
    :cond_1
    :goto_0
    const-string p1, "\u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u0438 \u0441\u043d\u043e\u0432\u0430 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0437\u0430\u043f\u0438\u0441\u044c \u0438\u0437 \u0435\u0451 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a."

    invoke-static {p0, p1, v1}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private dialog()Landroid/app/AlertDialog$Builder;
    .locals 2

    .line 2707
    new-instance v0, Lru/stalker/anomaly/Lang$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Lru/stalker/anomaly/Lang$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method private dialogsReady()Z
    .locals 1

    .line 333
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/anomaly/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v0

    return v0
.end method

.method private downloadDir()Ljava/io/File;
    .locals 3

    .line 2398
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lru/stalker/anomaly/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    const-string v2, "Download/S.T.A.L.K.E.R. Anomaly"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private dp(F)I
    .locals 2

    .line 1528
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getResources()Landroid/content/res/Resources;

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

    .line 800
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 802
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_1

    aget-object v4, v0, v1

    .line 803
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

    .line 1110
    :cond_0
    const-string v1, "OpenXRay STALL: no frame progress"

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    .line 1111
    const-string v2, "OpenXRay STALL ended"

    invoke-virtual {p0, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p0

    if-le v1, p0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    return v0
.end method

.method static failedScript(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1287
    const-string v0, "Main menu was not created"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 1288
    const-string v1, "([A-Za-z0-9_.\\-]+\\.script):(\\d+):"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    if-ltz v0, :cond_0

    .line 1289
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 1290
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v0

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \u0441\u0442\u0440\u043e\u043a\u0430 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private fetchShopPacks(Ljava/io/File;Lorg/json/JSONArray;)V
    .locals 4

    .line 2327
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2328
    iget-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->shopPacksRunning:Z

    if-nez v1, :cond_3

    if-nez v0, :cond_0

    goto :goto_1

    .line 2329
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/ShopPacks;->known(Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    invoke-static {v0, p1, p2}, Lru/stalker/anomaly/ShopPacks;->needed(Ljava/io/File;Ljava/util/List;Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p1

    .line 2330
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_1

    goto :goto_1

    :cond_1
    const/4 p2, 0x1

    .line 2331
    iput-boolean p2, p0, Lru/stalker/anomaly/LauncherActivity;->shopPacksRunning:Z

    const/4 p2, 0x0

    .line 2333
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :catch_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ShopPacks$Pack;

    .line 2334
    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda44;

    invoke-direct {v2, p0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda44;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/ShopPacks$Pack;)V

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2336
    :try_start_1
    new-instance v2, Lru/stalker/anomaly/LauncherActivity$13;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/LauncherActivity$13;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p0, v0, v1, v2, v3}, Lru/stalker/anomaly/ShopPacks;->ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;Lru/stalker/anomaly/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 2340
    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda45;

    invoke-direct {v2, p0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda45;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/ShopPacks$Pack;)V

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2346
    :cond_2
    iput-boolean p2, p0, Lru/stalker/anomaly/LauncherActivity;->shopPacksRunning:Z

    goto :goto_1

    :catchall_0
    move-exception p1

    iput-boolean p2, p0, Lru/stalker/anomaly/LauncherActivity;->shopPacksRunning:Z

    .line 2347
    throw p1

    :cond_3
    :goto_1
    return-void
.end method

.method private fillPda(I)V
    .locals 9

    .line 2183
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    if-nez v0, :cond_0

    return-void

    .line 2184
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "gpu_renderer"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->shortGpu(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2185
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "\u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u0441\u044f \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435"

    .line 2186
    :cond_1
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 2187
    const-string v3, "activity"

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/ActivityManager;

    invoke-virtual {v3, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 2190
    iget-wide v3, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide v5, 0xce400000L

    cmp-long v3, v3, v5

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-gez v3, :cond_2

    move v3, v4

    goto :goto_0

    :cond_2
    move v3, v5

    .line 2191
    :goto_0
    iget-wide v6, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    invoke-static {v6, v7}, Lru/stalker/anomaly/LauncherActivity;->marketedRam(J)Ljava/lang/String;

    move-result-object v1

    if-eqz v3, :cond_3

    const-string v2, " \u00b7 \u043c\u0430\u043b\u043e, \u0438\u0433\u0440\u0430 \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0442\u044c\u0441\u044f"

    :cond_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0413\u0411"

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2192
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v2, :cond_4

    const-string v2, "\u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430"

    goto :goto_1

    :cond_4
    sget v2, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    const-string v6, " \u0438\u0437 "

    if-lt p1, v2, :cond_5

    sget v2, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u00b7 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0430\u0440\u0445\u0438\u0432\u043e\u0432"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1

    .line 2193
    :cond_5
    sget v2, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u043d\u0435\u043f\u043e\u043b\u043d\u0430\u044f \u00b7 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2194
    :goto_1
    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    const-string v7, "FFFF6A55"

    if-eqz v6, :cond_7

    sget v6, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    if-ge p1, v6, :cond_6

    goto :goto_2

    :cond_6
    const-string p1, "FF8BE07A"

    goto :goto_3

    :cond_7
    :goto_2
    move-object p1, v7

    .line 2195
    :goto_3
    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    const-string v8, "\u0418\u0413\u0420\u0410"

    filled-new-array {v8, v2, p1}, [Ljava/lang/String;

    move-result-object p1

    const-string v2, "\u0412\u0418\u0414\u0415\u041e\u0427\u0418\u041f"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    .line 2198
    const-string v2, "\u041f\u0410\u041c\u042f\u0422\u042c"

    const/4 v8, 0x2

    if-eqz v3, :cond_8

    const/4 v3, 0x3

    new-array v3, v3, [Ljava/lang/String;

    aput-object v2, v3, v5

    aput-object v1, v3, v4

    aput-object v7, v3, v8

    goto :goto_4

    :cond_8
    new-array v3, v8, [Ljava/lang/String;

    aput-object v2, v3, v5

    aput-object v1, v3, v4

    .line 2199
    :goto_4
    invoke-static {p0}, Lru/stalker/anomaly/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u041f\u041e\u0420\u0422"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {p1, v0, v3, v1}, [[Ljava/lang/String;

    move-result-object p1

    .line 2195
    invoke-virtual {v6, p1}, Lru/stalker/anomaly/CsHome$Hud;->setRows([[Ljava/lang/String;)V

    return-void
.end method

.method private firstStartNotice()Z
    .locals 7

    .line 3165
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "menu_seen"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "first_start_notice"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_1

    .line 3166
    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v4}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    const-string v5, "appdata"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "savedgames"

    invoke-direct {v0, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 3167
    invoke-virtual {v0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    const/4 v3, 0x1

    if-eqz v0, :cond_1

    .line 3168
    array-length v0, v0

    if-lez v0, :cond_1

    .line 3169
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return v2

    .line 3172
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_2

    return v3

    .line 3174
    :cond_2
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->limitedRam()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "low_ram_guide_seen"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_3

    move v2, v3

    .line 3175
    :cond_3
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a"

    .line 3176
    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u0434\u043e\u043b\u0433\u0438\u0439: \u0438\u0433\u0440\u0430 \u0433\u043e\u0442\u043e\u0432\u0438\u0442 \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u044b \u0438 \u0434\u0430\u043d\u043d\u044b\u0435 \u0443\u0440\u043e\u0432\u043d\u0435\u0439 \u2014 \u043d\u0430 \u043d\u0435\u043a\u043e\u0442\u043e\u0440\u044b\u0445 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445 3\u201310 \u043c\u0438\u043d\u0443\u0442. \u042d\u043a\u0440\u0430\u043d \u0432 \u044d\u0442\u043e \u0432\u0440\u0435\u043c\u044f \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u0442\u0451\u043c\u043d\u044b\u043c \u0438\u043b\u0438 \u0441\u0442\u043e\u044f\u0442\u044c \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 \u2014 \u044d\u0442\u043e \u043d\u043e\u0440\u043c\u0430\u043b\u044c\u043d\u043e, \u043d\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0438 \u043d\u0435 \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0438 \u0431\u0443\u0434\u0443\u0442 \u0431\u044b\u0441\u0442\u0440\u044b\u043c\u0438."

    .line 3177
    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v2, :cond_4

    .line 3178
    invoke-static {}, Lru/stalker/anomaly/LauncherActivity;->lowRamMessage()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\n\n"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_4
    const-string v4, ""

    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 3177
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e, \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0442\u044c"

    .line 3179
    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda39;

    invoke-direct {v4, p0, v2}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda39;-><init>(Lru/stalker/anomaly/LauncherActivity;Z)V

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 3185
    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 3186
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    return v3

    :cond_5
    :goto_1
    return v2
.end method

.method private gameProcessAlive()Z
    .locals 5

    .line 950
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 951
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 953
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

    .line 954
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":game_anomaly"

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

    .line 1983
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GoogleChip;->state()I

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
    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->borrowed(Landroid/content/Context;)Z

    move-result v1

    .line 1984
    iget-object v4, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v4, v4, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v4}, Lru/stalker/anomaly/CsHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v4

    .line 1985
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1986
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x2

    if-eqz v0, :cond_1

    .line 1988
    const-string v8, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1989
    new-instance v8, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda83;

    invoke-direct {v8, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda83;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1990
    const-string v8, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1991
    new-instance v8, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda84;

    invoke-direct {v8, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda84;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1992
    :cond_1
    iget-object v8, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v8, v8, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v8}, Lru/stalker/anomaly/CsHome$GoogleChip;->state()I

    move-result v8

    if-ne v8, v7, :cond_2

    .line 1993
    const-string v8, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1994
    new-instance v8, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda85;

    invoke-direct {v8, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda85;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1996
    :cond_2
    const-string v8, "\u041f\u0440\u0438\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1997
    new-instance v8, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda86;

    invoke-direct {v8, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda86;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    if-eqz v1, :cond_3

    .line 2000
    const-string v1, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2001
    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda87;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda87;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2003
    :cond_3
    const-string v1, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2004
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v1, v1, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v1}, Lru/stalker/anomaly/CsHome$GoogleChip;->state()I

    move-result v1

    if-ne v1, v7, :cond_4

    goto :goto_2

    :cond_4
    move v2, v3

    .line 2005
    :goto_2
    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda88;

    invoke-direct {v1, p0, v0, v2}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda88;-><init>(Lru/stalker/anomaly/LauncherActivity;ZZ)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2006
    const-string v1, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_6

    .line 2008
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

    .line 2009
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GoogleChip;->state()I

    move-result v0

    if-ne v0, v7, :cond_7

    const-string v0, "\u041f\u0440\u043e\u0444\u0438\u043b\u044f \u043d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0435\u0449\u0451 \u043d\u0435\u0442: \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u043f\u0440\u0435\u0436\u043d\u0438\u0439 \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b \u0438\u043b\u0438 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u0441 \u043d\u0443\u043b\u044f."

    goto :goto_3

    .line 2010
    :cond_7
    const-string v0, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u043a \u044d\u0442\u043e\u043c\u0443 \u043f\u0440\u043e\u0444\u0438\u043b\u044e \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d."

    .line 2011
    :goto_3
    new-array v1, v3, [Ljava/lang/String;

    invoke-interface {v5, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda89;

    invoke-direct {v2, v6}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda89;-><init>(Ljava/util/List;)V

    const-string v3, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b"

    invoke-static {p0, v3, v0, v1, v2}, Lru/stalker/anomaly/CsHome;->menu(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    return-void
.end method

.method private googleOwnProfile()V
    .locals 2

    .line 2075
    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->useOwnProfile(Landroid/content/Context;)V

    .line 2076
    invoke-static {}, Lru/stalker/anomaly/SocialApi;->pokePresence()V

    .line 2077
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialPage;->profileChanged()V

    .line 2078
    :cond_0
    const-string v0, "\u041e\u0442\u043a\u0440\u044b\u0442 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2079
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refreshGoogle()V

    return-void
.end method

.method private googleRun(Ljava/lang/String;Z)V
    .locals 7

    .line 2020
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    if-nez v0, :cond_0

    goto :goto_1

    .line 2021
    :cond_0
    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v6

    .line 2022
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GoogleChip;->state()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->borrowed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    move v4, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    move v4, v0

    .line 2023
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/CsHome$GoogleChip;->setBusy(Z)V

    .line 2024
    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;

    move-object v2, p0

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda24;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;ZZLjava/lang/String;)V

    invoke-static {p0, p1, v1}, Lru/stalker/anomaly/GoogleAuth;->start(Landroid/app/Activity;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void

    :cond_2
    :goto_1
    move-object v2, p0

    return-void
.end method

.method private googleSignIn()V
    .locals 2

    .line 1977
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1978
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GoogleChip;->state()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 1979
    :cond_1
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->googleMenu()V

    :cond_2
    :goto_0
    return-void
.end method

.method private googleSwitch(Ljava/lang/String;)V
    .locals 0

    .line 2052
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialApi;->useProfile(Landroid/content/Context;Ljava/lang/String;)V

    .line 2053
    invoke-static {}, Lru/stalker/anomaly/SocialApi;->pokePresence()V

    .line 2054
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/anomaly/SocialPage;->profileChanged()V

    :cond_0
    return-void
.end method

.method private googleUnlink()V
    .locals 10

    .line 2083
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0413\u0443\u0433\u043b"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/anomaly/CsHome$GoogleChip;->email()Ljava/lang/String;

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

    new-instance v6, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda98;

    invoke-direct {v6, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda98;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const/4 v8, 0x0

    const-string v9, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v3, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442?"

    const-string v5, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c"

    const/4 v7, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v9}, Lru/stalker/anomaly/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private hasStorage()Z
    .locals 2

    .line 1346
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    return v0

    .line 1347
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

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

    .line 1121
    :try_start_0
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 1122
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    const-wide/16 v3, 0x7d0

    sub-long/2addr p2, v3

    cmp-long p2, v1, p2

    if-gez p2, :cond_0

    goto :goto_3

    :cond_0
    const p2, 0x64000

    .line 1123
    invoke-static {v0, p2}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_3

    .line 1128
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

    .line 1129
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

    .line 1130
    :goto_1
    const-string v2, "failed to compile"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "overlay_heal_ver"

    if-eqz p2, :cond_4

    :try_start_1
    iget-object p2, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->versionCode()I

    move-result v3

    if-eq p2, v3, :cond_4

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_2
    if-nez p3, :cond_5

    if-nez v0, :cond_5

    goto :goto_3

    .line 1132
    :cond_5
    iget-object p2, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->versionCode()I

    move-result p3

    invoke-interface {p2, v2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1134
    new-instance p2, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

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

    .line 1335
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 1336
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 1337
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1339
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 1340
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void
.end method

.method private hubLaunchScreen()V
    .locals 3

    .line 625
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    if-nez v1, :cond_0

    goto :goto_2

    .line 626
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->hubBackPage:Landroid/view/View;

    const/4 v2, 0x1

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->hubArmed:Z

    .line 627
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 628
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 629
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->length()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, "\u0417\u0430\u043f\u0443\u0441\u043a \u0438\u0433\u0440\u044b\u2026"

    :goto_1
    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 630
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubWatching:Z

    if-eqz v0, :cond_3

    goto :goto_2

    .line 631
    :cond_3
    iput-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->hubWatching:Z

    .line 632
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$2;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LauncherActivity$2;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private hubReturn()Z
    .locals 2

    .line 641
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubBackPage:Landroid/view/View;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 643
    iput-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->hubBackPage:Landroid/view/View;

    .line 644
    invoke-direct {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 645
    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    const/4 v0, 0x1

    return v0
.end method

.method private hubWait(Ljava/lang/CharSequence;)V
    .locals 6

    if-nez p1, :cond_0

    .line 652
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 655
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 656
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/16 v1, 0x11

    .line 657
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 658
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const-string v2, "sans-serif-condensed"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 659
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const v2, -0xd152d

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 660
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 661
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const v2, 0x3d23d70a    # 0.04f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 662
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, -0x1a000000

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 663
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 666
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_3

    :cond_2
    return-void

    .line 667
    :cond_3
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 668
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private static hungAtFirstMenu(Ljava/io/File;J)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 771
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

    .line 772
    :cond_0
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 773
    const-string p1, "GL thread: on"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 774
    :cond_1
    const-string p1, "first menu render frame"

    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_2

    return v0

    .line 776
    :cond_2
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 777
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    const/16 p2, 0x28

    if-ge p1, p2, :cond_3

    .line 778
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

    .line 779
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

    .line 789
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

    .line 790
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, p1

    const-wide/32 p1, 0x15f90

    cmp-long p1, v1, p1

    if-gez p1, :cond_1

    return v0

    .line 791
    :cond_1
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 792
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0xc8

    if-ge p1, p2, :cond_2

    goto :goto_0

    .line 793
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

    .line 794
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
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    .line 928
    const-string v1, "/"

    if-nez v0, :cond_0

    const/4 v2, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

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
    invoke-static {}, Lru/stalker/anomaly/GameFiles;->storageRoot()Ljava/io/File;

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

.method private isArenaLaunch()Z
    .locals 3

    .line 2900
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    const-string v2, "coop_mode"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/CoopApi;->mpMode(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    return v1

    .line 2901
    :cond_0
    const-string v0, "server\\(([a-z0-9_]+)/(dm|tdm)/"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->testArgs:Ljava/lang/String;

    if-nez v2, :cond_1

    const-string v2, ""

    :cond_1
    invoke-virtual {v0, v2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 2902
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-virtual {v0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    return v1

    :cond_2
    const/4 v0, 0x0

    return v0
.end method

.method private static isAudioCrash(Ljava/lang/String;)Z
    .locals 1

    .line 1307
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

    .line 1308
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

    .line 1294
    const-string v0, "Can\'t open section"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Can\'t find variable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Can\'t find model file"

    .line 1295
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Error reading end tag"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "all.spawn"

    .line 1296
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

    .line 1297
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Duplicate section"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Cannot find THM chunk"

    .line 1298
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "LoadImmunities"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Shader folder not found"

    .line 1299
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "failed to get start game callback"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Game material"

    .line 1300
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "not found"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    const-string v0, "item not found, id"

    .line 1301
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "GetById"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_1
    const-string v0, "Can\'t find specified xml file"

    .line 1302
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Shader file doesnt exist"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "cross_table doesn\'t correspond"

    .line 1303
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

    .line 964
    const-string v0, "#00 libhwui"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "libhwui"

    .line 965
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

    .line 1881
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

    .line 1883
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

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

.method static synthetic lambda$googleMenu$52(Ljava/util/List;I)V
    .locals 0

    .line 2011
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$shopPacksBeforeStart$64(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V
    .locals 3

    const-string v0, "wallet?w="

    .line 2299
    :try_start_0
    invoke-static {p0}, Lru/stalker/anomaly/ShopPacks;->known(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 2300
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 2301
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p0

    .line 2302
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "anomaly"

    iget-object v0, p0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "game"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 2303
    :cond_1
    iget-object p0, p0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p1, "orders"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p2, v1, p0}, Lru/stalker/anomaly/ShopPacks;->needed(Ljava/io/File;Ljava/util/List;Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0

    .line 2304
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

.method static synthetic lambda$showPage$69(Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x8

    .line 2385
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$showText$80(Landroid/widget/ScrollView;)V
    .locals 1

    const/16 v0, 0x82

    .line 2780
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method private synthetic lambda$showText$81(Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2784
    const-string p3, "clipboard"

    invoke-virtual {p0, p3}, Lru/stalker/anomaly/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/ClipboardManager;

    if-eqz p3, :cond_0

    .line 2785
    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 2786
    :cond_0
    const-string p1, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043e \u2014 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0432 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u043d\u0430\u043c \u0432 \u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$showText$82(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2788
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$verifyArchives$37(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/content/DialogInterface;)V
    .locals 0

    const/4 p1, 0x1

    .line 1675
    invoke-virtual {p0, p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    return-void
.end method

.method static synthetic lambda$verifyArchives$38(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .locals 0

    .line 1681
    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->findBaseArchive(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$verifyArchives$39(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;IILandroid/widget/TextView;Ljava/lang/String;)V
    .locals 0

    .line 1682
    invoke-virtual {p0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p0

    if-nez p0, :cond_1

    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 1683
    invoke-virtual {p2, p0}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 1684
    invoke-virtual {p2, p3}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 1685
    invoke-virtual {p2, p4}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 1686
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u041f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u043e "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u0438\u0437 "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p5, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private limitedRam()Z
    .locals 4

    .line 2992
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_0

    const-wide v2, 0x100000000L

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private static lowRamMessage()Ljava/lang/String;
    .locals 1

    .line 2997
    const-string v0, "\u041d\u0430 \u044d\u0442\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 \u0410\u043d\u0434\u0440\u043e\u0438\u0434 \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0442\u044c \u0438\u0433\u0440\u0443, \u043e\u0441\u043e\u0431\u0435\u043d\u043d\u043e \u043f\u043e\u0441\u043b\u0435 \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f. \u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u043b\u0438\u0448\u043d\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f. \u0415\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0442\u044c\u0441\u044f, \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0433\u0440\u0430\u0444\u0438\u043a\u0438."

    return-object v0
.end method

.method private lp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1590
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 1591
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method static makeSlat(Landroid/content/Context;Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 3

    .line 1571
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1572
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    .line 1573
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1574
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1575
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    .line 1576
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 p1, 0x11

    .line 1577
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1578
    sget-object p1, Lru/stalker/anomaly/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_0

    const/high16 p1, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x41800000    # 16.0f

    .line 1579
    :goto_0
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_1

    const p1, 0x3e23d70a    # 0.16f

    goto :goto_1

    :cond_1
    const p1, 0x3df5c28f    # 0.12f

    .line 1580
    :goto_1
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1581
    const-string p1, "anomaly"

    invoke-static {v1, p2, p1}, Lru/stalker/hub/Skin;->styleButton(Landroid/widget/TextView;ZLjava/lang/String;)V

    .line 1582
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1583
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setFocusable(Z)V

    mul-float/2addr p3, v0

    .line 1584
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p0, 0x41e00000    # 28.0f

    mul-float/2addr p0, v0

    .line 1585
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

    .line 3196
    new-array v1, v0, [D

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 3197
    aget-wide v3, v1, v2

    const-wide v5, 0x3fa999999999999aL    # 0.05

    add-double/2addr v5, v3

    cmpg-double v5, p0, v5

    if-gtz v5, :cond_1

    .line 3198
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

    .line 3200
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
            "Lru/stalker/anomaly/Broadcasts$Item;",
            ">;)V"
        }
    .end annotation

    .line 340
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 342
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

    check-cast v3, Lru/stalker/anomaly/Broadcasts$Item;

    .line 343
    iget-object v4, v3, Lru/stalker/anomaly/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "banner"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-nez v1, :cond_2

    move-object v1, v3

    .line 344
    :cond_2
    iget-object v4, v3, Lru/stalker/anomaly/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "dialog"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, v3, Lru/stalker/anomaly/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "important"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_3
    if-nez v2, :cond_1

    invoke-static {p0, v3}, Lru/stalker/anomaly/Broadcasts;->isDue(Landroid/content/Context;Lru/stalker/anomaly/Broadcasts$Item;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v2, v3

    goto :goto_0

    .line 346
    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    const/4 v3, 0x0

    if-eqz v0, :cond_7

    if-eqz v1, :cond_6

    .line 349
    iget-object v4, v1, Lru/stalker/anomaly/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, v1, Lru/stalker/anomaly/Broadcasts$Item;->body:Ljava/lang/String;

    goto :goto_1

    :cond_5
    iget-object v4, v1, Lru/stalker/anomaly/Broadcasts$Item;->title:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 350
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 351
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda31;

    invoke-direct {v4, p0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda31;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/Broadcasts$Item;)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 360
    invoke-static {p0, v1}, Lru/stalker/anomaly/Broadcasts;->isDue(Landroid/content/Context;Lru/stalker/anomaly/Broadcasts$Item;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {p0, v1}, Lru/stalker/anomaly/Broadcasts;->markShown(Landroid/content/Context;Lru/stalker/anomaly/Broadcasts$Item;)V

    goto :goto_2

    :cond_6
    const/16 v1, 0x8

    .line 362
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_7
    :goto_2
    if-eqz v2, :cond_8

    .line 365
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->updateDialogShownNow:Z

    if-nez v0, :cond_8

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialogsReady()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_3

    :cond_8
    move v0, v3

    :goto_3
    if-eqz v0, :cond_9

    .line 366
    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->showBroadcastDialog(Lru/stalker/anomaly/Broadcasts$Item;)V

    .line 367
    :cond_9
    iput-boolean v3, p0, Lru/stalker/anomaly/LauncherActivity;->updateDialogShownNow:Z

    .line 370
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 371
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/Broadcasts$Item;

    iget-object v3, v2, Lru/stalker/anomaly/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v4, "notification"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 372
    :cond_b
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    goto :goto_5

    .line 374
    :cond_c
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 375
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda32;

    invoke-direct {v3, p0, p1, v1, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda32;-><init>(Lru/stalker/anomaly/LauncherActivity;Landroid/content/Context;Ljava/util/List;Z)V

    const-string p1, "broadcast-notify"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 384
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_d
    :goto_5
    return-void
.end method

.method private onUpdateInfo(Lru/stalker/anomaly/UpdateChecker$Info;)V
    .locals 6

    .line 315
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 316
    :cond_0
    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->lastUpdate:Lru/stalker/anomaly/UpdateChecker$Info;

    .line 317
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 318
    iput-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->updateShown:Z

    .line 319
    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->version:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 320
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->update:Lru/stalker/anomaly/CsHome$GlowButton;

    iget-object v3, p1, Lru/stalker/anomaly/UpdateChecker$Info;->version:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0434\u043e "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lru/stalker/anomaly/CsHome$GlowButton;->setText(Ljava/lang/CharSequence;)V

    .line 321
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->update:Lru/stalker/anomaly/CsHome$GlowButton;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/CsHome$GlowButton;->setVisibility(I)V

    .line 323
    :cond_1
    iget-object v0, p1, Lru/stalker/anomaly/UpdateChecker$Info;->version:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v4, 0x0

    const-string v5, "upd_dialog_shown"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 324
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->forceUpdateDialog:Z

    if-eqz v0, :cond_3

    :cond_2
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialogsReady()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v0, :cond_3

    .line 325
    iput-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->forceUpdateDialog:Z

    .line 326
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p1, Lru/stalker/anomaly/UpdateChecker$Info;->version:Ljava/lang/String;

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 327
    iput-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->updateDialogShownNow:Z

    .line 328
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showUpdateDialog(Lru/stalker/anomaly/UpdateChecker$Info;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 751
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    new-instance v0, Lru/stalker/anomaly/LauncherActivity$3;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LauncherActivity$3;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {p1, p2, v0}, Lru/stalker/anomaly/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/anomaly/ShopPage$GiftSender;)V

    .line 762
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method private openHubPage(Ljava/lang/String;)V
    .locals 10

    .line 672
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_13

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    .line 676
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "no_dir"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "buttons"

    const-string v3, "aim"

    const-string v4, "gamepad"

    const-string v5, "controls"

    const-string v6, "shop"

    const-string v7, "download"

    const/4 v8, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    :cond_1
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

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

    .line 677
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

    .line 678
    :goto_1
    iget-object v9, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v9, :cond_4

    iget-boolean v9, p0, Lru/stalker/anomaly/LauncherActivity;->dirSearching:Z

    if-eqz v9, :cond_4

    if-nez v0, :cond_4

    .line 679
    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    .line 680
    const-string p1, "\u0418\u0449\u0435\u043c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b\u2026"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    const/4 v0, 0x0

    .line 683
    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 685
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v9, -0x1

    sparse-switch v0, :sswitch_data_0

    :goto_2
    move v2, v9

    goto/16 :goto_3

    :sswitch_0
    const-string v0, "settings"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto :goto_2

    :cond_5
    const/16 v2, 0xa

    goto/16 :goto_3

    :sswitch_1
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto :goto_2

    :cond_6
    const/16 v2, 0x9

    goto/16 :goto_3

    :sswitch_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto :goto_2

    :cond_7
    const/16 v2, 0x8

    goto :goto_3

    :sswitch_3
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto :goto_2

    :cond_8
    const/4 v2, 0x7

    goto :goto_3

    :sswitch_4
    const-string v0, "mods"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto :goto_2

    :cond_9
    const/4 v2, 0x6

    goto :goto_3

    :sswitch_5
    const-string v0, "log"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_2

    :cond_a
    const/4 v2, 0x5

    goto :goto_3

    :sswitch_6
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_2

    :cond_b
    const/4 v2, 0x4

    goto :goto_3

    :sswitch_7
    const-string v0, "mp"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_2

    :cond_c
    const/4 v2, 0x3

    goto :goto_3

    :sswitch_8
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_2

    :cond_d
    const/4 v2, 0x2

    goto :goto_3

    :sswitch_9
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_2

    :cond_e
    move v2, v8

    goto :goto_3

    :sswitch_a
    const-string v0, "social"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_2

    :cond_f
    :goto_3
    packed-switch v2, :pswitch_data_0

    goto/16 :goto_4

    .line 686
    :pswitch_0
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->settingsPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 688
    :pswitch_1
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 693
    :pswitch_2
    iput-boolean v8, p0, Lru/stalker/anomaly/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/anomaly/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "sheet"

    invoke-virtual {p1, v0, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 687
    :pswitch_3
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_13

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    if-eqz v0, :cond_13

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/ShopPage;->openSection(Ljava/lang/String;)V

    return-void

    .line 696
    :pswitch_4
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->modsPage:Landroid/view/View;

    if-eqz p1, :cond_11

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 695
    :pswitch_5
    iput-boolean v8, p0, Lru/stalker/anomaly/LauncherActivity;->hubArmed:Z

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->showLog()V

    return-void

    .line 694
    :pswitch_6
    iput-boolean v8, p0, Lru/stalker/anomaly/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/anomaly/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "tab"

    invoke-virtual {p1, v0, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 690
    :pswitch_7
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz p1, :cond_11

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mpUi:Lru/stalker/anomaly/MpLobby;

    if-eqz v0, :cond_11

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_13

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mpUi:Lru/stalker/anomaly/MpLobby;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/MpLobby;->openSection(Ljava/lang/String;)V

    return-void

    .line 692
    :pswitch_8
    iput-boolean v8, p0, Lru/stalker/anomaly/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/anomaly/GamepadActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 691
    :pswitch_9
    iput-boolean v8, p0, Lru/stalker/anomaly/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/anomaly/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 689
    :pswitch_a
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz p1, :cond_11

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_10

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    if-eqz v0, :cond_10

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/SocialPage;->openSection(Ljava/lang/String;)V

    :cond_10
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 701
    :cond_11
    :goto_4
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez p1, :cond_12

    const-string p1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u043d\u0430\u0439\u0434\u0438\u0442\u0435 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u2014 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb"

    goto :goto_5

    :cond_12
    const-string p1, "\u0421\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    :goto_5
    invoke-static {p0, p1, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 702
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->finish()V

    :cond_13
    :goto_6
    return-void

    :sswitch_data_0
    .sparse-switch
        -0x3577e893 -> :sswitch_a
        -0x21cab94a -> :sswitch_9
        -0xba8789f -> :sswitch_8
        0xda3 -> :sswitch_7
        0x17945 -> :sswitch_6
        0x1a344 -> :sswitch_5
        0x3339b1 -> :sswitch_4
        0x35daf6 -> :sswitch_3
        0xe62bf81 -> :sswitch_2
        0x551ac888 -> :sswitch_1
        0x5582bc23 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

.method private openModArchive(Landroid/content/Intent;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p1, :cond_4

    .line 263
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->modsUi:Lru/stalker/anomaly/ModsPage;

    if-nez v1, :cond_0

    goto :goto_1

    .line 264
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    .line 266
    const-string v2, "android.intent.action.VIEW"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_1

    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    goto :goto_0

    .line 267
    :cond_1
    const-string v2, "android.intent.action.SEND"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "android.intent.extra.STREAM"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/Uri;

    goto :goto_0

    :cond_2
    move-object v1, v3

    :goto_0
    if-nez v1, :cond_3

    return v0

    .line 269
    :cond_3
    const-string v0, "android.intent.action.MAIN"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 270
    invoke-virtual {p1, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 272
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/LauncherActivity;Landroid/net/Uri;)V

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x1

    return p1

    :cond_4
    :goto_1
    return v0
.end method

.method private openOtherGame(Ljava/lang/String;)V
    .locals 5

    .line 1892
    const-string v0, "ru.stalker.soc"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "ru.stalker.cs"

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
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v1, "cs"

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_3

    .line 1894
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "hub_game"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1895
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    const-string v3, "ru.stalker.hub.HubActivity"

    invoke-virtual {v1, p0, v3}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v3, 0x24000000

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1897
    :catch_0
    :cond_3
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 1900
    :try_start_1
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    .line 1904
    :catch_1
    :cond_4
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string p1, "https://stalker-mobile.ru/skachat"

    goto :goto_1

    .line 1905
    :cond_5
    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    const-string p1, "https://stalker-mobile.ru/skachat/chistoe-nebo"

    goto :goto_1

    :cond_6
    const-string p1, "https://stalker-mobile.ru/skachat/zov-pripyati"

    .line 1904
    :goto_1
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method private openUrl(Ljava/lang/String;)V
    .locals 3

    .line 1924
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 v0, 0x1

    .line 1926
    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private p2pWay()Z
    .locals 3

    .line 2532
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "dl_own_link"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method private pasteLink()V
    .locals 2

    .line 2563
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_0

    .line 2564
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 2565
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2566
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private pickMusic()V
    .locals 3

    .line 1709
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->importingMusic:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->musicTarget:Ljava/io/File;

    if-eqz v0, :cond_0

    goto :goto_2

    .line 1710
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 1715
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->musicTarget:Ljava/io/File;

    .line 1716
    new-instance v0, Landroid/content/Intent;

    const-string v2, "android.intent.action.OPEN_DOCUMENT"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "android.intent.category.OPENABLE"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "*/*"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/16 v2, 0x1269

    .line 1718
    :try_start_0
    invoke-virtual {p0, v0, v2}, Lru/stalker/anomaly/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 v0, 0x0

    .line 1720
    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->musicTarget:Ljava/io/File;

    .line 1721
    const-string v0, "\u0412\u044b\u0431\u043e\u0440 \u0444\u0430\u0439\u043b\u043e\u0432 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d."

    invoke-static {p0, v0, v1}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_2

    .line 1711
    :cond_2
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_3

    const-string v0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b."

    goto :goto_1

    :cond_3
    const-string v0, "\u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u043f\u0435\u0440\u0435\u0434 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u0438\u0435\u043c \u0437\u0430\u043f\u0438\u0441\u0438."

    :goto_1
    invoke-static {p0, v0, v1}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1712
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_4
    :goto_2
    return-void
.end method

.method private plate(Z)Lru/stalker/anomaly/PlateDrawable;
    .locals 2

    .line 1548
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const v0, 0x7f0100c7

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    const v0, 0x7f0100c8

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->amberBmp:Landroid/graphics/Bitmap;

    :cond_0
    if-eqz p1, :cond_1

    .line 1549
    new-instance p1, Lru/stalker/anomaly/PlateDrawable;

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->amberBmp:Landroid/graphics/Bitmap;

    const v1, 0x3e0a3d71    # 0.135f

    invoke-direct {p1, v0, v1}, Lru/stalker/anomaly/PlateDrawable;-><init>(Landroid/graphics/Bitmap;F)V

    return-object p1

    :cond_1
    new-instance p1, Lru/stalker/anomaly/PlateDrawable;

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    const v1, 0x3dae147b    # 0.085f

    invoke-direct {p1, v0, v1}, Lru/stalker/anomaly/PlateDrawable;-><init>(Landroid/graphics/Bitmap;F)V

    return-object p1
.end method

.method private play()V
    .locals 4

    .line 3002
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3003
    :cond_0
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->importingMusic:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 3004
    const-string v0, "\u041f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435, \u043f\u043e\u043a\u0430 \u0437\u0430\u043f\u0438\u0441\u044c \u0434\u043e\u0431\u0430\u0432\u0438\u0442\u0441\u044f \u0432 \u041a\u041f\u041a."

    invoke-static {p0, v0, v1}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 3007
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->clonerNotice(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 3008
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-nez v0, :cond_3

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->firstStartNotice()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->showLowRamGuide()Z

    move-result v0

    if-eqz v0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v0, 0x1

    .line 3009
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    .line 3010
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->playButton:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 3011
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->playButton:Landroid/widget/TextView;

    const v1, 0x3ee66666    # 0.45f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 3012
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    .line 3013
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->renderSize()[I

    move-result-object v1

    .line 3014
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const v3, -0x161d13

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3015
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430\u2026"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3016
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda30;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda30;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/io/File;[I)V

    const-string v0, "prepare"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3156
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_4
    :goto_0
    return-void
.end method

.method private profileStartFresh(ZZ)V
    .locals 8

    if-eqz p2, :cond_0

    .line 2064
    const-string p1, "\u0415\u0441\u043b\u0438 \u0440\u0430\u043d\u044c\u0448\u0435 \u0432\u044b \u0438\u0433\u0440\u0430\u043b\u0438 \u043f\u043e\u0434 \u0434\u0440\u0443\u0433\u0438\u043c \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u043c, \u0435\u0433\u043e \u043c\u043e\u0436\u043d\u043e \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0438 \u043f\u043e\u0442\u043e\u043c \u2014 \u00ab\u0412\u043e\u0439\u0442\u0438\u00bb \u2192 \u00ab\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b\u00bb."

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 2065
    const-string p1, "\u041d\u044b\u043d\u0435\u0448\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0441 \u0435\u0433\u043e \u0436\u0435\u0442\u043e\u043d\u0430\u043c\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0441\u044f: \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0435\u0433\u043e \u2014 \u00ab\u0413\u0443\u0433\u043b\u00bb \u2192 \u00ab\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u00bb."

    goto :goto_0

    .line 2066
    :cond_1
    const-string p1, "\u041d\u044b\u043d\u0435\u0448\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0413\u0443\u0433\u043b \u2014 \u043d\u0438 \u0435\u0433\u043e, \u043d\u0438 \u0435\u0433\u043e \u0436\u0435\u0442\u043e\u043d\u044b \u043f\u043e\u0442\u043e\u043c \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u0442\u044c. \u0415\u0441\u043b\u0438 \u043e\u043d \u043d\u0443\u0436\u0435\u043d, \u0441\u043d\u0430\u0447\u0430\u043b\u0430 \u043f\u0440\u0438\u0432\u044f\u0436\u0438\u0442\u0435 \u0430\u043a\u043a\u0430\u0443\u043d\u0442."

    :goto_0
    const-string p2, "\u041d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f \u043d\u043e\u0432\u044b\u0439 \u043f\u0443\u0441\u0442\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c: \u043d\u0438\u043a, \u0443\u0440\u043e\u0432\u0435\u043d\u044c, \u0434\u0440\u0443\u0437\u044c\u044f, \u043a\u043b\u0430\u043d \u0438 \u0436\u0435\u0442\u043e\u043d\u044b \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430 \u2014 \u0441 \u043d\u0443\u043b\u044f. \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438\u0433\u0440 \u043e\u0441\u0442\u0430\u044e\u0442\u0441\u044f \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435.\n\n"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda100;

    invoke-direct {v4, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda100;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const/4 v6, 0x0

    const-string v7, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 2062
    const-string v1, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f?"

    const-string v3, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f"

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lru/stalker/anomaly/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private refresh()V
    .locals 12

    .line 1380
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->hasStorage()Z

    move-result v0

    .line 1381
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->permText:Landroid/widget/TextView;

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1382
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->permButton:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1384
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    move v4, v3

    goto :goto_2

    :cond_2
    move v4, v2

    :goto_2
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v1, 0x0

    .line 1385
    iput-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v4, 0x1

    if-eqz v0, :cond_b

    .line 1387
    iget-object v5, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "game_dir"

    invoke-interface {v5, v6, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_3

    goto :goto_3

    .line 1389
    :cond_3
    invoke-static {v5}, Lru/stalker/anomaly/GameFiles;->normalizeDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    :goto_3
    if-eqz v1, :cond_4

    .line 1390
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v7

    if-lez v7, :cond_4

    .line 1391
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    .line 1392
    iget-object v7, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7, v6, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    if-eqz v1, :cond_5

    .line 1396
    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->fixArchivePlacement(Ljava/io/File;)I

    :cond_5
    if-eqz v1, :cond_6

    .line 1397
    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v7

    if-lez v7, :cond_6

    iput-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    .line 1398
    :cond_6
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v1, :cond_7

    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v1

    goto :goto_4

    :cond_7
    move v1, v3

    .line 1401
    :goto_4
    iget-object v7, p0, Lru/stalker/anomaly/LauncherActivity;->foundDir:Ljava/io/File;

    if-eqz v7, :cond_8

    invoke-static {v7}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v7

    if-le v7, v1, :cond_8

    iget-object v7, p0, Lru/stalker/anomaly/LauncherActivity;->foundDir:Ljava/io/File;

    iput-object v7, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    .line 1402
    :cond_8
    iget-object v7, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v7, :cond_9

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_9

    iget-object v7, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v7}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v7

    sget v8, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    if-lt v7, v8, :cond_9

    .line 1403
    iget-object v7, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v7}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    iget-object v8, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v6, v8}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz v5, :cond_9

    if-lez v1, :cond_9

    .line 1405
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u041d\u0430\u0448\u043b\u0438 \u043f\u043e\u043b\u043d\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1, v4}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 1409
    :cond_9
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v1, :cond_a

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->startDirSearch()V

    goto :goto_5

    .line 1410
    :cond_a
    iget-boolean v5, p0, Lru/stalker/anomaly/LauncherActivity;->fullerSearched:Z

    if-nez v5, :cond_b

    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v1

    sget v5, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    if-ge v1, v5, :cond_b

    .line 1412
    iput-boolean v4, p0, Lru/stalker/anomaly/LauncherActivity;->fullerSearched:Z

    .line 1413
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->startDirSearch()V

    .line 1417
    :cond_b
    :goto_5
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v1, :cond_c

    invoke-static {p0, v1}, Lru/stalker/anomaly/GameSettings;->undoForcedFx(Landroid/content/Context;Ljava/io/File;)Z

    .line 1418
    :cond_c
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    const-string v5, ""

    if-eqz v1, :cond_d

    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v7, "gpu_renderer"

    invoke-interface {v6, v7, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {p0, v1, v6}, Lru/stalker/anomaly/GameSettings;->migrateStaticLight(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    .line 1419
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->showStaticLightNotice()V

    .line 1421
    :cond_d
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v1, :cond_e

    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v1

    goto :goto_6

    :cond_e
    move v1, v3

    .line 1422
    :goto_6
    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v6, :cond_f

    iget-boolean v7, p0, Lru/stalker/anomaly/LauncherActivity;->dirSearching:Z

    if-eqz v7, :cond_f

    .line 1423
    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->dirText:Landroid/widget/TextView;

    const-string v7, "\u0438\u0449\u0443\u2026"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1424
    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->infoText:Landroid/widget/TextView;

    const-string v7, "\u0418\u0449\u0443 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0438\u0433\u0440\u043e\u0439\u2026"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_b

    :cond_f
    if-eqz v6, :cond_12

    .line 1426
    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->dirText:Landroid/widget/TextView;

    sget v7, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    const-string v8, " \u0438\u0437 "

    if-ge v1, v7, :cond_10

    sget v7, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_7

    :cond_10
    move-object v7, v5

    :goto_7
    iget-object v9, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u043d\u0430\u0439\u0434\u0435\u043d\u0430  \u00b7  \u0430\u0440\u0445\u0438\u0432\u043e\u0432: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\n"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1427
    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->infoText:Landroid/widget/TextView;

    sget v7, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    if-ge v1, v7, :cond_11

    sget v7, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    iget-object v9, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v9}, Lru/stalker/anomaly/GameFiles;->lackSummary(Ljava/io/File;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u0410\u0440\u0445\u0438\u0432\u043e\u0432 \u0438\u0433\u0440\u044b "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " ("

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ") \u2014 \u0434\u043e\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u043a\u043d\u043e\u043f\u043a\u043e\u0439 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0433\u0440\u0443\u00bb \u0438\u043b\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 db \u0446\u0435\u043b\u0438\u043a\u043e\u043c"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_8

    :cond_11
    move-object v7, v5

    :goto_8
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b

    .line 1429
    :cond_12
    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->dirText:Landroid/widget/TextView;

    if-eqz v0, :cond_13

    const-string v7, "\u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u2014 \u043d\u0443\u0436\u043d\u0430 \u043f\u0430\u043f\u043a\u0430 db \u0438\u0437 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb 1.5.3"

    goto :goto_9

    :cond_13
    const-string v7, "\u043d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    :goto_9
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1430
    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->infoText:Landroid/widget/TextView;

    if-eqz v0, :cond_14

    const-string v7, "\u0418\u0433\u0440\u044b \u0435\u0449\u0451 \u043d\u0435\u0442 \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0433\u0440\u0443\u00bb \u0438\u043b\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 db \u0441 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430"

    goto :goto_a

    :cond_14
    move-object v7, v5

    :goto_a
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1432
    :goto_b
    sget-object v6, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v6, v6, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v6, :cond_15

    iget-object v6, p0, Lru/stalker/anomaly/LauncherActivity;->infoText:Landroid/widget/TextView;

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1433
    :cond_15
    iget-object v5, p0, Lru/stalker/anomaly/LauncherActivity;->infoText:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->length()I

    move-result v6

    if-nez v6, :cond_16

    goto :goto_c

    :cond_16
    move v2, v3

    :goto_c
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1435
    sget v2, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    if-lt v1, v2, :cond_17

    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-nez v2, :cond_17

    move v2, v4

    goto :goto_d

    :cond_17
    move v2, v3

    :goto_d
    iput-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->playMode:Z

    .line 1436
    iget-boolean v5, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    if-eqz v5, :cond_19

    iget-boolean v5, p0, Lru/stalker/anomaly/LauncherActivity;->autoplayPosted:Z

    if-nez v5, :cond_19

    if-eqz v2, :cond_19

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v2, :cond_19

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v2, :cond_19

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->shopResume:Z

    if-eqz v2, :cond_18

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->gameProcessAlive()Z

    move-result v2

    if-nez v2, :cond_19

    .line 1438
    :cond_18
    iput-boolean v4, p0, Lru/stalker/anomaly/LauncherActivity;->autoplayPosted:Z

    .line 1439
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->ticker:Landroid/os/Handler;

    new-instance v5, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda106;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda106;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v2, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1448
    :cond_19
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-eqz v2, :cond_1c

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    if-eqz v2, :cond_1c

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->autoplayPosted:Z

    if-nez v2, :cond_1c

    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v2, :cond_1c

    if-nez v0, :cond_1a

    .line 1450
    const-string v2, "\u0411\u0435\u0437 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0444\u0430\u0439\u043b\u0430\u043c \u0438\u0433\u0440\u0443 \u043d\u0435 \u043d\u0430\u0439\u0442\u0438 \u2014 \u0440\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u0434\u043e\u0441\u0442\u0443\u043f \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 1451
    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->hubAskedStorage:Z

    if-nez v2, :cond_1c

    .line 1452
    iput-boolean v4, p0, Lru/stalker/anomaly/LauncherActivity;->hubAskedStorage:Z

    .line 1453
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->askStorage()V

    goto :goto_e

    .line 1455
    :cond_1a
    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->dirSearching:Z

    if-eqz v2, :cond_1b

    .line 1456
    const-string v2, "\u0418\u0449\u0435\u043c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b\u2026"

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    goto :goto_e

    .line 1457
    :cond_1b
    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->playMode:Z

    if-nez v2, :cond_1c

    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-nez v2, :cond_1c

    .line 1458
    iput-boolean v3, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    .line 1459
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->showFirstLaunchGuide()Z

    move-result v2

    if-nez v2, :cond_1c

    const-string v2, "download"

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    .line 1462
    :cond_1c
    :goto_e
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->updateMainButton()V

    .line 1463
    invoke-direct {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->fillPda(I)V

    if-eqz v0, :cond_1e

    .line 1464
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->playMode:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_1e

    :cond_1d
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v0, :cond_1e

    move v3, v4

    .line 1465
    :cond_1e
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->playButton:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1466
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v3, :cond_1f

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_f

    :cond_1f
    const v1, 0x3ee66666    # 0.45f

    :goto_f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1468
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->settingsUi:Lru/stalker/anomaly/SettingsPage;

    if-eqz v0, :cond_20

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->settingsPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_20

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->settingsUi:Lru/stalker/anomaly/SettingsPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/SettingsPage;->reload()V

    :cond_20
    return-void
.end method

.method private refreshGoogle()V
    .locals 3

    .line 1940
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1941
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda101;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda101;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const-string v2, "google-state"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1963
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private refreshShopTile()V
    .locals 4

    .line 2241
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopTile:Lru/stalker/anomaly/CopWidgets$MenuTile;

    if-nez v0, :cond_0

    return-void

    .line 2242
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2243
    :goto_0
    invoke-static {p0}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 2244
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "shop-balance"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2261
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private relaunchAfterGameExit(I)V
    .locals 4

    .line 938
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 939
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x28

    if-ge p1, v0, :cond_1

    .line 940
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->ticker:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda104;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda104;-><init>(Lru/stalker/anomaly/LauncherActivity;I)V

    const-wide/16 v2, 0xfa

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 943
    :cond_1
    iget-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz p1, :cond_2

    const/4 p1, 0x0

    .line 944
    iput-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    .line 945
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->play()V

    return-void

    .line 946
    :cond_2
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refresh()V

    :cond_3
    :goto_0
    return-void
.end method

.method private renderHeight()I
    .locals 5

    .line 2801
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "render_height"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    .line 2802
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "height_idx"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2803
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->totalRam(Landroid/content/Context;)J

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

    .line 2806
    :cond_3
    sget-object v0, Lru/stalker/anomaly/LauncherActivity;->HEIGHTS:[I

    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    iget-object v4, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 2807
    aget v0, v0, v1

    return v0
.end method

.method private renderSize()[I
    .locals 1

    .line 2812
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->renderHeight()I

    move-result v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->renderSize(I)[I

    move-result-object v0

    return-object v0
.end method

.method private renderSize(I)[I
    .locals 4

    .line 2816
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->screenSize()[I

    move-result-object v0

    const/4 v1, 0x0

    .line 2817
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

    .line 2819
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    and-int/lit8 v0, v0, -0x2

    .line 2820
    filled-new-array {v0, p1, v3}, [I

    move-result-object p1

    return-object p1

    .line 2818
    :cond_1
    :goto_0
    filled-new-array {v2, v0, v1}, [I

    move-result-object p1

    return-object p1
.end method

.method private reportLastRun()V
    .locals 9

    .line 809
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "launched_at"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-eqz v0, :cond_1b

    .line 810
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_1b

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_a

    .line 811
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 812
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "menu_seen"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    .line 813
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 815
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda95;

    invoke-direct {v3, p0, v0, v4, v5}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda95;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/io/File;J)V

    const-string v0, "menu-seen"

    invoke-direct {v1, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 818
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 820
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v0, v4, v5}, Lru/stalker/anomaly/GameFiles;->tracedNote(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v0

    .line 821
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v1, v4, v5}, Lru/stalker/anomaly/GameFiles;->lastFailure(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v1

    .line 822
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    invoke-static {v3, v4, v5}, Lru/stalker/anomaly/LauncherActivity;->hungAtFirstMenu(Ljava/io/File;J)Z

    move-result v3

    const/16 v6, -0x6596

    const/4 v7, 0x1

    if-eqz v3, :cond_2

    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "no_gl_thread"

    invoke-interface {v3, v8, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_2

    .line 823
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3, v8, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 824
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v8, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0438\u0441 \u043d\u0430 \u043f\u0435\u0440\u0432\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u043f\u043e\u0439\u0434\u0451\u0442 \u0431\u0435\u0437 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e\u0433\u043e \u043f\u043e\u0442\u043e\u043a\u0430 \u0433\u0440\u0430\u0444\u0438\u043a\u0438 \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 825
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 827
    :cond_2
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    invoke-static {v3, v4, v5}, Lru/stalker/anomaly/LauncherActivity;->hungBeforeMenu(Ljava/io/File;J)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dropDriverShaderCache()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 828
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v8, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0438\u0441 \u0434\u043e \u043c\u0435\u043d\u044e. \u041a\u044d\u0448 \u0433\u0440\u0430\u0444\u0438\u043a\u0438 \u0441\u0431\u0440\u043e\u0448\u0435\u043d \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 829
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 831
    :cond_3
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v3, v4, v5}, Lru/stalker/anomaly/LauncherActivity;->healOverlay(Ljava/io/File;J)V

    .line 832
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_4

    if-nez v1, :cond_4

    move v2, v7

    :cond_4
    invoke-direct {p0, v3, v4, v5, v2}, Lru/stalker/anomaly/LauncherActivity;->sendRunReport(Ljava/io/File;JZ)V

    const/4 v2, 0x0

    if-eqz v0, :cond_6

    .line 834
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a: \u0438\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430 \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 835
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 836
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->tracedExplanation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/anomaly/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_0

    :cond_5
    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda96;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda96;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    :goto_0
    const-string v1, "\u0418\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430"

    invoke-direct {p0, v1, v0, v2}, Lru/stalker/anomaly/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_6
    if-nez v1, :cond_7

    goto/16 :goto_a

    .line 840
    :cond_7
    invoke-static {v1}, Lru/stalker/anomaly/LauncherActivity;->isHwuiCrash(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->uiRender()Ljava/lang/String;

    move-result-object v0

    const-string v3, "sw"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    .line 841
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "ui_render"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "ui_render_ver"

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->versionCode()I

    move-result v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 842
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u043e\u0439 \u043e\u0442\u0440\u0438\u0441\u043e\u0432\u043a\u0435 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 (\u0434\u0440\u0430\u0439\u0432\u0435\u0440 \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f\u0430). \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0441 \u0443\u043f\u0440\u043e\u0449\u0451\u043d\u043d\u043e\u0439 \u043e\u0442\u0440\u0438\u0441\u043e\u0432\u043a\u043e\u0439 \u043a\u043d\u043e\u043f\u043e\u043a \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_8

    .line 844
    :cond_8
    invoke-static {v1}, Lru/stalker/anomaly/LauncherActivity;->isAudioCrash(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 845
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->audioFallback()I

    move-result v0

    add-int/2addr v0, v7

    const/4 v3, 0x2

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 847
    const-string v3, "libwilhelm"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_9

    const-string v3, "oboe,null"

    goto :goto_1

    :cond_9
    const-string v3, "opensl,null"

    .line 848
    :goto_1
    iget-object v4, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "audio_fallback"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "audio_fallback_drivers"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "audio_fallback_ver"

    .line 849
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->versionCode()I

    move-result v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-ne v0, v7, :cond_a

    .line 851
    const-string v0, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0437\u0432\u0443\u043a\u043e\u0432\u043e\u0439 \u0441\u0438\u0441\u0442\u0435\u043c\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u043f\u043e\u0439\u0434\u0451\u0442 \u0447\u0435\u0440\u0435\u0437 \u0437\u0430\u043f\u0430\u0441\u043d\u043e\u0439 \u0441\u043f\u043e\u0441\u043e\u0431 \u0432\u044b\u0432\u043e\u0434\u0430 \u0437\u0432\u0443\u043a\u0430 \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    goto :goto_2

    .line 852
    :cond_a
    const-string v0, "\u0417\u0432\u0443\u043a\u043e\u0432\u0430\u044f \u0441\u0438\u0441\u0442\u0435\u043c\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0441\u043d\u043e\u0432\u0430 \u0443\u0440\u043e\u043d\u0438\u043b\u0430 \u0438\u0433\u0440\u0443. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0431\u0435\u0437 \u0437\u0432\u0443\u043a\u0430, \u0437\u0430\u0442\u043e \u0438\u0433\u0440\u0430 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f. \u0421 \u043d\u043e\u0432\u043e\u0439 \u0432\u0435\u0440\u0441\u0438\u0435\u0439 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430 \u0437\u0432\u0443\u043a \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0435\u0442\u0441\u044f \u0441\u043d\u043e\u0432\u0430.\n\n"

    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_8

    .line 854
    :cond_b
    const-string v0, "render_r1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v3, ""

    if-eqz v0, :cond_c

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    const-string v4, "renderer"

    invoke-static {p0, v0, v4, v3}, Lru/stalker/anomaly/GameSettings;->current(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v5, "renderer_r1"

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    .line 856
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 857
    const-string v3, "renderer_r3"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 858
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {p0, v3, v0}, Lru/stalker/anomaly/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    .line 859
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u043c \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0438. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0441 \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u043c \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437. \u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435: \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438 \u2192 \u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_8

    .line 861
    :cond_c
    const-string v0, "No space left on device"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_18

    const-string v0, "ENOSPC"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_7

    .line 864
    :cond_d
    const-string v0, "scopedStorage"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "/Android/obb/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_17

    const-string v0, "\\Android\\obb\\"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_6

    .line 870
    :cond_e
    const-string v0, "Main menu was not created"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 872
    invoke-static {v1}, Lru/stalker/anomaly/LauncherActivity;->failedScript(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_f

    .line 874
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0432 \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0438 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " (\u043f\u0430\u043f\u043a\u0430 openxray/gamedata/scripts). "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_3

    :cond_f
    move-object v4, v3

    :goto_3
    if-eqz v0, :cond_10

    goto :goto_4

    .line 877
    :cond_10
    const-string v3, " \u041a\u0430\u043a\u043e\u0439 \u0444\u0430\u0439\u043b \u043c\u043e\u0434\u0430 \u0441\u043b\u043e\u043c\u0430\u043d \u2014 \u0432\u0438\u0434\u043d\u043e \u0432 \u0436\u0443\u0440\u043d\u0430\u043b\u0435 \u0438\u0433\u0440\u044b."

    :goto_4
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "\u0413\u043b\u0430\u0432\u043d\u043e\u0435 \u043c\u0435\u043d\u044e \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b\u043e\u0441\u044c: \u0435\u0433\u043e \u0441\u043a\u0440\u0438\u043f\u0442 \u0438\u0437 \u043c\u043e\u0434\u0430 \u0443\u043f\u0430\u043b \u0441 \u043e\u0448\u0438\u0431\u043a\u043e\u0439. "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u0427\u0430\u0449\u0435 \u0432\u0441\u0435\u0433\u043e \u044d\u0442\u043e \u043c\u043e\u0434\u044b \u0441 \u043c\u0435\u043d\u044e \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a \u043c\u043e\u0434\u043e\u0432 (MCM) \u0438\u043b\u0438 \u0441\u0431\u043e\u0440\u043a\u0438 \u043f\u043e\u0434 \u0434\u0440\u0443\u0433\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb: \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0438\u043b\u0438 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 \u043c\u043e\u0434, \u043a\u043e\u0442\u043e\u0440\u044b\u0439 \u043c\u0435\u043d\u044f\u0435\u0442 \u043c\u0435\u043d\u044e, \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\n\n"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_8

    .line 878
    :cond_11
    const-string v0, "doesn\'t correspond to the spawn"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_12

    .line 879
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u042d\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0441\u0434\u0435\u043b\u0430\u043d\u043e \u0441 \u0434\u0440\u0443\u0433\u0438\u043c \u043d\u0430\u0431\u043e\u0440\u043e\u043c \u043c\u043e\u0434\u043e\u0432 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433\u0438\u043c\u0438 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b, \u0441 \u043d\u044b\u043d\u0435\u0448\u043d\u0438\u043c\u0438 \u043e\u043d\u043e \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442\u0441\u044f. \u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0438\u043b\u0438 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u043d\u043e\u0432\u0443\u044e \u0438\u0433\u0440\u0443. \u0415\u0441\u043b\u0438 \u0441\u0442\u0430\u0432\u0438\u043b\u0438 \u0438\u043b\u0438 \u0443\u0431\u0438\u0440\u0430\u043b\u0438 \u043c\u043e\u0434\u044b \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u0442\u043e\u0442 \u043d\u0430\u0431\u043e\u0440, \u0441 \u043a\u043e\u0442\u043e\u0440\u044b\u043c \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u043b\u0438\u0441\u044c.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_8

    .line 881
    :cond_12
    const-string v0, "GpuMemory"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_13

    .line 884
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0438\u0433\u0440\u0443: \u043e\u043d\u0430 \u0437\u0430\u043d\u044f\u043b\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u0432\u0438\u0434\u0435\u043e\u043f\u0430\u043c\u044f\u0442\u0438, \u0447\u0435\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0440\u0430\u0437\u0440\u0435\u0448\u0430\u0435\u0442 \u043e\u0434\u043d\u043e\u043c\u0443 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044e.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0432 \u00ab\u0413\u0440\u0430\u0444\u0438\u043a\u0435\u00bb \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u0434\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u043f\u0440\u043e\u0440\u0438\u0441\u043e\u0432\u043a\u0438, \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0442\u044f\u0436\u0451\u043b\u044b\u0435 \u043c\u043e\u0434\u044b \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_8

    .line 886
    :cond_13
    const-string v0, "Out of memory: can\'t allocate"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 887
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0435 \u043d\u0435 \u0445\u0432\u0430\u0442\u0438\u043b\u043e \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430. \u0427\u0430\u0449\u0435 \u0432\u0441\u0435\u0433\u043e \u0442\u0430\u043a \u0431\u044b\u0432\u0430\u0435\u0442 \u0441 \u0442\u044f\u0436\u0451\u043b\u044b\u043c\u0438 \u043c\u043e\u0434\u0430\u043c\u0438 \u0438\u043b\u0438 \u043a\u043e\u0433\u0434\u0430 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0432\u044b\u0448\u0435, \u0447\u0435\u043c \u0442\u044f\u043d\u0435\u0442 \u0442\u0435\u043b\u0435\u0444\u043e\u043d.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0437\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f, \u0432 \u00ab\u0413\u0440\u0430\u0444\u0438\u043a\u0435\u00bb \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435, \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0442\u044f\u0436\u0451\u043b\u044b\u0435 \u043c\u043e\u0434\u044b \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0441\u043d\u043e\u0432\u0430.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    .line 889
    :cond_14
    const-string v0, "\u041f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d \u0430\u0440\u0445\u0438\u0432 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "! \u041e\u0448\u0438\u0431\u043a\u0430 \u0447\u0442\u0435\u043d\u0438\u044f \u0430\u0440\u0445\u0438\u0432\u0430 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_5

    .line 893
    :cond_15
    invoke-static {v1}, Lru/stalker/anomaly/LauncherActivity;->isGameDataError(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_19

    .line 894
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0445\u043e\u0436\u0435, \u0434\u0435\u043b\u043e \u0432 \u0444\u0430\u0439\u043b\u0430\u0445 \u0438\u0433\u0440\u044b, \u0430 \u043d\u0435 \u0432 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438: \u0432 \u043a\u043e\u043f\u0438\u0438 \u043d\u0435\u0442 \u043d\u0443\u0436\u043d\u043e\u0433\u043e \u0440\u0430\u0437\u0434\u0435\u043b\u0430 \u0438\u043b\u0438 \u0444\u0430\u0439\u043b\u0430 \u043b\u0438\u0431\u043e \u0444\u0430\u0439\u043b \u0438\u0441\u043f\u043e\u0440\u0447\u0435\u043d. \u0422\u0430\u043a \u0431\u044b\u0432\u0430\u0435\u0442 \u0441 \u043c\u043e\u0434\u0430\u043c\u0438, \u00ab\u0441\u0431\u043e\u0440\u043a\u0430\u043c\u0438\u00bb \u0438\u0437 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 \u0438 \u043d\u0435\u043f\u043e\u043b\u043d\u044b\u043c\u0438 \u043a\u043e\u043f\u0438\u044f\u043c\u0438.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u043c\u043e\u0434\u044b \u0438 \u0430\u0434\u0434\u043e\u043d\u044b (\u043f\u0430\u043f\u043a\u0443 openxray/gamedata/\u2026 \u0441 \u0447\u0443\u0436\u0438\u043c\u0438 \u0444\u0430\u0439\u043b\u0430\u043c\u0438) \u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u0437\u0430\u043d\u043e\u0432\u043e \u043a\u043d\u043e\u043f\u043a\u043e\u0439 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0433\u0440\u0443\u00bb (\u043d\u0443\u0436\u043d\u0430 \u0447\u0438\u0441\u0442\u0430\u044f \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u044f\u00bb 1.5.3) \u2014 \u0438\u043b\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u043f\u0430\u043f\u043a\u0443 db. \u0415\u0441\u043b\u0438 \u043a\u043e\u043f\u0438\u044f \u0442\u043e\u0447\u043d\u043e \u0447\u0438\u0441\u0442\u0430\u044f \u2014 \u043f\u0440\u0438\u0448\u043b\u0438\u0442\u0435 \u044d\u0442\u043e\u0442 \u0442\u0435\u043a\u0441\u0442.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    .line 891
    :cond_16
    :goto_5
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0430 \u043d\u0435 \u0441\u043c\u043e\u0433\u043b\u0430 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u0434\u0430\u043d\u043d\u044b\u0435 \u0438\u0437 \u0430\u0440\u0445\u0438\u0432\u0430. \u0415\u0433\u043e \u0438\u043c\u044f \u0443\u043a\u0430\u0437\u0430\u043d\u043e \u043d\u0438\u0436\u0435. \u0428\u0442\u0430\u0442\u043d\u044b\u0435 \u0430\u0440\u0445\u0438\u0432\u044b \u043c\u043e\u0436\u043d\u043e \u0441\u0432\u0435\u0440\u0438\u0442\u044c \u0447\u0435\u0440\u0435\u0437 \u00ab\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438\u00bb \u2192 \u00ab\u041f\u0440\u043e\u0447\u0435\u0435\u00bb \u2192 \u00ab\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b\u00bb.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    .line 867
    :cond_17
    :goto_6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0445\u043e\u0436\u0435, \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u044b-\u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430 (\u00ab\u0434\u0432\u043e\u0439\u043d\u044b\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f\u00bb, \u00ab\u0432\u0442\u043e\u0440\u043e\u0435 \u043f\u0440\u043e\u0441\u0442\u0440\u0430\u043d\u0441\u0442\u0432\u043e\u00bb). \u0412 \u043d\u0435\u0439 \u0443 \u0438\u0433\u0440\u044b \u0441\u0432\u043e\u044f \u0437\u0430\u043a\u0440\u044b\u0442\u0430\u044f \u043f\u0430\u043f\u043a\u0430, \u0438 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0445\u043e\u0434\u044f\u0442\u0441\u044f. \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043e\u0431\u044b\u0447\u043d\u044b\u043c \u0441\u043f\u043e\u0441\u043e\u0431\u043e\u043c \u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0439\u0442\u0435 \u0435\u0433\u043e \u0441 \u0440\u0430\u0431\u043e\u0447\u0435\u0433\u043e \u0441\u0442\u043e\u043b\u0430.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_8

    .line 862
    :cond_18
    :goto_7
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    .line 863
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

    .line 900
    :cond_19
    :goto_8
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0441\u044f \u0441 \u043e\u0448\u0438\u0431\u043a\u043e\u0439"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 901
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 902
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/anomaly/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_1a

    goto :goto_9

    :cond_1a
    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda96;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda96;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    :goto_9
    const-string v0, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430"

    invoke-direct {p0, v0, v1, v2}, Lru/stalker/anomaly/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_1b
    :goto_a
    return-void
.end method

.method private res(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 1541
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    .line 1542
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1543
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private resumeRunningGame()V
    .locals 4

    .line 456
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 457
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 459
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

    .line 460
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":game_anomaly"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 461
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/anomaly/GameActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x20000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private screenSize()[I
    .locals 3

    .line 2794
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 2795
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 2796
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

    .line 1597
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1598
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1599
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    const v2, 0x7f0100c6

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    .line 1600
    :cond_0
    new-instance v2, Lru/stalker/anomaly/LauncherActivity$MetalPanel;

    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v2, v3, v4, v5}, Lru/stalker/anomaly/LauncherActivity$MetalPanel;-><init>(Landroid/graphics/Bitmap;FF)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1601
    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x267fc9

    .line 1602
    invoke-direct {p0, p2, v2, v3}, Lru/stalker/anomaly/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    .line 1603
    sget-object v2, Lru/stalker/anomaly/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1604
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const v1, 0x3e6147ae    # 0.22f

    .line 1605
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1606
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1607
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    const/16 p2, 0x8

    :goto_0
    invoke-direct {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private sendManual()V
    .locals 6

    .line 1218
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1219
    invoke-direct {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->sendManual(Ljava/lang/String;)V

    return-void

    .line 1222
    :cond_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1223
    const-string v2, "\u0427\u0442\u043e \u0441\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c? \u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: \u0432\u044b\u043b\u0435\u0442 \u043f\u0440\u0438 \u043f\u0435\u0440\u0435\u0445\u043e\u0434\u0435 \u043d\u0430 \u042f\u043d\u0442\u0430\u0440\u044c"

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    .line 1224
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setMinLines(I)V

    const/4 v2, 0x5

    .line 1225
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    const/4 v2, 0x1

    .line 1226
    new-array v2, v2, [Landroid/text/InputFilter;

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/16 v4, 0x1f4

    invoke-direct {v3, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 1227
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1228
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1229
    div-int/lit8 v5, v2, 0x2

    invoke-virtual {v3, v2, v5, v2, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1230
    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1231
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443"

    .line 1232
    invoke-static {v4}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1233
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"

    .line 1234
    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda33;

    invoke-direct {v4, p0, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda33;-><init>(Lru/stalker/anomaly/LauncherActivity;Landroid/widget/EditText;)V

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u0421\u043d\u0438\u043c\u043e\u043a \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    .line 1236
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda34;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda34;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 1237
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1238
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private sendManual(Ljava/lang/String;)V
    .locals 3

    .line 1242
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 1243
    const-string p1, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u0430 \u2014 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u043d\u0435\u0447\u0435\u0433\u043e."

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1247
    :cond_0
    const-string v1, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e \u0436\u0443\u0440\u043d\u0430\u043b\u2026"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 1248
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda37;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda37;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/io/File;Ljava/lang/String;)V

    const-string p1, "manual-report"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1270
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private sendRunReport(Ljava/io/File;JZ)V
    .locals 8

    .line 1009
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/anomaly/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v5

    if-nez v5, :cond_1

    if-eqz p4, :cond_0

    .line 1010
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_1

    :cond_0
    return-void

    .line 1011
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda105;

    move-object v2, p0

    move-object v7, p1

    move-wide v3, p2

    move v6, p4

    invoke-direct/range {v1 .. v7}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda105;-><init>(Lru/stalker/anomaly/LauncherActivity;JZZLjava/io/File;)V

    const-string p1, "run-report"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1105
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private setLanguage(Ljava/lang/String;)V
    .locals 2

    .line 1614
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "game_lang"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 1615
    invoke-static {p0}, Lru/stalker/anomaly/Lang;->init(Landroid/content/Context;)V

    .line 1616
    const-string v0, "eng"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "Language: English (launcher and game)"

    goto :goto_0

    :cond_0
    const-string p1, "\u042f\u0437\u044b\u043a: \u0440\u0443\u0441\u0441\u043a\u0438\u0439 (\u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0438 \u0438\u0433\u0440\u0430)"

    :goto_0
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 1618
    iget-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    if-eqz p1, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "page"

    const-string v1, "settings"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1619
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->recreate()V

    return-void
.end method

.method private setP2pWay(Z)V
    .locals 2

    .line 2536
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    xor-int/lit8 p1, p1, 0x1

    const-string v1, "dl_own_link"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2537
    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const/4 v0, 0x0

    iput-object v0, p1, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    .line 2538
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->applyP2pWay()V

    .line 2539
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->updateDownload()V

    return-void
.end method

.method private settingsHost()Lru/stalker/anomaly/SettingsPage$Host;
    .locals 1

    .line 1623
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$5;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LauncherActivity$5;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    return-object v0
.end method

.method private shopPacksBeforeStart(Ljava/io/File;)V
    .locals 5

    .line 2294
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2295
    invoke-static {p0}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 2296
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2297
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;

    invoke-direct {v4, v0, v1, p1, v2}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda79;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V

    const-string v0, "shop-packs-ask"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2307
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    const-wide/16 v0, 0xbb8

    .line 2308
    :try_start_0
    invoke-virtual {v3, v0, v1}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2310
    monitor-enter v2

    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2311
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ShopPacks$Pack;

    .line 2312
    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda80;

    invoke-direct {v2, p0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda80;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/ShopPacks$Pack;)V

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2314
    :try_start_2
    new-instance v2, Lru/stalker/anomaly/LauncherActivity$12;

    invoke-direct {v2, p0, v1}, Lru/stalker/anomaly/LauncherActivity$12;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/ShopPacks$Pack;)V

    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p0, p1, v1, v2, v3}, Lru/stalker/anomaly/ShopPacks;->ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;Lru/stalker/anomaly/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 2310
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

    .line 2229
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 2230
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x7c

    .line 2231
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_1

    .line 2232
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2233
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

    .line 2234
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

    .line 2236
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

.method private showBroadcastDialog(Lru/stalker/anomaly/Broadcasts$Item;)V
    .locals 6

    .line 388
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 389
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 390
    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 391
    iget-object v2, p1, Lru/stalker/anomaly/Broadcasts$Item;->image:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 392
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 393
    iget-object v3, p1, Lru/stalker/anomaly/Broadcasts$Item;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 394
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const/high16 v3, 0x435c0000    # 220.0f

    .line 395
    invoke-direct {p0, v3}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 396
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 397
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 398
    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 399
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 401
    :cond_0
    iget-object v2, p1, Lru/stalker/anomaly/Broadcasts$Item;->body:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 402
    iget-object v2, p1, Lru/stalker/anomaly/Broadcasts$Item;->body:Ljava/lang/String;

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0x231b19

    invoke-direct {p0, v2, v3, v4}, Lru/stalker/anomaly/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 403
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setAutoLinkMask(I)V

    .line 404
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 405
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 406
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 408
    :cond_1
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 409
    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 410
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 411
    iget-object v2, p1, Lru/stalker/anomaly/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p1, Lru/stalker/anomaly/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 412
    :cond_2
    iget-object v2, p1, Lru/stalker/anomaly/Broadcasts$Item;->buttons:Ljava/util/List;

    .line 413
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 414
    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda62;

    invoke-direct {v2, p0, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda62;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/Broadcasts$Item;)V

    const-string v3, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    .line 416
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_6

    .line 417
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/Broadcasts$Button;

    .line 418
    new-instance v5, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda63;

    invoke-direct {v5, p0, v4, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda63;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/Broadcasts$Button;Lru/stalker/anomaly/Broadcasts$Item;)V

    if-nez v3, :cond_4

    .line 423
    iget-object v4, v4, Lru/stalker/anomaly/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    :cond_4
    if-ne v3, v1, :cond_5

    .line 424
    iget-object v4, v4, Lru/stalker/anomaly/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    .line 425
    :cond_5
    iget-object v4, v4, Lru/stalker/anomaly/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 429
    :cond_6
    :goto_2
    iget-object v2, p1, Lru/stalker/anomaly/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v3, "important"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 430
    invoke-static {p0, p1}, Lru/stalker/anomaly/Broadcasts;->markShown(Landroid/content/Context;Lru/stalker/anomaly/Broadcasts$Item;)V

    .line 431
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showCoopEnded(Ljava/lang/String;)V
    .locals 2

    .line 2754
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2755
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    .line 2756
    const-string v1, "\u041a \u043e\u0442\u0440\u044f\u0434\u0430\u043c"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v1, 0x0

    .line 2757
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method private showCopyHelp()V
    .locals 3

    .line 2701
    invoke-static {}, Lru/stalker/anomaly/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041f\u043e\u0440\u0442\u0443 \u043d\u0443\u0436\u043d\u0430 \u00abS.T.A.L.K.E.R. Anomaly\u00bb \u0432\u0435\u0440\u0441\u0438\u0438 1.5.3 \u2014 \u0431\u0435\u0441\u043f\u043b\u0430\u0442\u043d\u0430\u044f \u0441\u0430\u043c\u043e\u0441\u0442\u043e\u044f\u0442\u0435\u043b\u044c\u043d\u0430\u044f \u0438\u0433\u0440\u0430.\n\n\u0410\u0440\u0445\u0438\u0432 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f. \u041d\u0430 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0438 \u043c\u043e\u0436\u043d\u043e \u0432\u0441\u0442\u0430\u0432\u0438\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b (\u0430\u0440\u0445\u0438\u0432 .7z \u0438\u043b\u0438 .zip, \u043f\u0430\u043f\u043a\u0430 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435) \u2014 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0441\u043a\u0430\u0447\u0430\u0435\u0442 \u0435\u0451 \u0438 \u0441\u0430\u043c \u0440\u0430\u0441\u043f\u0430\u043a\u0443\u0435\u0442. \u0418\u043b\u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0442\u0430\u043c \u00ab\u041e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432\u00bb \u2014 \u0438\u0433\u0440\u0443 \u0440\u0430\u0437\u0434\u0430\u044e\u0442 \u0441\u0430\u043c\u0438 \u0438\u0433\u0440\u043e\u043a\u0438.\n\n\u0415\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u0443\u0436\u0435 \u0435\u0441\u0442\u044c \u043d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435 \u2014 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 db \u0446\u0435\u043b\u0438\u043a\u043e\u043c (\u043e\u043a\u043e\u043b\u043e 16 \u0413\u0411) \u2014 \u0432\u043d\u0443\u0442\u0440\u0438 configs, levels, meshes, sounds, textures \u0438 \u0444\u0430\u0439\u043b files.db0. \u041e\u0441\u0442\u0430\u043b\u044c\u043d\u044b\u0435 \u043f\u0430\u043f\u043a\u0438 (bin, appdata, tools, gamedata) \u043d\u0435 \u043d\u0443\u0436\u043d\u044b.\n\n\u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/Download/S.T.A.L.K.E.R. Anomaly\n\n\u0421\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0433\u043e \u043c\u0435\u0441\u0442\u0430 \u043d\u0443\u0436\u043d\u043e \u043e\u043a\u043e\u043b\u043e 21 \u0413\u0411: 16 \u0413\u0411 \u0437\u0430\u0439\u043c\u0451\u0442 \u043f\u0430\u043f\u043a\u0430 db \u0438 \u0435\u0449\u0451 \u043e\u043a\u043e\u043b\u043e 4 \u0413\u0411 \u2014 \u043a\u044d\u0448 \u0443\u0440\u043e\u0432\u043d\u0435\u0439 \u043f\u0440\u0438 \u043f\u0435\u0440\u0432\u044b\u0445 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0445.\n\n\u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u043d\u0430\u0439\u0434\u0451\u0442 \u043f\u0430\u043f\u043a\u0443 \u0441\u0430\u043c, \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u0435\u0451 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445. \u0420\u0443\u0441\u0441\u043a\u0438\u0439 \u044f\u0437\u044b\u043a \u0432 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u0443\u0436\u0435 \u0435\u0441\u0442\u044c."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 2695
    const-string v2, "\u041f\u0435\u0440\u0435\u043d\u043e\u0441 \u0441 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430"

    invoke-direct {p0, v2, v0, v1}, Lru/stalker/anomaly/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showFirstLaunchGuide()Z
    .locals 6

    .line 2950
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "setup_guide_seen"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-nez v0, :cond_4

    .line 2951
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->hasStorage()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 2952
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 2955
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_2

    invoke-static {}, Lru/stalker/anomaly/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    .line 2956
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_3

    .line 2957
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

    .line 2958
    invoke-direct {p0, v2}, Lru/stalker/anomaly/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 2959
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "\u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u00b7 Anomaly"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "1. \u041f\u0430\u043f\u043a\u0443 db \u043c\u043e\u0436\u043d\u043e \u0446\u0435\u043b\u0438\u043a\u043e\u043c \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0438\u0437 \u0438\u0433\u0440\u044b \u043d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0442\u044c. \u0414\u043b\u044f \u0438\u0433\u0440\u044b \u0438 \u043a\u044d\u0448\u0430 \u043d\u0443\u0436\u043d\u043e \u043e\u043a\u043e\u043b\u043e 21 \u0413\u0411."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\n2. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0441\u043f\u043e\u0441\u043e\u0431\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0443\u0436\u0435 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u043e\u0439.\n\n3. \u0412\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u043a \u043a\u043d\u043e\u043f\u043a\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb. \u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442 \u0444\u0430\u0439\u043b\u044b \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442 \u0438\u0433\u0440\u0443."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2960
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda93;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda93;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    .line 2963
    const-string v4, "\u0421\u043f\u043e\u0441\u043e\u0431\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438"

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda94;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda94;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    .line 2967
    const-string v4, "\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443"

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "\u041f\u043e\u0437\u0436\u0435"

    .line 2972
    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    :cond_4
    :goto_1
    return v1
.end method

.method private showLog()V
    .locals 3

    .line 2748
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    const-string v0, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u0430."

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/16 v1, 0x78

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v0

    .line 2749
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda96;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda96;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    .line 2748
    :goto_1
    const-string v2, "\u0416\u0443\u0440\u043d\u0430\u043b \u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    invoke-direct {p0, v2, v0, v1}, Lru/stalker/anomaly/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showLowRamGuide()Z
    .locals 4

    .line 2978
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->testArgs:Ljava/lang/String;

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "low_ram_guide_seen"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2979
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 2980
    :cond_1
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->limitedRam()Z

    move-result v0

    if-nez v0, :cond_2

    return v1

    .line 2981
    :cond_2
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041c\u0430\u043b\u043e \u043e\u043f\u0435\u0440\u0430\u0442\u0438\u0432\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2982
    invoke-static {}, Lru/stalker/anomaly/LauncherActivity;->lowRamMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda58;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda58;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    .line 2983
    const-string v3, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041f\u043e\u0437\u0436\u0435"

    const/4 v3, 0x0

    .line 2987
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    return v2

    :cond_3
    :goto_0
    return v1
.end method

.method private showMovedNotice()V
    .locals 5

    .line 604
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_6

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_4

    .line 605
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "ru.stalker.soc"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 607
    invoke-static {}, Lru/stalker/anomaly/Lang;->english()Z

    move-result v1

    .line 608
    new-instance v2, Landroid/app/AlertDialog$Builder;

    const v3, 0x10302d1

    invoke-direct {v2, p0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    if-eqz v1, :cond_1

    .line 609
    const-string v3, "Everything moved to \u00abS.T.A.L.K.E.R\u00bb"

    goto :goto_0

    :cond_1
    const-string v3, "\u0412\u0441\u0451 \u043f\u0435\u0440\u0435\u0448\u043b\u043e \u0432 \u00abS.T.A.L.K.E.R\u00bb"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    if-eqz v1, :cond_2

    .line 611
    const-string v3, "Your game folder, button layout, controls and settings are now in the common \u00abS.T.A.L.K.E.R\u00bb launcher \u2014 all four games, the shop, the community and multiplayer in one place. Your wallet and tokens are shared. You can remove this launcher."

    goto :goto_1

    .line 613
    :cond_2
    const-string v3, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u043a\u043d\u043e\u043f\u043e\u043a, \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043f\u0435\u0440\u0435\u043d\u0435\u0441\u0435\u043d\u044b \u0432 \u043e\u0431\u0449\u0438\u0439 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u00abS.T.A.L.K.E.R\u00bb \u2014 \u0432 \u043d\u0451\u043c \u0432\u0441\u0435 \u0447\u0435\u0442\u044b\u0440\u0435 \u0438\u0433\u0440\u044b, \u043c\u0430\u0433\u0430\u0437\u0438\u043d, \u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e \u0438 \u0441\u0435\u0442\u0435\u0432\u0430\u044f \u0438\u0433\u0440\u0430. \u041a\u043e\u0448\u0435\u043b\u0451\u043a \u0438 \u0436\u0435\u0442\u043e\u043d\u044b \u043e\u0431\u0449\u0438\u0435. \u042d\u0442\u043e\u0442 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043c\u043e\u0436\u043d\u043e \u0443\u0434\u0430\u043b\u0438\u0442\u044c."

    .line 610
    :goto_1
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    if-eqz v1, :cond_3

    .line 615
    const-string v3, "Later"

    goto :goto_2

    :cond_3
    const-string v3, "\u041f\u043e\u0437\u0436\u0435"

    :goto_2
    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    if-eqz v0, :cond_5

    if-eqz v1, :cond_4

    .line 616
    const-string v1, "Open"

    goto :goto_3

    :cond_4
    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c"

    :goto_3
    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda64;

    invoke-direct {v3, p0, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda64;-><init>(Lru/stalker/anomaly/LauncherActivity;Landroid/content/Intent;)V

    invoke-virtual {v2, v1, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 617
    :cond_5
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_6
    :goto_4
    return-void
.end method

.method private showPage(Landroid/view/View;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2352
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v2, :cond_0

    invoke-direct {v0}, Lru/stalker/anomaly/LauncherActivity;->refreshShopTile()V

    invoke-direct {v0}, Lru/stalker/anomaly/LauncherActivity;->checkShopPacks()V

    .line 2353
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->downloadPage:Landroid/view/View;

    if-ne v1, v2, :cond_1

    invoke-direct {v0}, Lru/stalker/anomaly/LauncherActivity;->updateDownload()V

    .line 2354
    :cond_1
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->settingsPage:Landroid/view/View;

    if-ne v1, v2, :cond_2

    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->settingsUi:Lru/stalker/anomaly/SettingsPage;

    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lru/stalker/anomaly/SettingsPage;->reload()V

    .line 2355
    :cond_2
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->modsUi:Lru/stalker/anomaly/ModsPage;

    if-eqz v2, :cond_4

    .line 2356
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->modsPage:Landroid/view/View;

    if-ne v1, v3, :cond_3

    invoke-virtual {v2}, Lru/stalker/anomaly/ModsPage;->onShow()V

    goto :goto_0

    .line 2357
    :cond_3
    invoke-virtual {v2}, Lru/stalker/anomaly/ModsPage;->onHide()V

    .line 2359
    :cond_4
    :goto_0
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    if-eqz v2, :cond_6

    .line 2360
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    if-ne v1, v3, :cond_5

    invoke-virtual {v2}, Lru/stalker/anomaly/ShopPage;->onShow()V

    goto :goto_1

    .line 2361
    :cond_5
    invoke-virtual {v2}, Lru/stalker/anomaly/ShopPage;->onHide()V

    .line 2363
    :cond_6
    :goto_1
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    if-eqz v2, :cond_9

    .line 2364
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    if-ne v1, v3, :cond_7

    invoke-virtual {v2}, Lru/stalker/anomaly/SocialPage;->onShow()V

    goto :goto_2

    .line 2365
    :cond_7
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    invoke-virtual {v2}, Lru/stalker/anomaly/SocialPage;->onHide()V

    .line 2366
    :cond_8
    :goto_2
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v2, :cond_9

    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    invoke-virtual {v2}, Lru/stalker/anomaly/SocialPage;->pollBadge()V

    .line 2368
    :cond_9
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->mpUi:Lru/stalker/anomaly/MpLobby;

    if-eqz v2, :cond_b

    .line 2369
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->mpPage:Landroid/view/View;

    if-ne v1, v3, :cond_a

    invoke-virtual {v2}, Lru/stalker/anomaly/MpLobby;->onShow()V

    goto :goto_3

    .line 2370
    :cond_a
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_b

    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->mpUi:Lru/stalker/anomaly/MpLobby;

    invoke-virtual {v2}, Lru/stalker/anomaly/MpLobby;->onHide()V

    .line 2372
    :cond_b
    :goto_3
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->mainExtras:Landroid/view/View;

    const-wide/16 v3, 0xa0

    const-wide/16 v5, 0x78

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    if-eqz v2, :cond_d

    .line 2373
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2374
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v2, :cond_c

    .line 2375
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    .line 2376
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_4

    .line 2378
    :cond_c
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v10, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda15;

    invoke-direct {v10, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda15;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v2, v10}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2381
    :cond_d
    :goto_4
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->onlineBadge:Lru/stalker/anomaly/OnlineBadge;

    if-eqz v2, :cond_10

    invoke-virtual {v2}, Lru/stalker/anomaly/OnlineBadge;->getVisibility()I

    move-result v2

    if-nez v2, :cond_10

    .line 2382
    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->onlineBadge:Lru/stalker/anomaly/OnlineBadge;

    invoke-virtual {v2}, Lru/stalker/anomaly/OnlineBadge;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    iget-object v10, v0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v10, :cond_e

    move v10, v8

    goto :goto_5

    :cond_e
    move v10, v9

    :goto_5
    invoke-virtual {v2, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    iget-object v10, v0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v10, :cond_f

    move-wide v10, v3

    goto :goto_6

    :cond_f
    move-wide v10, v5

    :goto_6
    invoke-virtual {v2, v10, v11}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2383
    :cond_10
    iget-object v10, v0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    iget-object v11, v0, Lru/stalker/anomaly/LauncherActivity;->settingsPage:Landroid/view/View;

    iget-object v12, v0, Lru/stalker/anomaly/LauncherActivity;->downloadPage:Landroid/view/View;

    iget-object v13, v0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    iget-object v14, v0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    iget-object v15, v0, Lru/stalker/anomaly/LauncherActivity;->modsPage:Landroid/view/View;

    iget-object v2, v0, Lru/stalker/anomaly/LauncherActivity;->mpPage:Landroid/view/View;

    move-object/from16 v16, v2

    filled-new-array/range {v10 .. v16}, [Landroid/view/View;

    move-result-object v2

    move v10, v7

    :goto_7
    const/4 v11, 0x7

    if-ge v10, v11, :cond_13

    aget-object v11, v2, v10

    if-eqz v11, :cond_12

    if-eq v11, v1, :cond_12

    .line 2384
    invoke-virtual {v11}, Landroid/view/View;->getVisibility()I

    move-result v12

    if-eqz v12, :cond_11

    goto :goto_8

    .line 2385
    :cond_11
    invoke-virtual {v11}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v12

    invoke-virtual {v12, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v12

    invoke-virtual {v12, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v12

    new-instance v13, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda16;

    invoke-direct {v13, v11}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda16;-><init>(Landroid/view/View;)V

    invoke-virtual {v12, v13}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_12
    :goto_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_7

    .line 2387
    :cond_13
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_14

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v2

    cmpl-float v2, v2, v8

    if-nez v2, :cond_14

    return-void

    .line 2388
    :cond_14
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2389
    invoke-virtual {v1, v9}, Landroid/view/View;->setAlpha(F)V

    .line 2390
    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    .line 2391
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

    .line 2163
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    sget-object v0, Lru/stalker/anomaly/ZoneBackdrop;->PLACES:[[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 2164
    :cond_0
    sget-object v0, Lru/stalker/anomaly/ZoneBackdrop;->PLACES:[[Ljava/lang/String;

    aget-object p1, v0, p1

    .line 2165
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->place:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2166
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->place:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda41;-><init>(Lru/stalker/anomaly/LauncherActivity;[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2170
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private showStaticLightNotice()V
    .locals 4

    .line 2711
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2712
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u2014 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435"

    .line 2713
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0427\u0442\u043e\u0431\u044b \u0438\u0433\u0440\u0430 \u0448\u043b\u0430 \u0431\u044b\u0441\u0442\u0440\u0435\u0435, \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u043d\u0430 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435: \u043f\u043e \u043e\u0442\u0447\u0451\u0442\u0430\u043c \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u043d\u0430 \u0442\u0430\u043a\u0438\u0445 \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f\u0430\u0445 \u044d\u0442\u043e \u0432 \u043f\u043e\u043b\u0442\u043e\u0440\u0430\u2013\u0434\u0432\u0430 \u0440\u0430\u0437\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043a\u0430\u0434\u0440\u043e\u0432 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0443.\n\n\u0415\u0441\u043b\u0438 \u0432\u0430\u043c \u0434\u043e\u0440\u043e\u0436\u0435 \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u0435 \u0442\u0435\u043d\u0438 \u0438 \u0441\u0432\u0435\u0442 \u0444\u043e\u043d\u0430\u0440\u044f \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u043f\u0440\u0435\u0436\u043d\u0435\u0435. \u041f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u0438 \u043f\u043e\u0437\u0436\u0435: \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438 \u2192 \u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435."

    .line 2714
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0425\u043e\u0440\u043e\u0448\u043e"

    const/4 v3, 0x0

    .line 2717
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/io/File;)V

    .line 2718
    const-string v0, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u0435"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2723
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 2761
    invoke-direct {p0, p1, p2, v0}, Lru/stalker/anomaly/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 2767
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$14;

    invoke-direct {v0, p0, p0}, Lru/stalker/anomaly/LauncherActivity$14;-><init>(Lru/stalker/anomaly/LauncherActivity;Landroid/content/Context;)V

    .line 2772
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41300000    # 11.0f

    .line 2773
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const p2, -0x231b19

    .line 2774
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2775
    sget-object p2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p2, 0x1

    .line 2776
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/high16 p2, 0x41400000    # 12.0f

    .line 2777
    invoke-direct {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result p2

    invoke-virtual {v0, v1, v2, v3, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2778
    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2779
    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2780
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda102;

    invoke-direct {v0, p2}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda102;-><init>(Landroid/widget/ScrollView;)V

    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 2781
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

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

    .line 2788
    new-instance p2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda103;

    invoke-direct {p2, p3}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda103;-><init>(Ljava/lang/Runnable;)V

    const-string p3, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2789
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showUpdateDialog(Lru/stalker/anomaly/UpdateChecker$Info;)V
    .locals 13

    .line 435
    invoke-static {p0}, Lru/stalker/anomaly/UpdateChecker;->cancelNotification(Landroid/content/Context;)V

    .line 436
    iget-wide v0, p1, Lru/stalker/anomaly/UpdateChecker$Info;->size:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v1, p1, Lru/stalker/anomaly/UpdateChecker$Info;->size:J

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

    .line 438
    :goto_0
    iget-object v1, p1, Lru/stalker/anomaly/UpdateChecker$Info;->changelog:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/anomaly/UpdateChecker;->releaseNotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 439
    invoke-static {p0}, Lru/stalker/anomaly/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lru/stalker/anomaly/UpdateChecker$Info;->version:Ljava/lang/String;

    .line 440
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

    .line 442
    iget-object v0, p1, Lru/stalker/anomaly/UpdateChecker$Info;->version:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u0430 \u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda7;

    invoke-direct {v9, p0, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/UpdateChecker$Info;)V

    new-instance v11, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda8;

    invoke-direct {v11, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const-string v12, "\u041f\u043e\u0437\u0436\u0435"

    const-string v8, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const-string v10, "\u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c"

    move-object v5, p0

    invoke-static/range {v5 .. v12}, Lru/stalker/anomaly/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 2

    .line 1554
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1555
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 1556
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v1, 0x11

    .line 1557
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1558
    sget-object v1, Lru/stalker/anomaly/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_0

    const/high16 v1, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41800000    # 16.0f

    .line 1559
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_1

    const v1, 0x3e23d70a    # 0.16f

    goto :goto_1

    :cond_1
    const v1, 0x3df5c28f    # 0.12f

    .line 1560
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1561
    const-string v1, "anomaly"

    invoke-static {v0, p2, v1}, Lru/stalker/hub/Skin;->styleButton(Landroid/widget/TextView;ZLjava/lang/String;)V

    .line 1562
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1563
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1564
    invoke-direct {p0, p3}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p1, 0x41e00000    # 28.0f

    .line 1565
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result p2

    const/high16 p3, 0x40800000    # 4.0f

    invoke-direct {p0, p3}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result p3

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result p1

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, p2, p3, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private socialHostDir()Ljava/io/File;
    .locals 4

    .line 592
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "appdata"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 2907
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    const-string p1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u0438\u0433\u0440\u0443"

    return-object p1

    .line 2908
    :cond_0
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-eqz v0, :cond_1

    const-string p1, "\u0418\u0433\u0440\u0430 \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u0442\u0441\u044f"

    return-object p1

    .line 2909
    :cond_1
    const-string v0, "gs"

    const-string v1, "mode"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "\u042d\u0442\u043e\u0442 \u043e\u0442\u0440\u044f\u0434 \u0438\u0433\u0440\u0430\u0435\u0442 \u0441 \u043c\u043e\u0434\u043e\u043c, \u043a\u043e\u0442\u043e\u0440\u043e\u0433\u043e \u043d\u0435\u0442 \u0432 \u00ab\u0427\u0438\u0441\u0442\u043e\u043c \u043d\u0435\u0431\u0435\u00bb"

    return-object p1

    .line 2910
    :cond_2
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2911
    const-string v2, "role"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "host"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    goto :goto_0

    :cond_3
    const-string v3, "guest"

    :goto_0
    const-string v2, "coop_role"

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2912
    const-string v2, "id"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "coop_room"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2913
    const-string v2, "key"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "coop_key"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2914
    const-string v2, "relay"

    const-string v3, "stalker-mobile.ru:5450"

    invoke-virtual {p1, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 2915
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v5}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    const-string v6, "appdata"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v5, "shop"

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2916
    invoke-static {}, Lru/stalker/anomaly/ShopApi;->devDevice()Z

    move-result v4

    if-eqz v4, :cond_4

    invoke-static {v3}, Lru/stalker/anomaly/ShopApi;->base(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "https://stalker-mobile.ru/api/shop/"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4

    const-string v2, "10.0.2.2:5450"

    .line 2917
    :cond_4
    const-string v3, "coop_relay"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2918
    const-string v2, "coop_nick"

    invoke-virtual {v0, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2920
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2921
    invoke-static {p2}, Lru/stalker/anomaly/CoopApi;->mpMode(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_5

    const-string v1, "coop_mode"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2922
    :cond_5
    const-string p2, "battle"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_a

    .line 2924
    const-string p2, "variant"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2925
    const-string v1, "[a-z]{3,16}"

    invoke-virtual {p2, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const-string v1, "arena_variant"

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2926
    :cond_6
    const-string p2, "side"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    const/4 v1, 0x1

    if-eq p2, v1, :cond_7

    const/4 v1, 0x2

    if-ne p2, v1, :cond_8

    .line 2927
    :cond_7
    const-string v1, "arena_side"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, v1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2928
    :cond_8
    const-string p2, "a"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v1, "b"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 2929
    const-string v1, "color"

    const-string v2, "name"

    const-string v3, "emblem"

    if-eqz p2, :cond_9

    .line 2930
    const-string v4, "arena_t1"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v0, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2931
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

    .line 2934
    const-string p2, "arena_t2"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p2, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2935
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

    .line 2938
    :cond_a
    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 2940
    iget-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_d

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_b

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->mpPage:Landroid/view/View;

    goto :goto_1

    .line 2941
    :cond_b
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz p1, :cond_c

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_c

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    goto :goto_1

    :cond_c
    move-object p1, p2

    :goto_1
    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubBackPage:Landroid/view/View;

    .line 2942
    :cond_d
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    .line 2943
    iget-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    if-eqz p1, :cond_e

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->hubLaunchScreen()V

    .line 2944
    :cond_e
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->play()V

    return-object p2
.end method

.method private startDirSearch()V
    .locals 7

    .line 1495
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->dirSearching:Z

    if-nez v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/anomaly/LauncherActivity;->dirSearchedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v4, 0x3a98

    cmp-long v0, v0, v4

    const-wide/16 v4, 0x0

    if-gez v0, :cond_0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1496
    :cond_0
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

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

    .line 1497
    :goto_0
    iput-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->dirSearching:Z

    .line 1498
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda36;-><init>(Lru/stalker/anomaly/LauncherActivity;Z)V

    const-string v0, "find-game-dir"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1523
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_1
    return-void
.end method

.method private startDownload()V
    .locals 4

    .line 2571
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 2572
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->hasStorage()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->askStorage()V

    return-void

    .line 2573
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2574
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->p2pWay()Z

    move-result v1

    const-string v2, "https://stalker-mobile.ru/files/anomaly/Anomaly-1.5.3-Full.2.7z"

    if-nez v1, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2576
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2577
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const-string v1, "\u0410\u0440\u0445\u0438\u0432 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b: \u0430\u0440\u0445\u0438\u0432 .7z \u0438\u043b\u0438 .zip, \u043f\u0430\u043f\u043a\u0443 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435 \u0438\u043b\u0438 \u043d\u0430 \u0441\u0432\u043e\u0451\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0435. \u0418\u043b\u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u041e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432\u00bb."

    iput-object v1, v0, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    .line 2578
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->updateDownload()V

    return-void

    .line 2581
    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "dl_link"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2582
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v1, v3, :cond_4

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_4

    .line 2584
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-virtual {p0, v1, v3}, Lru/stalker/anomaly/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 2586
    :cond_4
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->p2pWay()Z

    move-result v1

    if-eqz v1, :cond_5

    move-object v0, v2

    .line 2590
    :cond_5
    new-instance v2, Landroid/content/Intent;

    const-class v3, Lru/stalker/anomaly/DownloadService;

    invoke-direct {v2, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "ru.stalker.anomaly.download.START"

    .line 2591
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v2

    const-string v3, "link"

    .line 2592
    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v2, "p2p"

    .line 2593
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    .line 2594
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    const-string v3, "dir"

    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 2596
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const/4 v3, 0x1

    iput-boolean v3, v2, Lru/stalker/anomaly/DownloadService$State;->running:Z

    .line 2597
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const/4 v3, 0x0

    iput-object v3, v2, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    .line 2598
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-object v3, v2, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    .line 2599
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const/4 v3, 0x0

    iput-boolean v3, v2, Lru/stalker/anomaly/DownloadService$State;->finished:Z

    .line 2600
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    if-eqz v1, :cond_6

    const-string v3, "\u0418\u0449\u0443 \u0434\u0440\u0443\u0433\u0438\u0445 \u0438\u0433\u0440\u043e\u043a\u043e\u0432\u2026"

    goto :goto_0

    :cond_6
    const-string v3, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    :goto_0
    iput-object v3, v2, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    .line 2601
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-boolean v1, v2, Lru/stalker/anomaly/DownloadService$State;->p2p:Z

    .line 2602
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 2603
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->updateDownload()V

    return-void
.end method

.method private startFailToast()V
    .locals 2

    .line 1972
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 1973
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method private startModDownload(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 2608
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_2

    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2609
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 2611
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 2613
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/anomaly/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ru.stalker.anomaly.download.START"

    .line 2614
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2615
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dir"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "mod"

    .line 2616
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "parts"

    .line 2617
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 2618
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    .line 2619
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-object p1, v0, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    .line 2620
    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const/4 v0, 0x0

    iput-object v0, p1, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    .line 2621
    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lru/stalker/anomaly/DownloadService$State;->finished:Z

    .line 2622
    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lru/stalker/anomaly/DownloadService$State;->total:J

    iput-wide v1, p1, Lru/stalker/anomaly/DownloadService$State;->done:J

    .line 2623
    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const-string v0, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u0444\u0430\u0439\u043b\u043e\u0432 \u043c\u043e\u0434\u0430\u2026"

    iput-object v0, p1, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    .line 2624
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_2
    :goto_0
    return-void
.end method

.method private startTestDownload(Landroid/content/Intent;)V
    .locals 5

    const-string v0, "test download to "

    if-eqz p1, :cond_3

    .line 239
    const-string v1, "dl_test_link"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 240
    :cond_0
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 241
    const-string v3, "dl_test_dir"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 242
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 243
    invoke-virtual {p1, v3}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    if-eqz v4, :cond_3

    .line 244
    const-string p1, "https://"

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz p1, :cond_1

    goto :goto_0

    .line 246
    :cond_1
    :try_start_0
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 247
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lru/stalker/anomaly/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v3

    const-string v4, "Download"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    .line 248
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

    .line 249
    :cond_2
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lru/stalker/anomaly/DownloadService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "ru.stalker.anomaly.download.START"

    .line 250
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v3, "link"

    .line 251
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "dir"

    .line 252
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 253
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 254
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

    .line 2628
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/anomaly/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ru.stalker.anomaly.download.STOP"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 2629
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const-string v1, "\u041e\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u044e\u2026"

    iput-object v1, v0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    return-void
.end method

.method private text(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 1532
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1533
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1534
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1535
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1536
    sget-object p1, Lru/stalker/anomaly/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private static tombstoneText(Landroid/app/ApplicationExitInfo;)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x0

    .line 1144
    :try_start_0
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getTraceInputStream()Ljava/io/InputStream;

    move-result-object p0

    if-nez p0, :cond_1

    if-eqz p0, :cond_0

    .line 1164
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :cond_0
    return-object v0

    .line 1146
    :cond_1
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x4000

    .line 1147
    new-array v2, v2, [B

    .line 1149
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

    .line 1150
    :cond_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 1151
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, -0x1

    move v6, v3

    move v5, v4

    .line 1153
    :goto_1
    array-length v7, v1

    if-gt v5, v7, :cond_9

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/16 v8, 0x6000

    if-ge v7, v8, :cond_9

    .line 1154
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

    .line 1159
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

    .line 1163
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

    .line 1164
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_b
    return-object v1

    :catchall_0
    move-exception v1

    if-eqz p0, :cond_c

    .line 1144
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

    .line 970
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ui_render_ver"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->versionCode()I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ui_render"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    return-object v2
.end method

.method private updateDownload()V
    .locals 12

    .line 2646
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    .line 2647
    iget-boolean v1, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    .line 2648
    iget-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlWasRunning:Z

    if-eqz v2, :cond_0

    if-nez v1, :cond_0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refresh()V

    .line 2649
    :cond_0
    iput-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->dlWasRunning:Z

    .line 2650
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->updateMainButton()V

    .line 2651
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlButton:Landroid/widget/TextView;

    if-nez v2, :cond_1

    return-void

    :cond_1
    if-eqz v1, :cond_2

    .line 2652
    const-string v3, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    goto :goto_0

    :cond_2
    const-string v3, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2653
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    xor-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 2654
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->p2pWay:Landroid/widget/TextView;

    if-eqz v2, :cond_5

    const v3, 0x3ee66666    # 0.45f

    const/high16 v4, 0x3f800000    # 1.0f

    if-eqz v1, :cond_3

    .line 2655
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->p2pWay()Z

    move-result v5

    if-nez v5, :cond_3

    move v5, v3

    goto :goto_1

    :cond_3
    move v5, v4

    :goto_1
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setAlpha(F)V

    .line 2656
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->arcWay:Landroid/widget/TextView;

    if-eqz v1, :cond_4

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->p2pWay()Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_2

    :cond_4
    move v3, v4

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 2658
    :cond_5
    iget-boolean v2, v0, Lru/stalker/anomaly/DownloadService$State;->finished:Z

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    if-eqz v2, :cond_6

    .line 2659
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2660
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const/16 v6, 0x3e8

    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2661
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_5

    .line 2662
    :cond_6
    iget-wide v6, v0, Lru/stalker/anomaly/DownloadService$State;->total:J

    cmp-long v2, v6, v3

    if-lez v2, :cond_8

    .line 2663
    iget-wide v6, v0, Lru/stalker/anomaly/DownloadService$State;->done:J

    iget-wide v8, v0, Lru/stalker/anomaly/DownloadService$State;->total:J

    .line 2664
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2665
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    cmp-long v10, v8, v3

    if-lez v10, :cond_7

    const-wide/16 v10, 0x3e8

    mul-long/2addr v6, v10

    div-long/2addr v6, v8

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    goto :goto_3

    :cond_7
    move v6, v5

    :goto_3
    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2666
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_5

    .line 2668
    :cond_8
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2669
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_9

    move v6, v5

    goto :goto_4

    :cond_9
    const/4 v6, 0x4

    :goto_4
    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2671
    :goto_5
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    iget-object v6, v0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2672
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    const-string v6, ""

    if-eqz v1, :cond_a

    iget-wide v7, v0, Lru/stalker/anomaly/DownloadService$State;->total:J

    cmp-long v1, v7, v3

    if-lez v1, :cond_a

    invoke-static {v0}, Lru/stalker/anomaly/DownloadService;->describe(Lru/stalker/anomaly/DownloadService$State;)Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_a
    move-object v1, v6

    :goto_6
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2673
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->dlError:Landroid/widget/TextView;

    iget-object v2, v0, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    if-nez v2, :cond_b

    goto :goto_7

    :cond_b
    iget-object v6, v0, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    :goto_7
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2674
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->dlError:Landroid/widget/TextView;

    iget-object v0, v0, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    if-nez v0, :cond_c

    const/16 v5, 0x8

    :cond_c
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2675
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->p2pWay()Z

    move-result v0

    const-string v1, "."

    if-eqz v0, :cond_d

    .line 2676
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    .line 2680
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0443\u0436\u043d\u043e \u043e\u043a\u043e\u043b\u043e 21 \u0413\u0411 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0433\u043e \u043c\u0435\u0441\u0442\u0430: 17 \u0413\u0411 \u0437\u0430\u0439\u043c\u0451\u0442 \u0438\u0433\u0440\u0430 (\u044d\u0442\u043e \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u0430\u043d\u043d\u044b\u0435 \u0444\u0430\u0439\u043b\u044b \u2014 \u043f\u043e\u044d\u0442\u043e\u043c\u0443 \u0431\u043e\u043b\u044c\u0448\u0435, \u0447\u0435\u043c \u0430\u0440\u0445\u0438\u0432 9,7 \u0413\u0411 \u043d\u0430 ModDB) \u0438 \u0435\u0449\u0451 \u043e\u043a\u043e\u043b\u043e 4 \u0413\u0411 \u2014 \u043a\u044d\u0448 \u0443\u0440\u043e\u0432\u043d\u0435\u0439 \u043f\u0440\u0438 \u043f\u0435\u0440\u0432\u044b\u0445 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0445. \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0434\u0451\u0442 \u0432 \u0444\u043e\u043d\u0435 \u0438 \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u0440\u044b\u0432\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430. \u041d\u0430 \u043c\u043e\u0431\u0438\u043b\u044c\u043d\u043e\u0439 \u0441\u0435\u0442\u0438 \u0432\u0430\u0448 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u043f\u043e\u0447\u0442\u0438 \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u043e\u0442\u0434\u0430\u0451\u0442 (\u0435\u0441\u043b\u0438 \u043d\u0435 \u0440\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u044c \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445), \u0430 \u0435\u0441\u043b\u0438 \u043e\u043f\u0435\u0440\u0430\u0442\u043e\u0440 \u0443\u0440\u0435\u0436\u0435\u0442 \u043e\u0431\u043c\u0435\u043d, \u0438\u0433\u0440\u0430 \u0434\u043e\u043a\u0430\u0447\u0430\u0435\u0442\u0441\u044f \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430. \u0424\u0430\u0439\u043b\u044b \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u044e\u0442\u0441\u044f \u0432 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2676
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2683
    :cond_d
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    .line 2691
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0410\u0440\u0445\u0438\u0432 \u0438\u0433\u0440\u044b \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f: \u0442\u044b\u0441\u044f\u0447\u0438 \u0437\u0430\u0433\u0440\u0443\u0437\u043e\u043a \u043f\u043e 9,7 \u0413\u0411 \u0437\u0430\u0431\u0438\u0432\u0430\u043b\u0438 \u043a\u0430\u043d\u0430\u043b, \u0438 \u0443 \u043c\u043d\u043e\u0433\u0438\u0445 \u043f\u0435\u0440\u0435\u0441\u0442\u0430\u0432\u0430\u043b \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0442\u044c\u0441\u044f \u0441\u0430\u0439\u0442. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u00abS.T.A.L.K.E.R. Anomaly\u00bb 1.5.3: \u0430\u0440\u0445\u0438\u0432 .7z \u0438\u043b\u0438 .zip, \u043f\u0430\u043f\u043a\u0443 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435 \u0438\u043b\u0438 \u043d\u0430 \u0441\u0432\u043e\u0451\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0435. \u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u044b\u0432\u0430\u0435\u0442 \u0430\u0440\u0445\u0438\u0432 \u043f\u0440\u044f\u043c\u043e \u0432\u043e \u0432\u0440\u0435\u043c\u044f \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f \u0438 \u0431\u0435\u0440\u0451\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u043f\u0430\u043f\u043a\u0443 db. \u041d\u0443\u0436\u043d\u043e \u043e\u043a\u043e\u043b\u043e 21 \u0413\u0411 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0433\u043e \u043c\u0435\u0441\u0442\u0430: 17 \u0413\u0411 \u0437\u0430\u0439\u043c\u0451\u0442 \u0438\u0433\u0440\u0430 \u043f\u043e\u0441\u043b\u0435 \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0438 (\u0430\u0440\u0445\u0438\u0432 \u043d\u0430 ModDB \u0432\u0435\u0441\u0438\u0442 \u043e\u043a\u043e\u043b\u043e 9,7 \u0413\u0411 \u2014 \u043e\u043d \u0441\u0436\u0430\u0442, \u044d\u0442\u043e \u0442\u0430 \u0436\u0435 \u0438\u0433\u0440\u0430) \u0438 \u0435\u0449\u0451 \u043e\u043a\u043e\u043b\u043e 4 \u0413\u0411 \u2014 \u043a\u044d\u0448 \u0443\u0440\u043e\u0432\u043d\u0435\u0439 \u043f\u0440\u0438 \u043f\u0435\u0440\u0432\u044b\u0445 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0445. \u041b\u0443\u0447\u0448\u0435 \u043f\u043e Wi-Fi. \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0434\u0451\u0442 \u0432 \u0444\u043e\u043d\u0435 \u0438 \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u0440\u044b\u0432\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f. \u0418\u043b\u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u041e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432\u00bb \u2014 \u0438\u0433\u0440\u0443 \u0440\u0430\u0437\u0434\u0430\u044e\u0442 \u0441\u0430\u043c\u0438 \u0438\u0433\u0440\u043e\u043a\u0438. \u0424\u0430\u0439\u043b\u044b \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u044e\u0442\u0441\u044f \u0432 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2683
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateMainButton()V
    .locals 8

    .line 2634
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    .line 2635
    iget-wide v1, v0, Lru/stalker/anomaly/DownloadService$State;->done:J

    iget-wide v3, v0, Lru/stalker/anomaly/DownloadService$State;->total:J

    .line 2636
    iget-boolean v5, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v5, :cond_4

    .line 2637
    iget-object v0, v0, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2638
    :goto_0
    iget-object v5, p0, Lru/stalker/anomaly/LauncherActivity;->playButton:Landroid/widget/TextView;

    const-wide/16 v6, 0x0

    cmp-long v6, v3, v6

    if-lez v6, :cond_2

    if-eqz v0, :cond_1

    const-string v0, "\u041c\u043e\u0434 "

    goto :goto_1

    :cond_1
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 "

    :goto_1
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

    goto :goto_2

    :cond_2
    if-eqz v0, :cond_3

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043c\u043e\u0434\u0430\u2026"

    goto :goto_2

    :cond_3
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    :goto_2
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2640
    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->playButton:Landroid/widget/TextView;

    iget-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->playMode:Z

    if-eqz v1, :cond_5

    const-string v1, "main.play"

    const-string v2, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-static {p0, v1, v2}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_5
    const-string v1, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0433\u0440\u0443"

    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updatePda()V
    .locals 3

    .line 2174
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    if-nez v0, :cond_0

    goto :goto_0

    .line 2175
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 2176
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->lastClock:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2177
    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->lastClock:Ljava/lang/String;

    .line 2178
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v1, v1, Lru/stalker/anomaly/CsHome$Hud;->clock:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private verifyArchives()V
    .locals 8

    .line 1654
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v0, 0x0

    if-nez v2, :cond_0

    .line 1656
    const-string v1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b."

    invoke-static {p0, v1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1659
    :cond_0
    sget-object v1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean v1, v1, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v1, :cond_1

    .line 1660
    const-string v1, "\u0414\u043e\u0436\u0434\u0438\u0442\u0435\u0441\u044c \u043e\u043a\u043e\u043d\u0447\u0430\u043d\u0438\u044f \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0443."

    invoke-static {p0, v1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 1664
    :cond_1
    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    .line 1665
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1666
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 1667
    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {p0, v6}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v6

    invoke-direct {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v4

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/LauncherActivity;->dp(F)I

    move-result v7

    invoke-virtual {v0, v5, v6, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v4, 0x41500000    # 13.0f

    const v5, -0x231b19

    .line 1668
    const-string v6, "\u0427\u0438\u0442\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u0444\u0430\u0439\u043b\u043e\u0432 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb 1.5.3\u2026"

    invoke-direct {p0, v6, v4, v5}, Lru/stalker/anomaly/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    .line 1669
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1670
    new-instance v5, Landroid/widget/ProgressBar;

    const v4, 0x1010078

    const/4 v7, 0x0

    invoke-direct {v5, p0, v7, v4}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 1671
    invoke-virtual {v5, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    const/16 v1, 0xc

    .line 1672
    invoke-direct {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1673
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v4, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u0433\u0440\u044b"

    invoke-virtual {v1, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0438\u0442\u044c"

    .line 1674
    invoke-virtual {v0, v1, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    .line 1675
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda25;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda25;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    invoke-virtual {v4, v0}, Landroid/app/AlertDialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 1676
    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    .line 1678
    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda26;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    const-string v1, "verify-anomaly-archives"

    invoke-direct {v7, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1705
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private versionCode()I
    .locals 4

    const/4 v0, 0x0

    .line 1313
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 1314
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

    .line 92
    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 93
    invoke-static {p1}, Lru/stalker/anomaly/Stage;->config(Landroid/content/Context;)Landroid/content/res/Configuration;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 94
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V

    :cond_0
    return-void
.end method

.method public finish()V
    .locals 2

    .line 183
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isTaskRoot()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_0

    .line 184
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "ru.stalker.hub.HubActivity"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 185
    :catch_0
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method synthetic lambda$askDir$78$ru-stalker-anomaly-LauncherActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2734
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->normalizeDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 2735
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->fixArchivePlacement(Ljava/io/File;)I

    .line 2736
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p2

    if-lez p2, :cond_0

    .line 2737
    iget-object p2, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "game_dir"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 2739
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0412 "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb (db/configs/configs.db0)"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2741
    :goto_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$askReportsConsent$21$ru-stalker-anomaly-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 993
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "reports"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 994
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->settingsUi:Lru/stalker/anomaly/SettingsPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/anomaly/SettingsPage;->reload()V

    .line 995
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method synthetic lambda$askReportsConsent$22$ru-stalker-anomaly-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 998
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "reports"

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 999
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->settingsUi:Lru/stalker/anomaly/SettingsPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/anomaly/SettingsPage;->reload()V

    .line 1000
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$70$ru-stalker-anomaly-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2416
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->showCopyHelp()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$71$ru-stalker-anomaly-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2420
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->backToMain()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$72$ru-stalker-anomaly-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2440
    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-nez p1, :cond_0

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->setP2pWay(Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildDownloadPage$73$ru-stalker-anomaly-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2444
    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-nez p1, :cond_0

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->setP2pWay(Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildDownloadPage$74$ru-stalker-anomaly-LauncherActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2460
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->startDownload()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildDownloadPage$75$ru-stalker-anomaly-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2478
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->pasteLink()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$76$ru-stalker-anomaly-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2489
    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->stopDownload()V

    return-void

    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->startDownload()V

    return-void
.end method

.method synthetic lambda$checkShopPacks$63$ru-stalker-anomaly-LauncherActivity(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    .line 0
    const-string v0, "wallet?w="

    .line 2281
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p2

    .line 2282
    invoke-virtual {p2}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "anomaly"

    iget-object v1, p2, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "game"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p2, p2, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "orders"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/LauncherActivity;->fetchShopPacks(Ljava/io/File;Lorg/json/JSONArray;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    return-void
.end method

.method synthetic lambda$clonerNotice$19$ru-stalker-anomaly-LauncherActivity(Landroid/content/DialogInterface;I)V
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
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$coopSocialTest$83$ru-stalker-anomaly-LauncherActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    .line 2889
    const-string p1, "\u043d\u0435\u0442 \u043e\u0442\u0440\u044f\u0434\u0430"

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 2890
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

.method synthetic lambda$coopSocialTest$84$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 18

    .line 0
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x3c

    .line 2861
    const-string v5, "StalkerCoop"

    if-ge v3, v4, :cond_0

    :try_start_0
    iget-object v4, v1, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v4, :cond_0

    const-wide/16 v6, 0x1f4

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2862
    :cond_0
    invoke-direct {v1}, Lru/stalker/anomaly/LauncherActivity;->socialHostDir()Ljava/io/File;

    move-result-object v3

    invoke-static {v1, v3}, Lru/stalker/anomaly/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 2863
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

    invoke-static {v1}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v7, p1

    filled-new-array/range {v6 .. v15}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v3, v6}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    .line 2865
    const-string v3, "host"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v6, "id"

    const-string v7, "coop"

    const-string v8, "room"

    const/4 v9, 0x0

    if-eqz v3, :cond_1

    .line 2866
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

    invoke-static {v2}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v7, v2}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v2

    .line 2867
    invoke-virtual {v2}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v3

    if-eqz v3, :cond_a

    iget-object v2, v2, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto/16 :goto_6

    :cond_1
    move v3, v2

    move-object v10, v9

    :goto_1
    const/16 v11, 0x5a

    const-wide/16 v12, 0x7d0

    .line 2869
    const-string v14, "&g=anomaly"

    const-string v15, "coop?me="

    if-ge v3, v11, :cond_5

    if-nez v10, :cond_5

    .line 2870
    :try_start_2
    invoke-static {v1}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v4

    .line 2871
    invoke-virtual {v4}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v11

    if-eqz v11, :cond_2

    iget-object v4, v4, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v11, "open"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    goto :goto_2

    :cond_2
    move-object v4, v9

    :goto_2
    if-eqz v4, :cond_4

    .line 2872
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-lez v11, :cond_4

    .line 2873
    const-string v10, "action"

    const-string v11, "join"

    invoke-virtual {v4, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v10, v11, v8, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v7, v4}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v4

    .line 2874
    invoke-virtual {v4}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v10

    if-eqz v10, :cond_3

    iget-object v4, v4, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    move-object v10, v4

    goto :goto_3

    :cond_3
    move-object v10, v9

    goto :goto_3

    .line 2875
    :cond_4
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :goto_3
    add-int/lit8 v3, v3, 0x1

    const/4 v4, 0x1

    goto :goto_1

    :cond_5
    move v3, v2

    :goto_4
    const/16 v4, 0x96

    .line 2878
    const-string v7, "ready"

    if-ge v3, v4, :cond_8

    if-eqz v10, :cond_8

    :try_start_3
    const-string v4, "waitReady"

    invoke-virtual {v10, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_8

    .line 2879
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V

    .line 2880
    invoke-static {v1}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v4

    .line 2881
    invoke-virtual {v4}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v7

    if-eqz v7, :cond_6

    iget-object v4, v4, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v7, "mine"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_5

    :cond_6
    move-object v4, v9

    :goto_5
    if-eqz v4, :cond_7

    move-object v10, v4

    :cond_7
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_8
    if-eqz v10, :cond_9

    .line 2884
    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_9

    const/4 v2, 0x1

    :cond_9
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "test guest: ready "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    move-object v9, v10

    :cond_a
    :goto_6
    if-nez v9, :cond_b

    .line 2887
    const-string v2, "no room"

    goto :goto_7

    :cond_b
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

    .line 2888
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda56;

    move-object/from16 v7, p1

    invoke-direct {v0, v1, v9, v7}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda56;-><init>(Lru/stalker/anomaly/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 2893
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

.method synthetic lambda$copyMusic$44$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1741
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->importingMusic:Z

    .line 1742
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :cond_0
    return-void
.end method

.method synthetic lambda$copyMusic$45$ru-stalker-anomaly-LauncherActivity(Ljava/io/File;Landroid/net/Uri;)V
    .locals 2

    .line 0
    const-string v0, "\u0414\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u043e \u0432 \u043f\u0435\u0440\u0432\u044b\u0439 \u043f\u043b\u0435\u0439\u043b\u0438\u0441\u0442 \u041a\u041f\u041a: "

    .line 1734
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, p1, p2}, Lru/stalker/anomaly/RadioMusic;->importTrack(Landroid/content/Context;Ljava/io/File;Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 1735
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p1

    .line 1737
    :goto_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0434\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0437\u0430\u043f\u0438\u0441\u044c: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1740
    :goto_1
    new-instance p2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda38;

    invoke-direct {p2, p0, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda38;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fetchShopPacks$66$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/ShopPacks$Pack;)V
    .locals 3

    .line 2334
    iget-object v0, p1, Lru/stalker/anomaly/ShopPacks$Pack;->title:Ljava/lang/String;

    invoke-virtual {p1}, Lru/stalker/anomaly/ShopPacks$Pack;->gz()J

    move-result-wide v1

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopPacks;->mb(J)Ljava/lang/String;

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

    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$fetchShopPacks$67$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/ShopPacks$Pack;)V
    .locals 2

    .line 2340
    iget-object p1, p1, Lru/stalker/anomaly/ShopPacks$Pack;->title:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041c\u043e\u0434\u0435\u043b\u044c \u0441\u043a\u0430\u0447\u0430\u043d\u0430: \u00ab"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u00bb. \u041f\u043e\u043a\u0443\u043f\u043a\u0430 \u043f\u0440\u0438\u0434\u0451\u0442 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a \u0432 \u0438\u0433\u0440\u0435"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$firstStartNotice$99$ru-stalker-anomaly-LauncherActivity(ZLandroid/content/DialogInterface;I)V
    .locals 1

    .line 3180
    iget-object p2, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "first_start_notice"

    const/4 v0, 0x1

    invoke-interface {p2, p3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    if-eqz p1, :cond_0

    .line 3181
    const-string p1, "low_ram_guide_seen"

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 3182
    :cond_0
    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3183
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$googleMenu$48$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 1989
    const-string v0, "restore"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$49$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 1994
    const-string v0, "restore"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$50$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 1997
    const-string v0, "link"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$51$ru-stalker-anomaly-LauncherActivity(ZZ)V
    .locals 0

    .line 2005
    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/LauncherActivity;->profileStartFresh(ZZ)V

    return-void
.end method

.method synthetic lambda$googleRun$53$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 2037
    const-string v0, "restore"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleRun$54$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 2041
    const-string v0, "link"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleRun$55$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 2025
    iget-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    if-eqz v2, :cond_0

    iget-object v2, v2, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/CsHome$GoogleChip;->setBusy(Z)V

    :cond_0
    if-eqz p6, :cond_2

    .line 2026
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

    .line 2027
    :goto_1
    const-string v3, "restored"

    invoke-virtual {v3, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 "

    const/4 v5, 0x1

    if-eqz v3, :cond_4

    if-eqz p7, :cond_4

    .line 2028
    invoke-virtual {p7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 2029
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0438 \u0442\u0430\u043a \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u044d\u0442\u043e\u043c\u0443 \u043f\u0440\u043e\u0444\u0438\u043b\u044e"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v5}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_3

    .line 2031
    :cond_3
    invoke-direct {p0, p7}, Lru/stalker/anomaly/LauncherActivity;->googleSwitch(Ljava/lang/String;)V

    .line 2032
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0442 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v5}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto/16 :goto_3

    .line 2034
    :cond_4
    const-string v1, "taken"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, ""

    if-eqz v1, :cond_6

    if-eqz p2, :cond_5

    .line 2036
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

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda81;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda81;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const/4 v2, 0x0

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 2035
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

    invoke-static/range {p1 .. p8}, Lru/stalker/anomaly/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    goto :goto_3

    .line 2038
    :cond_6
    const-string v1, "none"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    if-eqz p3, :cond_8

    .line 2040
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

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda82;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda82;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const/4 v2, 0x0

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 2039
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

    invoke-static/range {p1 .. p8}, Lru/stalker/anomaly/CsHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    move-object v1, p8

    .line 2043
    invoke-static {p5, p8}, Lru/stalker/anomaly/GoogleAuth;->message(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 2044
    invoke-static {p0, v0, v5}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2046
    :cond_9
    :goto_3
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refreshGoogle()V

    return-void
.end method

.method synthetic lambda$googleUnlink$57$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 2090
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2091
    :cond_0
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2092
    :cond_1
    const-string p1, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u043e\u0442\u0432\u044f\u0437\u0430\u043d"

    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2093
    :goto_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refreshGoogle()V

    return-void
.end method

.method synthetic lambda$googleUnlink$58$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 2087
    :try_start_0
    const-string v0, "google/unlink"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 2089
    :goto_0
    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda35;

    invoke-direct {v1, p0, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda35;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/ShopApi$Reply;)V

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$googleUnlink$59$ru-stalker-anomaly-LauncherActivity()V
    .locals 3

    .line 2085
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda107;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda107;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const-string v2, "google-unlink"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2095
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$onBroadcasts$3$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/Broadcasts$Item;Landroid/view/View;)V
    .locals 1

    .line 352
    iget-object p2, p1, Lru/stalker/anomaly/Broadcasts$Item;->buttons:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p1, Lru/stalker/anomaly/Broadcasts$Item;->buttons:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/anomaly/Broadcasts$Button;

    iget-object p2, p2, Lru/stalker/anomaly/Broadcasts$Button;->url:Ljava/lang/String;

    invoke-static {p0, p2}, Lru/stalker/anomaly/Broadcasts;->resolveUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    if-eqz p2, :cond_1

    const/4 v0, 0x1

    .line 354
    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/anomaly/Broadcasts$Item;Z)V

    .line 355
    invoke-direct {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void

    .line 356
    :cond_1
    iget-object p2, p1, Lru/stalker/anomaly/Broadcasts$Item;->body:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    .line 357
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showBroadcastDialog(Lru/stalker/anomaly/Broadcasts$Item;)V

    :cond_2
    return-void
.end method

.method synthetic lambda$onBroadcasts$4$ru-stalker-anomaly-LauncherActivity(Ljava/util/List;)V
    .locals 1

    .line 379
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 380
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/Broadcasts$Item;

    .line 381
    invoke-static {p0, p1}, Lru/stalker/anomaly/Broadcasts;->markNotified(Landroid/content/Context;Lru/stalker/anomaly/Broadcasts$Item;)V

    .line 382
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showBroadcastDialog(Lru/stalker/anomaly/Broadcasts$Item;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onBroadcasts$5$ru-stalker-anomaly-LauncherActivity(Landroid/content/Context;Ljava/util/List;Z)V
    .locals 0

    .line 376
    invoke-static {p1, p2}, Lru/stalker/anomaly/Broadcasts;->notifyItems(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 377
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    goto :goto_0

    .line 378
    :cond_0
    new-instance p2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda27;

    invoke-direct {p2, p0, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda27;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/util/List;)V

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$0$ru-stalker-anomaly-LauncherActivity()V
    .locals 1

    .line 228
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/anomaly/CrashReporter;->gpu(Landroid/content/SharedPreferences;)Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$onNewIntent$2$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 285
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showCoopEnded(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$10$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 486
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showCoopEnded(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$11$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 493
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v1, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage;->showDogonTopup()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onResume$12$ru-stalker-anomaly-LauncherActivity()V
    .locals 1

    .line 499
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onResume$13$ru-stalker-anomaly-LauncherActivity(I)V
    .locals 1

    .line 506
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->settingsPage:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 507
    :cond_0
    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    .line 508
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->settingsUi:Lru/stalker/anomaly/SettingsPage;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/SettingsPage;->openTab(I)V

    return-void
.end method

.method synthetic lambda$onResume$14$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 523
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$15$ru-stalker-anomaly-LauncherActivity()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 530
    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->relaunchAfterGameExit(I)V

    return-void
.end method

.method synthetic lambda$onResume$16$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/UpdateChecker$Info;)V
    .locals 0

    .line 549
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->onUpdateInfo(Lru/stalker/anomaly/UpdateChecker$Info;)V

    return-void
.end method

.method synthetic lambda$openModArchive$1$ru-stalker-anomaly-LauncherActivity(Landroid/net/Uri;)V
    .locals 1

    .line 273
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->modsPage:Landroid/view/View;

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    .line 274
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->modsUi:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/ModsPage;->importArchive(Landroid/net/Uri;)V

    return-void
.end method

.method synthetic lambda$play$88$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3032
    iget-object p2, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const/4 p3, 0x1

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3033
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$play$89$ru-stalker-anomaly-LauncherActivity([ZLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 3024
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    .line 3025
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refresh()V

    .line 3026
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    aget-boolean v2, p1, v0

    if-eqz v2, :cond_0

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u043d\u0430 \u043f\u0430\u043f\u043a\u0430 \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    goto :goto_0

    :cond_0
    const-string v2, "\u0412 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b \u043b\u0438\u0448\u043d\u0438\u0435 \u0430\u0440\u0445\u0438\u0432\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3027
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v2, -0x6596

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3028
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->startFailToast()V

    .line 3029
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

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

    .line 3030
    invoke-virtual {v1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v1, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 3031
    aget-boolean p1, p1, v0

    if-nez p1, :cond_2

    new-instance p1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda99;

    invoke-direct {p1, p0, p3}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda99;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    const-string p3, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e"

    invoke-virtual {p2, p3, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3035
    :cond_2
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$play$90$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 3042
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    .line 3043
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refresh()V

    .line 3044
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3045
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v1, -0x6596

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3047
    const-string v0, "\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u044b"

    invoke-direct {p0, v0, p1}, Lru/stalker/anomaly/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$play$91$ru-stalker-anomaly-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3067
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->startDownload()V

    return-void
.end method

.method synthetic lambda$play$92$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3069
    iget-object p2, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const/4 p3, 0x1

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3070
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$play$93$ru-stalker-anomaly-LauncherActivity(Ljava/util/List;Ljava/lang/String;)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 3057
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    .line 3058
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refresh()V

    .line 3059
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v2, "\u0418\u0433\u0440\u0430 \u0441\u043a\u0430\u0447\u0430\u043d\u0430 \u043d\u0435 \u043f\u043e\u043b\u043d\u043e\u0441\u0442\u044c\u044e \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3060
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v2, -0x6596

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3061
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->startFailToast()V

    .line 3062
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, ", "

    const/4 v3, 0x6

    if-gt v1, v3, :cond_0

    invoke-static {v2, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 3063
    :cond_0
    invoke-interface {p1, v0, v3}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    invoke-static {v2, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v3

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0438 \u0435\u0449\u0451 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3064
    :goto_0
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0418\u0433\u0440\u0430 \u0441\u043a\u0430\u0447\u0430\u043d\u0430 \u043d\u0435 \u043f\u043e\u043b\u043d\u043e\u0441\u0442\u044c\u044e"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 3065
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u0438\u0433\u0440\u044b: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " ("

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ").\n\n\u0411\u0435\u0437 \u043d\u0438\u0445 \u0438\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0438\u0442 \u043d\u0430 \u043f\u0435\u0440\u0432\u043e\u0439 \u0436\u0435 \u043a\u0430\u0440\u0442\u0435. \u00ab\u0414\u043e\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0443 \u0432 \u044d\u0442\u0443 \u0436\u0435 \u043f\u0430\u043f\u043a\u0443 \u0441 \u043c\u0435\u0441\u0442\u0430 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438."

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    .line 3067
    const-string v1, "\u0414\u043e\u043a\u0430\u0447\u0430\u0442\u044c"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, p2}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    .line 3068
    const-string p2, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e"

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 3072
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$play$94$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;)V
    .locals 1

    .line 3080
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$play$95$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;)V
    .locals 1

    .line 3080
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda17;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$play$96$ru-stalker-anomaly-LauncherActivity(Ljava/lang/Exception;)V
    .locals 3

    .line 3083
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0438: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3084
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v0, -0x6596

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3085
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->startFailToast()V

    const/4 p1, 0x0

    .line 3086
    iput-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    .line 3087
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$play$97$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/ModDeps$Result;ZZLjava/io/File;[I)V
    .locals 21

    .line 0
    move-object/from16 v0, p0

    .line 3101
    invoke-virtual/range {p1 .. p1}, Lru/stalker/anomaly/ModDeps$Result;->empty()Z

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_0

    invoke-virtual/range {p1 .. p1}, Lru/stalker/anomaly/ModDeps$Result;->text()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 3102
    :cond_0
    iget-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u0417\u0430\u043f\u0443\u0441\u043a \u0434\u0432\u0438\u0436\u043a\u0430\u2026"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3103
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "-anomaly -lack_of_shaders -nosplash -force_flushlog"

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3105
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "no_gl_thread"

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, "ayn"

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    const-string v3, " -no_gl_thread"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3106
    :cond_2
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "nointro"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, " -nointro"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3107
    :cond_3
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "gl_strict"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, " -gl_strict"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3109
    :cond_4
    const-string v3, " -sid "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3110
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "third_person"

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_5

    const-string v3, " -third_person"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    if-eqz p2, :cond_6

    .line 3111
    const-string v3, " -modded"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    if-eqz p3, :cond_7

    .line 3112
    const-string v3, " -catalog_mods"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3113
    :cond_7
    iget-boolean v3, v0, Lru/stalker/anomaly/LauncherActivity;->shopResume:Z

    if-eqz v3, :cond_8

    const-string v3, " -shop_resume"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3114
    :cond_8
    iput-boolean v5, v0, Lru/stalker/anomaly/LauncherActivity;->shopResume:Z

    .line 3115
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v3, :cond_9

    const-string v4, "coop_role"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_9

    .line 3116
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const-string v6, "coop_nick"

    invoke-virtual {v4, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v6, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const-string v7, "coop_mode"

    .line 3117
    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3116
    invoke-static {v0, v3, v4, v6}, Lru/stalker/anomaly/CoopApi;->engineArgs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3118
    :cond_9
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v3, :cond_a

    const-string v4, "arena_variant"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a

    .line 3119
    const-string v3, " -arena_mode:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3120
    :cond_a
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v3, :cond_b

    const-string v4, "arena_side"

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 3121
    const-string v3, " -arena_team:"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v3, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3122
    :cond_b
    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->testArgs:Ljava/lang/String;

    if-eqz v3, :cond_c

    const/16 v3, 0x20

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, v0, Lru/stalker/anomaly/LauncherActivity;->testArgs:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3123
    :cond_c
    new-instance v3, Landroid/content/Intent;

    const-class v4, Lru/stalker/anomaly/GameActivity;

    invoke-direct {v3, v0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3124
    new-instance v4, Ljava/io/File;

    invoke-static/range {p4 .. p4}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    const-string v7, "fsgame.ltx"

    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    const-string v6, "fsltx"

    invoke-virtual {v3, v6, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3125
    const-string v4, "ovlm"

    move-object/from16 v6, p4

    invoke-static {v0, v6}, Lru/stalker/anomaly/GameFiles;->overlayManifestPath(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3126
    const-string v4, "args"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3127
    iget-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v1, :cond_f

    .line 3128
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

    move v4, v5

    :goto_0
    const/16 v7, 0xe

    if-ge v4, v7, :cond_e

    aget-object v7, v1, v4

    .line 3129
    iget-object v8, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v8, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_d

    iget-object v8, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v8, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_e
    const/4 v1, 0x0

    .line 3130
    iput-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 3132
    :cond_f
    iget-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "look_sens"

    const/16 v7, 0x64

    invoke-interface {v1, v4, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v8, 0x42c80000    # 100.0f

    div-float/2addr v1, v8

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 3133
    iget-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/anomaly/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/anomaly/CrashReporter;->installId(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "install_id"

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3134
    :cond_10
    iget-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "btn_scale"

    invoke-interface {v1, v4, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v8

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 3135
    iget-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/16 v4, 0x37

    const-string v7, "btn_alpha"

    invoke-interface {v1, v7, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v8

    invoke-virtual {v3, v7, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    const/4 v1, 0x2

    .line 3136
    aget v4, p5, v1

    if-eqz v4, :cond_11

    aget v4, p5, v5

    goto :goto_1

    :cond_11
    move v4, v5

    :goto_1
    const-string v7, "width"

    invoke-virtual {v3, v7, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3137
    aget v1, p5, v1

    if-eqz v1, :cond_12

    aget v1, p5, v2

    goto :goto_2

    :cond_12
    move v1, v5

    :goto_2
    const-string v4, "height"

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3138
    invoke-static {v6}, Lru/stalker/anomaly/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v4, "crash_file"

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3139
    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/io/File;

    invoke-static {v6}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    const-string v7, "appdata"

    invoke-direct {v4, v6, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v6, "shop"

    invoke-direct {v1, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v4, "shop_dir"

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3140
    invoke-direct {v0}, Lru/stalker/anomaly/LauncherActivity;->audioDrivers()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_13

    .line 3141
    const-string v4, "audio_drivers"

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3142
    :cond_13
    invoke-direct {v0}, Lru/stalker/anomaly/LauncherActivity;->uiRender()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_14

    .line 3143
    const-string v4, "ui_render"

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3144
    :cond_14
    iget-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "gpu_renderer"

    const-string v6, ""

    invoke-interface {v1, v4, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "gpu"

    invoke-virtual {v3, v4, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3145
    invoke-virtual {v0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {v0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_3

    .line 3147
    :cond_15
    iget-object v1, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v4, "launched_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-interface {v1, v4, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v4, "launched_ver"

    .line 3148
    invoke-static {v0}, Lru/stalker/anomaly/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3151
    const-string v1, "Anomaly \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442\u0441\u044f 1\u20133 \u043c\u0438\u043d\u0443\u0442\u044b, \u043f\u0435\u0440\u0432\u044b\u0439 \u0440\u0430\u0437 \u2014 \u0434\u043e 10 \u043c\u0438\u043d\u0443\u0442. \u042d\u043a\u0440\u0430\u043d \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u0442\u0451\u043c\u043d\u044b\u043c \u0438\u043b\u0438 \u0441\u0442\u043e\u044f\u0442\u044c \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 \u2014 \u044d\u0442\u043e \u043d\u043e\u0440\u043c\u0430\u043b\u044c\u043d\u043e, \u043d\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0438 \u043d\u0435 \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443."

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 3152
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 3153
    iput-boolean v2, v0, Lru/stalker/anomaly/LauncherActivity;->handedOff:Z

    .line 3154
    invoke-virtual {v0, v3}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 3145
    :cond_16
    :goto_3
    iput-boolean v5, v0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    return-void
.end method

.method synthetic lambda$play$98$ru-stalker-anomaly-LauncherActivity(Ljava/io/File;[I)V
    .locals 11

    .line 0
    const/4 v0, 0x1

    .line 3019
    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    .line 3020
    invoke-static {p1, v1}, Lru/stalker/anomaly/GameFiles;->checkMixed(Ljava/io/File;[Z)Ljava/lang/String;

    move-result-object v3

    .line 3021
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

    .line 3022
    aget-boolean v5, v1, v2

    if-nez v5, :cond_0

    iget-object v5, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_1

    .line 3023
    :cond_0
    new-instance p1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda18;

    invoke-direct {p1, p0, v1, v3, v4}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda18;-><init>(Lru/stalker/anomaly/LauncherActivity;[ZLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 3039
    :cond_1
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 3041
    new-instance p1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda19;

    invoke-direct {p1, p0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda19;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 3053
    :cond_2
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->missingArchives(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 3054
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "lack_ok_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 3055
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-nez v4, :cond_3

    .line 3056
    new-instance p1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda20;

    invoke-direct {p1, p0, v1, v3}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda20;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 3077
    :cond_3
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->isArenaLaunch()Z

    move-result v1

    .line 3078
    sput-boolean v1, Lru/stalker/anomaly/GameFiles;->arenaLaunch:Z

    .line 3080
    :try_start_0
    aget v3, p2, v2

    aget v4, p2, v0

    new-instance v5, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda21;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda21;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-static {p0, p1, v3, v4, v5}, Lru/stalker/anomaly/GameFiles;->prepare(Landroid/content/Context;Ljava/io/File;IILru/stalker/anomaly/GameFiles$Progress;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-nez v1, :cond_4

    .line 3093
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->shopPacksBeforeStart(Ljava/io/File;)V

    :cond_4
    if-eqz v1, :cond_5

    .line 3095
    new-instance v3, Lru/stalker/anomaly/ModDeps$Result;

    invoke-direct {v3}, Lru/stalker/anomaly/ModDeps$Result;-><init>()V

    goto :goto_0

    :cond_5
    invoke-static {p0, p1}, Lru/stalker/anomaly/ModDeps;->fix(Landroid/content/Context;Ljava/io/File;)Lru/stalker/anomaly/ModDeps$Result;

    move-result-object v3

    :goto_0
    move-object v6, v3

    if-nez v1, :cond_6

    .line 3096
    invoke-static {p0, p1}, Lru/stalker/anomaly/CrashReporter;->hasMods(Landroid/content/Context;Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_6

    move v7, v0

    goto :goto_1

    :cond_6
    move v7, v2

    :goto_1
    if-nez v1, :cond_7

    .line 3098
    new-instance v3, Lru/stalker/anomaly/ModLibrary;

    invoke-direct {v3, p1}, Lru/stalker/anomaly/ModLibrary;-><init>(Ljava/io/File;)V

    iget-object v3, v3, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    invoke-static {p0, p1, v3}, Lru/stalker/anomaly/ModTrust;->heal(Landroid/content/Context;Ljava/io/File;Ljava/io/File;)V

    :cond_7
    if-nez v1, :cond_8

    .line 3099
    new-instance v1, Lru/stalker/anomaly/ModLibrary;

    invoke-direct {v1, p1}, Lru/stalker/anomaly/ModLibrary;-><init>(Ljava/io/File;)V

    iget-object v1, v1, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    invoke-static {p0, v1}, Lru/stalker/anomaly/ModTrust;->onlyCatalog(Landroid/content/Context;Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_8

    move v8, v0

    goto :goto_2

    :cond_8
    move v8, v2

    .line 3100
    :goto_2
    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;

    move-object v5, p0

    move-object v9, p1

    move-object v10, p2

    invoke-direct/range {v4 .. v10}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda23;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/ModDeps$Result;ZZLjava/io/File;[I)V

    invoke-virtual {p0, v4}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception v0

    move-object v5, p0

    move-object p1, v0

    .line 3082
    new-instance p2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda22;

    invoke-direct {p2, p0, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda22;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$profileStartFresh$56$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 2068
    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->startFresh(Landroid/content/Context;)V

    .line 2069
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->googleOwnProfile()V

    .line 2070
    const-string v0, "\u041d\u043e\u0432\u044b\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c: \u0437\u0430\u0434\u0430\u0439\u0442\u0435 \u043d\u0438\u043a \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$refresh$34$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1440
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->autoplayPosted:Z

    .line 1441
    iget-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1442
    :cond_0
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    .line 1443
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->play()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$refreshGoogle$46$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 5

    .line 0
    if-eqz p1, :cond_9

    .line 1946
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1947
    :cond_0
    iget v0, p1, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 v1, 0x194

    if-ne v0, v1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x0

    :goto_0
    iput-wide v2, p0, Lru/stalker/anomaly/LauncherActivity;->me404At:J

    .line 1948
    iget v0, p1, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-ne v0, v1, :cond_4

    .line 1949
    iget-object v0, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "moved"

    const-string v4, ""

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1950
    const-string v1, "[0-9a-f]{40}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1951
    invoke-static {p0, v0}, Lru/stalker/anomaly/SocialApi;->useProfile(Landroid/content/Context;Ljava/lang/String;)V

    .line 1952
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refreshGoogle()V

    return-void

    .line 1955
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "gon"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v2, 0x2

    :cond_3
    invoke-virtual {v0, v2, v3}, Lru/stalker/anomaly/CsHome$GoogleChip;->set(ILjava/lang/String;)V

    return-void

    .line 1956
    :cond_4
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1957
    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "google"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 1958
    const-string v0, "on"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_3

    .line 1959
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    const-string v1, "linked"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x3

    goto :goto_1

    :cond_6
    const/4 v1, 0x1

    .line 1960
    :goto_1
    const-string v2, "email"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1959
    :goto_2
    invoke-virtual {v0, v1, v3}, Lru/stalker/anomaly/CsHome$GoogleChip;->set(ILjava/lang/String;)V

    return-void

    .line 1958
    :cond_8
    :goto_3
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->home:Lru/stalker/anomaly/CsHome$Hud;

    iget-object p1, p1, Lru/stalker/anomaly/CsHome$Hud;->google:Lru/stalker/anomaly/CsHome$GoogleChip;

    invoke-virtual {p1, v2, v3}, Lru/stalker/anomaly/CsHome$GoogleChip;->set(ILjava/lang/String;)V

    :cond_9
    :goto_4
    return-void
.end method

.method synthetic lambda$refreshGoogle$47$ru-stalker-anomaly-LauncherActivity()V
    .locals 3

    .line 0
    const-string v0, "me?id="

    .line 1943
    :try_start_0
    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 1945
    :goto_0
    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda66;

    invoke-direct {v1, p0, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda66;-><init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/ShopApi$Reply;)V

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$refreshShopTile$61$ru-stalker-anomaly-LauncherActivity(IJ)V
    .locals 5

    .line 0
    const/4 v0, 0x1

    if-lez p1, :cond_0

    .line 2253
    iget-object p2, p0, Lru/stalker/anomaly/LauncherActivity;->shopTile:Lru/stalker/anomaly/CopWidgets$MenuTile;

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "\u041f\u043e\u0434\u0430\u0440\u043e\u043a: "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lru/stalker/anomaly/CopWidgets$MenuTile;->setNote(Ljava/lang/String;)V

    .line 2254
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0414\u043e\u0431\u0440\u043e \u043f\u043e\u0436\u0430\u043b\u043e\u0432\u0430\u0442\u044c \u0432 \u0417\u043e\u043d\u0443! \u0412 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0435 \u0432\u0430\u0441 \u0436\u0434\u0443\u0442 "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432 \u0432 \u043f\u043e\u0434\u0430\u0440\u043e\u043a"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2256
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->shopTile:Lru/stalker/anomaly/CopWidgets$MenuTile;

    invoke-static {p2, p3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0436\u0435\u0442\u043e\u043d\u0430"

    const-string v3, "\u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    const-string v4, "\u0436\u0435\u0442\u043e\u043d"

    invoke-static {p2, p3, v4, v2, v3}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lru/stalker/anomaly/CopWidgets$MenuTile;->setNote(Ljava/lang/String;)V

    .line 2258
    :goto_0
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopBalanceShown:Z

    return-void
.end method

.method synthetic lambda$refreshShopTile$62$ru-stalker-anomaly-LauncherActivity(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    .line 0
    const-string v0, "wallet?w="

    .line 2246
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p1

    .line 2247
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 2248
    :cond_0
    iget-object p2, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "balance"

    const-wide/16 v1, -0x1

    invoke-virtual {p2, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 2249
    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "welcome"

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-gez p2, :cond_1

    goto :goto_0

    .line 2251
    :cond_1
    new-instance p2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda28;

    invoke-direct {p2, p0, p1, v0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda28;-><init>(Lru/stalker/anomaly/LauncherActivity;IJ)V

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method synthetic lambda$relaunchAfterGameExit$20$ru-stalker-anomaly-LauncherActivity(I)V
    .locals 0

    .line 0
    add-int/lit8 p1, p1, 0x1

    .line 940
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->relaunchAfterGameExit(I)V

    return-void
.end method

.method synthetic lambda$reportLastRun$18$ru-stalker-anomaly-LauncherActivity(Ljava/io/File;J)V
    .locals 4

    .line 0
    if-eqz p1, :cond_0

    .line 816
    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    sub-long/2addr p2, v2

    cmp-long p2, v0, p2

    if-ltz p2, :cond_0

    invoke-static {p1}, Lru/stalker/anomaly/CrashReporter;->reachedMenu(Ljava/io/File;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 817
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "menu_seen"

    const/4 p3, 0x1

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendManual$29$ru-stalker-anomaly-LauncherActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1234
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->sendManual(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sendManual$30$ru-stalker-anomaly-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1236
    const-string p1, "https://stalker-mobile.ru/?support=crash"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sendManual$31$ru-stalker-anomaly-LauncherActivity(I)V
    .locals 2

    .line 0
    if-lez p1, :cond_0

    .line 1268
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041e\u0442\u0447\u0451\u0442 \u2116"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d. \u0415\u0441\u043b\u0438 \u043f\u0438\u0448\u0435\u0442\u0435 \u043e \u043f\u0440\u043e\u0431\u043b\u0435\u043c\u0435 \u043d\u0430 \u0444\u043e\u0440\u0443\u043c\u0435, \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u044d\u0442\u043e\u0442 \u043d\u043e\u043c\u0435\u0440."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1269
    :cond_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u2014 \u043d\u0435\u0442 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430? \u041e\u0442\u0447\u0451\u0442 \u0443\u0439\u0434\u0451\u0442 \u043f\u0440\u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430."

    :goto_0
    const/4 v0, 0x1

    .line 1267
    invoke-static {p0, p1, v0}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1269
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$sendManual$32$ru-stalker-anomaly-LauncherActivity(I)V
    .locals 1

    .line 1267
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda97;

    invoke-direct {v0, p0, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda97;-><init>(Lru/stalker/anomaly/LauncherActivity;I)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$sendManual$33$ru-stalker-anomaly-LauncherActivity(Ljava/io/File;Ljava/lang/String;)V
    .locals 8

    .line 1249
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "manual"

    invoke-static {p0, v0, v1, p1}, Lru/stalker/anomaly/CrashReporter;->base(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz p2, :cond_0

    .line 1251
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "user_text"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1254
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p2

    .line 1255
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 1256
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1257
    const-string v2, "crash_mtime"

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz v1, :cond_2

    .line 1258
    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    goto :goto_0

    .line 1261
    :cond_1
    const-string p2, "crash_stale"

    const/4 v2, 0x1

    invoke-virtual {v0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    :goto_0
    const v2, 0x8000

    .line 1259
    invoke-static {p2, v2}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 1260
    const-string v2, "crash"

    invoke-virtual {v0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    :goto_1
    const p2, 0x32000

    .line 1263
    invoke-static {v1, p2}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 1264
    const-string v1, "log_tail"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    const-wide/16 v1, 0x0

    .line 1265
    invoke-static {v0, p1, v1, v2}, Lru/stalker/anomaly/LauncherActivity;->attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1267
    :catch_0
    new-instance p1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda40;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda40;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-static {p0, v0, p1}, Lru/stalker/anomaly/CrashReporter;->send(Landroid/content/Context;Lorg/json/JSONObject;Lru/stalker/anomaly/CrashReporter$Result;)V

    return-void
.end method

.method synthetic lambda$sendRunReport$23$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 1038
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v0, :cond_0

    .line 1039
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u0410\u043d\u0434\u0440\u043e\u0438\u0434 \u0437\u0430\u043a\u0440\u044b\u043b \u0438\u0433\u0440\u0443 \u0438\u0437-\u0437\u0430 \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0438 \u043e\u043f\u0435\u0440\u0430\u0442\u0438\u0432\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438. \u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0438\u043b\u0438 \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1040
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v1, -0x6596

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendRunReport$24$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 1080
    const-string v0, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0438\u0433\u0440\u0443: \u0432\u0438\u0434\u0435\u043e\u043f\u0430\u043c\u044f\u0442\u0438 \u0437\u0430\u043d\u044f\u0442\u043e \u0431\u043e\u043b\u044c\u0448\u0435, \u0447\u0435\u043c \u0440\u0430\u0437\u0440\u0435\u0448\u0430\u0435\u0442 \u0442\u0435\u043b\u0435\u0444\u043e\u043d. \u041a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u043d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0441\u043d\u0438\u0436\u0435\u043d\u043e \u043d\u0430 \u0441\u0442\u0443\u043f\u0435\u043d\u044c."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$sendRunReport$25$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 1082
    const-string v0, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430 \u0434\u0432\u0430\u0436\u0434\u044b \u043f\u043e\u0434\u0440\u044f\u0434 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0438\u0433\u0440\u0443 \u0438\u0437-\u0437\u0430 \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0438 \u043f\u0430\u043c\u044f\u0442\u0438 \u2014 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0432\u0435\u0440\u043d\u0443\u043b\u043e\u0441\u044c \u043a \u043f\u0440\u0435\u0434\u0435\u043b\u0443 \u0434\u043b\u044f \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430. \u041f\u043e\u0434\u043d\u044f\u0442\u044c \u0435\u0433\u043e \u0441\u043d\u043e\u0432\u0430 \u043c\u043e\u0436\u043d\u043e \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Lru/stalker/anomaly/Lang;->toast(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$sendRunReport$26$ru-stalker-anomaly-LauncherActivity(ZI)V
    .locals 2

    .line 1101
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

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

.method synthetic lambda$sendRunReport$27$ru-stalker-anomaly-LauncherActivity(Ljava/lang/String;ZI)V
    .locals 1

    .line 0
    if-lez p3, :cond_0

    .line 1100
    const-string v0, "ok"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    new-instance p1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda55;

    invoke-direct {p1, p0, p2, p3}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda55;-><init>(Lru/stalker/anomaly/LauncherActivity;ZI)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendRunReport$28$ru-stalker-anomaly-LauncherActivity(JZZLjava/io/File;)V
    .locals 25

    .line 0
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p5

    .line 1015
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const-wide/16 v5, 0x7d0

    const/4 v7, 0x0

    const/4 v9, -0x1

    const/16 v10, 0x1e

    if-lt v4, v10, :cond_3

    .line 1017
    :try_start_0
    const-string v4, "activity"

    invoke-virtual {v0, v4}, Lru/stalker/anomaly/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager;

    .line 1018
    invoke-virtual {v0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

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

    .line 1019
    invoke-virtual {v0}, Lru/stalker/anomaly/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":game_anomaly"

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

    .line 1020
    :cond_1
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 1021
    :try_start_1
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v9

    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getImportance()I

    move-result v12

    .line 1022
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

    .line 1026
    :try_start_5
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1f

    if-lt v6, v7, :cond_2

    const/4 v6, 0x5

    if-ne v4, v6, :cond_2

    .line 1027
    invoke-static {v11}, Lru/stalker/anomaly/LauncherActivity;->tombstoneText(Landroid/app/ApplicationExitInfo;)Ljava/lang/String;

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

    .line 1032
    invoke-static {v5}, Lru/stalker/anomaly/LauncherActivity;->closedByUser(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/4 v7, 0x1

    goto :goto_5

    :cond_4
    move/from16 v7, v17

    .line 1033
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

    .line 1037
    new-instance v10, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda68;

    invoke-direct {v10, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda68;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v0, v10}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_7
    if-nez p3, :cond_8

    return-void

    .line 1044
    :cond_8
    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v10

    .line 1045
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    sub-long v13, v1, v18

    cmp-long v11, v11, v13

    if-ltz v11, :cond_9

    const v11, 0x8000

    invoke-static {v10, v11}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v10

    goto :goto_8

    :cond_9
    const/4 v10, 0x0

    .line 1046
    :goto_8
    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v11

    if-eqz v11, :cond_a

    .line 1047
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

    .line 1048
    invoke-static {v11, v13}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v13

    goto :goto_a

    :cond_b
    const/4 v13, 0x0

    .line 1049
    :goto_a
    new-instance v14, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v15

    const/16 v20, 0x1

    const-string v4, "early.txt"

    invoke-direct {v14, v15, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez v12, :cond_c

    .line 1050
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-virtual {v14}, Ljava/io/File;->lastModified()J

    move-result-wide v21

    sub-long v23, v1, v18

    cmp-long v4, v21, v23

    if-ltz v4, :cond_c

    const v4, 0xf000

    invoke-static {v14, v4}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_b

    :cond_c
    const/4 v4, 0x0

    .line 1051
    :goto_b
    invoke-static {v13}, Lru/stalker/anomaly/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result v14

    if-gez v14, :cond_e

    invoke-static {v4}, Lru/stalker/anomaly/GameFiles;->fatalAt(Ljava/lang/String;)I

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

    .line 1052
    invoke-static {v11}, Lru/stalker/anomaly/CrashReporter;->reachedMenu(Ljava/io/File;)Z

    move-result v11

    if-eqz v11, :cond_f

    move/from16 v11, v20

    goto :goto_e

    :cond_f
    move/from16 v11, v17

    .line 1055
    :goto_e
    new-instance v14, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v15

    move/from16 p3, v4

    const-string v4, "frame_trace.txt"

    invoke-direct {v14, v15, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1056
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {v14}, Ljava/io/File;->lastModified()J

    move-result-wide v21

    sub-long v23, v1, v18

    cmp-long v4, v21, v23

    if-ltz v4, :cond_10

    const/high16 v4, 0x10000

    invoke-static {v14, v4}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_f

    :cond_10
    const/4 v4, 0x0

    .line 1057
    :goto_f
    invoke-static {v3, v1, v2}, Lru/stalker/anomaly/GameFiles;->tracedNote(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v14

    .line 1063
    new-instance v15, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v21

    move-object/from16 p4, v4

    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    move/from16 v21, v7

    const-string v7, "status.txt"

    invoke-direct {v15, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1064
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-virtual {v15}, Ljava/io/File;->lastModified()J

    move-result-wide v22

    sub-long v18, v1, v18

    cmp-long v4, v22, v18

    if-ltz v4, :cond_11

    const/16 v4, 0x100

    invoke-static {v15, v4}, Lru/stalker/anomaly/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_10

    :cond_11
    const/4 v4, 0x0

    :goto_10
    if-eqz v4, :cond_15

    .line 1068
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    const-string v15, "\\s+"

    invoke-virtual {v7, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 1069
    array-length v15, v7

    move-object/from16 v18, v4

    const/4 v4, 0x2

    if-lt v15, v4, :cond_12

    const-string v4, "stall"

    aget-object v15, v7, v17

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 1070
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

    .line 1074
    invoke-static {v13}, Lru/stalker/anomaly/LauncherActivity;->endedStalled(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_14

    invoke-static/range {p4 .. p4}, Lru/stalker/anomaly/LauncherActivity;->endedStalled(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_13

    goto :goto_12

    .line 1077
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

    .line 1078
    const-string v7, "no_log"

    goto :goto_14

    :cond_1a
    if-nez v11, :cond_1b

    const-string v7, "no_menu"

    goto :goto_14

    :cond_1b
    const-string v7, "ok"

    .line 1079
    :goto_14
    invoke-static {v0, v10}, Lru/stalker/anomaly/GameFiles;->noteGpuOom(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1c

    .line 1080
    new-instance v8, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda69;

    invoke-direct {v8, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda69;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v0, v8}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1081
    :cond_1c
    invoke-static {v0, v7}, Lru/stalker/anomaly/GameFiles;->noteTexOverCapExit(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1d

    .line 1082
    new-instance v8, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda70;

    invoke-direct {v8, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda70;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v0, v8}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1086
    :cond_1d
    iget-object v8, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0, v8, v7, v3}, Lru/stalker/anomaly/CrashReporter;->base(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v21, :cond_1e

    .line 1087
    :try_start_7
    const-string v11, "closed_by_user"

    move/from16 v12, v20

    invoke-virtual {v8, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 1089
    :catch_1
    :cond_1e
    :try_start_8
    iget-object v11, v0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v12, "launched_ver"

    const/4 v14, 0x0

    invoke-interface {v11, v12, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1f

    .line 1090
    const-string v12, "session_version"

    invoke-virtual {v8, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1f
    if-eqz v10, :cond_20

    .line 1091
    invoke-virtual {v8, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_20
    if-eqz v13, :cond_21

    .line 1092
    const-string v4, "log_tail"

    invoke-virtual {v8, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_21
    if-eqz v5, :cond_22

    .line 1093
    const-string v4, "exit_info"

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_22
    if-eqz v6, :cond_23

    .line 1094
    const-string v4, "tombstone"

    invoke-virtual {v8, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_23
    if-eqz v18, :cond_24

    .line 1095
    const-string v4, "status_line"

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1096
    :cond_24
    invoke-static {v8, v3, v1, v2}, Lru/stalker/anomaly/LauncherActivity;->attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V

    .line 1097
    const-string v3, "session_sec"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    const-wide/16 v1, 0x3e8

    div-long/2addr v4, v1

    invoke-virtual {v8, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    .line 1099
    :catch_2
    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda71;

    invoke-direct {v1, v0, v7, v9}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda71;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;Z)V

    invoke-static {v0, v8, v1}, Lru/stalker/anomaly/CrashReporter;->send(Landroid/content/Context;Lorg/json/JSONObject;Lru/stalker/anomaly/CrashReporter$Result;)V

    return-void
.end method

.method synthetic lambda$shopPacksBeforeStart$65$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/ShopPacks$Pack;)V
    .locals 3

    .line 2312
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    iget-object p1, p1, Lru/stalker/anomaly/ShopPacks$Pack;->title:Ljava/lang/String;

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

.method synthetic lambda$showBroadcastDialog$6$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/Broadcasts$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 414
    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/anomaly/Broadcasts$Item;Z)V

    return-void
.end method

.method synthetic lambda$showBroadcastDialog$7$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/Broadcasts$Button;Lru/stalker/anomaly/Broadcasts$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 419
    iget-object p1, p1, Lru/stalker/anomaly/Broadcasts$Button;->url:Ljava/lang/String;

    invoke-static {p0, p1}, Lru/stalker/anomaly/Broadcasts;->resolveUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 420
    :goto_0
    invoke-static {p0, p2, p3}, Lru/stalker/anomaly/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/anomaly/Broadcasts$Item;Z)V

    if-eqz p1, :cond_1

    .line 421
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->openUrl(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$showCoopEnded$79$ru-stalker-anomaly-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2756
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    invoke-virtual {p1}, Lru/stalker/anomaly/SocialPage;->openCoop()V

    :cond_0
    return-void
.end method

.method synthetic lambda$showFirstLaunchGuide$85$ru-stalker-anomaly-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2964
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "setup_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2965
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$showFirstLaunchGuide$86$ru-stalker-anomaly-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2968
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "setup_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2969
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->showPage(Landroid/view/View;)V

    .line 2970
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->askDir()V

    return-void
.end method

.method synthetic lambda$showLowRamGuide$87$ru-stalker-anomaly-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2984
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "low_ram_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2985
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$showMovedNotice$17$ru-stalker-anomaly-LauncherActivity(Landroid/content/Intent;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 616
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showPage$68$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 2378
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mainExtras:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$showPlace$60$ru-stalker-anomaly-LauncherActivity([Ljava/lang/String;)V
    .locals 2

    .line 2167
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->place:Landroid/widget/TextView;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2168
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    iget-object v0, v0, Lru/stalker/anomaly/CsHome$Hud;->sub:Landroid/widget/TextView;

    const/4 v1, 0x1

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2169
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->pda:Lru/stalker/anomaly/CsHome$Hud;

    iget-object p1, p1, Lru/stalker/anomaly/CsHome$Hud;->place:Landroid/widget/TextView;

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

.method synthetic lambda$showStaticLightNotice$77$ru-stalker-anomaly-LauncherActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2719
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 2720
    const-string p3, "renderer"

    const-string v0, "renderer_r3"

    invoke-interface {p2, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2721
    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$8$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/UpdateChecker$Info;)V
    .locals 0

    .line 442
    invoke-virtual {p1}, Lru/stalker/anomaly/UpdateChecker$Info;->downloadUrl()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$9$ru-stalker-anomaly-LauncherActivity()V
    .locals 2

    .line 443
    const-string v0, "link.channel"

    const-string v1, "https://t.me/stalker_mobile_official"

    invoke-static {p0, v0, v1}, Lru/stalker/anomaly/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startDirSearch$35$ru-stalker-anomaly-LauncherActivity(ZLjava/io/File;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 1503
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->dirSearching:Z

    .line 1504
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/LauncherActivity;->dirSearchedAt:J

    .line 1505
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_2

    .line 1506
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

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

    .line 1507
    :cond_2
    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity;->foundDir:Ljava/io/File;

    if-eqz p2, :cond_3

    .line 1511
    invoke-static {p2}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p1

    sget v0, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    if-lt p1, v0, :cond_3

    .line 1512
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "game_dir"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1513
    :cond_3
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refresh()V

    :cond_4
    if-eqz p2, :cond_5

    .line 1515
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    invoke-virtual {p1}, Lru/stalker/anomaly/ShopPage;->onShow()V

    .line 1517
    :cond_5
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_6

    .line 1518
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    const/4 p2, 0x0

    .line 1519
    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    .line 1520
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method synthetic lambda$startDirSearch$36$ru-stalker-anomaly-LauncherActivity(Z)V
    .locals 2

    .line 1500
    :try_start_0
    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->findGameDir(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 1502
    :goto_0
    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p1, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda29;-><init>(Lru/stalker/anomaly/LauncherActivity;ZLjava/io/File;)V

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$verifyArchives$40$ru-stalker-anomaly-LauncherActivity(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;Ljava/lang/String;II)V
    .locals 8

    .line 1681
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v6, p4

    move-object v7, p5

    move v5, p6

    move v4, p7

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda90;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;IILandroid/widget/TextView;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$verifyArchives$41$ru-stalker-anomaly-LauncherActivity(Ljava/util/concurrent/atomic/AtomicBoolean;Lru/stalker/anomaly/ArchiveCheck$Result;Landroid/app/AlertDialog;)V
    .locals 0

    .line 1689
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_2

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 1690
    :cond_0
    invoke-virtual {p3}, Landroid/app/AlertDialog;->dismiss()V

    .line 1691
    iget-object p1, p2, Lru/stalker/anomaly/ArchiveCheck$Result;->problems:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 1692
    iget p1, p2, Lru/stalker/anomaly/ArchiveCheck$Result;->total:I

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0412\u0441\u0435 "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u0441\u043e\u0432\u043f\u0430\u0434\u0430\u044e\u0442 \u0441 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0435\u0439\u00bb 1.5.3."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u0432 \u043f\u043e\u0440\u044f\u0434\u043a\u0435"

    invoke-direct {p0, p2, p1}, Lru/stalker/anomaly/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1694
    :cond_1
    const-string p1, "\n"

    iget-object p2, p2, Lru/stalker/anomaly/ArchiveCheck$Result;->problems:Ljava/util/List;

    .line 1696
    invoke-static {p1, p2}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0421\u043f\u0438\u0441\u043e\u043a \u0441\u0440\u0430\u0432\u043d\u0438\u0432\u0430\u0435\u0442\u0441\u044f \u0441 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u044c\u043d\u043e\u0439 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0435\u0439\u00bb 1.5.3. \u041e\u0442\u043b\u0438\u0447\u0430\u044e\u0449\u0438\u0435\u0441\u044f \u0444\u0430\u0439\u043b\u044b \u043c\u043e\u0436\u043d\u043e \u0432\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0438\u0437 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u044c\u043d\u043e\u0439 \u043a\u043e\u043f\u0438\u0438 \u0438\u0433\u0440\u044b.\n\n"

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1694
    const-string p2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u044d\u0442\u0438 \u0430\u0440\u0445\u0438\u0432\u044b"

    invoke-direct {p0, p2, p1}, Lru/stalker/anomaly/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$verifyArchives$42$ru-stalker-anomaly-LauncherActivity(Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Ljava/lang/Exception;)V
    .locals 0

    .line 1700
    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 1701
    :cond_0
    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    .line 1702
    const-string p1, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0444\u0430\u0439\u043b\u043e\u0432 \u043f\u0440\u0435\u0440\u0432\u0430\u043b\u0430\u0441\u044c"

    invoke-virtual {p3}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$verifyArchives$43$ru-stalker-anomaly-LauncherActivity(Ljava/io/File;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V
    .locals 8

    .line 1680
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "anomaly/anomaly-1.5.3.toc.tsv"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda10;

    invoke-direct {v1, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda10;-><init>(Ljava/io/File;)V

    .line 1681
    invoke-static {p2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance p1, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda11;

    invoke-direct {p1, p2}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda11;-><init>(Ljava/util/concurrent/atomic/AtomicBoolean;)V

    new-instance v2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda12;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2

    move-object v3, p0

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    move-object v7, p5

    :try_start_1
    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Landroid/widget/ProgressBar;Landroid/widget/TextView;)V

    .line 1680
    invoke-static {v0, v1, p1, v2}, Lru/stalker/anomaly/ArchiveCheck;->verify(Ljava/io/InputStream;Ljava/util/function/Function;Ljava/util/function/BooleanSupplier;Lru/stalker/anomaly/ArchiveCheck$Progress;)Lru/stalker/anomaly/ArchiveCheck$Result;

    move-result-object p1

    .line 1688
    new-instance p2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;

    invoke-direct {p2, p0, v4, p1, v5}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda13;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/util/concurrent/atomic/AtomicBoolean;Lru/stalker/anomaly/ArchiveCheck$Result;Landroid/app/AlertDialog;)V

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception v0

    goto :goto_1

    :catch_1
    move-exception v0

    goto :goto_1

    :catch_2
    move-exception v0

    goto :goto_0

    :catch_3
    move-exception v0

    :goto_0
    move-object v3, p0

    move-object v4, p2

    move-object v5, p3

    :goto_1
    move-object p1, v0

    .line 1699
    new-instance p2, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;

    invoke-direct {p2, p0, v4, v5, p1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda14;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/util/concurrent/atomic/AtomicBoolean;Landroid/app/AlertDialog;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 4

    .line 70
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x1267

    const/4 v1, -0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_1

    .line 71
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    if-eqz v0, :cond_1

    .line 73
    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    if-ne p2, v1, :cond_0

    if-eqz p3, :cond_0

    .line 74
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    goto :goto_0

    :cond_0
    move-object v3, v2

    :goto_0
    invoke-interface {v0, v3}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_1
    const/16 v0, 0x1269

    if-ne p1, v0, :cond_3

    .line 77
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->musicTarget:Ljava/io/File;

    .line 78
    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->musicTarget:Ljava/io/File;

    if-ne p2, v1, :cond_2

    if-eqz p3, :cond_2

    .line 79
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v3

    goto :goto_1

    :cond_2
    move-object v3, v2

    :goto_1
    if-eqz v0, :cond_3

    if-eqz v3, :cond_3

    .line 80
    invoke-direct {p0, v0, v3}, Lru/stalker/anomaly/LauncherActivity;->copyMusic(Ljava/io/File;Landroid/net/Uri;)V

    :cond_3
    const/16 v0, 0x1268

    if-ne p1, v0, :cond_5

    .line 82
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->archiveCb:Ljava/util/function/Consumer;

    if-eqz p1, :cond_5

    .line 84
    iput-object v2, p0, Lru/stalker/anomaly/LauncherActivity;->archiveCb:Ljava/util/function/Consumer;

    if-ne p2, v1, :cond_4

    if-eqz p3, :cond_4

    .line 85
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    :cond_4
    invoke-interface {p1, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_5
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 718
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 719
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->closeShop()V

    return-void

    .line 722
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 723
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialPage;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->backToMain()V

    return-void

    .line 726
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 727
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mpUi:Lru/stalker/anomaly/MpLobby;

    invoke-virtual {v0}, Lru/stalker/anomaly/MpLobby;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->backToMain()V

    return-void

    .line 730
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->modsPage:Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 731
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->modsUi:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/ModsPage;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->backToMain()V

    return-void

    .line 734
    :cond_3
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez v0, :cond_5

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->hubReturn()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    return-void

    .line 735
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_6

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->backToMain()V

    return-void

    .line 736
    :cond_6
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 190
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    .line 193
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    .line 194
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "hub"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 195
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-nez p1, :cond_1

    .line 196
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "page"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "autoplay"

    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 197
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "coop_ended"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "mp"

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 200
    :cond_0
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "hub_game"

    const-string v1, "anomaly"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 201
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "ru.stalker.hub.HubActivity"

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x34000000

    .line 202
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 201
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 203
    :catch_0
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 212
    const-string v1, "autoplay_intent_used"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v0

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    iput-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->autoplayIntentUsed:Z

    if-eqz p1, :cond_3

    .line 214
    const-string v1, "hub_armed"

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->hubArmed:Z

    :cond_3
    if-eqz p1, :cond_4

    .line 215
    const-string v1, "autoplay_pending"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 216
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    .line 217
    const-string v1, "autoplay_args"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 218
    const-string v1, "autoplay_coop"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 220
    :cond_4
    const-string v1, "launcher_anomaly"

    const/4 v3, 0x4

    invoke-virtual {p0, v1, v3}, Lru/stalker/anomaly/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    .line 221
    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->migrateFpsUnlimited(Landroid/content/SharedPreferences;)V

    .line 222
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->migrateGlStrictOff(Landroid/content/SharedPreferences;)V

    .line 223
    invoke-static {p0}, Lru/stalker/anomaly/Lang;->init(Landroid/content/Context;)V

    .line 224
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->buildUi()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->setContentView(Landroid/view/View;)V

    .line 225
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/Lang;->watch(Landroid/view/View;)V

    .line 226
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->hideBars()V

    .line 227
    invoke-static {p0}, Lru/stalker/anomaly/CrashReporter;->flushPending(Landroid/content/Context;)V

    .line 228
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda59;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda59;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const-string v4, "gpu-probe"

    invoke-direct {v1, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 229
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/anomaly/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda60;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda60;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 230
    :cond_5
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda61;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda61;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 231
    :goto_2
    invoke-static {p0}, Lru/stalker/anomaly/UpdateChecker;->schedule(Landroid/content/Context;)V

    .line 232
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "show_update"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    move v0, v2

    :goto_3
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->forceUpdateDialog:Z

    if-nez p1, :cond_7

    .line 235
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->resumeRunningGame()V

    :cond_7
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    .line 281
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    if-eqz p1, :cond_0

    .line 282
    const-string v0, "coop_ended"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 283
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 284
    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 285
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda57;

    invoke-direct {v0, p0, v1}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda57;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v1, 0x258

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_1

    .line 288
    const-string v2, "shop_resume"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 290
    invoke-virtual {p1, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 291
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopResume:Z

    .line 292
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    .line 293
    invoke-direct {p0, v1}, Lru/stalker/anomaly/LauncherActivity;->relaunchAfterGameExit(I)V

    return-void

    .line 296
    :cond_1
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->openModArchive(Landroid/content/Intent;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-void

    .line 297
    :cond_2
    invoke-direct {p0, p1}, Lru/stalker/anomaly/LauncherActivity;->startTestDownload(Landroid/content/Intent;)V

    if-eqz p1, :cond_3

    .line 298
    const-string v2, "show_update"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 299
    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->forceUpdateDialog:Z

    return-void

    .line 302
    :cond_3
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->resumeRunningGame()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 584
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 585
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 586
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 587
    invoke-static {}, Lru/stalker/anomaly/SocialApi;->stopPresence()V

    .line 588
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialPage;->onHide()V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 1376
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refresh()V

    return-void
.end method

.method protected onResume()V
    .locals 7

    .line 469
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 472
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    .line 473
    invoke-static {p0}, Lru/stalker/anomaly/UpdateChecker;->schedule(Landroid/content/Context;)V

    .line 474
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->hideBars()V

    .line 476
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->handedOff:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 477
    iput-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->handedOff:Z

    .line 478
    iput-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    .line 479
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->statusText:Landroid/widget/TextView;

    const v2, -0x161d13

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 481
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->hubReturn()Z

    .line 483
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-wide/16 v2, 0x258

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "coop_ended"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 484
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 485
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 486
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    new-instance v5, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda46;

    invoke-direct {v5, p0, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda46;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v5, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 488
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->openModArchive(Landroid/content/Intent;)Z

    .line 490
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "dogon_topup"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 491
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 492
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda47;

    invoke-direct {v4, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda47;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const-wide/16 v5, 0x2bc

    invoke-virtual {v0, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 497
    :cond_2
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "open_shop"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {}, Lru/stalker/anomaly/ShopApi;->devDevice()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 498
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 499
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda48;

    invoke-direct {v4, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda48;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v0, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 502
    :cond_3
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "open_settings"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-static {}, Lru/stalker/anomaly/ShopApi;->devDevice()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 503
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "settings_tab"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 504
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 505
    new-instance v4, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v5, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda49;

    invoke-direct {v5, p0, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda49;-><init>(Lru/stalker/anomaly/LauncherActivity;I)V

    invoke-virtual {v4, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 512
    :cond_4
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    const/4 v2, 0x1

    if-nez v0, :cond_5

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "moved_to_unified"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "moved_notice_shown"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_5

    .line 513
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 514
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v3, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda50;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda50;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-virtual {v0, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 516
    :cond_5
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "page"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_7

    .line 517
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 518
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 519
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    const-string v4, "sub"

    invoke-virtual {v3, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->hubSub:Ljava/lang/String;

    .line 520
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 522
    iget-object v3, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v3, :cond_6

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/view/View;->setAlpha(F)V

    .line 523
    :cond_6
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda51;

    invoke-direct {v4, p0, v0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda51;-><init>(Lru/stalker/anomaly/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 525
    :cond_7
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_d

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "autoplay"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_d

    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->autoplayIntentUsed:Z

    if-nez v0, :cond_d

    .line 526
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 527
    iput-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->autoplayIntentUsed:Z

    .line 528
    iput-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    .line 529
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "shop_resume"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopResume:Z

    if-eqz v0, :cond_8

    .line 530
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v4, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda52;

    invoke-direct {v4, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda52;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    const-wide/16 v5, 0x1f4

    invoke-virtual {v0, v4, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 531
    :cond_8
    invoke-static {}, Lru/stalker/anomaly/ShopApi;->devDevice()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "args_extra"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_9
    move-object v0, v3

    :goto_0
    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 532
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "coop_role"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_a

    move-object v0, v3

    goto :goto_1

    :cond_a
    new-instance v0, Landroid/os/Bundle;

    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    :goto_1
    iput-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 534
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "coop_social"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 535
    invoke-static {}, Lru/stalker/anomaly/ShopApi;->devDevice()Z

    move-result v5

    if-eqz v5, :cond_b

    .line 536
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 537
    iput-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    .line 538
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "coop_nick"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v4}, Lru/stalker/anomaly/LauncherActivity;->coopSocialTest(Ljava/lang/String;Ljava/lang/String;)V

    .line 540
    :cond_b
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "render_height"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_c

    .line 541
    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 542
    :cond_c
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "launched_at"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 544
    :cond_d
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_e

    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_e

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->hubLaunchScreen()V

    .line 545
    :cond_e
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/LauncherActivity;->startTestDownload(Landroid/content/Intent;)V

    .line 546
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refresh()V

    .line 547
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->reportLastRun()V

    .line 548
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda53;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda53;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-static {p0, v0}, Lru/stalker/anomaly/UpdateChecker;->checkAsync(Landroid/content/Context;Lru/stalker/anomaly/UpdateChecker$Result;)V

    .line 552
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 553
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 554
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 555
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 556
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    if-eqz v0, :cond_f

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_f

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->shopUi:Lru/stalker/anomaly/ShopPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopPage;->onResume()V

    .line 557
    :cond_f
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_10

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refreshShopTile()V

    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->checkShopPacks()V

    .line 558
    :cond_10
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    if-eqz v0, :cond_13

    .line 559
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->socialHostDir()Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0}, Lru/stalker/anomaly/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 562
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_11

    sget-object v0, Lru/stalker/anomaly/SocialApi;->statsFile:Ljava/io/File;

    if-nez v0, :cond_11

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lru/stalker/anomaly/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v5}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    const-string v6, "appdata"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v5, "shop"

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "stats.json"

    invoke-direct {v0, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lru/stalker/anomaly/SocialApi;->statsFile:Ljava/io/File;

    .line 563
    :cond_11
    const-string v0, "launcher"

    invoke-static {v0, v3}, Lru/stalker/anomaly/SocialApi;->startPresence(Ljava/lang/String;Lru/stalker/anomaly/SocialApi$LevelSource;)V

    .line 564
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    invoke-static {p0, v0}, Lru/stalker/anomaly/CoopLog;->recover(Landroid/content/Context;Z)V

    .line 565
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_12

    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialPage;->onShow()V

    goto :goto_2

    .line 566
    :cond_12
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->socialUi:Lru/stalker/anomaly/SocialPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/SocialPage;->pollBadge()V

    .line 570
    :cond_13
    :goto_2
    iget-wide v0, p0, Lru/stalker/anomaly/LauncherActivity;->me404At:J

    const-wide/16 v3, 0x0

    cmp-long v0, v0, v3

    if-eqz v0, :cond_14

    sget-wide v0, Lru/stalker/anomaly/SocialApi;->profileChangedAt:J

    iget-wide v3, p0, Lru/stalker/anomaly/LauncherActivity;->me404At:J

    cmp-long v0, v0, v3

    if-gtz v0, :cond_14

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v3, p0, Lru/stalker/anomaly/LauncherActivity;->me404At:J

    sub-long/2addr v0, v3

    const-wide/32 v3, 0x927c0

    cmp-long v0, v0, v3

    if-lez v0, :cond_15

    :cond_14
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->refreshGoogle()V

    .line 571
    :cond_15
    invoke-direct {p0}, Lru/stalker/anomaly/LauncherActivity;->applyRemoteTexts()V

    .line 572
    new-instance v0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda54;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda54;-><init>(Lru/stalker/anomaly/LauncherActivity;)V

    invoke-static {p0, v0}, Lru/stalker/anomaly/RemoteConfig;->refreshAsync(Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 574
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->walletTouched:Z

    if-nez v0, :cond_16

    .line 575
    iput-boolean v2, p0, Lru/stalker/anomaly/LauncherActivity;->walletTouched:Z

    .line 576
    invoke-static {p0}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "wallet "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StalkerShop"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_16
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 170
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 171
    const-string v0, "autoplay_intent_used"

    iget-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->autoplayIntentUsed:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 172
    const-string v0, "hub_armed"

    iget-boolean v1, p0, Lru/stalker/anomaly/LauncherActivity;->hubArmed:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 173
    iget-boolean v0, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    if-eqz v0, :cond_0

    .line 174
    const-string v0, "autoplay_pending"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 175
    const-string v0, "autoplay_args"

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity;->testArgs:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 176
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v0, :cond_0

    const-string v1, "autoplay_coop"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 709
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_2

    .line 710
    iget-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubMode:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->hubArmed:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->starting:Z

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->autoplay:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    .line 711
    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_2

    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/LauncherActivity;->downloadPage:Landroid/view/View;

    if-eqz p1, :cond_1

    .line 712
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    iget-boolean p1, p0, Lru/stalker/anomaly/LauncherActivity;->autoplayPosted:Z

    if-nez p1, :cond_2

    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-nez p1, :cond_2

    .line 713
    invoke-virtual {p0}, Lru/stalker/anomaly/LauncherActivity;->finish()V

    :cond_2
    return-void
.end method
