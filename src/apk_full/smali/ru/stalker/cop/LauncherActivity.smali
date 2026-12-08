.class public Lru/stalker/cop/LauncherActivity;
.super Landroid/app/Activity;
.source "LauncherActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/LauncherActivity$MetalPanel;
    }
.end annotation


# static fields
.field private static final ACCENT:I = -0x1fc6d0

.field private static final COND:Landroid/graphics/Typeface;

.field private static final COND_REG:Landroid/graphics/Typeface;

.field private static final CREAM:I = -0x131c38

.field private static final DIM:I = -0x65697c

.field private static final HEIGHTS:[I

.field private static final INK:I = -0xe5e5ec

.field static final NET:Z = true

.field static final OTHER_PORT_FILES:[Ljava/lang/String;

.field static final PREFS:Ljava/lang/String; = "launcher_cop"

.field private static final PREF_DIR_NONE:Ljava/lang/String; = "dir_none_at"

.field static final REPORTS:Z = true

.field private static final REQ_MOD_ZIP:I = 0x1269

.field private static final REQ_PICK_IMAGE:I = 0x1267

.field private static final REQ_SAVES:I = 0x1268

.field private static final RES_STEPS:[I

.field static final SERVER:Z = false

.field static final SHOP:Z = true

.field static final SOCIAL:Z = true

.field private static final TEXT:I = -0x171b28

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

.field private backdrop:Lru/stalker/cop/ZoneBackdrop;

.field private bannerLine:Landroid/widget/TextView;

.field private betaLine:Landroid/widget/TextView;

.field private channelBadge:Lru/stalker/cop/CopWidgets$ChannelBadge;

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

.field private donateBadge:Lru/stalker/cop/CopWidgets$DonateBadge;

.field private downloadPage:Landroid/view/View;

.field private fileCheckNumber:I

.field private forceUpdateDialog:Z

.field private foundDir:Ljava/io/File;

.field private fullerSearched:Z

.field private gameDir:Ljava/io/File;

.field private handedOff:Z

.field private helpTries:I

.field private home:Lru/stalker/cop/CopHome$Hud;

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

.field private lastUpdate:Lru/stalker/cop/UpdateChecker$Info;

.field private launchGuide:Landroid/app/AlertDialog;

.field private linkEdit:Landroid/widget/EditText;

.field private mainExtras:Landroid/view/View;

.field private mainPage:Landroid/view/View;

.field private me404At:J

.field private final menuTiles:[Landroid/widget/TextView;

.field private metalBmp:Landroid/graphics/Bitmap;

.field private modsPage:Landroid/view/View;

.field private modsUi:Lru/stalker/cop/ModsPage;

.field private mpPage:Landroid/view/View;

.field private mpUi:Lru/stalker/cop/MpLobby;

.field private onlineBadge:Lru/stalker/cop/OnlineBadge;

.field private final onlinePoll:Ljava/lang/Runnable;

.field private pda:Lru/stalker/cop/CopHome$Hud;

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

.field private settingsUi:Lru/stalker/cop/SettingsPage;

.field private shopBalanceShown:Z

.field private shopPacksCheckedAt:J

.field private volatile shopPacksRunning:Z

.field private shopPage:Landroid/view/View;

.field private shopTile:Lru/stalker/cop/CopWidgets$MenuTile;

.field private shopUi:Lru/stalker/cop/ShopPage;

.field private socialPage:Landroid/view/View;

.field private socialTile:Lru/stalker/cop/CopWidgets$SocialTile;

.field private socialUi:Lru/stalker/cop/SocialPage;

.field private starting:Z

.field private statusText:Landroid/widget/TextView;

.field private taglineText:Landroid/widget/TextView;

.field private testArgs:Ljava/lang/String;

.field private final ticker:Landroid/os/Handler;

.field private updateDialogShownNow:Z

.field private updateShown:Z

.field private walletTouched:Z


# direct methods
.method public static synthetic $r8$lambda$5BVGpD62juphrj9YS_TqwaLXHTE(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->askReportsConsent()V

    return-void
.end method

.method public static synthetic $r8$lambda$AQ9jlQ1kwq9JuO8hcE1-iKyhMpQ(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->sendManual()V

    return-void
.end method

.method public static synthetic $r8$lambda$HhsKQDILs6JDcFndJmIyd_xl_7o(Lru/stalker/cop/LauncherActivity;I)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPlace(I)V

    return-void
.end method

.method public static synthetic $r8$lambda$KPn6rwdu6qGSgNq40g3QEAGShW0(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->showMovedNotice()V

    return-void
.end method

.method public static synthetic $r8$lambda$WZvB4gm0O5AZcGYI_319Yq_mZ7Q(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->googleUnlink()V

    return-void
.end method

.method public static synthetic $r8$lambda$anxxsCQFKoDALIpeRa0B0iA_C5c(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->googleOwnProfile()V

    return-void
.end method

.method public static synthetic $r8$lambda$jCbNAQckyfBF3-VZQ_RFVWnv190(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method public static synthetic $r8$lambda$lKuOpM1-E6ib5hS8U800onH0wRw(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->applyRemoteTexts()V

    return-void
.end method

.method public static synthetic $r8$lambda$pUhCCvEpXYRfwc4jpY_dLPMsxik(Lru/stalker/cop/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->gameProcessAlive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetgameDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethome(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/CopHome$Hud;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethubStatus(Lru/stalker/cop/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetlastUpdate(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/UpdateChecker$Info;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->lastUpdate:Lru/stalker/cop/UpdateChecker$Info;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmainPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmodsPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->modsPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmpPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->mpPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmpUi(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/MpLobby;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->mpUi:Lru/stalker/cop/MpLobby;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetonlineBadge(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/OnlineBadge;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->onlineBadge:Lru/stalker/cop/OnlineBadge;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetplayMode(Lru/stalker/cop/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cop/LauncherActivity;->playMode:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetprefs(Lru/stalker/cop/LauncherActivity;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsettingsPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->settingsPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshopUi(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/ShopPage;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsocialPage(Lru/stalker/cop/LauncherActivity;)Landroid/view/View;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsocialUi(Lru/stalker/cop/LauncherActivity;)Lru/stalker/cop/SocialPage;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetstarting(Lru/stalker/cop/LauncherActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstatusText(Lru/stalker/cop/LauncherActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetticker(Lru/stalker/cop/LauncherActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/LauncherActivity;->ticker:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputpickCb(Lru/stalker/cop/LauncherActivity;Ljava/util/function/Consumer;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/cop/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    return-void
.end method

.method static bridge synthetic -$$Nest$maskDir(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->askDir()V

    return-void
.end method

.method static bridge synthetic -$$Nest$maskStorage(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->askStorage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbackToMain(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->backToMain()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mchooseModZip(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->chooseModZip()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseShop(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->closeShop()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdownloadDir(Lru/stalker/cop/LauncherActivity;)Ljava/io/File;
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mgameProcessAlive(Lru/stalker/cop/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->gameProcessAlive()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mgoogleSignIn(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->googleSignIn()V

    return-void
.end method

.method static bridge synthetic -$$Nest$monModeChanged(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->onModeChanged()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenGiftShop(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/LauncherActivity;->openGiftShop(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenOtherGame(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->openOtherGame(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenUrl(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mplay(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->play()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrenderHeight(Lru/stalker/cop/LauncherActivity;)I
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->renderHeight()I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrenderSize(Lru/stalker/cop/LauncherActivity;I)[I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->renderSize(I)[I

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mscreenSize(Lru/stalker/cop/LauncherActivity;)[I
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->screenSize()[I

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mshowCopyHelp(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->showCopyHelp()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowFirstLaunchGuide(Lru/stalker/cop/LauncherActivity;)Z
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->showFirstLaunchGuide()Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowLog(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->showLog()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowPage(Lru/stalker/cop/LauncherActivity;Landroid/view/View;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowUpdateDialog(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/UpdateChecker$Info;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showUpdateDialog(Lru/stalker/cop/UpdateChecker$Info;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mslat(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/cop/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartCoop(Lru/stalker/cop/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mstartModDownload(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/LauncherActivity;->startModDownload(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstartMpDownload(Lru/stalker/cop/LauncherActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->startMpDownload(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopDownload(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->stopDownload()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdateDownload(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->updateDownload()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdatePda(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->updatePda()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetRES_STEPS()[I
    .locals 1

    sget-object v0, Lru/stalker/cop/LauncherActivity;->RES_STEPS:[I

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 20

    const/16 v0, 0x2d0

    const/16 v1, 0x384

    const/16 v2, 0x438

    const/4 v3, 0x0

    .line 121
    filled-new-array {v0, v1, v2, v3}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/cop/LauncherActivity;->HEIGHTS:[I

    const/4 v0, 0x1

    .line 130
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/LauncherActivity;->COND:Landroid/graphics/Typeface;

    .line 131
    invoke-static {v1, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    const/16 v0, 0x10

    .line 165
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/cop/LauncherActivity;->RES_STEPS:[I

    .line 897
    const-string v18, "textures/ui/rq_slot_icons.dds"

    const-string v19, "textures/ui/arm_radial_menu.dds"

    const-string v1, "scripts/arm.script"

    const-string v2, "scripts/libcallbacks.script"

    const-string v3, "scripts/radial_quickslots_core.script"

    const-string v4, "scripts/radial_quickslots_mcm.script"

    const-string v5, "shaders/gl/accum_volumetric_sun_normal.ps"

    const-string v6, "shaders/gl/fsr_easu.ps"

    const-string v7, "shaders/gl/fsr_rcas.ps"

    const-string v8, "shaders/gl/fsr_sgsr.ps"

    const-string v9, "shaders/gl/sgsr2_upscale.ps"

    const-string v10, "shaders/gl/sgsr2_convert.ps"

    const-string v11, "shaders/gl/shared/fsr"

    const-string v12, "configs/ui/ui_radial_menu.xml"

    const-string v13, "configs/ui/ui_radial_menu_16.xml"

    const-string v14, "configs/ui/textures_descr/ui_rq_slot_icons.xml"

    const-string v15, "configs/ui/textures_descr/ui_arm_gui.xml"

    const-string v16, "configs/ui/textures_descr/ui_touch.xml"

    const-string v17, "textures/ui/touch"

    filled-new-array/range {v1 .. v19}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/LauncherActivity;->OTHER_PORT_FILES:[Ljava/lang/String;

    .line 1522
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lru/stalker/cop/LauncherActivity;->levelsChecked:Ljava/util/Set;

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

    .line 140
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    .line 156
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->ticker:Landroid/os/Handler;

    .line 157
    new-instance v0, Lru/stalker/cop/LauncherActivity$1;

    invoke-direct {v0, p0}, Lru/stalker/cop/LauncherActivity$1;-><init>(Lru/stalker/cop/LauncherActivity;)V

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->poll:Ljava/lang/Runnable;

    .line 1508
    new-instance v0, Lru/stalker/cop/LauncherActivity$4;

    invoke-direct {v0, p0}, Lru/stalker/cop/LauncherActivity$4;-><init>(Lru/stalker/cop/LauncherActivity;)V

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    .line 1857
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->lastClock:Ljava/lang/String;

    return-void
.end method

.method private answerHelp(I)V
    .locals 2

    .line 2858
    const-string v0, "\u0418\u0434\u0451\u043c \u043d\u0430 \u043f\u043e\u043c\u043e\u0449\u044c \u2014 \u0432\u0441\u0442\u0443\u043f\u0430\u0435\u043c \u0432 \u043e\u0442\u0440\u044f\u0434\u2026"

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2859
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda31;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda31;-><init>(Lru/stalker/cop/LauncherActivity;I)V

    const-string p1, "help-answer"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2880
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private applyRemoteTexts()V
    .locals 8

    const/4 v0, 0x0

    .line 2124
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 2125
    :catch_0
    const-string v1, ""

    .line 2126
    :goto_0
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->taglineText:Landroid/widget/TextView;

    if-eqz v2, :cond_0

    const-string v3, "main.tagline"

    const-string v4, "\u0420\u043e\u0434\u043d\u043e\u0439 \u043f\u043e\u0440\u0442 \u0434\u043b\u044f \u0410\u043d\u0434\u0440\u043e\u0438\u0434\u0430"

    invoke-static {p0, v3, v4}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2127
    :cond_0
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->playMode:Z

    if-eqz v2, :cond_1

    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v2, :cond_1

    sget-object v2, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez v2, :cond_1

    .line 2128
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->playButton:Landroid/widget/TextView;

    const-string v3, "main.play"

    const-string v4, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-static {p0, v3, v4}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2129
    :cond_1
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->shopTile:Lru/stalker/cop/CopWidgets$MenuTile;

    if-eqz v2, :cond_2

    .line 2130
    const-string v3, "main.shop"

    const-string v4, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d"

    invoke-static {p0, v3, v4}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lru/stalker/cop/CopWidgets$MenuTile;->setLabel(Ljava/lang/String;)V

    .line 2131
    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->shopBalanceShown:Z

    if-nez v2, :cond_2

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->shopTile:Lru/stalker/cop/CopWidgets$MenuTile;

    const-string v3, "main.shop.note"

    const-string v4, "\u041e\u0440\u0443\u0436\u0438\u0435 \u00b7 \u0431\u0440\u043e\u043d\u044f"

    invoke-static {p0, v3, v4}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lru/stalker/cop/CopWidgets$MenuTile;->setNote(Ljava/lang/String;)V

    .line 2133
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

    .line 2134
    :goto_1
    iget-object v4, p0, Lru/stalker/cop/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    array-length v5, v4

    if-ge v3, v5, :cond_4

    .line 2135
    aget-object v4, v4, v3

    if-eqz v4, :cond_3

    aget-object v5, v2, v3

    aget-object v6, v5, v0

    const/4 v7, 0x1

    aget-object v5, v5, v7

    invoke-static {p0, v6, v5}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2136
    :cond_4
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->donateBadge:Lru/stalker/cop/CopWidgets$DonateBadge;

    if-eqz v0, :cond_5

    .line 2137
    const-string v2, "main.donate.title"

    const-string v3, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u0430\u0442\u044c \u043f\u0440\u043e\u0435\u043a\u0442"

    invoke-static {p0, v2, v3}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "main.donate.sub"

    const-string v4, "\u043d\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0438 \u043d\u043e\u0432\u044b\u0435 \u043f\u043e\u0440\u0442\u044b"

    invoke-static {p0, v3, v4}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lru/stalker/cop/CopWidgets$DonateBadge;->setLines(Ljava/lang/String;Ljava/lang/String;)V

    .line 2138
    :cond_5
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->channelBadge:Lru/stalker/cop/CopWidgets$ChannelBadge;

    if-eqz v0, :cond_6

    .line 2139
    const-string v2, "main.channel.title"

    const-string v3, "\u041d\u043e\u0432\u043e\u0441\u0442\u0438 \u0438 \u0432\u0435\u0440\u0441\u0438\u0438"

    invoke-static {p0, v2, v3}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "main.channel.sub"

    const-string v4, "\u043a\u0430\u043d\u0430\u043b \u0432 \u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c\u0435"

    invoke-static {p0, v3, v4}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Lru/stalker/cop/CopWidgets$ChannelBadge;->setLines(Ljava/lang/String;Ljava/lang/String;)V

    .line 2140
    :cond_6
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->tag:Landroid/widget/TextView;

    const-string v2, "main.pda.tag"

    const-string v3, "\u041a\u041f\u041a \u00b7 \u0441\u0432\u044f\u0437\u044c \u0441 \u0417\u043e\u043d\u043e\u0439"

    invoke-static {p0, v2, v3}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2141
    :cond_7
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->betaLine:Landroid/widget/TextView;

    if-eqz v0, :cond_8

    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->updateShown:Z

    if-nez v2, :cond_8

    .line 2142
    const-string v2, "main.beta"

    const-string v3, "\u0412\u0435\u0440\u0441\u0438\u044f {version}"

    invoke-static {p0, v2, v3}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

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

    .line 2656
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 2657
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    invoke-static {}, Lru/stalker/cop/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/Download/S.T.A.L.K.E.R. Call of Pripyat"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2658
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041f\u0430\u043f\u043a\u0430 \u0441 \u00ab\u0417\u043e\u0432\u043e\u043c \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb"

    .line 2659
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2660
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda63;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda63;-><init>(Lru/stalker/cop/LauncherActivity;Landroid/widget/EditText;)V

    .line 2661
    const-string v0, "OK"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    .line 2671
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2672
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private askNotificationsOnce()V
    .locals 3

    .line 437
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

    .line 438
    :cond_0
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 439
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 440
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x3

    invoke-virtual {p0, v0, v1}, Lru/stalker/cop/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method private askReportsConsent()V
    .locals 5

    .line 1021
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/cop/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1022
    :cond_0
    const-string v0, "Stalker Mobile \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0430 \u0441\u0442\u0430\u0434\u0438\u0438 \u0431\u0435\u0442\u0430-\u0442\u0435\u0441\u0442\u0430. \u041f\u043e\u0440\u0442 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d \u043d\u0430 \u043d\u0435\u043c\u043d\u043e\u0433\u0438\u0445 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445, \u0438 \u043d\u0430 \u0434\u0440\u0443\u0433\u0438\u0445 \u043c\u043e\u0434\u0435\u043b\u044f\u0445 \u0438\u0433\u0440\u0430 \u043c\u043e\u0436\u0435\u0442 \u0432\u044b\u043b\u0435\u0442\u0430\u0442\u044c. \u0418\u0441\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u044d\u0442\u043e \u043c\u043e\u0436\u043d\u043e, \u0442\u043e\u043b\u044c\u043a\u043e \u0443\u0432\u0438\u0434\u0435\u0432, \u0447\u0442\u043e \u0438\u043c\u0435\u043d\u043d\u043e \u0441\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c \u043d\u0430 \u0432\u0430\u0448\u0435\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435.\n\n\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0443 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443 \u043e\u0442\u0447\u0451\u0442 \u043f\u043e\u0441\u043b\u0435 \u043d\u0435\u0443\u0434\u0430\u0447\u043d\u043e\u0433\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430:\n\u2022 \u0442\u0435\u043a\u0441\u0442 \u043e\u0448\u0438\u0431\u043a\u0438 \u0438 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0441\u0442\u0440\u043e\u043a\u0438 \u0436\u0443\u0440\u043d\u0430\u043b\u0430 \u0434\u0432\u0438\u0436\u043a\u0430;\n\u2022 \u043c\u043e\u0434\u0435\u043b\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430, \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f, \u0432\u0435\u0440\u0441\u0438\u044e Android \u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430, \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430;\n\u2022 \u0438\u043c\u0435\u043d\u0430 \u0438 \u0440\u0430\u0437\u043c\u0435\u0440\u044b \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u0438\u0433\u0440\u044b.\n\u0418 \u043e\u0434\u0438\u043d \u0440\u0430\u0437 \u043d\u0430 \u043a\u0430\u0436\u0434\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e \u2014 \u043a\u043e\u0440\u043e\u0442\u043a\u0443\u044e \u043e\u0442\u043c\u0435\u0442\u043a\u0443, \u0447\u0442\u043e \u0438\u0433\u0440\u0430 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u043b\u0430\u0441\u044c, \u0447\u0442\u043e\u0431\u044b \u0437\u043d\u0430\u0442\u044c, \u043d\u0430 \u043a\u0430\u043a\u0438\u0445 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445 \u0432\u0441\u0451 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442.\n\n\u0412 \u043e\u0442\u0447\u0451\u0442\u0430\u0445 \u043d\u0435\u0442 \u043b\u0438\u0447\u043d\u044b\u0445 \u0434\u0430\u043d\u043d\u044b\u0445, \u043a\u043e\u043d\u0442\u0430\u043a\u0442\u043e\u0432, \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u0433\u0440\u044b \u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439. \u041e\u043d\u0438 \u0445\u0440\u0430\u043d\u044f\u0442\u0441\u044f \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 stalker-mobile.ru \u043d\u0435 \u0434\u043e\u043b\u044c\u0448\u0435 90 \u0434\u043d\u0435\u0439 \u0438 \u043d\u0443\u0436\u043d\u044b \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u0438\u0441\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f \u043e\u0448\u0438\u0431\u043e\u043a. \u0420\u0435\u0448\u0435\u043d\u0438\u0435 \u043c\u043e\u0436\u043d\u043e \u0438\u0437\u043c\u0435\u043d\u0438\u0442\u044c \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445."

    const v1, -0x171b28

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v0, v2, v1}, Lru/stalker/cop/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v1, 0x41a00000    # 20.0f

    .line 1031
    invoke-direct {p0, v1}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v2, v1, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1032
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1033
    invoke-virtual {v1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1034
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u041f\u043e\u043c\u043e\u0433\u0438\u0442\u0435 \u0441 \u0431\u0435\u0442\u0430-\u0442\u0435\u0441\u0442\u043e\u043c"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1035
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    .line 1036
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda40;-><init>(Lru/stalker/cop/LauncherActivity;)V

    .line 1037
    const-string v2, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u043e\u0442\u0447\u0451\u0442\u044b"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda41;-><init>(Lru/stalker/cop/LauncherActivity;)V

    .line 1042
    const-string v2, "\u041d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1047
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method private askStorage()V
    .locals 6

    .line 1380
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    const-string v2, "android.settings.APPLICATION_DETAILS_SETTINGS"

    const-string v3, "package:"

    if-lt v0, v1, :cond_0

    .line 1382
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_APP_ALL_FILES_ACCESS_PERMISSION"

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v4

    invoke-direct {v0, v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1385
    :catch_0
    :try_start_1
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.settings.MANAGE_ALL_FILES_ACCESS_PERMISSION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    .line 1387
    :catch_1
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1390
    :cond_0
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v4, "storage_asked"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    const-string v1, "android.permission.WRITE_EXTERNAL_STORAGE"

    if-eqz v0, :cond_1

    .line 1391
    invoke-virtual {p0, v1}, Lru/stalker/cop/LauncherActivity;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 1394
    :try_start_2
    new-instance v0, Landroid/content/Intent;

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :goto_0
    return-void

    .line 1397
    :cond_1
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1398
    const-string v0, "android.permission.READ_EXTERNAL_STORAGE"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0, v2}, Lru/stalker/cop/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    return-void
.end method

.method private static attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V
    .locals 16

    move-object/from16 v0, p0

    .line 1212
    invoke-static/range {p1 .. p1}, Lru/stalker/cop/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    .line 1214
    :try_start_0
    new-instance v2, Ljava/io/File;

    const-string v3, "early.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1215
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

    invoke-static {v2, v6}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1216
    :cond_0
    new-instance v2, Ljava/io/File;

    const-string v3, "openal.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1217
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

    invoke-static {v2, v6}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1218
    :cond_1
    new-instance v2, Ljava/io/File;

    const-string v3, "activity.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1219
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

    invoke-static {v2, v7}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1221
    :cond_2
    new-instance v2, Ljava/io/File;

    const-string v3, "frame_trace.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1222
    new-instance v3, Ljava/io/File;

    const-string v7, "hang.txt"

    invoke-direct {v3, v1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1223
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

    invoke-static {v3, v7}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_3
    move-object v3, v8

    .line 1224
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

    .line 1225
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
    invoke-static {v2, v10, v6}, Lru/stalker/cop/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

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

    .line 1227
    invoke-virtual {v0, v11, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1228
    :cond_6
    :goto_2
    new-instance v2, Ljava/io/File;

    const-string v3, "signals.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1229
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    sub-long v13, p2, v4

    cmp-long v3, v11, v13

    if-ltz v3, :cond_7

    const-string v3, "signals"

    invoke-static {v2, v10}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1231
    :cond_7
    new-instance v2, Ljava/io/File;

    const-string v3, "stages.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1232
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    sub-long v12, p2, v4

    cmp-long v3, v10, v12

    if-ltz v3, :cond_8

    const-string v3, "stages"

    invoke-static {v2, v6, v6}, Lru/stalker/cop/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1233
    :cond_8
    new-instance v2, Ljava/io/File;

    const-string v3, "perf.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1234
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

    invoke-static {v2, v6}, Lru/stalker/cop/CrashReporter;->readPerf(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1235
    :cond_9
    new-instance v2, Ljava/io/File;

    const-string v3, "telemetry.txt"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1236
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

    invoke-static {v2, v3, v4}, Lru/stalker/cop/CrashReporter;->readHeadTail(Ljava/io/File;II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1238
    :cond_a
    new-instance v1, Ljava/io/File;

    invoke-static/range {p1 .. p1}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "user.ltx"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1239
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_b

    const/high16 v2, 0x10000

    invoke-static {v1, v2}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v8

    :cond_b
    if-eqz v8, :cond_f

    .line 1241
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1242
    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v3, v2

    const/4 v4, 0x0

    :goto_3
    if-ge v4, v3, :cond_e

    aget-object v5, v2, v4

    .line 1243
    invoke-virtual {v5}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    .line 1244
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

    .line 1245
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

    .line 1246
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

    .line 1247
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

    .line 1248
    :cond_c
    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v5, 0xa

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :cond_d
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_3

    .line 1250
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

    .line 1356
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->audioFallback()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    .line 1359
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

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

    .line 1358
    :cond_1
    const-string v0, "null"

    return-object v0

    .line 1357
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback_drivers"

    const-string v2, "opensl,null"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private audioFallback()I
    .locals 3

    .line 1351
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback_ver"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->versionCode()I

    move-result v1

    if-eq v0, v1, :cond_0

    return v2

    .line 1352
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "audio_fallback"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method private backToMain()V
    .locals 1

    .line 596
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->finish()V

    return-void

    .line 597
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method private buildDownloadPage()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 2314
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 2315
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, -0x37f4f4f8

    .line 2316
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 2317
    invoke-direct {v0, v3}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v5

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v6

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v1, v3, v5, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2319
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 2320
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 2321
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2322
    const-string v8, "\u0417\u0410\u0413\u0420\u0423\u0417\u041a\u0410 \u0418\u0413\u0420\u042b"

    const/high16 v9, 0x41c00000    # 24.0f

    const v10, -0x131c38

    invoke-direct {v0, v8, v9, v10}, Lru/stalker/cop/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    .line 2323
    sget-object v9, Lru/stalker/cop/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v9, 0x3e0f5c29    # 0.14f

    .line 2324
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2325
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2326
    const-string v8, "\u041d\u0430\u0437\u0430\u0434"

    const/high16 v9, 0x42180000    # 38.0f

    invoke-direct {v0, v8, v5, v9}, Lru/stalker/cop/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v9, 0x41600000    # 14.0f

    .line 2327
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2328
    new-instance v13, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda17;

    invoke-direct {v13, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda17;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2329
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x43160000    # 150.0f

    invoke-direct {v0, v14}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v14

    invoke-direct {v13, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2330
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2332
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2333
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2334
    invoke-direct {v0, v4}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v8

    invoke-virtual {v3, v5, v8, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2335
    new-instance v8, Lru/stalker/cop/SocialViews$Scroll;

    invoke-direct {v8, v0}, Lru/stalker/cop/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    .line 2336
    invoke-virtual {v8, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2337
    invoke-virtual {v8, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2338
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v13, v14, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2342
    const-string v8, "\u0423\u0436\u0435 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043b\u0438 \u0438\u0433\u0440\u0443?"

    invoke-direct {v0, v3, v8}, Lru/stalker/cop/LauncherActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 2343
    const-string v13, ""

    const/high16 v15, 0x41500000    # 13.0f

    invoke-direct {v0, v13, v15, v10}, Lru/stalker/cop/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v14

    iput-object v14, v0, Lru/stalker/cop/LauncherActivity;->dlFound:Landroid/widget/TextView;

    const/4 v10, 0x4

    .line 2344
    invoke-direct {v0, v10}, Lru/stalker/cop/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2345
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2346
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2347
    const-string v14, "\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443"

    const/high16 v15, 0x42200000    # 40.0f

    invoke-direct {v0, v14, v5, v15}, Lru/stalker/cop/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v14

    .line 2348
    invoke-virtual {v14, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2349
    new-instance v7, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda18;

    invoke-direct {v7, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda18;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v14, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2350
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x43480000    # 200.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {v7, v2, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2351
    const-string v2, "\u0418\u0441\u043a\u0430\u0442\u044c \u0441\u043d\u043e\u0432\u0430"

    invoke-direct {v0, v2, v5, v15}, Lru/stalker/cop/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    .line 2352
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2353
    new-instance v7, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda19;

    invoke-direct {v7, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda19;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2354
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v12

    invoke-direct {v7, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2355
    invoke-direct {v0, v4}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v12

    iput v12, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2356
    invoke-virtual {v10, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x6

    .line 2357
    invoke-direct {v0, v2}, Lru/stalker/cop/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v8, v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2359
    const-string v7, "\u0418\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 (\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a, \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a)"

    invoke-direct {v0, v3, v7}, Lru/stalker/cop/LauncherActivity;->section(Landroid/widget/LinearLayout;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v7

    .line 2361
    const-string v8, "\u042d\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0432\u0430\u0448\u0443 \u0441\u043e\u0431\u0441\u0442\u0432\u0435\u043d\u043d\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b, \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u043d\u0443\u044e \u043d\u0430 \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0439 \u0434\u0438\u0441\u043a. \u041a\u0430\u043a \u0435\u0451 \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c:\n1. \u041d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u044b (\u0433\u0434\u0435 \u043b\u0435\u0436\u0430\u0442 \u0435\u0451 \u0444\u0430\u0439\u043b\u044b \u0438 \u043f\u0430\u043f\u043a\u0438).\n2. \u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u044d\u0442\u0443 \u043f\u0430\u043f\u043a\u0443 \u0446\u0435\u043b\u0438\u043a\u043e\u043c \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u0438\u043b\u0438 \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a.\n3. \u041d\u0430 \u0434\u0438\u0441\u043a\u0435 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f\u00bb \u2192 \u00ab\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443\u00bb.\n4. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u0441\u044e\u0434\u0430 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb. \u0411\u0435\u0437 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430: \u043c\u043e\u0436\u043d\u043e \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b \u0441 \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0438\u043b\u0438 \u0444\u043b\u0435\u0448\u043a\u0438 \u0438 \u0443\u043a\u0430\u0437\u0430\u0442\u044c \u0435\u0451 \u0432\u044b\u0448\u0435 \u043a\u043d\u043e\u043f\u043a\u043e\u0439 \u00ab\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443\u00bb."

    const/high16 v10, 0x41400000    # 12.0f

    const v12, -0x65697c

    invoke-direct {v0, v8, v10, v12}, Lru/stalker/cop/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    const/4 v14, 0x2

    .line 2367
    invoke-direct {v0, v14}, Lru/stalker/cop/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2368
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2369
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2370
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2371
    new-instance v10, Landroid/widget/EditText;

    invoke-direct {v10, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/4 v14, 0x1

    .line 2372
    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 2373
    iget-object v10, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/16 v14, 0x11

    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setInputType(I)V

    .line 2374
    iget-object v10, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const v14, 0x10000002

    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 2375
    iget-object v10, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    new-instance v14, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda20;

    invoke-direct {v14, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v10, v14}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 2376
    iget-object v10, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    iget-object v14, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "dl_link"

    invoke-interface {v14, v6, v13}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 2377
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const-string v10, "https://disk.yandex.ru/d/\u2026"

    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 2378
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const v10, -0x171b28

    invoke-virtual {v6, v10}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2379
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v6, v12}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 2380
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    sget-object v14, Lru/stalker/cop/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v6, v14}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2381
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/high16 v14, 0x41700000    # 15.0f

    invoke-virtual {v6, v14}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2382
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v14, -0x33f4f4f8    # -3.6449312E7f

    .line 2383
    invoke-virtual {v6, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v14, 0x3f800000    # 1.0f

    .line 2384
    invoke-direct {v0, v14}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v12

    const v14, -0xa5a7b8

    invoke-virtual {v6, v12, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v12, 0x40800000    # 4.0f

    .line 2385
    invoke-direct {v0, v12}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v6, v12}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2386
    iget-object v12, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v12, v6}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2387
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    const/high16 v12, 0x41200000    # 10.0f

    move/from16 v16, v14

    invoke-direct {v0, v12}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v14

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {v0, v12}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {v0, v10}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v12

    invoke-virtual {v6, v14, v2, v4, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2388
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42280000    # 42.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v6

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2389
    const-string v2, "\u0412\u0441\u0442\u0430\u0432\u0438\u0442\u044c"

    invoke-direct {v0, v2, v5, v15}, Lru/stalker/cop/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    .line 2390
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2391
    invoke-direct {v0, v9}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v4

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v6

    invoke-direct {v0, v9}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v10

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v12

    invoke-virtual {v2, v4, v6, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2392
    new-instance v4, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda21;

    invoke-direct {v4, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda21;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2393
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 2394
    invoke-direct {v0, v6}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2395
    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x6

    .line 2396
    invoke-direct {v0, v2}, Lru/stalker/cop/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v7, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2398
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2399
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 2400
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2401
    const-string v4, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const/high16 v6, 0x42380000    # 46.0f

    const/4 v14, 0x1

    invoke-direct {v0, v4, v14, v6}, Lru/stalker/cop/LauncherActivity;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/cop/LauncherActivity;->dlButton:Landroid/widget/TextView;

    const/high16 v6, 0x41900000    # 18.0f

    .line 2402
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 2403
    iget-object v4, v0, Lru/stalker/cop/LauncherActivity;->dlButton:Landroid/widget/TextView;

    new-instance v6, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda22;

    invoke-direct {v6, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda22;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2404
    iget-object v4, v0, Lru/stalker/cop/LauncherActivity;->dlButton:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x435c0000    # 220.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v8

    invoke-direct {v6, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2405
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x1

    .line 2406
    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2407
    new-instance v6, Landroid/widget/ProgressBar;

    const/4 v8, 0x0

    const v10, 0x1010078

    invoke-direct {v6, v0, v8, v10}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    iput-object v6, v0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const/16 v8, 0x3e8

    .line 2408
    invoke-virtual {v6, v8}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 2409
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const v8, -0x1fc6d0

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/ProgressBar;->setProgressTintList(Landroid/content/res/ColorStateList;)V

    .line 2410
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const v8, -0x1fc6d0

    invoke-static {v8}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/ProgressBar;->setIndeterminateTintList(Landroid/content/res/ColorStateList;)V

    .line 2411
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-static/range {v16 .. v16}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/ProgressBar;->setProgressBackgroundTintList(Landroid/content/res/ColorStateList;)V

    .line 2412
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v10

    const/4 v12, -0x1

    invoke-direct {v8, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v6, -0x131c38

    const/high16 v8, 0x41500000    # 13.0f

    .line 2413
    invoke-direct {v0, v13, v8, v6}, Lru/stalker/cop/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/cop/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    const/4 v8, 0x2

    .line 2414
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2415
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2416
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    invoke-direct {v0, v8}, Lru/stalker/cop/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v6, 0x41400000    # 12.0f

    const v8, -0x171b28

    .line 2417
    invoke-direct {v0, v13, v6, v8}, Lru/stalker/cop/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lru/stalker/cop/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    const/4 v14, 0x1

    .line 2418
    invoke-virtual {v8, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2419
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2420
    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lru/stalker/cop/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2421
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v6, v5, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2422
    invoke-direct {v0, v9}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v5

    iput v5, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2423
    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v4, 0x8

    .line 2424
    invoke-direct {v0, v4}, Lru/stalker/cop/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v7, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v2, -0x6596

    const/high16 v8, 0x41500000    # 13.0f

    .line 2425
    invoke-direct {v0, v13, v8, v2}, Lru/stalker/cop/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/cop/LauncherActivity;->dlError:Landroid/widget/TextView;

    .line 2426
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2427
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->dlError:Landroid/widget/TextView;

    const/4 v5, 0x6

    invoke-direct {v0, v5}, Lru/stalker/cop/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v7, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, -0x65697c

    const/high16 v6, 0x41400000    # 12.0f

    .line 2429
    invoke-direct {v0, v13, v6, v2}, Lru/stalker/cop/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/cop/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    const/high16 v5, 0x40000000    # 2.0f

    .line 2430
    invoke-direct {v0, v5}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v0, v14}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    invoke-virtual {v2, v5, v8, v6, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 2431
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    invoke-direct {v0, v4}, Lru/stalker/cop/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private buildMainPage()Landroid/view/View;
    .locals 9

    .line 2026
    new-instance v1, Lru/stalker/cop/CopHome$Hud;

    invoke-direct {v1}, Lru/stalker/cop/CopHome$Hud;-><init>()V

    .line 2027
    new-instance v2, Lru/stalker/cop/LauncherActivity$10;

    invoke-direct {v2, p0}, Lru/stalker/cop/LauncherActivity$10;-><init>(Lru/stalker/cop/LauncherActivity;)V

    const v7, 0x7f01043e

    const-string v8, "ru.stalker.cs"

    const-string v3, "\u0422\u0435\u043d\u044c \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f"

    const v4, 0x7f01043f

    const-string v5, "ru.stalker.soc"

    const-string v6, "\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e"

    move-object v0, p0

    invoke-static/range {v0 .. v8}, Lru/stalker/cop/CopHome;->build(Landroid/content/Context;Lru/stalker/cop/CopHome$Hud;Lru/stalker/cop/CopHome$Actions;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/widget/FrameLayout;

    move-result-object v2

    .line 2062
    iput-object v1, v0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    .line 2063
    iput-object v1, v0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    .line 2064
    iget-object v3, v1, Lru/stalker/cop/CopHome$Hud;->soc:Lru/stalker/cop/CopHome$GameCard;

    const-string v4, "ru.stalker.soc"

    invoke-direct {p0, v4}, Lru/stalker/cop/LauncherActivity;->isInstalled(Ljava/lang/String;)Z

    move-result v4

    const-string v5, "\u0418\u0433\u0440\u0430\u0442\u044c"

    const-string v6, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    if-eqz v4, :cond_0

    move-object v4, v5

    goto :goto_0

    :cond_0
    move-object v4, v6

    :goto_0
    invoke-virtual {v3, v4}, Lru/stalker/cop/CopHome$GameCard;->setNote(Ljava/lang/String;)V

    .line 2065
    iget-object v3, v1, Lru/stalker/cop/CopHome$Hud;->cop:Lru/stalker/cop/CopHome$GameCard;

    const-string v4, "ru.stalker.cs"

    invoke-direct {p0, v4}, Lru/stalker/cop/LauncherActivity;->isInstalled(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_1

    :cond_1
    move-object v5, v6

    :goto_1
    invoke-virtual {v3, v5}, Lru/stalker/cop/CopHome$GameCard;->setNote(Ljava/lang/String;)V

    .line 2066
    iget-object v3, v1, Lru/stalker/cop/CopHome$Hud;->play:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cop/LauncherActivity;->playButton:Landroid/widget/TextView;

    .line 2067
    iget-object v3, v1, Lru/stalker/cop/CopHome$Hud;->permButton:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cop/LauncherActivity;->permButton:Landroid/widget/TextView;

    .line 2068
    iget-object v3, v1, Lru/stalker/cop/CopHome$Hud;->perm:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cop/LauncherActivity;->permText:Landroid/widget/TextView;

    .line 2069
    iget-object v3, v1, Lru/stalker/cop/CopHome$Hud;->status:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    .line 2070
    iget-object v3, v1, Lru/stalker/cop/CopHome$Hud;->info:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cop/LauncherActivity;->infoText:Landroid/widget/TextView;

    .line 2071
    iget-object v3, v1, Lru/stalker/cop/CopHome$Hud;->tagline:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cop/LauncherActivity;->taglineText:Landroid/widget/TextView;

    .line 2072
    iget-object v3, v1, Lru/stalker/cop/CopHome$Hud;->banner:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cop/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    .line 2073
    iget-object v3, v1, Lru/stalker/cop/CopHome$Hud;->beta:Landroid/widget/TextView;

    iput-object v3, v0, Lru/stalker/cop/LauncherActivity;->betaLine:Landroid/widget/TextView;

    .line 2074
    iget-object v1, v1, Lru/stalker/cop/CopHome$Hud;->menu:[Landroid/widget/TextView;

    iget-object v3, v0, Lru/stalker/cop/LauncherActivity;->menuTiles:[Landroid/widget/TextView;

    array-length v4, v3

    const/4 v5, 0x0

    invoke-static {v1, v5, v3, v5, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 2075
    iget-object v1, v0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    new-instance v3, Lru/stalker/cop/LauncherActivity$11;

    invoke-direct {v3, p0}, Lru/stalker/cop/LauncherActivity$11;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-object v2
.end method

.method private buildUi()Landroid/view/View;
    .locals 12

    .line 1677
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v1, -0xf8f7f6

    .line 1678
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1679
    new-instance v1, Lru/stalker/cop/ZoneBackdrop;

    invoke-direct {v1, p0}, Lru/stalker/cop/ZoneBackdrop;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/cop/LauncherActivity;->backdrop:Lru/stalker/cop/ZoneBackdrop;

    .line 1680
    const-string v1, "cop"

    invoke-static {p0, v1}, Lru/stalker/hub/Skin;->backdrop(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1682
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    .line 1683
    iget v2, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/high16 v2, 0x43a50000    # 330.0f

    .line 1684
    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x43eb0000    # 470.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/LauncherActivity;->dp(F)I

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

    .line 1685
    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v4, 0x44430000    # 780.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v4

    const v5, 0x3f3851ec    # 0.72f

    mul-float/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1687
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->buildMainPage()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    .line 1688
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1689
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->backdrop:Lru/stalker/cop/ZoneBackdrop;

    new-instance v4, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v2, v4}, Lru/stalker/cop/ZoneBackdrop;->setListener(Lru/stalker/cop/ZoneBackdrop$Listener;)V

    .line 1692
    new-instance v2, Lru/stalker/cop/SettingsPage;

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->settingsHost()Lru/stalker/cop/SettingsPage$Host;

    move-result-object v4

    invoke-direct {v2, p0, v4}, Lru/stalker/cop/SettingsPage;-><init>(Landroid/content/Context;Lru/stalker/cop/SettingsPage$Host;)V

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->settingsUi:Lru/stalker/cop/SettingsPage;

    .line 1693
    iget-object v2, v2, Lru/stalker/cop/SettingsPage;->dirText:Landroid/widget/TextView;

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->dirText:Landroid/widget/TextView;

    .line 1694
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->settingsUi:Lru/stalker/cop/SettingsPage;

    invoke-virtual {v2}, Lru/stalker/cop/SettingsPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->settingsPage:Landroid/view/View;

    const/16 v4, 0x8

    .line 1695
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1696
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->settingsPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1699
    new-instance v2, Lru/stalker/cop/ModsPage;

    new-instance v5, Lru/stalker/cop/LauncherActivity$6;

    invoke-direct {v5, p0}, Lru/stalker/cop/LauncherActivity$6;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/cop/ModsPage;-><init>(Landroid/content/Context;Lru/stalker/cop/ModsPage$Host;)V

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->modsUi:Lru/stalker/cop/ModsPage;

    .line 1719
    invoke-virtual {v2}, Lru/stalker/cop/ModsPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->modsPage:Landroid/view/View;

    .line 1720
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1721
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->modsPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1724
    new-instance v2, Lru/stalker/cop/ShopPage;

    new-instance v5, Lru/stalker/cop/LauncherActivity$7;

    invoke-direct {v5, p0}, Lru/stalker/cop/LauncherActivity$7;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/cop/ShopPage;-><init>(Landroid/content/Context;Lru/stalker/cop/ShopPage$Host;)V

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    .line 1734
    invoke-virtual {v2}, Lru/stalker/cop/ShopPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    .line 1735
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1736
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1739
    new-instance v2, Lru/stalker/cop/SocialPage;

    new-instance v5, Lru/stalker/cop/LauncherActivity$8;

    invoke-direct {v5, p0}, Lru/stalker/cop/LauncherActivity$8;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-direct {v2, p0, v5}, Lru/stalker/cop/SocialPage;-><init>(Landroid/content/Context;Lru/stalker/cop/SocialPage$Host;)V

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    .line 1762
    invoke-virtual {v2}, Lru/stalker/cop/SocialPage;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    .line 1763
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1764
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1767
    new-instance v2, Lru/stalker/cop/MpLobby;

    new-instance v5, Lru/stalker/cop/LauncherActivity$9;

    invoke-direct {v5, p0}, Lru/stalker/cop/LauncherActivity$9;-><init>(Lru/stalker/cop/LauncherActivity;)V

    iget-object v6, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-direct {v2, p0, v5, v6}, Lru/stalker/cop/MpLobby;-><init>(Landroid/content/Context;Lru/stalker/cop/MpLobby$Host;Landroid/content/SharedPreferences;)V

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->mpUi:Lru/stalker/cop/MpLobby;

    .line 1777
    invoke-virtual {v2}, Lru/stalker/cop/MpLobby;->view()Landroid/view/View;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->mpPage:Landroid/view/View;

    .line 1778
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1779
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->mpPage:Landroid/view/View;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1781
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 1782
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1783
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1784
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, -0x66f4f4f8

    const v10, -0x1ff4f4f8

    const v11, 0xb0b08

    filled-new-array {v11, v9, v10}, [I

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1786
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42600000    # 56.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v9

    invoke-direct {v7, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1787
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->buildDownloadPage()Landroid/view/View;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v5, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1788
    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->downloadPage:Landroid/view/View;

    .line 1789
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    .line 1790
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->downloadPage:Landroid/view/View;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p0, v8}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v6

    add-int/2addr v1, v6

    const v6, 0x800005

    invoke-direct {v4, v1, v3, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1793
    new-instance v1, Lru/stalker/cop/OnlineBadge;

    invoke-direct {v1, p0}, Lru/stalker/cop/OnlineBadge;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/cop/LauncherActivity;->onlineBadge:Lru/stalker/cop/OnlineBadge;

    .line 1794
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x2

    const v3, 0x800033

    invoke-direct {v1, v2, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41d00000    # 26.0f

    .line 1795
    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v2, 0x41900000    # 18.0f

    .line 1796
    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1801
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v5}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v1, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1802
    :catch_0
    const-string v1, ""

    .line 1803
    :goto_0
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->betaLine:Landroid/widget/TextView;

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

    .line 937
    invoke-static {p1}, Lru/stalker/cop/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 940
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

    .line 942
    :try_start_1
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 943
    const-string v5, "StringTable: loaded"

    invoke-virtual {v3, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    if-gez v5, :cond_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 945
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

    .line 946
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

    .line 940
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

    .line 949
    :goto_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    if-eqz v0, :cond_6

    .line 952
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

    .line 953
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

    .line 954
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2, p1, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_5

    return v1

    .line 955
    :cond_5
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 956
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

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

    .line 957
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    .line 960
    invoke-virtual {p1, v0, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 961
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return v2

    :catch_0
    :cond_6
    :goto_4
    return v1
.end method

.method private checkOtherPort(Ljava/io/File;)Z
    .locals 5

    .line 907
    new-instance v0, Ljava/io/File;

    const-string v1, "gamedata"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 908
    new-instance v1, Ljava/io/File;

    const-string v2, "scripts/radial_quickslots_core.script"

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    new-instance v1, Ljava/io/File;

    const-string v3, "scripts/arm.script"

    invoke-direct {v1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 910
    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "other_port_asked_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 911
    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    return v2

    .line 912
    :cond_1
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v2, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 913
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0412 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b \u0444\u0430\u0439\u043b\u044b \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u043f\u043e\u0440\u0442\u0430"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0412 gamedata \u043e\u0441\u0442\u0430\u043b\u0438\u0441\u044c \u0444\u0430\u0439\u043b\u044b \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u043f\u043e\u0440\u0442\u0430 \u00ab\u0417\u043e\u0432\u0430\u00bb (\u0435\u0433\u043e \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0438, \u043a\u043d\u043e\u043f\u043a\u0438 \u0438 \u0448\u0435\u0439\u0434\u0435\u0440\u044b). \u0418\u0433\u0440\u0430 \u0438\u0445 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442: \u043f\u043e\u044d\u0442\u043e\u043c\u0443 \u043e\u043d\u0430 \u0441\u0447\u0438\u0442\u0430\u0435\u0442\u0441\u044f \u0438\u0433\u0440\u043e\u0439 \u0441 \u043c\u043e\u0434\u0430\u043c\u0438 \u0438 \u043d\u0435 \u0438\u0434\u0451\u0442 \u0432 \u0440\u0435\u0439\u0442\u0438\u043d\u0433, \u0430 \u0447\u0443\u0436\u0438\u0435 \u0448\u0435\u0439\u0434\u0435\u0440\u044b \u043c\u043e\u0433\u0443\u0442 \u043f\u043e\u0440\u0442\u0438\u0442\u044c \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0443.\n\n\u0423\u0431\u0440\u0430\u0442\u044c \u0438\u0445? \u0424\u0430\u0439\u043b\u044b \u043d\u0435 \u0443\u0434\u0430\u043b\u044f\u0442\u0441\u044f \u2014 \u043f\u0435\u0440\u0435\u0435\u0434\u0443\u0442 \u0432 \u043f\u0430\u043f\u043a\u0443 \u00abgamedata_\u0434\u0440\u0443\u0433\u043e\u0439_\u043f\u043e\u0440\u0442\u00bb \u0440\u044f\u0434\u043e\u043c \u0441 \u0438\u0433\u0440\u043e\u0439. \u0412\u0430\u0448\u0438 \u043c\u043e\u0434\u044b \u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u043d\u0435 \u0442\u0440\u043e\u043d\u0435\u043c."

    .line 914
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, p1, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;Ljava/io/File;)V

    .line 917
    const-string p1, "\u0423\u0431\u0440\u0430\u0442\u044c"

    invoke-virtual {v1, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041e\u0441\u0442\u0430\u0432\u0438\u0442\u044c"

    const/4 v1, 0x0

    .line 931
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 932
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return v3

    :cond_2
    :goto_0
    return v2
.end method

.method private checkShopPacks()V
    .locals 6

    .line 2191
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->shopPacksRunning:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2192
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 2193
    iget-wide v2, p0, Lru/stalker/cop/LauncherActivity;->shopPacksCheckedAt:J

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-eqz v4, :cond_1

    sub-long v2, v0, v2

    const-wide/32 v4, 0x493e0

    cmp-long v2, v2, v4

    if-gez v2, :cond_1

    goto :goto_0

    .line 2194
    :cond_1
    iput-wide v0, p0, Lru/stalker/cop/LauncherActivity;->shopPacksCheckedAt:J

    .line 2195
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2196
    new-instance v1, Ljava/io/File;

    invoke-static {v0}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "shop"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2197
    invoke-static {p0}, Lru/stalker/cop/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    .line 2198
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda80;

    invoke-direct {v4, p0, v1, v2, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda80;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    const-string v0, "shop-packs"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2222
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_0
    return-void
.end method

.method private chooseModZip()V
    .locals 3

    .line 3019
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 3020
    const-string v0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 3023
    :cond_0
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->importingMod:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v0, :cond_2

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    if-nez v0, :cond_2

    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v0, :cond_1

    goto :goto_0

    .line 3027
    :cond_1
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043c\u043e\u0434 \u0438\u0437 ZIP"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 ZIP \u0441 \u043f\u0430\u043f\u043a\u043e\u0439 gamedata \u0434\u043b\u044f \u043e\u0431\u044b\u0447\u043d\u043e\u0439 \u0438\u0433\u0440\u044b. \u0421\u0442\u043e\u0440\u043e\u043d\u043d\u0438\u0435 \u043c\u043e\u0434\u044b \u043c\u043e\u0433\u0443\u0442 \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0440\u0435\u0439\u0442\u0438\u043d\u0433. \u0423\u0436\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044b\u0435 \u0438 \u0441\u043b\u0443\u0436\u0435\u0431\u043d\u044b\u0435 \u0444\u0430\u0439\u043b\u044b \u043f\u043e\u0440\u0442\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u0442\u0441\u044f."

    .line 3028
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda99;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda99;-><init>(Lru/stalker/cop/LauncherActivity;)V

    .line 3029
    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c ZIP"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v2, 0x0

    .line 3035
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 3024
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

    .line 972
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "cloner_ok"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->insideCloner(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    .line 973
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0417\u0430\u043f\u0443\u0441\u043a \u0432 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0435-\u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0435"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041f\u043e\u0445\u043e\u0436\u0435, \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u044b-\u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430 (\u00ab\u0434\u0432\u043e\u0439\u043d\u044b\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f\u00bb, \u00ab\u0432\u0442\u043e\u0440\u043e\u0435 \u043f\u0440\u043e\u0441\u0442\u0440\u0430\u043d\u0441\u0442\u0432\u043e\u00bb). \u0423 \u043d\u0435\u0451 \u0441\u0432\u043e\u044f \u043f\u0430\u043c\u044f\u0442\u044c \u0432\u043c\u0435\u0441\u0442\u043e \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430: \u0438\u0433\u0440\u0430 \u043d\u0435 \u0432\u0438\u0434\u0438\u0442 \u0441\u0432\u043e\u0438\u0445 \u0444\u0430\u0439\u043b\u043e\u0432 \u0438\u043b\u0438 \u0432\u0438\u0434\u0438\u0442 \u043d\u0435 \u0442\u0435, \u043e\u0442\u0441\u044e\u0434\u0430 \u0432\u044b\u043b\u0435\u0442\u044b \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435.\n\n\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043e\u0431\u044b\u0447\u043d\u044b\u043c \u0441\u043f\u043e\u0441\u043e\u0431\u043e\u043c, \u0431\u0435\u0437 \u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430, \u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0439\u0442\u0435 \u0435\u0433\u043e \u0441\u043e \u0441\u0442\u043e\u043b\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430."

    .line 974
    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v1, 0x0

    .line 977
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/LauncherActivity;)V

    .line 978
    const-string v1, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 982
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    return v2
.end method

.method private closeShop()V
    .locals 2

    .line 737
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    invoke-virtual {v0}, Lru/stalker/cop/ShopPage;->giftMode()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 738
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/cop/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/cop/ShopPage$GiftSender;)V

    .line 739
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 741
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->backToMain()V

    return-void
.end method

.method static closedByUser(Ljava/lang/String;)Z
    .locals 1

    .line 1318
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 1319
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

    .line 2842
    const-string v0, "game"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2843
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "cop"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 2844
    :cond_0
    invoke-static {p0}, Lru/stalker/cop/SocialPage;->gameIn(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Lru/stalker/cop/SocialPage;->gameOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 2845
    invoke-static {v0}, Lru/stalker/cop/SocialPage;->gameOf(Ljava/lang/String;)Ljava/lang/String;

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

    .line 2787
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda29;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "coop-social-test"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2834
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private dialog()Landroid/app/AlertDialog$Builder;
    .locals 2

    .line 2636
    new-instance v0, Landroid/app/AlertDialog$Builder;

    const v1, 0x10302d1

    invoke-direct {v0, p0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method private dialogsReady()Z
    .locals 1

    .line 322
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/cop/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v0

    return v0
.end method

.method private downloadDir()Ljava/io/File;
    .locals 3

    .line 2310
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {}, Lru/stalker/cop/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v1

    const-string v2, "Download/S.T.A.L.K.E.R. Call of Pripyat"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private dp(F)I
    .locals 2

    .line 1565
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getResources()Landroid/content/res/Resources;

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

    .line 796
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getCacheDir()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 798
    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v1, v2, :cond_1

    aget-object v4, v0, v1

    .line 799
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

    .line 1151
    :cond_0
    const-string v1, "OpenXRay STALL: no frame progress"

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-ltz v1, :cond_1

    .line 1152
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

    .line 2104
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    if-nez v0, :cond_0

    return-void

    .line 2105
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "gpu_renderer"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->shortGpu(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2106
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "\u043e\u043f\u0440\u0435\u0434\u0435\u043b\u0438\u0442\u0441\u044f \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435"

    .line 2107
    :cond_1
    new-instance v1, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v1}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 2108
    const-string v2, "activity"

    invoke-virtual {p0, v2}, Lru/stalker/cop/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/ActivityManager;

    invoke-virtual {v2, v1}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 2109
    iget-wide v1, v1, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    invoke-static {v1, v2}, Lru/stalker/cop/LauncherActivity;->marketedRam(J)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0413\u0411"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2110
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v2, :cond_2

    const-string v2, "\u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430"

    goto :goto_0

    :cond_2
    sget v2, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    const-string v3, " \u0438\u0437 "

    if-lt p1, v2, :cond_3

    sget v2, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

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

    .line 2111
    :cond_3
    sget v2, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u043d\u0435\u043f\u043e\u043b\u043d\u0430\u044f \u00b7 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2112
    :goto_0
    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v3, :cond_5

    sget v3, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    if-ge p1, v3, :cond_4

    goto :goto_1

    :cond_4
    const-string p1, "FF8BE07A"

    goto :goto_2

    :cond_5
    :goto_1
    const-string p1, "FFFF6A55"

    .line 2113
    :goto_2
    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    const-string v4, "\u0418\u0413\u0420\u0410"

    filled-new-array {v4, v2, p1}, [Ljava/lang/String;

    move-result-object p1

    const-string v2, "\u0412\u0418\u0414\u0415\u041e\u0427\u0418\u041f"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u041f\u0410\u041c\u042f\u0422\u042c"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    .line 2117
    invoke-static {p0}, Lru/stalker/cop/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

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

    .line 2113
    invoke-virtual {v3, p1}, Lru/stalker/cop/CopHome$Hud;->setRows([[Ljava/lang/String;)V

    return-void
.end method

.method private gameProcessAlive()Z
    .locals 5

    .line 995
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 996
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 998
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

    .line 999
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ":game_cop"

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

    .line 1907
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cop/CopHome$GoogleChip;->state()I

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
    invoke-static {p0}, Lru/stalker/cop/SocialApi;->borrowed(Landroid/content/Context;)Z

    move-result v1

    .line 1908
    iget-object v4, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v4, v4, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v4}, Lru/stalker/cop/CopHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v4

    .line 1909
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1910
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v7, 0x2

    if-eqz v0, :cond_1

    .line 1912
    const-string v8, "\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1913
    new-instance v8, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda92;

    invoke-direct {v8, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda92;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1914
    const-string v8, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1915
    new-instance v8, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda93;

    invoke-direct {v8, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda93;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1916
    :cond_1
    iget-object v8, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v8, v8, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v8}, Lru/stalker/cop/CopHome$GoogleChip;->state()I

    move-result v8

    if-ne v8, v7, :cond_2

    .line 1917
    const-string v8, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1918
    new-instance v8, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda94;

    invoke-direct {v8, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda94;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1920
    :cond_2
    const-string v8, "\u041f\u0440\u0438\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442"

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1921
    new-instance v8, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda95;

    invoke-direct {v8, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda95;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    if-eqz v1, :cond_3

    .line 1924
    const-string v1, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1925
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda96;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda96;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1927
    :cond_3
    const-string v1, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1928
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v1, v1, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v1}, Lru/stalker/cop/CopHome$GoogleChip;->state()I

    move-result v1

    if-ne v1, v7, :cond_4

    goto :goto_2

    :cond_4
    move v2, v3

    .line 1929
    :goto_2
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda97;

    invoke-direct {v1, p0, v0, v2}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda97;-><init>(Lru/stalker/cop/LauncherActivity;ZZ)V

    invoke-interface {v6, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1930
    const-string v1, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_6

    .line 1932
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

    .line 1933
    :cond_6
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cop/CopHome$GoogleChip;->state()I

    move-result v0

    if-ne v0, v7, :cond_7

    const-string v0, "\u041f\u0440\u043e\u0444\u0438\u043b\u044f \u043d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0435\u0449\u0451 \u043d\u0435\u0442: \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u043f\u0440\u0435\u0436\u043d\u0438\u0439 \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b \u0438\u043b\u0438 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u0441 \u043d\u0443\u043b\u044f."

    goto :goto_3

    .line 1934
    :cond_7
    const-string v0, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u043a \u044d\u0442\u043e\u043c\u0443 \u043f\u0440\u043e\u0444\u0438\u043b\u044e \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d."

    .line 1935
    :goto_3
    new-array v1, v3, [Ljava/lang/String;

    invoke-interface {v5, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda98;

    invoke-direct {v2, v6}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda98;-><init>(Ljava/util/List;)V

    const-string v3, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b"

    invoke-static {p0, v3, v0, v1, v2}, Lru/stalker/cop/CopHome;->menu(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V

    return-void
.end method

.method private googleOwnProfile()V
    .locals 2

    .line 2000
    invoke-static {p0}, Lru/stalker/cop/SocialApi;->useOwnProfile(Landroid/content/Context;)V

    .line 2001
    invoke-static {}, Lru/stalker/cop/CloudSaves;->profileChanged()V

    .line 2002
    invoke-static {}, Lru/stalker/cop/SocialApi;->pokePresence()V

    .line 2003
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/cop/SocialPage;->profileChanged()V

    .line 2004
    :cond_0
    const-string v0, "\u041e\u0442\u043a\u0440\u044b\u0442 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u044d\u0442\u043e\u0433\u043e \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 2005
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refreshGoogle()V

    return-void
.end method

.method private googleRun(Ljava/lang/String;Z)V
    .locals 7

    .line 1944
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    if-nez v0, :cond_0

    goto :goto_1

    .line 1945
    :cond_0
    invoke-static {p0}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cop/CopHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v6

    .line 1946
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cop/CopHome$GoogleChip;->state()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    invoke-static {p0}, Lru/stalker/cop/SocialApi;->borrowed(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_1

    move v4, v1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    move v4, v0

    .line 1947
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v0, v1}, Lru/stalker/cop/CopHome$GoogleChip;->setBusy(Z)V

    .line 1948
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda9;

    move-object v2, p0

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda9;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;ZZLjava/lang/String;)V

    invoke-static {p0, p1, v1}, Lru/stalker/cop/GoogleAuth;->start(Landroid/app/Activity;Ljava/lang/String;Lru/stalker/cop/GoogleAuth$Done;)V

    return-void

    :cond_2
    :goto_1
    move-object v2, p0

    return-void
.end method

.method private googleSignIn()V
    .locals 2

    .line 1901
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    if-eqz v0, :cond_2

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1902
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cop/CopHome$GoogleChip;->state()I

    move-result v0

    const/4 v1, 0x3

    if-eq v0, v1, :cond_1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 1903
    :cond_1
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->googleMenu()V

    :cond_2
    :goto_0
    return-void
.end method

.method private googleSwitch(Ljava/lang/String;)V
    .locals 0

    .line 1976
    invoke-static {p0, p1}, Lru/stalker/cop/SocialApi;->useProfile(Landroid/content/Context;Ljava/lang/String;)V

    .line 1977
    invoke-static {}, Lru/stalker/cop/CloudSaves;->profileChanged()V

    .line 1978
    invoke-static {}, Lru/stalker/cop/SocialApi;->pokePresence()V

    .line 1979
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/cop/SocialPage;->profileChanged()V

    :cond_0
    return-void
.end method

.method private googleUnlink()V
    .locals 10

    .line 2009
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cop/CopHome$GoogleChip;->email()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0413\u0443\u0433\u043b"

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {v0}, Lru/stalker/cop/CopHome$GoogleChip;->email()Ljava/lang/String;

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

    new-instance v6, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda91;

    invoke-direct {v6, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda91;-><init>(Lru/stalker/cop/LauncherActivity;)V

    const/4 v8, 0x0

    const-string v9, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const-string v3, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442?"

    const-string v5, "\u041e\u0442\u0432\u044f\u0437\u0430\u0442\u044c"

    const/4 v7, 0x0

    move-object v2, p0

    invoke-static/range {v2 .. v9}, Lru/stalker/cop/CopHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private hasStorage()Z
    .locals 2

    .line 1375
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v0

    return v0

    .line 1376
    :cond_0
    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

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

    .line 1162
    :try_start_0
    invoke-static {p1}, Lru/stalker/cop/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 1163
    invoke-virtual {v0}, Ljava/io/File;->lastModified()J

    move-result-wide v1

    const-wide/16 v3, 0x7d0

    sub-long/2addr p2, v3

    cmp-long p2, v1, p2

    if-gez p2, :cond_0

    goto :goto_3

    :cond_0
    const p2, 0x64000

    .line 1164
    invoke-static {v0, p2}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_1

    goto :goto_3

    .line 1169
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

    .line 1170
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

    .line 1171
    :goto_1
    const-string v2, "failed to compile"

    invoke-virtual {p2, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "overlay_heal_ver"

    if-eqz p2, :cond_4

    :try_start_1
    iget-object p2, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->versionCode()I

    move-result v3

    if-eq p2, v3, :cond_4

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_2
    if-nez p3, :cond_5

    if-nez v0, :cond_5

    goto :goto_3

    .line 1173
    :cond_5
    iget-object p2, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->versionCode()I

    move-result p3

    invoke-interface {p2, v2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1175
    new-instance p2, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/cop/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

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

    .line 1364
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-lt v0, v1, :cond_0

    .line 1365
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 1366
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1368
    invoke-static {}, Landroid/view/WindowInsets$Type;->systemBars()I

    move-result v1

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 1369
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_0
    return-void
.end method

.method private hubLaunchScreen()V
    .locals 3

    .line 618
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_4

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    if-nez v1, :cond_0

    goto :goto_2

    .line 619
    :cond_0
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->hubBackPage:Landroid/view/View;

    const/4 v2, 0x1

    if-nez v1, :cond_1

    move v1, v2

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    .line 620
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 621
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setAlpha(F)V

    .line 622
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->length()I

    move-result v0

    if-lez v0, :cond_2

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, "\u0417\u0430\u043f\u0443\u0441\u043a \u0438\u0433\u0440\u044b\u2026"

    :goto_1
    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 623
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->hubWatching:Z

    if-eqz v0, :cond_3

    goto :goto_2

    .line 624
    :cond_3
    iput-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->hubWatching:Z

    .line 625
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    new-instance v1, Lru/stalker/cop/LauncherActivity$2;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$2;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private hubReturn()Z
    .locals 2

    .line 634
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->hubBackPage:Landroid/view/View;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v1, 0x0

    .line 636
    iput-object v1, p0, Lru/stalker/cop/LauncherActivity;->hubBackPage:Landroid/view/View;

    .line 637
    invoke-direct {p0, v1}, Lru/stalker/cop/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 638
    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    const/4 v0, 0x1

    return v0
.end method

.method private hubWait(Ljava/lang/CharSequence;)V
    .locals 6

    if-nez p1, :cond_0

    .line 645
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-eqz p1, :cond_2

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 648
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_1

    .line 649
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/16 v1, 0x11

    .line 650
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 651
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const-string v2, "sans-serif-condensed"

    const/4 v3, 0x1

    invoke-static {v2, v3}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 652
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const v2, -0xd152d

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 653
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 654
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const v2, 0x3d23d70a    # 0.04f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 655
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, -0x1a000000

    const/4 v5, 0x0

    invoke-virtual {v0, v2, v5, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 656
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 659
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_3

    :cond_2
    return-void

    .line 660
    :cond_3
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 661
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private static hungAtFirstMenu(Ljava/io/File;J)Z
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_3

    .line 767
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

    .line 768
    :cond_0
    invoke-static {p0}, Lru/stalker/cop/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 769
    const-string p1, "GL thread: on"

    invoke-virtual {p0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 770
    :cond_1
    const-string p1, "first menu render frame"

    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    if-gez p1, :cond_2

    return v0

    .line 772
    :cond_2
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    .line 773
    const-string p1, "\n"

    invoke-virtual {p0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    const/16 p2, 0x28

    if-ge p1, p2, :cond_3

    .line 774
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

    .line 775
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

    .line 785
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

    .line 786
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sub-long/2addr v1, p1

    const-wide/32 p1, 0x15f90

    cmp-long p1, v1, p1

    if-gez p1, :cond_1

    return v0

    .line 787
    :cond_1
    invoke-static {p0}, Lru/stalker/cop/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 788
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p1

    const/16 p2, 0xc8

    if-ge p1, p2, :cond_2

    goto :goto_0

    .line 789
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

    .line 790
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

    .line 987
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;

    .line 988
    const-string v1, "/"

    if-nez v0, :cond_0

    const/4 v2, -0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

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

    .line 990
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

    .line 991
    :cond_2
    invoke-static {}, Lru/stalker/cop/GameFiles;->storageRoot()Ljava/io/File;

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

    .line 3039
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    .line 3040
    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->importingMod:Z

    if-nez v2, :cond_1

    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v2, :cond_1

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->gameProcessAlive()Z

    move-result v2

    if-nez v2, :cond_1

    sget-object v2, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v2, :cond_0

    goto :goto_0

    .line 3044
    :cond_0
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->importingMod:Z

    .line 3045
    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u043c \u0430\u0440\u0445\u0438\u0432 \u0438 \u0443\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0435\u043c \u043c\u043e\u0434\u2026"

    invoke-static {p0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 3046
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda81;

    invoke-direct {v2, p0, p1, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda81;-><init>(Lru/stalker/cop/LauncherActivity;Landroid/net/Uri;Ljava/io/File;)V

    const-string p1, "game-zip-mod"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3065
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void

    .line 3041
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

    .line 1336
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

    .line 1337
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

    .line 1323
    const-string v0, "Can\'t open section"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Can\'t find variable"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Can\'t find model file"

    .line 1324
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Error reading end tag"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "all.spawn"

    .line 1325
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

    .line 1326
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Duplicate section"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Cannot find THM chunk"

    .line 1327
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "LoadImmunities"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Shader folder not found"

    .line 1328
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "failed to get start game callback"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Game material"

    .line 1329
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "not found"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_0
    const-string v0, "item not found, id"

    .line 1330
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "GetById"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    :cond_1
    const-string v0, "Can\'t find specified xml file"

    .line 1331
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "Shader file doesnt exist"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_3

    const-string v0, "cross_table doesn\'t correspond"

    .line 1332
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

    .line 1009
    const-string v0, "#00 libhwui"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "libhwui"

    .line 1010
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

    .line 1809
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

    .line 1811
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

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

.method static synthetic lambda$googleMenu$42(Ljava/util/List;I)V
    .locals 0

    .line 1935
    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Runnable;

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$shopPacksBeforeStart$56(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V
    .locals 3

    const-string v0, "wallet?w="

    .line 2236
    :try_start_0
    invoke-static {p0}, Lru/stalker/cop/ShopPacks;->known(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 2237
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 2238
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/cop/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p0

    .line 2239
    invoke-virtual {p0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "cop"

    iget-object v0, p0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "game"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    .line 2240
    :cond_1
    iget-object p0, p0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p1, "orders"

    invoke-virtual {p0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    invoke-static {p2, v1, p0}, Lru/stalker/cop/ShopPacks;->needed(Ljava/io/File;Ljava/util/List;Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p0

    .line 2241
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

.method static synthetic lambda$showPage$59(Landroid/view/View;)V
    .locals 1

    const/16 v0, 0x8

    .line 2297
    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic lambda$showText$71(Landroid/widget/ScrollView;)V
    .locals 1

    const/16 v0, 0x82

    .line 2708
    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method

.method private synthetic lambda$showText$72(Ljava/lang/String;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2712
    const-string p3, "clipboard"

    invoke-virtual {p0, p3}, Lru/stalker/cop/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/content/ClipboardManager;

    if-eqz p3, :cond_0

    .line 2713
    invoke-static {p1, p2}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 2714
    :cond_0
    const-string p1, "\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043e \u2014 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0432 \u0441\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u043d\u0430\u043c \u0432 \u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$showText$73(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2716
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private lp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1627
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 1628
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method static makeSlat(Landroid/content/Context;Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 3

    .line 1608
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    .line 1609
    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x0

    .line 1610
    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1611
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1612
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x1

    .line 1613
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 p1, 0x11

    .line 1614
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1615
    sget-object p1, Lru/stalker/cop/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_0

    const/high16 p1, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_0
    const/high16 p1, 0x41800000    # 16.0f

    .line 1616
    :goto_0
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_1

    const p1, 0x3e23d70a    # 0.16f

    goto :goto_1

    :cond_1
    const p1, 0x3df5c28f    # 0.12f

    .line 1617
    :goto_1
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1618
    const-string p1, "cop"

    invoke-static {v1, p2, p1}, Lru/stalker/hub/Skin;->styleButton(Landroid/widget/TextView;ZLjava/lang/String;)V

    .line 1619
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1620
    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setFocusable(Z)V

    mul-float/2addr p3, v0

    .line 1621
    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v1, p0}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p0, 0x41e00000    # 28.0f

    mul-float/2addr p0, v0

    .line 1622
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

    .line 3213
    new-array v1, v0, [D

    fill-array-data v1, :array_0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_2

    .line 3214
    aget-wide v3, v1, v2

    const-wide v5, 0x3fa999999999999aL    # 0.05

    add-double/2addr v5, v3

    cmpg-double v5, p0, v5

    if-gtz v5, :cond_1

    .line 3215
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

    .line 3217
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
            "Lru/stalker/cop/Broadcasts$Item;",
            ">;)V"
        }
    .end annotation

    .line 329
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_5

    .line 331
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

    check-cast v3, Lru/stalker/cop/Broadcasts$Item;

    .line 332
    iget-object v4, v3, Lru/stalker/cop/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "banner"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-nez v1, :cond_2

    move-object v1, v3

    .line 333
    :cond_2
    iget-object v4, v3, Lru/stalker/cop/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "dialog"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    iget-object v4, v3, Lru/stalker/cop/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v5, "important"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    :cond_3
    if-nez v2, :cond_1

    invoke-static {p0, v3}, Lru/stalker/cop/Broadcasts;->isDue(Landroid/content/Context;Lru/stalker/cop/Broadcasts$Item;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object v2, v3

    goto :goto_0

    .line 335
    :cond_4
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    const/4 v3, 0x0

    if-eqz v0, :cond_7

    if-eqz v1, :cond_6

    .line 338
    iget-object v4, v1, Lru/stalker/cop/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object v4, v1, Lru/stalker/cop/Broadcasts$Item;->body:Ljava/lang/String;

    goto :goto_1

    :cond_5
    iget-object v4, v1, Lru/stalker/cop/Broadcasts$Item;->title:Ljava/lang/String;

    :goto_1
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 339
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 340
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->bannerLine:Landroid/widget/TextView;

    new-instance v4, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda61;

    invoke-direct {v4, p0, v1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda61;-><init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/Broadcasts$Item;)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 349
    invoke-static {p0, v1}, Lru/stalker/cop/Broadcasts;->isDue(Landroid/content/Context;Lru/stalker/cop/Broadcasts$Item;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {p0, v1}, Lru/stalker/cop/Broadcasts;->markShown(Landroid/content/Context;Lru/stalker/cop/Broadcasts$Item;)V

    goto :goto_2

    :cond_6
    const/16 v1, 0x8

    .line 351
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_7
    :goto_2
    if-eqz v2, :cond_8

    .line 354
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->updateDialogShownNow:Z

    if-nez v0, :cond_8

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialogsReady()Z

    move-result v0

    if-eqz v0, :cond_8

    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_3

    :cond_8
    move v0, v3

    :goto_3
    if-eqz v0, :cond_9

    .line 355
    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->showBroadcastDialog(Lru/stalker/cop/Broadcasts$Item;)V

    .line 356
    :cond_9
    iput-boolean v3, p0, Lru/stalker/cop/LauncherActivity;->updateDialogShownNow:Z

    .line 359
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 360
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_a
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/Broadcasts$Item;

    iget-object v3, v2, Lru/stalker/cop/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v4, "notification"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 361
    :cond_b
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_c

    goto :goto_5

    .line 363
    :cond_c
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    .line 364
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;

    invoke-direct {v3, p0, p1, v1, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda62;-><init>(Lru/stalker/cop/LauncherActivity;Landroid/content/Context;Ljava/util/List;Z)V

    const-string p1, "broadcast-notify"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 373
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_d
    :goto_5
    return-void
.end method

.method private onModeChanged()V
    .locals 1

    .line 2558
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/cop/ShopPage;->modeChanged()V

    .line 2559
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->settingsUi:Lru/stalker/cop/SettingsPage;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/cop/SettingsPage;->reload()V

    .line 2560
    :cond_1
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refreshModeLabel()V

    .line 2561
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    return-void
.end method

.method private onUpdateInfo(Lru/stalker/cop/UpdateChecker$Info;)V
    .locals 6

    .line 304
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 305
    :cond_0
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity;->lastUpdate:Lru/stalker/cop/UpdateChecker$Info;

    .line 306
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 307
    iput-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->updateShown:Z

    .line 308
    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->version:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 309
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->update:Lru/stalker/cop/CopHome$GlowButton;

    iget-object v3, p1, Lru/stalker/cop/UpdateChecker$Info;->version:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0434\u043e "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Lru/stalker/cop/CopHome$GlowButton;->setText(Ljava/lang/CharSequence;)V

    .line 310
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->update:Lru/stalker/cop/CopHome$GlowButton;

    invoke-virtual {v0, v1}, Lru/stalker/cop/CopHome$GlowButton;->setVisibility(I)V

    .line 312
    :cond_1
    iget-object v0, p1, Lru/stalker/cop/UpdateChecker$Info;->version:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v4, 0x0

    const-string v5, "upd_dialog_shown"

    invoke-interface {v3, v5, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 313
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->forceUpdateDialog:Z

    if-eqz v0, :cond_3

    :cond_2
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialogsReady()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v0, :cond_3

    .line 314
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->forceUpdateDialog:Z

    .line 315
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p1, Lru/stalker/cop/UpdateChecker$Info;->version:Ljava/lang/String;

    invoke-interface {v0, v5, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 316
    iput-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->updateDialogShownNow:Z

    .line 317
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showUpdateDialog(Lru/stalker/cop/UpdateChecker$Info;)V

    :cond_3
    :goto_0
    return-void
.end method

.method private openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 747
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    new-instance v0, Lru/stalker/cop/LauncherActivity$3;

    invoke-direct {v0, p0}, Lru/stalker/cop/LauncherActivity$3;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {p1, p2, v0}, Lru/stalker/cop/ShopPage;->setGift(Ljava/lang/String;Lru/stalker/cop/ShopPage$GiftSender;)V

    .line 758
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method private openHubPage(Ljava/lang/String;)V
    .locals 11

    .line 665
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_16

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_6

    .line 669
    :cond_0
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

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

    .line 670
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

    .line 671
    :goto_1
    iget-object v9, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v9, :cond_4

    iget-boolean v9, p0, Lru/stalker/cop/LauncherActivity;->dirSearching:Z

    if-eqz v9, :cond_4

    if-nez v0, :cond_4

    .line 672
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    .line 673
    const-string p1, "\u0418\u0449\u0435\u043c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b\u2026"

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    return-void

    :cond_4
    const/4 v0, 0x0

    .line 676
    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 678
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/4 v10, -0x1

    sparse-switch v9, :sswitch_data_0

    goto/16 :goto_2

    :sswitch_0
    const-string v1, "settings"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_2

    :cond_5
    const/16 v10, 0xc

    goto/16 :goto_2

    :sswitch_1
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_2

    :cond_6
    const/16 v10, 0xb

    goto/16 :goto_2

    :sswitch_2
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto/16 :goto_2

    :cond_7
    const/16 v10, 0xa

    goto/16 :goto_2

    :sswitch_3
    const-string v1, "saves"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto/16 :goto_2

    :cond_8
    const/16 v10, 0x9

    goto/16 :goto_2

    :sswitch_4
    invoke-virtual {p1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto/16 :goto_2

    :cond_9
    const/16 v10, 0x8

    goto :goto_2

    :sswitch_5
    const-string v1, "mods"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto :goto_2

    :cond_a
    const/4 v10, 0x7

    goto :goto_2

    :sswitch_6
    const-string v1, "log"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto :goto_2

    :cond_b
    const/4 v10, 0x6

    goto :goto_2

    :sswitch_7
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_2

    :cond_c
    const/4 v10, 0x5

    goto :goto_2

    :sswitch_8
    const-string v1, "mp"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto :goto_2

    :cond_d
    const/4 v10, 0x4

    goto :goto_2

    :sswitch_9
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto :goto_2

    :cond_e
    const/4 v10, 0x3

    goto :goto_2

    :sswitch_a
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto :goto_2

    :cond_f
    const/4 v10, 0x2

    goto :goto_2

    :sswitch_b
    const-string v1, "social"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    goto :goto_2

    :cond_10
    move v10, v8

    goto :goto_2

    :sswitch_c
    const-string v1, "donate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    goto :goto_2

    :cond_11
    move v10, v2

    :goto_2
    packed-switch v10, :pswitch_data_0

    goto/16 :goto_3

    .line 679
    :pswitch_0
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->settingsPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 681
    :pswitch_1
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 686
    :pswitch_2
    iput-boolean v8, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/cop/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "sheet"

    invoke-virtual {p1, v0, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 691
    :pswitch_3
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz p1, :cond_13

    iput-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    invoke-static {p0, p1}, Lru/stalker/cop/SavesActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    const/16 v0, 0x1268

    invoke-virtual {p0, p1, v0}, Lru/stalker/cop/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 680
    :pswitch_4
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_16

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    if-eqz v0, :cond_16

    invoke-virtual {v0, p1}, Lru/stalker/cop/ShopPage;->openSection(Ljava/lang/String;)V

    return-void

    .line 689
    :pswitch_5
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->modsPage:Landroid/view/View;

    if-eqz p1, :cond_13

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 688
    :pswitch_6
    iput-boolean v8, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->showLog()V

    return-void

    .line 687
    :pswitch_7
    iput-boolean v8, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/cop/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "tab"

    invoke-virtual {p1, v0, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 683
    :pswitch_8
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz p1, :cond_13

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mpUi:Lru/stalker/cop/MpLobby;

    if-eqz v0, :cond_13

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_16

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mpUi:Lru/stalker/cop/MpLobby;

    invoke-virtual {v0, p1}, Lru/stalker/cop/MpLobby;->openSection(Ljava/lang/String;)V

    return-void

    .line 685
    :pswitch_9
    iput-boolean v8, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/cop/GamepadActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 684
    :pswitch_a
    iput-boolean v8, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    new-instance p1, Landroid/content/Intent;

    const-class v0, Lru/stalker/cop/ControlsActivity;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 682
    :pswitch_b
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz p1, :cond_13

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->hubSub:Ljava/lang/String;

    if-eqz p1, :cond_12

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    if-eqz v0, :cond_12

    invoke-virtual {v0, p1}, Lru/stalker/cop/SocialPage;->openSection(Ljava/lang/String;)V

    :cond_12
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void

    .line 697
    :cond_13
    :goto_3
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez p1, :cond_14

    const-string p1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u043d\u0430\u0439\u0434\u0438\u0442\u0435 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u2014 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb"

    goto :goto_4

    :cond_14
    const-string p1, "\u0421\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e"

    :goto_4
    invoke-static {p0, p1, v8}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 698
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->finish()V

    return-void

    .line 692
    :pswitch_c
    iput-boolean v8, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez p1, :cond_15

    goto :goto_5

    :cond_15
    new-instance v0, Ljava/io/File;

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {p1}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    invoke-direct {v0, p1, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_5
    invoke-static {p0, v0}, Lru/stalker/cop/DonateActivity;->intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    :cond_16
    :goto_6
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4f0bb591 -> :sswitch_c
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

    .line 1820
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

    .line 1822
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "hub_game"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1823
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v2, "ru.stalker.hub.HubActivity"

    invoke-virtual {v0, p0, v2}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v2, 0x24000000

    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 1825
    :catch_0
    :cond_3
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 1828
    :try_start_1
    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    return-void

    .line 1832
    :catch_1
    :cond_4
    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 1833
    const-string p1, "https://stalker-mobile.ru/skachat/chistoe-nebo"

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void

    .line 1836
    :cond_5
    const-string p1, "https://stalker-mobile.ru/skachat"

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method private openUrl(Ljava/lang/String;)V
    .locals 3

    .line 1847
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 v0, 0x1

    .line 1849
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private pasteLink()V
    .locals 2

    .line 2481
    const-string v0, "clipboard"

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    if-eqz v0, :cond_0

    .line 2482
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-lez v1, :cond_0

    .line 2483
    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/content/ClipData$Item;->coerceToText(Landroid/content/Context;)Ljava/lang/CharSequence;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2484
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private plate(Z)Lru/stalker/cop/PlateDrawable;
    .locals 2

    .line 1585
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    const v0, 0x7f010496

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    const v0, 0x7f010497

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->amberBmp:Landroid/graphics/Bitmap;

    :cond_0
    if-eqz p1, :cond_1

    .line 1586
    new-instance p1, Lru/stalker/cop/PlateDrawable;

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->amberBmp:Landroid/graphics/Bitmap;

    const v1, 0x3e0a3d71    # 0.135f

    invoke-direct {p1, v0, v1}, Lru/stalker/cop/PlateDrawable;-><init>(Landroid/graphics/Bitmap;F)V

    return-object p1

    :cond_1
    new-instance p1, Lru/stalker/cop/PlateDrawable;

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->plateBmp:Landroid/graphics/Bitmap;

    const v1, 0x3dae147b    # 0.085f

    invoke-direct {p1, v0, v1}, Lru/stalker/cop/PlateDrawable;-><init>(Landroid/graphics/Bitmap;F)V

    return-object p1
.end method

.method private play()V
    .locals 4

    .line 3069
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->importingMod:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 3070
    const-string v0, "\u0414\u043e\u0436\u0434\u0438\u0442\u0435\u0441\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043c\u043e\u0434\u0430"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void

    .line 3073
    :cond_0
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 3074
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->clonerNotice(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->showLowRamGuide()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    .line 3075
    :cond_2
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    .line 3076
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->playButton:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 3077
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->playButton:Landroid/widget/TextView;

    const v1, 0x3ee66666    # 0.45f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 3078
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    .line 3079
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->renderSize()[I

    move-result-object v1

    .line 3080
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const v3, -0x131c38

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3081
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430\u2026"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3082
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;[I)V

    const-string v0, "prepare"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 3204
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_3
    :goto_0
    return-void
.end method

.method private profileStartFresh(ZZ)V
    .locals 8

    if-eqz p2, :cond_0

    .line 1989
    const-string p1, "\u0415\u0441\u043b\u0438 \u0440\u0430\u043d\u044c\u0448\u0435 \u0432\u044b \u0438\u0433\u0440\u0430\u043b\u0438 \u043f\u043e\u0434 \u0434\u0440\u0443\u0433\u0438\u043c \u043f\u0440\u043e\u0444\u0438\u043b\u0435\u043c, \u0435\u0433\u043e \u043c\u043e\u0436\u043d\u043e \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0438 \u043f\u043e\u0442\u043e\u043c \u2014 \u00ab\u0412\u043e\u0439\u0442\u0438\u00bb \u2192 \u00ab\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b\u00bb."

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 1990
    const-string p1, "\u041d\u044b\u043d\u0435\u0448\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0441 \u0435\u0433\u043e \u0436\u0435\u0442\u043e\u043d\u0430\u043c\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0441\u044f: \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0435\u0433\u043e \u2014 \u00ab\u0413\u0443\u0433\u043b\u00bb \u2192 \u00ab\u0421\u043c\u0435\u043d\u0438\u0442\u044c \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u00bb."

    goto :goto_0

    .line 1991
    :cond_1
    const-string p1, "\u041d\u044b\u043d\u0435\u0448\u043d\u0438\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0413\u0443\u0433\u043b \u2014 \u043d\u0438 \u0435\u0433\u043e, \u043d\u0438 \u0435\u0433\u043e \u0436\u0435\u0442\u043e\u043d\u044b \u043f\u043e\u0442\u043e\u043c \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u0442\u044c. \u0415\u0441\u043b\u0438 \u043e\u043d \u043d\u0443\u0436\u0435\u043d, \u0441\u043d\u0430\u0447\u0430\u043b\u0430 \u043f\u0440\u0438\u0432\u044f\u0436\u0438\u0442\u0435 \u0430\u043a\u043a\u0430\u0443\u043d\u0442."

    :goto_0
    const-string p2, "\u041d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f \u043d\u043e\u0432\u044b\u0439 \u043f\u0443\u0441\u0442\u043e\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c: \u043d\u0438\u043a, \u0443\u0440\u043e\u0432\u0435\u043d\u044c, \u0434\u0440\u0443\u0437\u044c\u044f, \u043a\u043b\u0430\u043d \u0438 \u0436\u0435\u0442\u043e\u043d\u044b \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430 \u2014 \u0441 \u043d\u0443\u043b\u044f. \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438\u0433\u0440 \u043e\u0441\u0442\u0430\u044e\u0442\u0441\u044f \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435.\n\n"

    invoke-virtual {p2, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda89;

    invoke-direct {v4, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda89;-><init>(Lru/stalker/cop/LauncherActivity;)V

    const/4 v6, 0x0

    const-string v7, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 1987
    const-string v1, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f?"

    const-string v3, "\u041d\u0430\u0447\u0430\u0442\u044c \u0441 \u043d\u0443\u043b\u044f"

    const/4 v5, 0x0

    move-object v0, p0

    invoke-static/range {v0 .. v7}, Lru/stalker/cop/CopHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private refresh()V
    .locals 13

    .line 1409
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->hasStorage()Z

    move-result v0

    .line 1410
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->permText:Landroid/widget/TextView;

    const/16 v2, 0x8

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    move v4, v2

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1411
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->permButton:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    move v4, v2

    goto :goto_1

    :cond_1
    move v4, v3

    :goto_1
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1413
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v0, :cond_2

    move v4, v3

    goto :goto_2

    :cond_2
    move v4, v2

    :goto_2
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v1, 0x0

    .line 1414
    iput-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v4, 0x1

    if-eqz v0, :cond_b

    .line 1416
    iget-object v5, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v6, "game_dir"

    invoke-interface {v5, v6, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_3

    move-object v7, v1

    goto :goto_3

    .line 1418
    :cond_3
    invoke-static {v5}, Lru/stalker/cop/GameFiles;->normalizeDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object v7

    :goto_3
    if-eqz v7, :cond_4

    .line 1419
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    invoke-static {v7}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v8

    if-lez v8, :cond_4

    .line 1420
    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    .line 1421
    iget-object v8, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8, v6, v5}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    invoke-interface {v8}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    if-eqz v7, :cond_5

    .line 1424
    sget-object v8, Lru/stalker/cop/LauncherActivity;->levelsChecked:Ljava/util/Set;

    invoke-virtual {v7}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_5

    .line 1425
    invoke-static {v7}, Lru/stalker/cop/GameFiles;->restoreLevelsDb0(Ljava/io/File;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_5

    .line 1426
    invoke-static {p0, v8, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v8

    invoke-virtual {v8}, Landroid/widget/Toast;->show()V

    :cond_5
    if-eqz v7, :cond_6

    .line 1428
    invoke-static {v7}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v8

    if-lez v8, :cond_6

    iput-object v7, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    .line 1429
    :cond_6
    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v7, :cond_7

    invoke-static {v7}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v7

    goto :goto_4

    :cond_7
    move v7, v3

    .line 1432
    :goto_4
    iget-object v8, p0, Lru/stalker/cop/LauncherActivity;->foundDir:Ljava/io/File;

    if-eqz v8, :cond_8

    invoke-static {v8}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v8

    if-le v8, v7, :cond_8

    iget-object v8, p0, Lru/stalker/cop/LauncherActivity;->foundDir:Ljava/io/File;

    iput-object v8, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    .line 1433
    :cond_8
    iget-object v8, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v8, :cond_9

    invoke-virtual {v8}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_9

    iget-object v8, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v8}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v8

    sget v9, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    if-lt v8, v9, :cond_9

    .line 1434
    iget-object v8, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v8}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v8

    iget-object v9, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-virtual {v9}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v6, v9}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz v5, :cond_9

    if-lez v7, :cond_9

    .line 1436
    iget-object v5, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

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

    .line 1440
    :cond_9
    iget-object v5, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v5, :cond_a

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->startDirSearch()V

    goto :goto_5

    .line 1441
    :cond_a
    iget-boolean v6, p0, Lru/stalker/cop/LauncherActivity;->fullerSearched:Z

    if-nez v6, :cond_b

    invoke-static {v5}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v5

    sget v6, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    if-ge v5, v6, :cond_b

    .line 1443
    iput-boolean v4, p0, Lru/stalker/cop/LauncherActivity;->fullerSearched:Z

    .line 1444
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->startDirSearch()V

    .line 1448
    :cond_b
    :goto_5
    iget-object v5, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v5, :cond_c

    invoke-static {p0, v5}, Lru/stalker/cop/GameSettings;->undoForcedFx(Landroid/content/Context;Ljava/io/File;)Z

    .line 1449
    :cond_c
    iget-object v5, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    const-string v6, ""

    if-eqz v5, :cond_d

    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "gpu_renderer"

    invoke-interface {v7, v8, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {p0, v5, v7}, Lru/stalker/cop/GameSettings;->migrateStaticLight(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 1450
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->showStaticLightNotice()V

    .line 1452
    :cond_d
    iget-object v5, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v5, :cond_e

    invoke-static {v5}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v5

    goto :goto_6

    :cond_e
    move v5, v3

    .line 1453
    :goto_6
    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v7, :cond_f

    iget-boolean v8, p0, Lru/stalker/cop/LauncherActivity;->dirSearching:Z

    if-eqz v8, :cond_f

    .line 1454
    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->dirText:Landroid/widget/TextView;

    const-string v8, "\u0438\u0449\u0443\u2026"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1455
    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->infoText:Landroid/widget/TextView;

    const-string v8, "\u0418\u0449\u0443 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0438\u0433\u0440\u043e\u0439\u2026"

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_b

    :cond_f
    if-eqz v7, :cond_13

    .line 1457
    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->dirText:Landroid/widget/TextView;

    sget v8, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    const-string v9, " \u0438\u0437 "

    if-ge v5, v8, :cond_10

    sget v8, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_7

    :cond_10
    move-object v8, v6

    :goto_7
    iget-object v10, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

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

    .line 1459
    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->infoText:Landroid/widget/TextView;

    sget v8, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    if-lt v5, v8, :cond_11

    move-object v8, v6

    goto :goto_8

    .line 1460
    :cond_11
    iget-object v8, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v8}, Lru/stalker/cop/GameFiles;->hasForeign(Ljava/io/File;)Z

    move-result v8

    if-eqz v8, :cond_12

    const-string v8, "\u041f\u043e\u0445\u043e\u0436\u0435, \u044d\u0442\u043e \u043f\u0430\u043f\u043a\u0430 \u00ab\u0427\u0438\u0441\u0442\u043e\u0433\u043e \u043d\u0435\u0431\u0430\u00bb \u2014 \u043d\u0443\u0436\u043d\u044b \u0444\u0430\u0439\u043b\u044b \u00ab\u0417\u043e\u0432\u0430 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb"

    goto :goto_8

    .line 1461
    :cond_12
    sget v8, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    iget-object v10, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v10}, Lru/stalker/cop/GameFiles;->lackSummary(Ljava/io/File;)Ljava/lang/String;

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

    .line 1459
    :goto_8
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b

    .line 1463
    :cond_13
    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->dirText:Landroid/widget/TextView;

    if-eqz v0, :cond_14

    const-string v8, "\u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u2014 \u043d\u0443\u0436\u043d\u044b \u043f\u0430\u043f\u043a\u0438 resources, levels \u0438 localization"

    goto :goto_9

    :cond_14
    const-string v8, "\u043d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    :goto_9
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1464
    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->infoText:Landroid/widget/TextView;

    if-eqz v0, :cond_15

    const-string v8, "\u041f\u0430\u043f\u043a\u0430 \u0441 \u0438\u0433\u0440\u043e\u0439 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u2014 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u00ab\u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb \u0432 \u043f\u0430\u043c\u044f\u0442\u044c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445"

    goto :goto_a

    :cond_15
    move-object v8, v6

    :goto_a
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1466
    :goto_b
    sget-object v7, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v7, v7, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v7, :cond_16

    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->infoText:Landroid/widget/TextView;

    invoke-virtual {v7, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1467
    :cond_16
    iget-object v6, p0, Lru/stalker/cop/LauncherActivity;->infoText:Landroid/widget/TextView;

    invoke-virtual {v6}, Landroid/widget/TextView;->length()I

    move-result v7

    if-nez v7, :cond_17

    goto :goto_c

    :cond_17
    move v2, v3

    :goto_c
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1469
    sget v2, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    if-lt v5, v2, :cond_18

    sget-object v2, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez v2, :cond_18

    move v2, v4

    goto :goto_d

    :cond_18
    move v2, v3

    :goto_d
    iput-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->playMode:Z

    .line 1470
    iget-boolean v6, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    if-eqz v6, :cond_19

    iget-boolean v6, p0, Lru/stalker/cop/LauncherActivity;->autoplayPosted:Z

    if-nez v6, :cond_19

    if-eqz v2, :cond_19

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v2, :cond_19

    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v2, :cond_19

    .line 1472
    iput-boolean v4, p0, Lru/stalker/cop/LauncherActivity;->autoplayPosted:Z

    .line 1473
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->ticker:Landroid/os/Handler;

    new-instance v6, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda53;

    invoke-direct {v6, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda53;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v2, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1482
    :cond_19
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-eqz v2, :cond_1c

    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    if-eqz v2, :cond_1c

    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->autoplayPosted:Z

    if-nez v2, :cond_1c

    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v2, :cond_1c

    if-nez v0, :cond_1a

    .line 1484
    const-string v2, "\u0411\u0435\u0437 \u0434\u043e\u0441\u0442\u0443\u043f\u0430 \u043a \u0444\u0430\u0439\u043b\u0430\u043c \u0438\u0433\u0440\u0443 \u043d\u0435 \u043d\u0430\u0439\u0442\u0438 \u2014 \u0440\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u0434\u043e\u0441\u0442\u0443\u043f \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 1485
    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->hubAskedStorage:Z

    if-nez v2, :cond_1c

    .line 1486
    iput-boolean v4, p0, Lru/stalker/cop/LauncherActivity;->hubAskedStorage:Z

    .line 1487
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->askStorage()V

    goto :goto_e

    .line 1489
    :cond_1a
    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->dirSearching:Z

    if-eqz v2, :cond_1b

    .line 1490
    const-string v2, "\u0418\u0449\u0435\u043c \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b\u2026"

    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    goto :goto_e

    .line 1491
    :cond_1b
    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->playMode:Z

    if-nez v2, :cond_1c

    sget-object v2, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v2, v2, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez v2, :cond_1c

    .line 1492
    iput-boolean v3, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    .line 1493
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->showFirstLaunchGuide()Z

    move-result v2

    if-nez v2, :cond_1c

    const-string v2, "download"

    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    .line 1496
    :cond_1c
    :goto_e
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->updateMainButton()V

    .line 1497
    invoke-direct {p0, v5}, Lru/stalker/cop/LauncherActivity;->fillPda(I)V

    .line 1498
    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->playMode:Z

    if-eqz v2, :cond_1d

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    :cond_1d
    invoke-static {v1}, Lru/stalker/cop/CloudSaves;->poke(Ljava/io/File;)V

    if-eqz v0, :cond_1f

    .line 1499
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->playMode:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_1f

    :cond_1e
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v0, :cond_1f

    move v3, v4

    .line 1500
    :cond_1f
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->playButton:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1501
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->playButton:Landroid/widget/TextView;

    if-eqz v3, :cond_20

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_f

    :cond_20
    const v1, 0x3ee66666    # 0.45f

    :goto_f
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1503
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->settingsUi:Lru/stalker/cop/SettingsPage;

    if-eqz v0, :cond_21

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->settingsPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_21

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->settingsUi:Lru/stalker/cop/SettingsPage;

    invoke-virtual {v0}, Lru/stalker/cop/SettingsPage;->reload()V

    .line 1504
    :cond_21
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refreshModeLabel()V

    return-void
.end method

.method private refreshGoogle()V
    .locals 3

    .line 1863
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    if-eqz v0, :cond_1

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    if-nez v0, :cond_0

    goto :goto_0

    .line 1864
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda39;-><init>(Lru/stalker/cop/LauncherActivity;)V

    const-string v2, "google-state"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1887
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private refreshModeLabel()V
    .locals 6

    .line 2565
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    if-eqz v0, :cond_6

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->mode:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_3

    .line 2566
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/cop/GameFiles;->gunslinger(Ljava/io/File;)Z

    move-result v0

    .line 2567
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v1, v1, Lru/stalker/cop/CopHome$Hud;->update:Lru/stalker/cop/CopHome$GlowButton;

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v1, v1, Lru/stalker/cop/CopHome$Hud;->update:Lru/stalker/cop/CopHome$GlowButton;

    invoke-virtual {v1}, Lru/stalker/cop/CopHome$GlowButton;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    move v1, v2

    .line 2568
    :goto_0
    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v3}, Lru/stalker/cop/CocFiles;->active(Ljava/io/File;)Z

    move-result v3

    .line 2569
    iget-object v4, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v4, v4, Lru/stalker/cop/CopHome$Hud;->mode:Landroid/widget/TextView;

    if-eqz v3, :cond_2

    const-string v5, "\u00b7  CALL OF CHERNOBYL 1.4.22"

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    const-string v5, "\u00b7  \u0421 \u041c\u041e\u0414\u041e\u041c \u00ab\u0413\u0410\u041d\u0421\u041b\u0418\u041d\u0413\u0415\u0420\u00bb"

    goto :goto_1

    :cond_3
    const-string v5, ""

    :goto_1
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2570
    iget-object v4, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v4, v4, Lru/stalker/cop/CopHome$Hud;->mode:Landroid/widget/TextView;

    if-nez v0, :cond_4

    if-eqz v3, :cond_5

    :cond_4
    if-nez v1, :cond_5

    goto :goto_2

    :cond_5
    const/16 v2, 0x8

    :goto_2
    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_6
    :goto_3
    return-void
.end method

.method private refreshShopTile()V
    .locals 4

    .line 2159
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2160
    :goto_0
    invoke-static {p0}, Lru/stalker/cop/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 2161
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda85;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda85;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "shop-balance"

    invoke-direct {v2, v3, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2178
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private renderHeight()I
    .locals 5

    .line 2729
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "render_height"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0

    .line 2730
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "height_idx"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    .line 2731
    invoke-static {p0}, Lru/stalker/cop/GameFiles;->totalRam(Landroid/content/Context;)J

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

    .line 2734
    :cond_3
    sget-object v0, Lru/stalker/cop/LauncherActivity;->HEIGHTS:[I

    array-length v3, v0

    add-int/lit8 v3, v3, -0x1

    iget-object v4, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 2735
    aget v0, v0, v1

    return v0
.end method

.method private renderSize()[I
    .locals 1

    .line 2740
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->renderHeight()I

    move-result v0

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->renderSize(I)[I

    move-result-object v0

    return-object v0
.end method

.method private renderSize(I)[I
    .locals 4

    .line 2744
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->screenSize()[I

    move-result-object v0

    const/4 v1, 0x0

    .line 2745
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

    .line 2747
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v0

    and-int/lit8 v0, v0, -0x2

    .line 2748
    filled-new-array {v0, p1, v3}, [I

    move-result-object p1

    return-object p1

    .line 2746
    :cond_1
    :goto_0
    filled-new-array {v2, v0, v1}, [I

    move-result-object p1

    return-object p1
.end method

.method private reportLastRun()V
    .locals 9

    .line 805
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "launched_at"

    const-wide/16 v2, 0x0

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v0, v4, v2

    if-eqz v0, :cond_16

    .line 806
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_16

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_7

    .line 807
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 808
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v0, v4, v5}, Lru/stalker/cop/GameFiles;->tracedNote(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v0

    .line 809
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v1, v4, v5}, Lru/stalker/cop/GameFiles;->lastFailure(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v1

    .line 810
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/cop/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v4, v5}, Lru/stalker/cop/LauncherActivity;->hungAtFirstMenu(Ljava/io/File;J)Z

    move-result v2

    const/4 v3, 0x0

    const/16 v6, -0x6596

    const/4 v7, 0x1

    if-eqz v2, :cond_1

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "no_gl_thread"

    invoke-interface {v2, v8, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_1

    .line 811
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v8, v7}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 812
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v8, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0438\u0441 \u043d\u0430 \u043f\u0435\u0440\u0432\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u043f\u043e\u0439\u0434\u0451\u0442 \u0431\u0435\u0437 \u043e\u0442\u0434\u0435\u043b\u044c\u043d\u043e\u0433\u043e \u043f\u043e\u0442\u043e\u043a\u0430 \u0433\u0440\u0430\u0444\u0438\u043a\u0438 \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 813
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 815
    :cond_1
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2}, Lru/stalker/cop/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    invoke-static {v2, v4, v5}, Lru/stalker/cop/LauncherActivity;->hungBeforeMenu(Ljava/io/File;J)Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dropDriverShaderCache()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 816
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v8, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0438\u0441 \u0434\u043e \u043c\u0435\u043d\u044e. \u041a\u044d\u0448 \u0433\u0440\u0430\u0444\u0438\u043a\u0438 \u0441\u0431\u0440\u043e\u0448\u0435\u043d \u2014 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437."

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 817
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 819
    :cond_2
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v2, v4, v5}, Lru/stalker/cop/LauncherActivity;->healOverlay(Ljava/io/File;J)V

    .line 820
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_3

    if-nez v1, :cond_3

    move v3, v7

    :cond_3
    invoke-direct {p0, v2, v4, v5, v3}, Lru/stalker/cop/LauncherActivity;->sendRunReport(Ljava/io/File;JZ)V

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    .line 822
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a: \u0438\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430 \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 823
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 824
    invoke-static {v0}, Lru/stalker/cop/GameFiles;->tracedExplanation(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cop/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_0

    :cond_4
    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda28;-><init>(Lru/stalker/cop/LauncherActivity;)V

    :goto_0
    const-string v1, "\u0418\u0433\u0440\u0443 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u043b\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u0430"

    invoke-direct {p0, v1, v0, v2}, Lru/stalker/cop/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_5
    if-nez v1, :cond_6

    .line 828
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->checkOtherPort(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->checkGameLanguage(Ljava/io/File;)Z

    return-void

    .line 831
    :cond_6
    invoke-static {v1}, Lru/stalker/cop/LauncherActivity;->isHwuiCrash(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->uiRender()Ljava/lang/String;

    move-result-object v0

    const-string v3, "sw"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    .line 832
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "ui_render"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v3, "ui_render_ver"

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->versionCode()I

    move-result v4

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 833
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0441\u0438\u0441\u0442\u0435\u043c\u043d\u043e\u0439 \u043e\u0442\u0440\u0438\u0441\u043e\u0432\u043a\u0435 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 (\u0434\u0440\u0430\u0439\u0432\u0435\u0440 \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f\u0430). \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0441 \u0443\u043f\u0440\u043e\u0449\u0451\u043d\u043d\u043e\u0439 \u043e\u0442\u0440\u0438\u0441\u043e\u0432\u043a\u043e\u0439 \u043a\u043d\u043e\u043f\u043e\u043a \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_5

    .line 835
    :cond_7
    invoke-static {v1}, Lru/stalker/cop/LauncherActivity;->isAudioCrash(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_a

    .line 836
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->audioFallback()I

    move-result v0

    add-int/2addr v0, v7

    const/4 v3, 0x2

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    .line 838
    const-string v3, "libwilhelm"

    invoke-virtual {v1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_8

    const-string v3, "oboe,null"

    goto :goto_1

    :cond_8
    const-string v3, "opensl,null"

    .line 839
    :goto_1
    iget-object v4, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "audio_fallback"

    invoke-interface {v4, v5, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    const-string v5, "audio_fallback_drivers"

    invoke-interface {v4, v5, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "audio_fallback_ver"

    .line 840
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->versionCode()I

    move-result v5

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-ne v0, v7, :cond_9

    .line 842
    const-string v0, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0437\u0432\u0443\u043a\u043e\u0432\u043e\u0439 \u0441\u0438\u0441\u0442\u0435\u043c\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u043f\u043e\u0439\u0434\u0451\u0442 \u0447\u0435\u0440\u0435\u0437 \u0437\u0430\u043f\u0430\u0441\u043d\u043e\u0439 \u0441\u043f\u043e\u0441\u043e\u0431 \u0432\u044b\u0432\u043e\u0434\u0430 \u0437\u0432\u0443\u043a\u0430 \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    goto :goto_2

    .line 843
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

    .line 845
    :cond_a
    const-string v0, "render_r1"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    const-string v3, ""

    const-string v4, "renderer"

    invoke-static {p0, v0, v4, v3}, Lru/stalker/cop/GameSettings;->current(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "renderer_r1"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    .line 847
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 848
    const-string v3, "renderer_r3"

    invoke-interface {v0, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 849
    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {p0, v3, v0}, Lru/stalker/cop/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    .line 850
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430 \u0432 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u043c \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0438. \u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0438\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0431\u0443\u0434\u0435\u0442 \u0441 \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u043c \u2014 \u043f\u0440\u043e\u0441\u0442\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437. \u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435: \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438 \u2192 \u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_5

    .line 852
    :cond_b
    const-string v0, "No space left on device"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "ENOSPC"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto/16 :goto_4

    .line 855
    :cond_c
    const-string v0, "scopedStorage"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "/Android/obb/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_12

    const-string v0, "\\Android\\obb\\"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    goto/16 :goto_3

    .line 861
    :cond_d
    const-string v0, "Main menu was not created"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 862
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0413\u043b\u0430\u0432\u043d\u043e\u0435 \u043c\u0435\u043d\u044e \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b\u043e\u0441\u044c: \u0435\u0433\u043e \u0441\u043a\u0440\u0438\u043f\u0442 \u0438\u0437 \u043c\u043e\u0434\u0430 \u0443\u043f\u0430\u043b \u0441 \u043e\u0448\u0438\u0431\u043a\u043e\u0439. \u0423\u0431\u0435\u0440\u0438\u0442\u0435 \u0438\u043b\u0438 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 \u043c\u043e\u0434, \u043a\u043e\u0442\u043e\u0440\u044b\u0439 \u043c\u0435\u043d\u044f\u0435\u0442 \u043c\u0435\u043d\u044e, \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437. \u041a\u0430\u043a\u043e\u0439 \u0444\u0430\u0439\u043b \u043c\u043e\u0434\u0430 \u0441\u043b\u043e\u043c\u0430\u043d \u2014 \u0432\u0438\u0434\u043d\u043e \u0432 \u0436\u0443\u0440\u043d\u0430\u043b\u0435 \u0438\u0433\u0440\u044b.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto/16 :goto_5

    .line 864
    :cond_e
    const-string v0, "doesn\'t correspond to the spawn"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_f

    .line 865
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u042d\u0442\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0441\u0434\u0435\u043b\u0430\u043d\u043e \u0441 \u0434\u0440\u0443\u0433\u0438\u043c \u043d\u0430\u0431\u043e\u0440\u043e\u043c \u043c\u043e\u0434\u043e\u0432 \u0438\u043b\u0438 \u0434\u0440\u0443\u0433\u0438\u043c\u0438 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b, \u0441 \u043d\u044b\u043d\u0435\u0448\u043d\u0438\u043c\u0438 \u043e\u043d\u043e \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442\u0441\u044f. \u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u043e\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0438\u043b\u0438 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u043d\u043e\u0432\u0443\u044e \u0438\u0433\u0440\u0443. \u0415\u0441\u043b\u0438 \u0441\u0442\u0430\u0432\u0438\u043b\u0438 \u0438\u043b\u0438 \u0443\u0431\u0438\u0440\u0430\u043b\u0438 \u043c\u043e\u0434\u044b \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u0442\u043e\u0442 \u043d\u0430\u0431\u043e\u0440, \u0441 \u043a\u043e\u0442\u043e\u0440\u044b\u043c \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u043b\u0438\u0441\u044c.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 867
    :cond_f
    const-string v0, "GpuMemory"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 870
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0438\u0441\u0442\u0435\u043c\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0437\u0430\u043a\u0440\u044b\u043b\u0430 \u0438\u0433\u0440\u0443: \u043e\u043d\u0430 \u0437\u0430\u043d\u044f\u043b\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u0432\u0438\u0434\u0435\u043e\u043f\u0430\u043c\u044f\u0442\u0438, \u0447\u0435\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u0440\u0430\u0437\u0440\u0435\u0448\u0430\u0435\u0442 \u043e\u0434\u043d\u043e\u043c\u0443 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044e.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0432 \u00ab\u0413\u0440\u0430\u0444\u0438\u043a\u0435\u00bb \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u0434\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u043f\u0440\u043e\u0440\u0438\u0441\u043e\u0432\u043a\u0438, \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0442\u044f\u0436\u0451\u043b\u044b\u0435 \u043c\u043e\u0434\u044b \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb \u0435\u0449\u0451 \u0440\u0430\u0437.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 872
    :cond_10
    const-string v0, "Out of memory: can\'t allocate"

    invoke-virtual {v1, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_11

    .line 873
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u0418\u0433\u0440\u0435 \u043d\u0435 \u0445\u0432\u0430\u0442\u0438\u043b\u043e \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430. \u0427\u0430\u0449\u0435 \u0432\u0441\u0435\u0433\u043e \u0442\u0430\u043a \u0431\u044b\u0432\u0430\u0435\u0442 \u0441 \u0442\u044f\u0436\u0451\u043b\u044b\u043c\u0438 \u043c\u043e\u0434\u0430\u043c\u0438 \u0438\u043b\u0438 \u043a\u043e\u0433\u0434\u0430 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0432\u044b\u0448\u0435, \u0447\u0435\u043c \u0442\u044f\u043d\u0435\u0442 \u0442\u0435\u043b\u0435\u0444\u043e\u043d.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0437\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f, \u0432 \u00ab\u0413\u0440\u0430\u0444\u0438\u043a\u0435\u00bb \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0438 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435, \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0442\u044f\u0436\u0451\u043b\u044b\u0435 \u043c\u043e\u0434\u044b \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0441\u043d\u043e\u0432\u0430.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 875
    :cond_11
    invoke-static {v1}, Lru/stalker/cop/LauncherActivity;->isGameDataError(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_14

    .line 876
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0445\u043e\u0436\u0435, \u0434\u0435\u043b\u043e \u0432 \u0444\u0430\u0439\u043b\u0430\u0445 \u0438\u0433\u0440\u044b, \u0430 \u043d\u0435 \u0432 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438: \u0432 \u043a\u043e\u043f\u0438\u0438 \u043d\u0435\u0442 \u043d\u0443\u0436\u043d\u043e\u0433\u043e \u0440\u0430\u0437\u0434\u0435\u043b\u0430 \u0438\u043b\u0438 \u0444\u0430\u0439\u043b\u0430 \u043b\u0438\u0431\u043e \u0444\u0430\u0439\u043b \u0438\u0441\u043f\u043e\u0440\u0447\u0435\u043d. \u0422\u0430\u043a \u0431\u044b\u0432\u0430\u0435\u0442 \u0441 \u043c\u043e\u0434\u0430\u043c\u0438, \u00ab\u0441\u0431\u043e\u0440\u043a\u0430\u043c\u0438\u00bb \u0438\u0437 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 \u0438 \u043d\u0435\u043f\u043e\u043b\u043d\u044b\u043c\u0438 \u043a\u043e\u043f\u0438\u044f\u043c\u0438.\n\n\u0427\u0442\u043e \u0441\u0434\u0435\u043b\u0430\u0442\u044c: \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u043c\u043e\u0434\u044b, \u0432\u043e\u0437\u044c\u043c\u0438\u0442\u0435 \u0441\u0432\u043e\u044e \u0447\u0438\u0441\u0442\u0443\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b \u0432\u0435\u0440\u0441\u0438\u0438 1.6.02 \u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0437\u0430\u043d\u043e\u0432\u043e \u043f\u0430\u043f\u043a\u0438 resources, levels, localization \u0438 patches. \u0415\u0441\u043b\u0438 \u043a\u043e\u043f\u0438\u044f \u0442\u043e\u0447\u043d\u043e \u0447\u0438\u0441\u0442\u0430\u044f \u2014 \u043f\u0440\u0438\u0448\u043b\u0438\u0442\u0435 \u044d\u0442\u043e\u0442 \u0442\u0435\u043a\u0441\u0442.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 858
    :cond_12
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0445\u043e\u0436\u0435, \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0437\u0430\u043f\u0443\u0449\u0435\u043d \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0440\u043e\u0433\u0440\u0430\u043c\u043c\u044b-\u043a\u043b\u043e\u043d\u0438\u0440\u043e\u0432\u0449\u0438\u043a\u0430 (\u00ab\u0434\u0432\u043e\u0439\u043d\u044b\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f\u00bb, \u00ab\u0432\u0442\u043e\u0440\u043e\u0435 \u043f\u0440\u043e\u0441\u0442\u0440\u0430\u043d\u0441\u0442\u0432\u043e\u00bb). \u0412 \u043d\u0435\u0439 \u0443 \u0438\u0433\u0440\u044b \u0441\u0432\u043e\u044f \u0437\u0430\u043a\u0440\u044b\u0442\u0430\u044f \u043f\u0430\u043f\u043a\u0430, \u0438 \u0444\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0445\u043e\u0434\u044f\u0442\u0441\u044f. \u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043e\u0431\u044b\u0447\u043d\u044b\u043c \u0441\u043f\u043e\u0441\u043e\u0431\u043e\u043c \u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0439\u0442\u0435 \u0435\u0433\u043e \u0441 \u0440\u0430\u0431\u043e\u0447\u0435\u0433\u043e \u0441\u0442\u043e\u043b\u0430.\n\n"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    .line 853
    :cond_13
    :goto_4
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    .line 854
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

    .line 881
    :cond_14
    :goto_5
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v3, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u0432\u0435\u0440\u0448\u0438\u043b\u0441\u044f \u0441 \u043e\u0448\u0438\u0431\u043a\u043e\u0439"

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 882
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 883
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/cop/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_6

    :cond_15
    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda28;

    invoke-direct {v2, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda28;-><init>(Lru/stalker/cop/LauncherActivity;)V

    :goto_6
    const-string v0, "\u0418\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0435\u043b\u0430"

    invoke-direct {p0, v0, v1, v2}, Lru/stalker/cop/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    :cond_16
    :goto_7
    return-void
.end method

.method private res(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 1578
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    .line 1579
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 1580
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    return-object p1
.end method

.method private restoreOwnGunslinger()V
    .locals 4

    .line 2850
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "gunslinger_mode_own"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 2851
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    .line 2852
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "gunslinger_mode"

    invoke-interface {v2, v3, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2853
    sput-boolean v0, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    return-void
.end method

.method private resumeRunningGame()V
    .locals 4

    .line 445
    const-string v0, "activity"

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/ActivityManager;

    .line 446
    invoke-virtual {v0}, Landroid/app/ActivityManager;->getRunningAppProcesses()Ljava/util/List;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 448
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

    .line 449
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":game_cop"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v1, v1, Landroid/app/ActivityManager$RunningAppProcessInfo;->processName:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 450
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cop/GameActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x20000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private screenSize()[I
    .locals 3

    .line 2722
    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    .line 2723
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v1

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 2724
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

    .line 1634
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1635
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1636
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    if-nez v2, :cond_0

    const v2, 0x7f010495

    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->res(I)Landroid/graphics/Bitmap;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    .line 1637
    :cond_0
    new-instance v2, Lru/stalker/cop/LauncherActivity$MetalPanel;

    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->metalBmp:Landroid/graphics/Bitmap;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v2, v3, v4, v5}, Lru/stalker/cop/LauncherActivity$MetalPanel;-><init>(Landroid/graphics/Bitmap;FF)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1638
    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41400000    # 12.0f

    const v3, -0x1fc6d0

    .line 1639
    invoke-direct {p0, p2, v2, v3}, Lru/stalker/cop/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object p2

    .line 1640
    sget-object v2, Lru/stalker/cop/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1641
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const v1, 0x3e6147ae    # 0.22f

    .line 1642
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1643
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1644
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-nez p2, :cond_1

    const/4 p2, 0x0

    goto :goto_0

    :cond_1
    const/16 p2, 0x8

    :goto_0
    invoke-direct {p0, p2}, Lru/stalker/cop/LauncherActivity;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private sendManual()V
    .locals 6

    .line 1259
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1260
    invoke-direct {p0, v1}, Lru/stalker/cop/LauncherActivity;->sendManual(Ljava/lang/String;)V

    return-void

    .line 1263
    :cond_0
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1264
    const-string v2, "\u0427\u0442\u043e \u0441\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c? \u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: \u0432\u044b\u043b\u0435\u0442 \u043f\u0440\u0438 \u043f\u0435\u0440\u0435\u0445\u043e\u0434\u0435 \u043d\u0430 \u042f\u043d\u0442\u0430\u0440\u044c"

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const/4 v2, 0x2

    .line 1265
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setMinLines(I)V

    const/4 v2, 0x5

    .line 1266
    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    const/4 v2, 0x1

    .line 1267
    new-array v2, v2, [Landroid/text/InputFilter;

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/16 v4, 0x1f4

    invoke-direct {v3, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 v4, 0x0

    aput-object v3, v2, v4

    invoke-virtual {v0, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 1268
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1269
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1270
    div-int/lit8 v5, v2, 0x2

    invoke-virtual {v3, v2, v5, v2, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1271
    invoke-virtual {v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1272
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443"

    .line 1273
    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    .line 1274
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    new-instance v3, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda54;

    invoke-direct {v3, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda54;-><init>(Lru/stalker/cop/LauncherActivity;Landroid/widget/EditText;)V

    .line 1275
    const-string v0, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c"

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda55;

    invoke-direct {v2, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda55;-><init>(Lru/stalker/cop/LauncherActivity;)V

    .line 1277
    const-string v3, "\u0421\u043d\u0438\u043c\u043e\u043a \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 1278
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 1279
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private sendManual(Ljava/lang/String;)V
    .locals 3

    .line 1283
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 1284
    const-string p1, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u0430 \u2014 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0442\u044c \u043d\u0435\u0447\u0435\u0433\u043e."

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 1288
    :cond_0
    const-string v1, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e \u0436\u0443\u0440\u043d\u0430\u043b\u2026"

    const/4 v2, 0x0

    invoke-static {p0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 1289
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda79;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda79;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;Ljava/lang/String;)V

    const-string p1, "manual-report"

    invoke-direct {v1, v2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1311
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private sendRunReport(Ljava/io/File;JZ)V
    .locals 8

    .line 1054
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/cop/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v5

    if-nez v5, :cond_1

    if-eqz p4, :cond_0

    .line 1055
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1e

    if-ge v0, v1, :cond_1

    :cond_0
    return-void

    .line 1056
    :cond_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda1;

    move-object v2, p0

    move-object v7, p1

    move-wide v3, p2

    move v6, p4

    invoke-direct/range {v1 .. v7}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/LauncherActivity;JZZLjava/io/File;)V

    const-string p1, "run-report"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1146
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private settingsHost()Lru/stalker/cop/SettingsPage$Host;
    .locals 1

    .line 1650
    new-instance v0, Lru/stalker/cop/LauncherActivity$5;

    invoke-direct {v0, p0}, Lru/stalker/cop/LauncherActivity$5;-><init>(Lru/stalker/cop/LauncherActivity;)V

    return-object v0
.end method

.method private shopPacksBeforeStart(Ljava/io/File;)V
    .locals 5

    .line 2231
    new-instance v0, Ljava/io/File;

    invoke-static {p1}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2232
    invoke-static {p0}, Lru/stalker/cop/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 2233
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 2234
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda72;

    invoke-direct {v4, v0, v1, p1, v2}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda72;-><init>(Ljava/io/File;Ljava/lang/String;Ljava/io/File;Ljava/util/List;)V

    const-string v0, "shop-packs-ask"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2244
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    const-wide/16 v0, 0xbb8

    .line 2245
    :try_start_0
    invoke-virtual {v3, v0, v1}, Ljava/lang/Thread;->join(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    .line 2247
    monitor-enter v2

    :try_start_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2248
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :catch_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/ShopPacks$Pack;

    .line 2249
    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda73;

    invoke-direct {v2, p0, v1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda73;-><init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/ShopPacks$Pack;)V

    invoke-virtual {p0, v2}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 2251
    :try_start_2
    new-instance v2, Lru/stalker/cop/LauncherActivity$13;

    invoke-direct {v2, p0, v1}, Lru/stalker/cop/LauncherActivity$13;-><init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/ShopPacks$Pack;)V

    new-instance v3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p0, p1, v1, v2, v3}, Lru/stalker/cop/ShopPacks;->ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/cop/ShopPacks$Pack;Lru/stalker/cop/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    :catchall_0
    move-exception p1

    .line 2247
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

    .line 2146
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 2147
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    const/16 v1, 0x7c

    .line 2148
    invoke-virtual {p0, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_1

    .line 2149
    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 2150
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

    .line 2151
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

    .line 2153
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

.method private showBroadcastDialog(Lru/stalker/cop/Broadcasts$Item;)V
    .locals 6

    .line 377
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 378
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41a00000    # 20.0f

    .line 379
    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 380
    iget-object v2, p1, Lru/stalker/cop/Broadcasts$Item;->image:Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    .line 381
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 382
    iget-object v3, p1, Lru/stalker/cop/Broadcasts$Item;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 383
    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    const/high16 v3, 0x435c0000    # 220.0f

    .line 384
    invoke-direct {p0, v3}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setMaxHeight(I)V

    .line 385
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 386
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 387
    invoke-direct {p0, v4}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 388
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 390
    :cond_0
    iget-object v2, p1, Lru/stalker/cop/Broadcasts$Item;->body:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 391
    iget-object v2, p1, Lru/stalker/cop/Broadcasts$Item;->body:Ljava/lang/String;

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0x171b28

    invoke-direct {p0, v2, v3, v4}, Lru/stalker/cop/LauncherActivity;->text(Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v2

    .line 392
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setAutoLinkMask(I)V

    .line 393
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setLinksClickable(Z)V

    .line 394
    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 395
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    :cond_1
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 398
    invoke-virtual {v2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 399
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 400
    iget-object v2, p1, Lru/stalker/cop/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p1, Lru/stalker/cop/Broadcasts$Item;->title:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 401
    :cond_2
    iget-object v2, p1, Lru/stalker/cop/Broadcasts$Item;->buttons:Ljava/util/List;

    .line 402
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 403
    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/Broadcasts$Item;)V

    const-string v3, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_2

    :cond_3
    const/4 v3, 0x0

    .line 405
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_6

    .line 406
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cop/Broadcasts$Button;

    .line 407
    new-instance v5, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda11;

    invoke-direct {v5, p0, v4, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda11;-><init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/Broadcasts$Button;Lru/stalker/cop/Broadcasts$Item;)V

    if-nez v3, :cond_4

    .line 412
    iget-object v4, v4, Lru/stalker/cop/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    :cond_4
    if-ne v3, v1, :cond_5

    .line 413
    iget-object v4, v4, Lru/stalker/cop/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    .line 414
    :cond_5
    iget-object v4, v4, Lru/stalker/cop/Broadcasts$Button;->text:Ljava/lang/String;

    invoke-virtual {v0, v4, v5}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 418
    :cond_6
    :goto_2
    iget-object v2, p1, Lru/stalker/cop/Broadcasts$Item;->kind:Ljava/lang/String;

    const-string v3, "important"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    .line 419
    invoke-static {p0, p1}, Lru/stalker/cop/Broadcasts;->markShown(Landroid/content/Context;Lru/stalker/cop/Broadcasts$Item;)V

    .line 420
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showCoopEnded(Ljava/lang/String;)V
    .locals 2

    .line 2682
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2683
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda57;

    invoke-direct {v0, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda57;-><init>(Lru/stalker/cop/LauncherActivity;)V

    .line 2684
    const-string v1, "\u041a \u043e\u0442\u0440\u044f\u0434\u0430\u043c"

    invoke-virtual {p1, v1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v1, 0x0

    .line 2685
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_1
    :goto_0
    return-void
.end method

.method private showCopyHelp()V
    .locals 3

    .line 2628
    invoke-static {}, Lru/stalker/cop/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041f\u043e\u0440\u0442\u0443 \u043d\u0443\u0436\u043d\u0430 \u0432\u0430\u0448\u0430 \u043a\u043e\u043f\u0438\u044f \u00abS.T.A.L.K.E.R.: \u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb \u0432\u0435\u0440\u0441\u0438\u0438 1.6.02 (\u0421\u0442\u0438\u043c, \u0413\u041e\u0413 \u0438\u043b\u0438 \u0434\u0438\u0441\u043a).\n\n\u0421\u043a\u043e\u043f\u0438\u0440\u0443\u0439\u0442\u0435 \u0438\u0437 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b \u043d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435 \u0432 \u043e\u0434\u043d\u0443 \u043f\u0430\u043f\u043a\u0443 \u0432 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0447\u0435\u0442\u044b\u0440\u0435 \u043f\u0430\u043f\u043a\u0438: resources, levels, localization \u0438 patches (\u043e\u043a\u043e\u043b\u043e 4,5 \u0413\u0411). \u041f\u0430\u043f\u043a\u0438 bin \u0438 mp \u043d\u0435 \u043d\u0443\u0436\u043d\u044b.\n\n\u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/Download/S.T.A.L.K.E.R. Call of Pripyat\n\n\u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u043d\u0430\u0439\u0434\u0451\u0442 \u043f\u0430\u043f\u043a\u0443 \u0441\u0430\u043c, \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u0435\u0451 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445.\n\n\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043c\u044b \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u043c. \u041d\u0435\u0442 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430 \u2014 \u043f\u043e\u043f\u0440\u043e\u0441\u0438\u0442\u0435 \u0442\u043e\u0433\u043e, \u0443 \u043a\u043e\u0433\u043e \u043e\u043d \u0435\u0441\u0442\u044c: \u044d\u0442\u0438 \u043f\u0430\u043f\u043a\u0438 \u0431\u0435\u0440\u0443\u0442\u0441\u044f \u0442\u043e\u043b\u044c\u043a\u043e \u0438\u0437 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u044b. \u041f\u0435\u0440\u0435\u043d\u0435\u0441\u0442\u0438 \u043c\u043e\u0436\u043d\u043e \u043f\u043e \u043f\u0440\u043e\u0432\u043e\u0434\u0443 \u0438\u043b\u0438 \u0447\u0435\u0440\u0435\u0437 \u043e\u0431\u043b\u0430\u043a\u043e (\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a: \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u043d\u0430 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0435, \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0432 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u0438 \u0414\u0438\u0441\u043a\u0430 \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d). \u0420\u0443\u0441\u0441\u043a\u0430\u044f \u043e\u0437\u0432\u0443\u0447\u043a\u0430 \u0438 \u0442\u0435\u043a\u0441\u0442 \u2014 \u0442\u043e\u043b\u044c\u043a\u043e \u0438\u0437 \u0440\u0443\u0441\u0441\u043a\u043e\u0433\u043e \u0438\u0437\u0434\u0430\u043d\u0438\u044f."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    .line 2625
    const-string v2, "\u041a\u0430\u043a \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0438\u0433\u0440\u0443"

    invoke-direct {p0, v2, v0, v1}, Lru/stalker/cop/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showFirstLaunchGuide()Z
    .locals 6

    .line 2974
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "setup_guide_seen"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_4

    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez v0, :cond_4

    .line 2975
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->hasStorage()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_1

    .line 2976
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return v1

    .line 2979
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_2

    invoke-static {}, Lru/stalker/cop/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v0

    .line 2980
    :cond_2
    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v2

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-lez v0, :cond_3

    .line 2981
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

    .line 2982
    invoke-direct {p0, v2}, Lru/stalker/cop/LauncherActivity;->hubWait(Ljava/lang/CharSequence;)V

    .line 2983
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v3

    const-string v4, "\u041f\u0435\u0440\u0432\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u00b7 \u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438"

    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "1. \u041d\u0443\u0436\u043d\u044b \u043f\u0430\u043f\u043a\u0438 resources, levels, localization \u0438 patches \u0438\u0437 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 1.6.02. \u041e\u043d\u0438 \u0437\u0430\u043d\u0438\u043c\u0430\u044e\u0442 \u043e\u043a\u043e\u043b\u043e 4,5 \u0413\u0411."

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n\n2. \u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0441\u043f\u043e\u0441\u043e\u0431\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0443\u0436\u0435 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u043e\u0439.\n\n3. \u0412\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u043a \u043a\u043d\u043e\u043f\u043a\u0435 \u00ab\u0418\u0433\u0440\u0430\u0442\u044c\u00bb. \u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442 \u0444\u0430\u0439\u043b\u044b \u0438 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442 \u0438\u0433\u0440\u0443."

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2984
    invoke-virtual {v3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda23;

    invoke-direct {v3, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda23;-><init>(Lru/stalker/cop/LauncherActivity;)V

    .line 2987
    const-string v4, "\u0421\u043f\u043e\u0441\u043e\u0431\u044b \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438"

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v3, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda24;

    invoke-direct {v3, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda24;-><init>(Lru/stalker/cop/LauncherActivity;)V

    .line 2991
    const-string v4, "\u0423\u043a\u0430\u0437\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443"

    invoke-virtual {v0, v4, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v3, "\u041f\u043e\u0437\u0436\u0435"

    .line 2996
    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    :cond_4
    :goto_1
    return v1
.end method

.method private showLog()V
    .locals 3

    .line 2676
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    const-string v0, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u0432\u044b\u0431\u0440\u0430\u043d\u0430."

    goto :goto_0

    :cond_0
    invoke-static {v0}, Lru/stalker/cop/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const/16 v1, 0x78

    invoke-static {v0, v1}, Lru/stalker/cop/GameFiles;->tail(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v0

    .line 2677
    :goto_0
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v1, :cond_1

    const/4 v1, 0x0

    goto :goto_1

    :cond_1
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda28;-><init>(Lru/stalker/cop/LauncherActivity;)V

    .line 2676
    :goto_1
    const-string v2, "\u0416\u0443\u0440\u043d\u0430\u043b \u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    invoke-direct {p0, v2, v0, v1}, Lru/stalker/cop/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showLowRamGuide()Z
    .locals 7

    .line 3002
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const/4 v1, 0x0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->testArgs:Ljava/lang/String;

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "low_ram_guide_seen"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 3003
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    return v2

    .line 3004
    :cond_1
    invoke-static {p0}, Lru/stalker/cop/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v0, v3, v5

    if-lez v0, :cond_3

    const-wide v5, 0x100000000L

    cmp-long v0, v3, v5

    if-lez v0, :cond_2

    goto :goto_0

    .line 3006
    :cond_2
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041c\u0430\u043b\u043e \u043e\u043f\u0435\u0440\u0430\u0442\u0438\u0432\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041d\u0430 \u044d\u0442\u043e\u043c \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435 \u0410\u043d\u0434\u0440\u043e\u0438\u0434 \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0442\u044c \u0438\u0433\u0440\u0443, \u043e\u0441\u043e\u0431\u0435\u043d\u043d\u043e \u043f\u043e\u0441\u043b\u0435 \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f. \u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u043b\u0438\u0448\u043d\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f. \u0415\u0441\u043b\u0438 \u0438\u0433\u0440\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0442\u044c\u0441\u044f, \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0433\u0440\u0430\u0444\u0438\u043a\u0438."

    .line 3007
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda42;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda42;-><init>(Lru/stalker/cop/LauncherActivity;)V

    .line 3009
    const-string v3, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-virtual {v0, v3, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041f\u043e\u0437\u0436\u0435"

    const/4 v3, 0x0

    .line 3013
    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    return v2

    :cond_3
    :goto_0
    return v1
.end method

.method private showMovedNotice()V
    .locals 4

    .line 603
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 604
    :cond_0
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "ru.stalker.soc"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 605
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0412\u0441\u0451 \u043f\u0435\u0440\u0435\u0448\u043b\u043e \u0432 \u00abS.T.A.L.K.E.R\u00bb"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0430 \u043a\u043d\u043e\u043f\u043e\u043a, \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043f\u0435\u0440\u0435\u043d\u0435\u0441\u0435\u043d\u044b \u0432 \u043e\u0431\u0449\u0438\u0439 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u00abS.T.A.L.K.E.R\u00bb \u2014 \u0432 \u043d\u0451\u043c \u0432\u0441\u0435 \u0447\u0435\u0442\u044b\u0440\u0435 \u0438\u0433\u0440\u044b, \u043c\u0430\u0433\u0430\u0437\u0438\u043d, \u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e \u0438 \u0441\u0435\u0442\u0435\u0432\u0430\u044f \u0438\u0433\u0440\u0430. \u041a\u043e\u0448\u0435\u043b\u0451\u043a \u0438 \u0436\u0435\u0442\u043e\u043d\u044b \u043e\u0431\u0449\u0438\u0435. \u042d\u0442\u043e\u0442 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043c\u043e\u0436\u043d\u043e \u0443\u0434\u0430\u043b\u0438\u0442\u044c."

    .line 606
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041f\u043e\u0437\u0436\u0435"

    const/4 v3, 0x0

    .line 608
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    if-eqz v0, :cond_1

    .line 609
    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda58;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda58;-><init>(Lru/stalker/cop/LauncherActivity;Landroid/content/Intent;)V

    const-string v0, "\u041e\u0442\u043a\u0440\u044b\u0442\u044c"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 610
    :cond_1
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_2
    :goto_0
    return-void
.end method

.method private showPage(Landroid/view/View;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2263
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v2, :cond_0

    invoke-direct {v0}, Lru/stalker/cop/LauncherActivity;->checkShopPacks()V

    .line 2264
    :cond_0
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v2, :cond_1

    invoke-direct {v0}, Lru/stalker/cop/LauncherActivity;->refreshShopTile()V

    .line 2265
    :cond_1
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->downloadPage:Landroid/view/View;

    if-ne v1, v2, :cond_2

    invoke-direct {v0}, Lru/stalker/cop/LauncherActivity;->updateDownload()V

    invoke-direct {v0}, Lru/stalker/cop/LauncherActivity;->updateFound()V

    .line 2266
    :cond_2
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->settingsPage:Landroid/view/View;

    if-ne v1, v2, :cond_3

    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->settingsUi:Lru/stalker/cop/SettingsPage;

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Lru/stalker/cop/SettingsPage;->reload()V

    .line 2267
    :cond_3
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->modsUi:Lru/stalker/cop/ModsPage;

    if-eqz v2, :cond_5

    .line 2268
    iget-object v3, v0, Lru/stalker/cop/LauncherActivity;->modsPage:Landroid/view/View;

    if-ne v1, v3, :cond_4

    invoke-virtual {v2}, Lru/stalker/cop/ModsPage;->onShow()V

    goto :goto_0

    .line 2269
    :cond_4
    invoke-virtual {v2}, Lru/stalker/cop/ModsPage;->onHide()V

    .line 2271
    :cond_5
    :goto_0
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    if-eqz v2, :cond_7

    .line 2272
    iget-object v3, v0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    if-ne v1, v3, :cond_6

    invoke-virtual {v2}, Lru/stalker/cop/ShopPage;->onShow()V

    goto :goto_1

    .line 2273
    :cond_6
    invoke-virtual {v2}, Lru/stalker/cop/ShopPage;->onHide()V

    .line 2275
    :cond_7
    :goto_1
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    if-eqz v2, :cond_a

    .line 2276
    iget-object v3, v0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    if-ne v1, v3, :cond_8

    invoke-virtual {v2}, Lru/stalker/cop/SocialPage;->onShow()V

    goto :goto_2

    .line 2277
    :cond_8
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_9

    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    invoke-virtual {v2}, Lru/stalker/cop/SocialPage;->onHide()V

    .line 2278
    :cond_9
    :goto_2
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v2, :cond_a

    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    invoke-virtual {v2}, Lru/stalker/cop/SocialPage;->pollBadge()V

    .line 2280
    :cond_a
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mpUi:Lru/stalker/cop/MpLobby;

    if-eqz v2, :cond_c

    .line 2281
    iget-object v3, v0, Lru/stalker/cop/LauncherActivity;->mpPage:Landroid/view/View;

    if-ne v1, v3, :cond_b

    invoke-virtual {v2}, Lru/stalker/cop/MpLobby;->onShow()V

    goto :goto_3

    .line 2282
    :cond_b
    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_c

    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mpUi:Lru/stalker/cop/MpLobby;

    invoke-virtual {v2}, Lru/stalker/cop/MpLobby;->onHide()V

    .line 2284
    :cond_c
    :goto_3
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mainExtras:Landroid/view/View;

    const-wide/16 v3, 0xa0

    const-wide/16 v5, 0x78

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    if-eqz v2, :cond_e

    .line 2285
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2286
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v2, :cond_d

    .line 2287
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v2, v7}, Landroid/view/View;->setVisibility(I)V

    .line 2288
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v8}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_4

    .line 2290
    :cond_d
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mainExtras:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v10, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda77;

    invoke-direct {v10, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda77;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v2, v10}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2293
    :cond_e
    :goto_4
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->onlineBadge:Lru/stalker/cop/OnlineBadge;

    if-eqz v2, :cond_11

    invoke-virtual {v2}, Lru/stalker/cop/OnlineBadge;->getVisibility()I

    move-result v2

    if-nez v2, :cond_11

    .line 2294
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->onlineBadge:Lru/stalker/cop/OnlineBadge;

    invoke-virtual {v2}, Lru/stalker/cop/OnlineBadge;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    iget-object v10, v0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v10, :cond_f

    move v10, v8

    goto :goto_5

    :cond_f
    move v10, v9

    :goto_5
    invoke-virtual {v2, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    iget-object v10, v0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-ne v1, v10, :cond_10

    move-wide v10, v3

    goto :goto_6

    :cond_10
    move-wide v10, v5

    :goto_6
    invoke-virtual {v2, v10, v11}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2295
    :cond_11
    iget-object v10, v0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    iget-object v11, v0, Lru/stalker/cop/LauncherActivity;->settingsPage:Landroid/view/View;

    iget-object v12, v0, Lru/stalker/cop/LauncherActivity;->downloadPage:Landroid/view/View;

    iget-object v13, v0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    iget-object v14, v0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    iget-object v15, v0, Lru/stalker/cop/LauncherActivity;->modsPage:Landroid/view/View;

    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->mpPage:Landroid/view/View;

    move-object/from16 v16, v2

    filled-new-array/range {v10 .. v16}, [Landroid/view/View;

    move-result-object v2

    move v10, v7

    :goto_7
    const/4 v11, 0x7

    if-ge v10, v11, :cond_14

    aget-object v11, v2, v10

    if-eqz v11, :cond_13

    if-eq v11, v1, :cond_13

    .line 2296
    invoke-virtual {v11}, Landroid/view/View;->getVisibility()I

    move-result v12

    if-eqz v12, :cond_12

    goto :goto_8

    .line 2297
    :cond_12
    invoke-virtual {v11}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v12

    invoke-virtual {v12, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v12

    invoke-virtual {v12, v5, v6}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v12

    new-instance v13, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda78;

    invoke-direct {v13, v11}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda78;-><init>(Landroid/view/View;)V

    invoke-virtual {v12, v13}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v11

    invoke-virtual {v11}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_13
    :goto_8
    add-int/lit8 v10, v10, 0x1

    goto :goto_7

    .line 2299
    :cond_14
    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_15

    invoke-virtual {v1}, Landroid/view/View;->getAlpha()F

    move-result v2

    cmpl-float v2, v2, v8

    if-nez v2, :cond_15

    return-void

    .line 2300
    :cond_15
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2301
    invoke-virtual {v1, v9}, Landroid/view/View;->setAlpha(F)V

    .line 2302
    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    .line 2303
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

    .line 2084
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    if-eqz v0, :cond_1

    if-ltz p1, :cond_1

    sget-object v0, Lru/stalker/cop/ZoneBackdrop;->PLACES:[[Ljava/lang/String;

    array-length v0, v0

    if-lt p1, v0, :cond_0

    goto :goto_0

    .line 2085
    :cond_0
    sget-object v0, Lru/stalker/cop/ZoneBackdrop;->PLACES:[[Ljava/lang/String;

    aget-object p1, v0, p1

    .line 2086
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->place:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 2087
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->place:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda64;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda64;-><init>(Lru/stalker/cop/LauncherActivity;[Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 2091
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private showStaticLightNotice()V
    .locals 4

    .line 2640
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2641
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u2014 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435"

    .line 2642
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0427\u0442\u043e\u0431\u044b \u0438\u0433\u0440\u0430 \u0448\u043b\u0430 \u0431\u044b\u0441\u0442\u0440\u0435\u0435, \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u043d\u0430 \u0441\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435: \u043f\u043e \u043e\u0442\u0447\u0451\u0442\u0430\u043c \u0438\u0433\u0440\u043e\u043a\u043e\u0432 \u043d\u0430 \u0442\u0430\u043a\u0438\u0445 \u0432\u0438\u0434\u0435\u043e\u0447\u0438\u043f\u0430\u0445 \u044d\u0442\u043e \u0432 \u043f\u043e\u043b\u0442\u043e\u0440\u0430\u2013\u0434\u0432\u0430 \u0440\u0430\u0437\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043a\u0430\u0434\u0440\u043e\u0432 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0443.\n\n\u0415\u0441\u043b\u0438 \u0432\u0430\u043c \u0434\u043e\u0440\u043e\u0436\u0435 \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u0438\u0435 \u0442\u0435\u043d\u0438 \u0438 \u0441\u0432\u0435\u0442 \u0444\u043e\u043d\u0430\u0440\u044f \u2014 \u0432\u0435\u0440\u043d\u0438\u0442\u0435 \u043f\u0440\u0435\u0436\u043d\u0435\u0435. \u041f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u0438 \u043f\u043e\u0437\u0436\u0435: \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2192 \u0421\u0432\u0435\u0442 \u0438 \u0442\u0435\u043d\u0438 \u2192 \u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435."

    .line 2643
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u0425\u043e\u0440\u043e\u0448\u043e"

    const/4 v3, 0x0

    .line 2646
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda6;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;)V

    .line 2647
    const-string v0, "\u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u0435"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2652
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showText(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 2689
    invoke-direct {p0, p1, p2, v0}, Lru/stalker/cop/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method private showText(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 2695
    new-instance v0, Lru/stalker/cop/LauncherActivity$14;

    invoke-direct {v0, p0, p0}, Lru/stalker/cop/LauncherActivity$14;-><init>(Lru/stalker/cop/LauncherActivity;Landroid/content/Context;)V

    .line 2700
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x41300000    # 11.0f

    .line 2701
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    const p2, -0x171b28

    .line 2702
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2703
    sget-object p2, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p2, 0x1

    .line 2704
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    const/high16 p2, 0x41400000    # 12.0f

    .line 2705
    invoke-direct {p0, p2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v2

    invoke-direct {p0, p2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v3

    invoke-direct {p0, p2}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result p2

    invoke-virtual {v0, v1, v2, v3, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2706
    new-instance p2, Landroid/widget/ScrollView;

    invoke-direct {p2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2707
    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 2708
    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda65;

    invoke-direct {v0, p2}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda65;-><init>(Landroid/widget/ScrollView;)V

    invoke-virtual {p2, v0}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 2709
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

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

    .line 2716
    new-instance p2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda66;

    invoke-direct {p2, p3}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda66;-><init>(Ljava/lang/Runnable;)V

    const-string p3, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0443"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2717
    :cond_0
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private showUpdateDialog(Lru/stalker/cop/UpdateChecker$Info;)V
    .locals 13

    .line 424
    invoke-static {p0}, Lru/stalker/cop/UpdateChecker;->cancelNotification(Landroid/content/Context;)V

    .line 425
    iget-wide v0, p1, Lru/stalker/cop/UpdateChecker$Info;->size:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v1, p1, Lru/stalker/cop/UpdateChecker$Info;->size:J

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

    .line 427
    :goto_0
    iget-object v1, p1, Lru/stalker/cop/UpdateChecker$Info;->changelog:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/cop/UpdateChecker;->releaseNotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 428
    invoke-static {p0}, Lru/stalker/cop/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Lru/stalker/cop/UpdateChecker$Info;->version:Ljava/lang/String;

    .line 429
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

    .line 431
    iget-object v0, p1, Lru/stalker/cop/UpdateChecker$Info;->version:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u0430 \u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda59;

    invoke-direct {v9, p0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda59;-><init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/UpdateChecker$Info;)V

    new-instance v11, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda60;

    invoke-direct {v11, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda60;-><init>(Lru/stalker/cop/LauncherActivity;)V

    const-string v12, "\u041f\u043e\u0437\u0436\u0435"

    const-string v8, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    const-string v10, "\u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c"

    move-object v5, p0

    invoke-static/range {v5 .. v12}, Lru/stalker/cop/CopHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method private slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
    .locals 2

    .line 1591
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1592
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 1593
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v1, 0x11

    .line 1594
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1595
    sget-object v1, Lru/stalker/cop/LauncherActivity;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    if-eqz p2, :cond_0

    const/high16 v1, 0x41b00000    # 22.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41800000    # 16.0f

    .line 1596
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    if-eqz p2, :cond_1

    const v1, 0x3e23d70a    # 0.16f

    goto :goto_1

    :cond_1
    const v1, 0x3df5c28f    # 0.12f

    .line 1597
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1598
    const-string v1, "cop"

    invoke-static {v0, p2, v1}, Lru/stalker/hub/Skin;->styleButton(Landroid/widget/TextView;ZLjava/lang/String;)V

    .line 1599
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 1600
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setFocusable(Z)V

    .line 1601
    invoke-direct {p0, p3}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setMinHeight(I)V

    const/high16 p1, 0x41e00000    # 28.0f

    .line 1602
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result p2

    const/high16 p3, 0x40800000    # 4.0f

    invoke-direct {p0, p3}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result p3

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result p1

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/LauncherActivity;->dp(F)I

    move-result v1

    invoke-virtual {v0, p2, p3, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object v0
.end method

.method private socialHostDir()Ljava/io/File;
    .locals 3

    .line 591
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    const-string v2, "shop"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 2909
    sget-boolean v0, Lru/stalker/cop/CocFiles;->chosen:Z

    if-eqz v0, :cond_0

    const-string p1, "\u0414\u043b\u044f \u0441\u0435\u0442\u0435\u0432\u043e\u0433\u043e \u0431\u043e\u044f \u0438\u043b\u0438 \u043e\u0442\u0440\u044f\u0434\u0430 \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 Call of Chernobyl \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u041c\u043e\u0434\u044b\u00bb"

    return-object p1

    .line 2910
    :cond_0
    invoke-static {p1}, Lru/stalker/cop/LauncherActivity;->coopOtherGame(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    return-object v0

    .line 2912
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_2

    const-string p1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u0438\u0433\u0440\u0443"

    return-object p1

    .line 2913
    :cond_2
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-eqz v0, :cond_3

    const-string p1, "\u0418\u0433\u0440\u0430 \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u0442\u0441\u044f"

    return-object p1

    .line 2914
    :cond_3
    const-string v0, "mode"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2915
    invoke-static {v0}, Lru/stalker/cop/CoopApi;->dmMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    .line 2916
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v2, v1}, Lru/stalker/cop/GameFiles;->dmMapExists(Ljava/io/File;Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_4

    .line 2917
    invoke-static {v1}, Lru/stalker/cop/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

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

    .line 2918
    :cond_4
    invoke-static {v0}, Lru/stalker/cop/GameFiles;->coopModeGs(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_5

    .line 2919
    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v3}, Lru/stalker/cop/GameFiles;->gunslingerStatus(Ljava/io/File;)I

    move-result v3

    if-eq v3, v2, :cond_5

    const-string p1, "\u041e\u0442\u0440\u044f\u0434 \u0438\u0433\u0440\u0430\u0435\u0442 \u0441 \u043c\u043e\u0434\u043e\u043c \u00ab\u0413\u0430\u043d\u0441\u043b\u0438\u043d\u0433\u0435\u0440\u00bb \u2014 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u0435\u0433\u043e \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u041c\u043e\u0434\u044b\u00bb"

    return-object p1

    :cond_5
    if-eqz v1, :cond_7

    .line 2921
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    if-le v3, v4, :cond_6

    invoke-virtual {v0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_6
    const-string v3, ""

    :goto_0
    iget-object v4, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v4}, Lru/stalker/cop/GameFiles;->gunslingerAddons(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 2922
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 2923
    invoke-static {v3}, Lru/stalker/cop/GameFiles;->gunslingerAddonNames(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 2924
    invoke-static {v4}, Lru/stalker/cop/GameFiles;->gunslingerAddonNames(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0414\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u044f \u00ab\u0413\u0430\u043d\u0441\u043b\u0438\u043d\u0433\u0435\u0440\u0430\u00bb \u0434\u043e\u043b\u0436\u043d\u044b \u0431\u044b\u0442\u044c \u043a\u0430\u043a \u0443 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". \u0423 \u0432\u0430\u0441: "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u0442\u0435 \u0438\u0445 \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u041c\u043e\u0434\u044b\u00bb"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2926
    :cond_7
    sget-boolean v3, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    if-eq v3, v1, :cond_9

    .line 2930
    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "gunslinger_mode_own"

    invoke-interface {v3, v4}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_8

    .line 2931
    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    sget-boolean v5, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2932
    :cond_8
    sput-boolean v1, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    .line 2933
    iget-object v3, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "gunslinger_mode"

    invoke-interface {v3, v4, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2935
    :cond_9
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 2936
    const-string v3, "role"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "host"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    goto :goto_1

    :cond_a
    const-string v4, "guest"

    :goto_1
    const-string v3, "coop_role"

    invoke-virtual {v1, v3, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2937
    const-string v3, "id"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "coop_room"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2938
    const-string v3, "key"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "coop_key"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2939
    const-string v3, "relay"

    const-string v4, "stalker-mobile.ru:5450"

    invoke-virtual {p1, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2940
    new-instance v4, Ljava/io/File;

    iget-object v5, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v5}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v5

    const-string v6, "shop"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 2941
    invoke-static {}, Lru/stalker/cop/ShopApi;->devDevice()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-static {v4}, Lru/stalker/cop/ShopApi;->base(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "https://stalker-mobile.ru/api/shop/"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    const-string v3, "10.0.2.2:5450"

    .line 2942
    :cond_b
    const-string v4, "coop_relay"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2943
    const-string v3, "coop_nick"

    invoke-virtual {v1, v3, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2944
    const-string p2, "coop_mode"

    invoke-virtual {v1, p2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2946
    const-string p2, "battle"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_10

    .line 2948
    const-string p2, "variant"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 2949
    const-string v0, "[a-z]{3,16}"

    invoke-virtual {p2, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "arena_variant"

    invoke-virtual {v1, v0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2950
    :cond_c
    const-string p2, "side"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    if-eq p2, v2, :cond_d

    const/4 v0, 0x2

    if-ne p2, v0, :cond_e

    .line 2951
    :cond_d
    const-string v0, "arena_side"

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v1, v0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2952
    :cond_e
    const-string p2, "a"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "b"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 2953
    const-string v0, "color"

    const-string v2, "name"

    const-string v3, "emblem"

    if-eqz p2, :cond_f

    .line 2954
    const-string v4, "arena_t1"

    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2955
    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-virtual {p2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "arena_e1"

    invoke-virtual {v1, v5, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v4, "arena_c1"

    invoke-virtual {v1, v4, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_f
    if-eqz p1, :cond_10

    .line 2958
    const-string p2, "arena_t2"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p2, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2959
    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_10

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    const-string v2, "arena_e2"

    invoke-virtual {v1, v2, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "arena_c2"

    invoke-virtual {v1, p2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 2962
    :cond_10
    iput-object v1, p0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 2964
    iget-boolean p1, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    const/4 p2, 0x0

    if-eqz p1, :cond_13

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_11

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->mpPage:Landroid/view/View;

    goto :goto_2

    .line 2965
    :cond_11
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz p1, :cond_12

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_12

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    goto :goto_2

    :cond_12
    move-object p1, p2

    :goto_2
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity;->hubBackPage:Landroid/view/View;

    .line 2966
    :cond_13
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    .line 2967
    iget-boolean p1, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    if-eqz p1, :cond_14

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->hubLaunchScreen()V

    .line 2968
    :cond_14
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->play()V

    return-object p2
.end method

.method private startDirSearch()V
    .locals 7

    .line 1532
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->dirSearching:Z

    if-nez v0, :cond_2

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/cop/LauncherActivity;->dirSearchedAt:J

    sub-long/2addr v0, v2

    const-wide/16 v4, 0x3a98

    cmp-long v0, v0, v4

    const-wide/16 v4, 0x0

    if-gez v0, :cond_0

    cmp-long v0, v2, v4

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1533
    :cond_0
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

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

    .line 1534
    :goto_0
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->dirSearching:Z

    .line 1535
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda56;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda56;-><init>(Lru/stalker/cop/LauncherActivity;Z)V

    const-string v0, "find-game-dir"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1560
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    :cond_2
    :goto_1
    return-void
.end method

.method private startDownload()V
    .locals 4

    .line 2489
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v0, :cond_0

    return-void

    .line 2490
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->hasStorage()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->askStorage()V

    return-void

    .line 2491
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 2492
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 2493
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->dlError:Landroid/widget/TextView;

    const-string v1, "\u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2494
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->dlError:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 2497
    :cond_2
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v3, "dl_link"

    invoke-interface {v1, v3, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2498
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x21

    if-lt v1, v3, :cond_3

    const-string v1, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v1}, Lru/stalker/cop/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_3

    .line 2500
    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x2

    invoke-virtual {p0, v1, v3}, Lru/stalker/cop/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 2502
    :cond_3
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lru/stalker/cop/DownloadService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "ru.stalker.cop.download.START"

    .line 2503
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v3, "link"

    .line 2504
    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 2505
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v3, "dir"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 2507
    sget-object v1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const/4 v3, 0x1

    iput-boolean v3, v1, Lru/stalker/cop/DownloadService$State;->running:Z

    .line 2508
    sget-object v1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const/4 v3, 0x0

    iput-object v3, v1, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    .line 2509
    sget-object v1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iput-boolean v2, v1, Lru/stalker/cop/DownloadService$State;->finished:Z

    .line 2510
    sget-object v1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    iput-object v2, v1, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    .line 2511
    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 2512
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->updateDownload()V

    return-void
.end method

.method private startFailToast()V
    .locals 2

    .line 1896
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 1897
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

    .line 2888
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    iget v0, p0, Lru/stalker/cop/LauncherActivity;->helpTries:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lru/stalker/cop/LauncherActivity;->helpTries:I

    const/16 v1, 0x3c

    if-ge v0, v1, :cond_0

    .line 2889
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v2, 0x1f4

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 2892
    iput v0, p0, Lru/stalker/cop/LauncherActivity;->helpTries:I

    const/4 v1, 0x1

    .line 2894
    :try_start_0
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 2895
    const-string p1, ""

    .line 2896
    const-string v3, "members"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 2897
    invoke-static {p0}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    :goto_0
    if-eqz v3, :cond_2

    .line 2898
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v0, v5, :cond_2

    .line 2899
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

    .line 2900
    :cond_2
    invoke-direct {p0, v2, p1}, Lru/stalker/cop/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 2901
    invoke-static {p0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 2903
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

    .line 2517
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_2

    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2518
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 2520
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lru/stalker/cop/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 2522
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cop/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ru.stalker.cop.download.START"

    .line 2523
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2524
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dir"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "mod"

    .line 2525
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "parts"

    .line 2526
    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    .line 2527
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    .line 2528
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iput-object p1, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    .line 2529
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const/4 v0, 0x0

    iput-object v0, p1, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    .line 2530
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const/4 v0, 0x0

    iput-boolean v0, p1, Lru/stalker/cop/DownloadService$State;->finished:Z

    .line 2531
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const-wide/16 v1, 0x0

    iput-wide v1, v0, Lru/stalker/cop/DownloadService$State;->total:J

    iput-wide v1, p1, Lru/stalker/cop/DownloadService$State;->done:J

    .line 2532
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const-string v0, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u0444\u0430\u0439\u043b\u043e\u0432 \u043c\u043e\u0434\u0430\u2026"

    iput-object v0, p1, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    .line 2533
    invoke-virtual {p0, p2}, Lru/stalker/cop/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_2
    :goto_0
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

    .line 2538
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_2

    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean v0, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez v0, :cond_2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 2539
    :cond_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_1

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    if-eqz v1, :cond_1

    .line 2541
    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x2

    invoke-virtual {p0, v0, v1}, Lru/stalker/cop/LauncherActivity;->requestPermissions([Ljava/lang/String;I)V

    .line 2543
    :cond_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cop/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ru.stalker.cop.download.START"

    .line 2544
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2545
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "dir"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, ","

    .line 2546
    invoke-static {v1, p1}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "maps"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 2547
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    .line 2548
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const-string v1, "mp"

    iput-object v1, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    .line 2549
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const/4 v1, 0x0

    iput-object v1, v0, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    .line 2550
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lru/stalker/cop/DownloadService$State;->finished:Z

    .line 2551
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    sget-object v1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const-wide/16 v2, 0x0

    iput-wide v2, v1, Lru/stalker/cop/DownloadService$State;->total:J

    iput-wide v2, v0, Lru/stalker/cop/DownloadService$State;->done:J

    .line 2552
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const-string v1, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u043a\u0430\u0440\u0442\u2026"

    iput-object v1, v0, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    .line 2553
    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_2
    :goto_0
    return-void
.end method

.method private startTestDownload(Landroid/content/Intent;)V
    .locals 5

    const-string v0, "test download to "

    if-eqz p1, :cond_3

    .line 242
    const-string v1, "dl_test_link"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    goto/16 :goto_0

    .line 243
    :cond_0
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 244
    const-string v3, "dl_test_dir"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 245
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 246
    invoke-virtual {p1, v3}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    if-eqz v4, :cond_3

    .line 247
    const-string p1, "https://"

    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz p1, :cond_1

    goto :goto_0

    .line 249
    :cond_1
    :try_start_0
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object p1

    .line 250
    new-instance v1, Ljava/io/File;

    invoke-static {}, Lru/stalker/cop/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v3

    const-string v4, "Download"

    invoke-direct {v1, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getCanonicalFile()Ljava/io/File;

    move-result-object v1

    .line 251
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

    .line 252
    :cond_2
    new-instance v1, Landroid/content/Intent;

    const-class v3, Lru/stalker/cop/DownloadService;

    invoke-direct {v1, p0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "ru.stalker.cop.download.START"

    .line 253
    invoke-virtual {v1, v3}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v3, "link"

    .line 254
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "dir"

    .line 255
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    .line 256
    invoke-virtual {p0, v1}, Lru/stalker/cop/LauncherActivity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 257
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

    .line 2574
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cop/DownloadService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ru.stalker.cop.download.STOP"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 2575
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const-string v1, "\u041e\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u044e\u2026"

    iput-object v1, v0, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    return-void
.end method

.method private text(Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 1569
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1570
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1571
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1572
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1573
    sget-object p1, Lru/stalker/cop/LauncherActivity;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private static tombstoneText(Landroid/app/ApplicationExitInfo;)Ljava/lang/String;
    .locals 10

    const/4 v0, 0x0

    .line 1185
    :try_start_0
    invoke-virtual {p0}, Landroid/app/ApplicationExitInfo;->getTraceInputStream()Ljava/io/InputStream;

    move-result-object p0

    if-nez p0, :cond_1

    if-eqz p0, :cond_0

    .line 1205
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :cond_0
    return-object v0

    .line 1187
    :cond_1
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v2, 0x4000

    .line 1188
    new-array v2, v2, [B

    .line 1190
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

    .line 1191
    :cond_2
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    .line 1192
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v3, -0x1

    move v6, v3

    move v5, v4

    .line 1194
    :goto_1
    array-length v7, v1

    if-gt v5, v7, :cond_9

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v7

    const/16 v8, 0x6000

    if-ge v7, v8, :cond_9

    .line 1195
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

    .line 1200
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

    .line 1204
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

    .line 1205
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    :cond_b
    return-object v1

    :catchall_0
    move-exception v1

    if-eqz p0, :cond_c

    .line 1185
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

    .line 1015
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ui_render_ver"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->versionCode()I

    move-result v1

    const/4 v2, 0x0

    if-ne v0, v1, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "ui_render"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    return-object v2
.end method

.method private updateDownload()V
    .locals 12

    .line 2593
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    .line 2594
    iget-boolean v1, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    .line 2595
    iget-boolean v2, p0, Lru/stalker/cop/LauncherActivity;->dlWasRunning:Z

    if-eqz v2, :cond_0

    if-nez v1, :cond_0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    .line 2596
    :cond_0
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->dlWasRunning:Z

    .line 2597
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->updateMainButton()V

    .line 2598
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlButton:Landroid/widget/TextView;

    if-nez v2, :cond_1

    return-void

    :cond_1
    if-eqz v1, :cond_2

    .line 2599
    const-string v3, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    goto :goto_0

    :cond_2
    const-string v3, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2600
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->linkEdit:Landroid/widget/EditText;

    xor-int/lit8 v3, v1, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setEnabled(Z)V

    .line 2601
    iget-boolean v2, v0, Lru/stalker/cop/DownloadService$State;->finished:Z

    const-wide/16 v3, 0x0

    const/4 v5, 0x0

    if-eqz v2, :cond_3

    .line 2602
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2603
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    const/16 v6, 0x3e8

    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setProgress(I)V

    .line 2604
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_3

    .line 2605
    :cond_3
    iget-wide v6, v0, Lru/stalker/cop/DownloadService$State;->total:J

    cmp-long v2, v6, v3

    if-lez v2, :cond_5

    .line 2606
    iget-wide v6, v0, Lru/stalker/cop/DownloadService$State;->done:J

    iget-wide v8, v0, Lru/stalker/cop/DownloadService$State;->total:J

    .line 2607
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2608
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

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

    .line 2609
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v5}, Landroid/widget/ProgressBar;->setVisibility(I)V

    goto :goto_3

    .line 2611
    :cond_5
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    invoke-virtual {v2, v1}, Landroid/widget/ProgressBar;->setIndeterminate(Z)V

    .line 2612
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlBar:Landroid/widget/ProgressBar;

    if-eqz v1, :cond_6

    move v6, v5

    goto :goto_2

    :cond_6
    const/4 v6, 0x4

    :goto_2
    invoke-virtual {v2, v6}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 2614
    :goto_3
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlStatus:Landroid/widget/TextView;

    iget-object v6, v0, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2615
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->dlDetail:Landroid/widget/TextView;

    const-string v6, ""

    if-eqz v1, :cond_7

    iget-wide v7, v0, Lru/stalker/cop/DownloadService$State;->total:J

    cmp-long v1, v7, v3

    if-lez v1, :cond_7

    invoke-static {v0}, Lru/stalker/cop/DownloadService;->describe(Lru/stalker/cop/DownloadService$State;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_7
    move-object v1, v6

    :goto_4
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2616
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->dlError:Landroid/widget/TextView;

    iget-object v2, v0, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    if-nez v2, :cond_8

    goto :goto_5

    :cond_8
    iget-object v6, v0, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    :goto_5
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2617
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->dlError:Landroid/widget/TextView;

    iget-object v0, v0, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    if-nez v0, :cond_9

    const/16 v5, 0x8

    :cond_9
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2618
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->dlHelp:Landroid/widget/TextView;

    .line 2621
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041f\u043e\u0434\u0445\u043e\u0434\u044f\u0442: \u043f\u0430\u043f\u043a\u0430 \u0438\u043b\u0438 zip-\u0430\u0440\u0445\u0438\u0432 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435; zip-\u0430\u0440\u0445\u0438\u0432 \u043d\u0430 \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a\u0435 \u0441 \u0434\u043e\u0441\u0442\u0443\u043f\u043e\u043c \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435; \u043f\u0440\u044f\u043c\u0430\u044f \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 zip \u0438\u043b\u0438 \u043d\u0430 \u043f\u0430\u043f\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u0451\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0435. \u041d\u0443\u0436\u043d\u044b \u043f\u0430\u043f\u043a\u0438 resources, levels, localization \u0438 patches \u0438\u0437 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u00ab\u0417\u043e\u0432\u0430 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb 1.6.02 \u2014 \u043e\u043a\u043e\u043b\u043e 4,5 \u0413\u0411 (\u043f\u0430\u043f\u043a\u0438 bin \u0438 mp \u043d\u0435 \u043d\u0443\u0436\u043d\u044b, \u0438\u0445 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u043f\u0443\u0441\u0442\u0438\u0442). \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0434\u0451\u0442 \u0432 \u0444\u043e\u043d\u0435 \u0438 \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u0440\u044b\u0432\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f. \u0424\u0430\u0439\u043b\u044b \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u044e\u0442\u0441\u044f \u0432 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2618
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateFound()V
    .locals 6

    .line 2440
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->dlFound:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 2442
    :cond_0
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    .line 2444
    iget v2, p0, Lru/stalker/cop/LauncherActivity;->fileCheckNumber:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lru/stalker/cop/LauncherActivity;->fileCheckNumber:I

    if-eqz v1, :cond_1

    .line 2445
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

    .line 2446
    new-instance v3, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;

    invoke-direct {v4, p0, v1, v2, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;ILandroid/widget/TextView;)V

    const-string v0, "find-game"

    invoke-direct {v3, v4, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2477
    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private updateMainButton()V
    .locals 10

    .line 2580
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    .line 2581
    iget-wide v1, v0, Lru/stalker/cop/DownloadService$State;->done:J

    iget-wide v3, v0, Lru/stalker/cop/DownloadService$State;->total:J

    .line 2582
    iget-boolean v5, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v5, :cond_5

    .line 2583
    const-string v5, "mp"

    iget-object v6, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 2584
    const-string v6, "\u041a\u0430\u0440\u0442\u044b "

    goto :goto_0

    :cond_0
    iget-object v6, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    if-eqz v6, :cond_1

    const-string v6, "\u041c\u043e\u0434 "

    goto :goto_0

    :cond_1
    const-string v6, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 "

    .line 2585
    :goto_0
    iget-object v7, p0, Lru/stalker/cop/LauncherActivity;->playButton:Landroid/widget/TextView;

    const-wide/16 v8, 0x0

    cmp-long v8, v3, v8

    if-lez v8, :cond_2

    const-wide/16 v8, 0x64

    mul-long/2addr v1, v8

    div-long/2addr v1, v3

    invoke-static {v8, v9, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    if-eqz v5, :cond_3

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043a\u0430\u0440\u0442\u2026"

    goto :goto_1

    :cond_3
    iget-object v0, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    if-eqz v0, :cond_4

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043c\u043e\u0434\u0430\u2026"

    goto :goto_1

    :cond_4
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    :goto_1
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2587
    :cond_5
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->playButton:Landroid/widget/TextView;

    iget-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->playMode:Z

    if-eqz v1, :cond_6

    const-string v1, "main.play"

    const-string v2, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-static {p0, v1, v2}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_6
    const-string v1, "\u041a\u0430\u043a \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updatePda()V
    .locals 3

    .line 2095
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    if-nez v0, :cond_0

    goto :goto_0

    .line 2096
    :cond_0
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 2097
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->lastClock:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 2098
    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->lastClock:Ljava/lang/String;

    .line 2099
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    iget-object v1, v1, Lru/stalker/cop/CopHome$Hud;->clock:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private versionCode()I
    .locals 4

    const/4 v0, 0x0

    .line 1342
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    .line 1343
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

    .line 91
    invoke-super {p0, p1}, Landroid/app/Activity;->attachBaseContext(Landroid/content/Context;)V

    .line 92
    invoke-static {p1}, Lru/stalker/cop/Stage;->config(Landroid/content/Context;)Landroid/content/res/Configuration;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 93
    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->applyOverrideConfiguration(Landroid/content/res/Configuration;)V

    :cond_0
    return-void
.end method

.method public finish()V
    .locals 2

    .line 184
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isTaskRoot()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isChangingConfigurations()Z

    move-result v0

    if-nez v0, :cond_0

    .line 185
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "ru.stalker.hub.HubActivity"

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 186
    :catch_0
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void
.end method

.method synthetic lambda$answerHelp$77$ru-stalker-cop-LauncherActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 0
    if-nez p1, :cond_1

    if-nez p2, :cond_0

    .line 2875
    const-string p2, "\u041e\u0442\u0440\u044f\u0434 \u0443\u0436\u0435 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d"

    :cond_0
    const/4 p1, 0x1

    invoke-static {p0, p2, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 2878
    :cond_1
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$answerHelp$78$ru-stalker-cop-LauncherActivity(I)V
    .locals 7

    .line 2860
    const-string v0, "help"

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x3c

    const/4 v3, 0x0

    if-ge v1, v2, :cond_0

    .line 2863
    :try_start_0
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v2, :cond_0

    const-wide/16 v4, 0x1f4

    invoke-static {v4, v5}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2864
    :cond_0
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v1, :cond_1

    move-object v1, v3

    goto :goto_1

    :cond_1
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    iget-object v4, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v4}, Lru/stalker/cop/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    const-string v5, "appdata"

    invoke-direct {v2, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "shop"

    invoke-direct {v1, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    :goto_1
    invoke-static {p0, v1}, Lru/stalker/cop/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 2865
    const-string v1, "action"

    const-string v2, "answer"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, v2, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 2866
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "room"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_3

    .line 2867
    :cond_2
    invoke-static {p1}, Lru/stalker/cop/HelpCall;->errorText(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    .line 2869
    :catch_0
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    :goto_2
    move-object v6, v3

    move-object v3, p1

    move-object p1, v6

    .line 2873
    :goto_3
    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda84;

    invoke-direct {v0, p0, p1, v3}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda84;-><init>(Lru/stalker/cop/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$askDir$69$ru-stalker-cop-LauncherActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2663
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/GameFiles;->normalizeDir(Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    .line 2664
    invoke-static {p1}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p2

    if-lez p2, :cond_0

    .line 2665
    iget-object p2, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string p3, "game_dir"

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_0

    .line 2667
    :cond_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0412 "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u043d\u0435\u0442 \u0444\u0430\u0439\u043b\u043e\u0432 \u00ab\u0417\u043e\u0432\u0430 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb (resources/configs.db)"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2669
    :goto_0
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$askReportsConsent$22$ru-stalker-cop-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1038
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "reports"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1039
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->settingsUi:Lru/stalker/cop/SettingsPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/cop/SettingsPage;->reload()V

    .line 1040
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method synthetic lambda$askReportsConsent$23$ru-stalker-cop-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1043
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "reports"

    const/4 v0, 0x0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1044
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->settingsUi:Lru/stalker/cop/SettingsPage;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/cop/SettingsPage;->reload()V

    .line 1045
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->askNotificationsOnce()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$60$ru-stalker-cop-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2328
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->backToMain()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$61$ru-stalker-cop-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2349
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->askDir()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$62$ru-stalker-cop-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2353
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->updateFound()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$63$ru-stalker-cop-LauncherActivity(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 2375
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->startDownload()V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildDownloadPage$64$ru-stalker-cop-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2392
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->pasteLink()V

    return-void
.end method

.method synthetic lambda$buildDownloadPage$65$ru-stalker-cop-LauncherActivity(Landroid/view/View;)V
    .locals 0

    .line 2403
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->stopDownload()V

    return-void

    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->startDownload()V

    return-void
.end method

.method synthetic lambda$checkOtherPort$18$ru-stalker-cop-LauncherActivity(I)V
    .locals 1

    .line 0
    if-lez p1, :cond_0

    .line 929
    const-string p1, "\u0424\u0430\u0439\u043b\u044b \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u043f\u043e\u0440\u0442\u0430 \u0443\u0431\u0440\u0430\u043d\u044b \u0432 \u00abgamedata_\u0434\u0440\u0443\u0433\u043e\u0439_\u043f\u043e\u0440\u0442\u00bb"

    goto :goto_0

    :cond_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0435\u0440\u0435\u043d\u0435\u0441\u0442\u0438 \u0444\u0430\u0439\u043b\u044b"

    :goto_0
    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$checkOtherPort$19$ru-stalker-cop-LauncherActivity(Ljava/io/File;Ljava/io/File;)V
    .locals 7

    .line 918
    new-instance v0, Ljava/io/File;

    const-string v1, "gamedata_\u0434\u0440\u0443\u0433\u043e\u0439_\u043f\u043e\u0440\u0442"

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 920
    sget-object p1, Lru/stalker/cop/LauncherActivity;->OTHER_PORT_FILES:[Ljava/lang/String;

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v2, v1, :cond_3

    aget-object v4, p1, v2

    .line 921
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 922
    invoke-virtual {v5}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_0

    goto :goto_1

    .line 923
    :cond_0
    new-instance v6, Ljava/io/File;

    invoke-direct {v6, v0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 924
    invoke-virtual {v6}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 925
    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 926
    :cond_1
    invoke-virtual {v5, v6}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v4

    if-eqz v4, :cond_2

    add-int/lit8 v3, v3, 0x1

    :cond_2
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 929
    :cond_3
    new-instance p1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda25;

    invoke-direct {p1, p0, v3}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda25;-><init>(Lru/stalker/cop/LauncherActivity;I)V

    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$checkOtherPort$20$ru-stalker-cop-LauncherActivity(Ljava/io/File;Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 917
    new-instance p3, Ljava/lang/Thread;

    new-instance p4, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda44;

    invoke-direct {p4, p0, p1, p2}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda44;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;Ljava/io/File;)V

    invoke-direct {p3, p4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 930
    invoke-virtual {p3}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$checkShopPacks$53$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/ShopPacks$Pack;)V
    .locals 3

    .line 2209
    iget-object v0, p1, Lru/stalker/cop/ShopPacks$Pack;->title:Ljava/lang/String;

    invoke-virtual {p1}, Lru/stalker/cop/ShopPacks$Pack;->gz()J

    move-result-wide v1

    invoke-static {v1, v2}, Lru/stalker/cop/ShopPacks;->mb(J)Ljava/lang/String;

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

.method synthetic lambda$checkShopPacks$54$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/ShopPacks$Pack;)V
    .locals 2

    .line 2215
    iget-object p1, p1, Lru/stalker/cop/ShopPacks$Pack;->title:Ljava/lang/String;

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

.method synthetic lambda$checkShopPacks$55$ru-stalker-cop-LauncherActivity(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V
    .locals 3

    .line 0
    const-string v0, "wallet?w="

    .line 2200
    :try_start_0
    invoke-static {p1}, Lru/stalker/cop/ShopPacks;->known(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 2201
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_1

    .line 2202
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/cop/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p1

    .line 2203
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "cop"

    iget-object v0, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "game"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_1

    .line 2204
    :cond_1
    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "orders"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-static {p3, v1, p1}, Lru/stalker/cop/ShopPacks;->needed(Ljava/io/File;Ljava/util/List;Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object p1

    .line 2205
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    iget-boolean p2, p0, Lru/stalker/cop/LauncherActivity;->shopPacksRunning:Z

    if-eqz p2, :cond_2

    goto :goto_1

    :cond_2
    const/4 p2, 0x1

    .line 2206
    iput-boolean p2, p0, Lru/stalker/cop/LauncherActivity;->shopPacksRunning:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    const/4 p2, 0x0

    .line 2208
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

    check-cast v0, Lru/stalker/cop/ShopPacks$Pack;

    .line 2209
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda26;-><init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/ShopPacks$Pack;)V

    invoke-virtual {p0, v1}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2211
    :try_start_2
    new-instance v1, Lru/stalker/cop/LauncherActivity$12;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$12;-><init>(Lru/stalker/cop/LauncherActivity;)V

    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {p0, p3, v0, v1, v2}, Lru/stalker/cop/ShopPacks;->ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/cop/ShopPacks$Pack;Lru/stalker/cop/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    .line 2215
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda27;-><init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/ShopPacks$Pack;)V

    invoke-virtual {p0, v1}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 2219
    :cond_3
    :try_start_3
    iput-boolean p2, p0, Lru/stalker/cop/LauncherActivity;->shopPacksRunning:Z

    goto :goto_1

    :catchall_0
    move-exception p1

    iput-boolean p2, p0, Lru/stalker/cop/LauncherActivity;->shopPacksRunning:Z

    .line 2220
    throw p1
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_1

    :catch_1
    :cond_4
    :goto_1
    return-void
.end method

.method synthetic lambda$chooseModZip$83$ru-stalker-cop-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3030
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

    .line 3031
    :try_start_0
    invoke-virtual {p0, p1, p2}, Lru/stalker/cop/LauncherActivity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    .line 3033
    :catch_0
    const-string p1, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u043d\u0435\u0442 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0434\u043b\u044f \u0432\u044b\u0431\u043e\u0440\u0430 \u0444\u0430\u0439\u043b\u0430"

    const/4 p2, 0x1

    invoke-static {p0, p1, p2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$clonerNotice$21$ru-stalker-cop-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 979
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "cloner_ok"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 980
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$coopSocialTest$74$ru-stalker-cop-LauncherActivity()V
    .locals 1

    .line 0
    const/4 v0, 0x1

    .line 2799
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    .line 2800
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$coopSocialTest$75$ru-stalker-cop-LauncherActivity(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    .line 2828
    const-string p1, "\u043d\u0435\u0442 \u043e\u0442\u0440\u044f\u0434\u0430"

    goto :goto_0

    :cond_0
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/LauncherActivity;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 2829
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

.method synthetic lambda$coopSocialTest$76$ru-stalker-cop-LauncherActivity(Ljava/lang/String;Ljava/lang/String;)V
    .locals 18

    .line 0
    move-object/from16 v1, p0

    move-object/from16 v0, p2

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0x3c

    .line 2789
    const-string v5, "StalkerCoop"

    if-ge v3, v4, :cond_0

    :try_start_0
    iget-object v4, v1, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v4, :cond_0

    const-wide/16 v6, 0x1f4

    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2790
    :cond_0
    iget-object v3, v1, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-nez v3, :cond_1

    .line 2791
    const-string v0, "test: \u043d\u0435\u0442 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b"

    invoke-static {v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 2794
    :cond_1
    invoke-direct {v1}, Lru/stalker/cop/LauncherActivity;->socialHostDir()Ljava/io/File;

    move-result-object v3

    invoke-static {v1, v3}, Lru/stalker/cop/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 2795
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

    invoke-static {v1}, Lru/stalker/cop/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v15

    move-object/from16 v7, p1

    filled-new-array/range {v6 .. v15}, [Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    invoke-static {v3, v6}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    .line 2796
    const-string v3, "solo"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 2798
    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda82;

    invoke-direct {v0, v1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda82;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v1, v0}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 2805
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

    .line 2806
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

    invoke-static {v2}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v7, v2}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v2

    .line 2807
    invoke-virtual {v2}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v3

    if-eqz v3, :cond_c

    iget-object v2, v2, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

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

    .line 2809
    const-string v14, "&g=cop"

    const-string v15, "coop?me="

    if-ge v3, v11, :cond_7

    if-nez v10, :cond_7

    .line 2810
    :try_start_2
    invoke-static {v1}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v4

    .line 2811
    invoke-virtual {v4}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v11

    if-eqz v11, :cond_4

    iget-object v4, v4, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v11, "open"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    goto :goto_2

    :cond_4
    move-object v4, v9

    :goto_2
    if-eqz v4, :cond_6

    .line 2812
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-lez v11, :cond_6

    .line 2813
    const-string v10, "action"

    const-string v11, "join"

    invoke-virtual {v4, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v10, v11, v8, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v7, v4}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v4

    .line 2814
    invoke-virtual {v4}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v10

    if-eqz v10, :cond_5

    iget-object v4, v4, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    move-object v10, v4

    goto :goto_3

    :cond_5
    move-object v10, v9

    goto :goto_3

    .line 2815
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

    .line 2817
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

    .line 2818
    invoke-static {v12, v13}, Ljava/lang/Thread;->sleep(J)V

    .line 2819
    invoke-static {v1}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v4

    .line 2820
    invoke-virtual {v4}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v7

    if-eqz v7, :cond_8

    iget-object v4, v4, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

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

    .line 2823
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

    .line 2826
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

    .line 2827
    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda83;

    move-object/from16 v7, p1

    invoke-direct {v0, v1, v9, v7}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda83;-><init>(Lru/stalker/cop/LauncherActivity;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catch_0
    move-exception v0

    .line 2832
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

.method synthetic lambda$googleMenu$38$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 1913
    const-string v0, "restore"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lru/stalker/cop/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$39$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 1918
    const-string v0, "restore"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/cop/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$40$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 1921
    const-string v0, "link"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/cop/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleMenu$41$ru-stalker-cop-LauncherActivity(ZZ)V
    .locals 0

    .line 1929
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/LauncherActivity;->profileStartFresh(ZZ)V

    return-void
.end method

.method synthetic lambda$googleRun$43$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 1961
    const-string v0, "restore"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/cop/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleRun$44$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 1965
    const-string v0, "link"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/cop/LauncherActivity;->googleRun(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$googleRun$45$ru-stalker-cop-LauncherActivity(Ljava/lang/String;ZZLjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 7

    .line 1949
    iget-object v2, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    if-eqz v2, :cond_0

    iget-object v2, v2, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lru/stalker/cop/CopHome$GoogleChip;->setBusy(Z)V

    :cond_0
    if-eqz p6, :cond_2

    .line 1950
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

    .line 1951
    :goto_1
    const-string v3, "restored"

    invoke-virtual {v3, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 "

    const/4 v5, 0x1

    if-eqz v3, :cond_4

    if-eqz p7, :cond_4

    .line 1952
    invoke-virtual {p7, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 1953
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

    .line 1955
    :cond_3
    invoke-direct {p0, p7}, Lru/stalker/cop/LauncherActivity;->googleSwitch(Ljava/lang/String;)V

    .line 1956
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

    .line 1958
    :cond_4
    const-string v1, "taken"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v3, ""

    if-eqz v1, :cond_6

    if-eqz p2, :cond_5

    .line 1960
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

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda15;-><init>(Lru/stalker/cop/LauncherActivity;)V

    const/4 v2, 0x0

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 1959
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

    invoke-static/range {p1 .. p8}, Lru/stalker/cop/CopHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    goto :goto_3

    .line 1962
    :cond_6
    const-string v1, "none"

    invoke-virtual {v1, p5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8

    if-eqz p3, :cond_8

    .line 1964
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

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cop/LauncherActivity;)V

    const/4 v2, 0x0

    const-string v3, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 1963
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

    invoke-static/range {p1 .. p8}, Lru/stalker/cop/CopHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    goto :goto_3

    :cond_8
    move-object v1, p8

    .line 1967
    invoke-static {p5, p8}, Lru/stalker/cop/GoogleAuth;->message(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_9

    .line 1968
    invoke-static {p0, v0, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 1970
    :cond_9
    :goto_3
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refreshGoogle()V

    return-void
.end method

.method synthetic lambda$googleUnlink$47$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-nez p1, :cond_0

    .line 2016
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2017
    :cond_0
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2018
    :cond_1
    const-string p1, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u043e\u0442\u0432\u044f\u0437\u0430\u043d"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 2019
    :goto_0
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refreshGoogle()V

    return-void
.end method

.method synthetic lambda$googleUnlink$48$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 2013
    :try_start_0
    const-string v0, "google/unlink"

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Object;

    invoke-static {v1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 2015
    :goto_0
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda74;

    invoke-direct {v1, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda74;-><init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/ShopApi$Reply;)V

    invoke-virtual {p0, v1}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$googleUnlink$49$ru-stalker-cop-LauncherActivity()V
    .locals 3

    .line 2011
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda30;-><init>(Lru/stalker/cop/LauncherActivity;)V

    const-string v2, "google-unlink"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 2021
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$installModZip$84$ru-stalker-cop-LauncherActivity(ZLjava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 3061
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->importingMod:Z

    .line 3062
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    if-eqz p1, :cond_0

    .line 3063
    const-string p1, "\u041c\u043e\u0434 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    goto :goto_0

    :cond_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u043c\u043e\u0434"

    :goto_0
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$installModZip$85$ru-stalker-cop-LauncherActivity(Landroid/net/Uri;Ljava/io/File;)V
    .locals 4

    .line 0
    const-string v0, "\u0424\u0430\u0439\u043b\u043e\u0432 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u043e: "

    .line 3049
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p1, :cond_1

    .line 3051
    :try_start_1
    new-instance v1, Ljava/io/File;

    const-string v2, "openxray"

    invoke-direct {v1, p2, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-static {p1, v1, v2}, Lru/stalker/cop/LooseZipImport;->install(Ljava/io/InputStream;Ljava/io/File;Landroid/content/res/AssetManager;)I

    move-result v1

    .line 3052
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

    .line 3054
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

    .line 3050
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

    .line 3049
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

    .line 3055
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

    .line 3060
    :goto_4
    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cop/LauncherActivity;ZLjava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$onBroadcasts$4$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/Broadcasts$Item;Landroid/view/View;)V
    .locals 1

    .line 341
    iget-object p2, p1, Lru/stalker/cop/Broadcasts$Item;->buttons:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p1, Lru/stalker/cop/Broadcasts$Item;->buttons:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/cop/Broadcasts$Button;

    iget-object p2, p2, Lru/stalker/cop/Broadcasts$Button;->url:Ljava/lang/String;

    invoke-static {p0, p2}, Lru/stalker/cop/Broadcasts;->resolveUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    :goto_0
    if-eqz p2, :cond_1

    const/4 v0, 0x1

    .line 343
    invoke-static {p0, p1, v0}, Lru/stalker/cop/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/cop/Broadcasts$Item;Z)V

    .line 344
    invoke-direct {p0, p2}, Lru/stalker/cop/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void

    .line 345
    :cond_1
    iget-object p2, p1, Lru/stalker/cop/Broadcasts$Item;->body:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    .line 346
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showBroadcastDialog(Lru/stalker/cop/Broadcasts$Item;)V

    :cond_2
    return-void
.end method

.method synthetic lambda$onBroadcasts$5$ru-stalker-cop-LauncherActivity(Ljava/util/List;)V
    .locals 1

    .line 368
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 369
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cop/Broadcasts$Item;

    .line 370
    invoke-static {p0, p1}, Lru/stalker/cop/Broadcasts;->markNotified(Landroid/content/Context;Lru/stalker/cop/Broadcasts$Item;)V

    .line 371
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showBroadcastDialog(Lru/stalker/cop/Broadcasts$Item;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onBroadcasts$6$ru-stalker-cop-LauncherActivity(Landroid/content/Context;Ljava/util/List;Z)V
    .locals 0

    .line 365
    invoke-static {p1, p2}, Lru/stalker/cop/Broadcasts;->notifyItems(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 366
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    goto :goto_0

    .line 367
    :cond_0
    new-instance p2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda90;

    invoke-direct {p2, p0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda90;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/util/List;)V

    invoke-virtual {p0, p2}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onCreate$0$ru-stalker-cop-LauncherActivity(Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 0

    .line 222
    invoke-static/range {p0 .. p7}, Lru/stalker/cop/CopHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onCreate$1$ru-stalker-cop-LauncherActivity()V
    .locals 1

    .line 231
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/cop/CrashReporter;->gpu(Landroid/content/SharedPreferences;)Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$onNewIntent$2$ru-stalker-cop-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 277
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onNewIntent$3$ru-stalker-cop-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 283
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showCoopEnded(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$11$ru-stalker-cop-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 481
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$12$ru-stalker-cop-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 486
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showCoopEnded(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$13$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 492
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v1, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    invoke-virtual {v0}, Lru/stalker/cop/ShopPage;->showDogonTopup()V

    :cond_0
    return-void
.end method

.method synthetic lambda$onResume$14$ru-stalker-cop-LauncherActivity()V
    .locals 1

    .line 498
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onResume$15$ru-stalker-cop-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 512
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onResume$16$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/UpdateChecker$Info;)V
    .locals 0

    .line 548
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->onUpdateInfo(Lru/stalker/cop/UpdateChecker$Info;)V

    return-void
.end method

.method synthetic lambda$play$86$ru-stalker-cop-LauncherActivity(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 3098
    iget-object p2, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const/4 p3, 0x1

    invoke-interface {p2, p1, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3099
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$play$87$ru-stalker-cop-LauncherActivity([ZLjava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 3090
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    .line 3091
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    .line 3092
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    aget-boolean v2, p1, v0

    if-eqz v2, :cond_0

    const-string v2, "\u0412\u044b\u0431\u0440\u0430\u043d\u0430 \u043f\u0430\u043f\u043a\u0430 \u0434\u0440\u0443\u0433\u043e\u0439 \u0438\u0433\u0440\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    goto :goto_0

    :cond_0
    const-string v2, "\u0412 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b \u043b\u0438\u0448\u043d\u0438\u0435 \u0430\u0440\u0445\u0438\u0432\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3093
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v2, -0x6596

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3094
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->startFailToast()V

    .line 3095
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->dialog()Landroid/app/AlertDialog$Builder;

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

    .line 3096
    invoke-virtual {v1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    const-string v1, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    .line 3097
    aget-boolean p1, p1, v0

    if-nez p1, :cond_2

    new-instance p1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0, p3}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    const-string p3, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0432\u0441\u0451 \u0440\u0430\u0432\u043d\u043e"

    invoke-virtual {p2, p3, p1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3101
    :cond_2
    invoke-virtual {p2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$play$88$ru-stalker-cop-LauncherActivity(Ljava/lang/String;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 3108
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    .line 3109
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    .line 3110
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u044b \u2014 \u0437\u0430\u043f\u0443\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3111
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v1, -0x6596

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3113
    const-string v0, "\u0424\u0430\u0439\u043b\u044b \u0438\u0433\u0440\u044b \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0435\u043d\u044b"

    invoke-direct {p0, v0, p1}, Lru/stalker/cop/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$play$89$ru-stalker-cop-LauncherActivity(Ljava/io/IOException;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 3122
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    .line 3123
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    .line 3124
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043c\u043e\u0434\u0430 \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430"

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lru/stalker/cop/LauncherActivity;->showText(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$play$90$ru-stalker-cop-LauncherActivity(Ljava/lang/String;)V
    .locals 1

    .line 3131
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$play$91$ru-stalker-cop-LauncherActivity(Ljava/lang/String;)V
    .locals 1

    .line 3131
    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda43;

    invoke-direct {v0, p0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda43;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$play$92$ru-stalker-cop-LauncherActivity(Ljava/lang/Exception;)V
    .locals 3

    .line 3134
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0438: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3135
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v0, -0x6596

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 3136
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->startFailToast()V

    const/4 p1, 0x0

    .line 3137
    iput-boolean p1, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    .line 3138
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    return-void
.end method

.method synthetic lambda$play$93$ru-stalker-cop-LauncherActivity(Ljava/io/File;Z[I)V
    .locals 20

    .line 0
    move-object/from16 v0, p0

    .line 3144
    iget-object v1, v0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v2, "\u0417\u0430\u043f\u0443\u0441\u043a \u0434\u0432\u0438\u0436\u043a\u0430\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3145
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "-nosplash -force_flushlog"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 3146
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "no_gl_thread"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_0

    const-string v2, " -no_gl_thread"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3147
    :cond_0
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "nointro"

    const/4 v5, 0x1

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    const-string v2, " -nointro"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3148
    :cond_1
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "gl_strict"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, " -gl_strict"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3150
    :cond_2
    const-string v2, " -sid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3151
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "third_person"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_3

    const-string v2, " -third_person"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3153
    :cond_3
    invoke-static/range {p1 .. p1}, Lru/stalker/cop/GameFiles;->gunslinger(Ljava/io/File;)Z

    move-result v2

    .line 3154
    invoke-static/range {p1 .. p1}, Lru/stalker/cop/CocFiles;->active(Ljava/io/File;)Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, " -coc -unlock_game_mode"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_4
    if-eqz v2, :cond_5

    .line 3155
    const-string v3, " -gunslinger"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    if-eqz v2, :cond_6

    .line 3156
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "gs_hardcore"

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_6

    const-string v2, " -gs_hardcore"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_6
    if-eqz p2, :cond_7

    .line 3157
    const-string v2, " -modded"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3158
    :cond_7
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v2, :cond_8

    const-string v3, "coop_role"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_8

    .line 3159
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const-string v6, "coop_nick"

    invoke-virtual {v3, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v6, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    const-string v7, "coop_mode"

    .line 3160
    invoke-virtual {v6, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 3159
    invoke-static {v0, v2, v3, v6}, Lru/stalker/cop/CoopApi;->engineArgs(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3161
    :cond_8
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v2, :cond_9

    const-string v3, "arena_variant"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9

    .line 3162
    const-string v2, " -arena_mode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3163
    :cond_9
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v2, :cond_a

    const-string v3, "arena_side"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_a

    .line 3164
    const-string v2, " -arena_team:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3165
    :cond_a
    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->testArgs:Ljava/lang/String;

    if-eqz v2, :cond_b

    const/16 v2, 0x20

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v2, v0, Lru/stalker/cop/LauncherActivity;->testArgs:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_b
    const/4 v2, 0x0

    .line 3166
    iput-object v2, v0, Lru/stalker/cop/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 3167
    new-instance v3, Landroid/content/Intent;

    const-class v6, Lru/stalker/cop/GameActivity;

    invoke-direct {v3, v0, v6}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3168
    invoke-static/range {p1 .. p1}, Lru/stalker/cop/GameFiles;->fsgameFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v6

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    const-string v7, "fsltx"

    invoke-virtual {v3, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3169
    const-string v6, "ovlm"

    invoke-static/range {p0 .. p1}, Lru/stalker/cop/GameFiles;->overlayManifestPath(Landroid/content/Context;Ljava/io/File;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v6, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3170
    const-string v6, "args"

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v6, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3171
    iget-object v1, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v1, :cond_e

    .line 3172
    const-string v18, "arena_e2"

    const-string v19, "arena_c2"

    const-string v6, "coop_role"

    const-string v7, "coop_room"

    const-string v8, "coop_key"

    const-string v9, "coop_relay"

    const-string v10, "coop_nick"

    const-string v11, "coop_mode"

    const-string v12, "arena_variant"

    const-string v13, "arena_side"

    const-string v14, "arena_t1"

    const-string v15, "arena_t2"

    const-string v16, "arena_e1"

    const-string v17, "arena_c1"

    filled-new-array/range {v6 .. v19}, [Ljava/lang/String;

    move-result-object v1

    move v6, v4

    :goto_0
    const/16 v7, 0xe

    if-ge v6, v7, :cond_d

    aget-object v7, v1, v6

    .line 3173
    iget-object v8, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v8, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_c

    iget-object v8, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    invoke-virtual {v8, v7}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v3, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :cond_c
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    .line 3174
    :cond_d
    iput-object v2, v0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 3176
    :cond_e
    iget-object v1, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "look_sens"

    const/16 v6, 0x64

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v7, 0x42c80000    # 100.0f

    div-float/2addr v1, v7

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 3177
    invoke-virtual {v0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "talk_demo"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {v0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3178
    :cond_f
    iget-object v1, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cop/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v1, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cop/CrashReporter;->installId(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "install_id"

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3179
    :cond_10
    iget-object v1, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "btn_scale"

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v7

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    .line 3180
    iget-object v1, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/16 v2, 0x37

    const-string v6, "btn_alpha"

    invoke-interface {v1, v6, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v7

    invoke-virtual {v3, v6, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;F)Landroid/content/Intent;

    const/4 v1, 0x2

    .line 3181
    aget v2, p3, v1

    if-eqz v2, :cond_11

    aget v2, p3, v4

    goto :goto_1

    :cond_11
    move v2, v4

    :goto_1
    const-string v6, "width"

    invoke-virtual {v3, v6, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3182
    aget v1, p3, v1

    if-eqz v1, :cond_12

    aget v1, p3, v5

    goto :goto_2

    :cond_12
    move v1, v4

    :goto_2
    const-string v2, "height"

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3183
    invoke-static/range {p1 .. p1}, Lru/stalker/cop/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "crash_file"

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3184
    new-instance v1, Ljava/io/File;

    invoke-static/range {p1 .. p1}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v6, "shop"

    invoke-direct {v1, v2, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    const-string v2, "shop_dir"

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3185
    invoke-direct {v0}, Lru/stalker/cop/LauncherActivity;->audioDrivers()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_13

    .line 3186
    const-string v2, "audio_drivers"

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3187
    :cond_13
    invoke-direct {v0}, Lru/stalker/cop/LauncherActivity;->uiRender()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_14

    .line 3188
    const-string v2, "ui_render"

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3189
    :cond_14
    iget-object v1, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "gpu_renderer"

    const-string v6, ""

    invoke-interface {v1, v2, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "gpu"

    invoke-virtual {v3, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3191
    const-string v1, "help_off"

    sget-boolean v2, Lru/stalker/cop/CocFiles;->chosen:Z

    invoke-virtual {v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 3192
    const-string v1, "help_mode"

    invoke-static/range {p1 .. p1}, Lru/stalker/cop/GameFiles;->coopMode(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 3193
    invoke-virtual {v0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_16

    invoke-virtual {v0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_15

    goto :goto_3

    .line 3195
    :cond_15
    iget-object v1, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "launched_at"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-interface {v1, v2, v6, v7}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "launched_ver"

    .line 3196
    invoke-static {v0}, Lru/stalker/cop/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3199
    const-string v1, "\u00ab\u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442\u0441\u044f 1\u20132 \u043c\u0438\u043d\u0443\u0442\u044b, \u043f\u0435\u0440\u0432\u044b\u0439 \u0440\u0430\u0437 \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u2014 \u0434\u043e\u043b\u044c\u0448\u0435. \u042d\u043a\u0440\u0430\u043d \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u0442\u0451\u043c\u043d\u044b\u043c \u0438\u043b\u0438 \u0441\u0442\u043e\u044f\u0442\u044c \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 \u2014 \u044d\u0442\u043e \u043d\u043e\u0440\u043c\u0430\u043b\u044c\u043d\u043e, \u043d\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0439\u0442\u0435 \u0438 \u043d\u0435 \u0441\u0432\u043e\u0440\u0430\u0447\u0438\u0432\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443."

    invoke-static {v0, v1, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    .line 3200
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    .line 3201
    iput-boolean v5, v0, Lru/stalker/cop/LauncherActivity;->handedOff:Z

    .line 3202
    invoke-virtual {v0, v3}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 3193
    :cond_16
    :goto_3
    iput-boolean v4, v0, Lru/stalker/cop/LauncherActivity;->starting:Z

    return-void
.end method

.method synthetic lambda$play$94$ru-stalker-cop-LauncherActivity(Ljava/io/File;[I)V
    .locals 7

    .line 0
    const/4 v0, 0x1

    .line 3085
    new-array v1, v0, [Z

    const/4 v2, 0x0

    aput-boolean v2, v1, v2

    .line 3086
    invoke-static {p1, v1}, Lru/stalker/cop/GameFiles;->checkMixed(Ljava/io/File;[Z)Ljava/lang/String;

    move-result-object v3

    .line 3087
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

    .line 3088
    aget-boolean v5, v1, v2

    if-nez v5, :cond_0

    iget-object v5, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v5, v4, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_1

    .line 3089
    :cond_0
    new-instance p1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda33;

    invoke-direct {p1, p0, v1, v3, v4}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda33;-><init>(Lru/stalker/cop/LauncherActivity;[ZLjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 3105
    :cond_1
    invoke-static {p1}, Lru/stalker/cop/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 3107
    new-instance p1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda34;

    invoke-direct {p1, p0, v1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda34;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 3119
    :cond_2
    :try_start_0
    new-instance v1, Ljava/io/File;

    const-string v3, "openxray"

    invoke-direct {v1, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    invoke-static {v1, v3}, Lru/stalker/cop/LooseZipImport;->finishPending(Ljava/io/File;Landroid/content/res/AssetManager;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 3129
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->shopPacksBeforeStart(Ljava/io/File;)V

    .line 3131
    :try_start_1
    aget v1, p2, v2

    aget v0, p2, v0

    new-instance v2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda36;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-static {p0, p1, v1, v0, v2}, Lru/stalker/cop/GameFiles;->prepare(Landroid/content/Context;Ljava/io/File;IILru/stalker/cop/GameFiles$Progress;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 3142
    invoke-static {p0, p1}, Lru/stalker/cop/CrashReporter;->hasMods(Landroid/content/Context;Ljava/io/File;)Z

    move-result v0

    .line 3143
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0, p1, v0, p2}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda38;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;Z[I)V

    invoke-virtual {p0, v1}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_0
    move-exception p1

    .line 3133
    new-instance p2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda37;

    invoke-direct {p2, p0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda37;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/Exception;)V

    invoke-virtual {p0, p2}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    :catch_1
    move-exception p1

    .line 3121
    new-instance p2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda35;

    invoke-direct {p2, p0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda35;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/io/IOException;)V

    invoke-virtual {p0, p2}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$profileStartFresh$46$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 1993
    invoke-static {p0}, Lru/stalker/cop/SocialApi;->startFresh(Landroid/content/Context;)V

    .line 1994
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->googleOwnProfile()V

    .line 1995
    const-string v0, "\u041d\u043e\u0432\u044b\u0439 \u043f\u0440\u043e\u0444\u0438\u043b\u044c: \u0437\u0430\u0434\u0430\u0439\u0442\u0435 \u043d\u0438\u043a \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb"

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$refresh$33$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1474
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->autoplayPosted:Z

    .line 1475
    iget-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1476
    :cond_0
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    .line 1477
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->play()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$refreshGoogle$36$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 5

    .line 0
    if-eqz p1, :cond_9

    .line 1869
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1870
    :cond_0
    iget v0, p1, Lru/stalker/cop/ShopApi$Reply;->code:I

    const/16 v1, 0x194

    if-ne v0, v1, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x0

    :goto_0
    iput-wide v2, p0, Lru/stalker/cop/LauncherActivity;->me404At:J

    .line 1871
    iget v0, p1, Lru/stalker/cop/ShopApi$Reply;->code:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-ne v0, v1, :cond_4

    .line 1872
    iget-object v0, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "moved"

    const-string v4, ""

    invoke-virtual {v0, v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1873
    const-string v1, "[0-9a-f]{40}"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {p0}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1874
    invoke-static {p0, v0}, Lru/stalker/cop/SocialApi;->useProfile(Landroid/content/Context;Ljava/lang/String;)V

    .line 1875
    invoke-static {}, Lru/stalker/cop/CloudSaves;->profileChanged()V

    .line 1876
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refreshGoogle()V

    return-void

    .line 1879
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "gon"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 v2, 0x2

    :cond_3
    invoke-virtual {v0, v2, v3}, Lru/stalker/cop/CopHome$GoogleChip;->set(ILjava/lang/String;)V

    return-void

    .line 1880
    :cond_4
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1881
    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "google"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 1882
    const-string v0, "on"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_3

    .line 1883
    :cond_5
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    const-string v1, "linked"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_6

    const/4 v1, 0x3

    goto :goto_1

    :cond_6
    const/4 v1, 0x1

    .line 1884
    :goto_1
    const-string v2, "email"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_7

    goto :goto_2

    :cond_7
    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1883
    :goto_2
    invoke-virtual {v0, v1, v3}, Lru/stalker/cop/CopHome$GoogleChip;->set(ILjava/lang/String;)V

    return-void

    .line 1882
    :cond_8
    :goto_3
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->home:Lru/stalker/cop/CopHome$Hud;

    iget-object p1, p1, Lru/stalker/cop/CopHome$Hud;->google:Lru/stalker/cop/CopHome$GoogleChip;

    invoke-virtual {p1, v2, v3}, Lru/stalker/cop/CopHome$GoogleChip;->set(ILjava/lang/String;)V

    :cond_9
    :goto_4
    return-void
.end method

.method synthetic lambda$refreshGoogle$37$ru-stalker-cop-LauncherActivity()V
    .locals 3

    .line 0
    const-string v0, "me?id="

    .line 1866
    :try_start_0
    invoke-static {p0}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 1868
    :goto_0
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda75;-><init>(Lru/stalker/cop/LauncherActivity;Lru/stalker/cop/ShopApi$Reply;)V

    invoke-virtual {p0, v1}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$refreshShopTile$51$ru-stalker-cop-LauncherActivity(IJ)V
    .locals 5

    .line 0
    const/4 v0, 0x1

    if-lez p1, :cond_1

    .line 2170
    iget-object p2, p0, Lru/stalker/cop/LauncherActivity;->shopTile:Lru/stalker/cop/CopWidgets$MenuTile;

    if-eqz p2, :cond_0

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v1, "\u041f\u043e\u0434\u0430\u0440\u043e\u043a: "

    invoke-direct {p3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2, p3}, Lru/stalker/cop/CopWidgets$MenuTile;->setNote(Ljava/lang/String;)V

    .line 2171
    :cond_0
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

    .line 2173
    :cond_1
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->shopTile:Lru/stalker/cop/CopWidgets$MenuTile;

    if-eqz p1, :cond_2

    invoke-static {p2, p3}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u0436\u0435\u0442\u043e\u043d\u0430"

    const-string v3, "\u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    const-string v4, "\u0436\u0435\u0442\u043e\u043d"

    invoke-static {p2, p3, v4, v2, v3}, Lru/stalker/cop/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lru/stalker/cop/CopWidgets$MenuTile;->setNote(Ljava/lang/String;)V

    .line 2175
    :cond_2
    :goto_0
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->shopBalanceShown:Z

    return-void
.end method

.method synthetic lambda$refreshShopTile$52$ru-stalker-cop-LauncherActivity(Ljava/io/File;Ljava/lang/String;)V
    .locals 4

    .line 0
    const-string v0, "wallet?w="

    .line 2163
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/cop/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p1

    .line 2164
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_0

    .line 2165
    :cond_0
    iget-object p2, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "balance"

    const-wide/16 v1, -0x1

    invoke-virtual {p2, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 2166
    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "welcome"

    const/4 v2, 0x0

    invoke-virtual {p1, p2, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    const-wide/16 v2, 0x0

    cmp-long p2, v0, v2

    if-gez p2, :cond_1

    goto :goto_0

    .line 2168
    :cond_1
    new-instance p2, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda100;

    invoke-direct {p2, p0, p1, v0, v1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda100;-><init>(Lru/stalker/cop/LauncherActivity;IJ)V

    invoke-virtual {p0, p2}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_0
    return-void
.end method

.method synthetic lambda$sendManual$28$ru-stalker-cop-LauncherActivity(Landroid/widget/EditText;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1275
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->sendManual(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sendManual$29$ru-stalker-cop-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1277
    const-string p1, "https://stalker-mobile.ru/?support=crash"

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$sendManual$30$ru-stalker-cop-LauncherActivity(I)V
    .locals 2

    .line 0
    if-lez p1, :cond_0

    .line 1309
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041e\u0442\u0447\u0451\u0442 \u2116"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d. \u0415\u0441\u043b\u0438 \u043f\u0438\u0448\u0435\u0442\u0435 \u043e \u043f\u0440\u043e\u0431\u043b\u0435\u043c\u0435 \u043d\u0430 \u0444\u043e\u0440\u0443\u043c\u0435, \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u044d\u0442\u043e\u0442 \u043d\u043e\u043c\u0435\u0440."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 1310
    :cond_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u2014 \u043d\u0435\u0442 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430? \u041e\u0442\u0447\u0451\u0442 \u0443\u0439\u0434\u0451\u0442 \u043f\u0440\u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430."

    :goto_0
    const/4 v0, 0x1

    .line 1308
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1310
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method synthetic lambda$sendManual$31$ru-stalker-cop-LauncherActivity(I)V
    .locals 1

    .line 1308
    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda7;-><init>(Lru/stalker/cop/LauncherActivity;I)V

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$sendManual$32$ru-stalker-cop-LauncherActivity(Ljava/io/File;Ljava/lang/String;)V
    .locals 8

    .line 1290
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "manual"

    invoke-static {p0, v0, v1, p1}, Lru/stalker/cop/CrashReporter;->base(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz p2, :cond_0

    .line 1292
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    const-string v1, "user_text"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1295
    :cond_0
    invoke-static {p1}, Lru/stalker/cop/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object p2

    .line 1296
    invoke-static {p1}, Lru/stalker/cop/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    .line 1297
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1298
    const-string v2, "crash_mtime"

    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    invoke-virtual {v0, v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    if-eqz v1, :cond_2

    .line 1299
    invoke-virtual {p2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    invoke-virtual {v1}, Ljava/io/File;->lastModified()J

    move-result-wide v4

    const-wide/32 v6, 0xea60

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    goto :goto_0

    .line 1302
    :cond_1
    const-string p2, "crash_stale"

    const/4 v2, 0x1

    invoke-virtual {v0, p2, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    goto :goto_1

    :cond_2
    :goto_0
    const v2, 0x8000

    .line 1300
    invoke-static {p2, v2}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 1301
    const-string v2, "crash"

    invoke-virtual {v0, v2, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_3
    :goto_1
    const p2, 0x32000

    .line 1304
    invoke-static {v1, p2}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4

    .line 1305
    const-string v1, "log_tail"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_4
    const-wide/16 v1, 0x0

    .line 1306
    invoke-static {v0, p1, v1, v2}, Lru/stalker/cop/LauncherActivity;->attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1308
    :catch_0
    new-instance p1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda8;

    invoke-direct {p1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda8;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-static {p0, v0, p1}, Lru/stalker/cop/CrashReporter;->send(Landroid/content/Context;Lorg/json/JSONObject;Lru/stalker/cop/CrashReporter$Result;)V

    return-void
.end method

.method synthetic lambda$sendRunReport$24$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 1083
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v0, :cond_0

    .line 1084
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v1, "\u0410\u043d\u0434\u0440\u043e\u0438\u0434 \u0437\u0430\u043a\u0440\u044b\u043b \u0438\u0433\u0440\u0443 \u0438\u0437-\u0437\u0430 \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0438 \u043e\u043f\u0435\u0440\u0430\u0442\u0438\u0432\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438. \u0417\u0430\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u0440\u0443\u0433\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0438\u043b\u0438 \u0441\u043d\u0438\u0437\u044c\u0442\u0435 \u043a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1085
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const/16 v1, -0x6596

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendRunReport$25$ru-stalker-cop-LauncherActivity(ZI)V
    .locals 2

    .line 1142
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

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

.method synthetic lambda$sendRunReport$26$ru-stalker-cop-LauncherActivity(Ljava/lang/String;ZI)V
    .locals 1

    .line 0
    if-lez p3, :cond_0

    .line 1141
    const-string v0, "ok"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    new-instance p1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda13;

    invoke-direct {p1, p0, p2, p3}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda13;-><init>(Lru/stalker/cop/LauncherActivity;ZI)V

    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$sendRunReport$27$ru-stalker-cop-LauncherActivity(JZZLjava/io/File;)V
    .locals 25

    .line 0
    move-object/from16 v0, p0

    move-wide/from16 v1, p1

    move-object/from16 v3, p5

    .line 1060
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const-wide/16 v5, 0x7d0

    const/4 v7, 0x0

    const/4 v9, -0x1

    const/16 v10, 0x1e

    if-lt v4, v10, :cond_3

    .line 1062
    :try_start_0
    const-string v4, "activity"

    invoke-virtual {v0, v4}, Lru/stalker/cop/LauncherActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/app/ActivityManager;

    .line 1063
    invoke-virtual {v0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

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

    .line 1064
    invoke-virtual {v0}, Lru/stalker/cop/LauncherActivity;->getPackageName()Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":game_cop"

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

    .line 1065
    :cond_1
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getReason()I

    move-result v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 1066
    :try_start_1
    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getStatus()I

    move-result v9

    invoke-virtual {v11}, Landroid/app/ApplicationExitInfo;->getImportance()I

    move-result v12

    .line 1067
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

    .line 1071
    :try_start_5
    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x1f

    if-lt v6, v7, :cond_2

    const/4 v6, 0x5

    if-ne v4, v6, :cond_2

    .line 1072
    invoke-static {v11}, Lru/stalker/cop/LauncherActivity;->tombstoneText(Landroid/app/ApplicationExitInfo;)Ljava/lang/String;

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

    .line 1077
    invoke-static {v5}, Lru/stalker/cop/LauncherActivity;->closedByUser(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_4

    const/4 v7, 0x1

    goto :goto_5

    :cond_4
    move/from16 v7, v17

    .line 1078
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

    .line 1082
    new-instance v10, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda87;

    invoke-direct {v10, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda87;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v0, v10}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_7
    if-nez p3, :cond_8

    return-void

    .line 1089
    :cond_8
    invoke-static {v3}, Lru/stalker/cop/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v10

    .line 1090
    invoke-virtual {v10}, Ljava/io/File;->exists()Z

    move-result v11

    if-eqz v11, :cond_9

    invoke-virtual {v10}, Ljava/io/File;->lastModified()J

    move-result-wide v11

    sub-long v13, v1, v18

    cmp-long v11, v11, v13

    if-ltz v11, :cond_9

    const v11, 0x8000

    invoke-static {v10, v11}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v10

    goto :goto_8

    :cond_9
    const/4 v10, 0x0

    .line 1091
    :goto_8
    invoke-static {v3}, Lru/stalker/cop/GameFiles;->lastLog(Ljava/io/File;)Ljava/io/File;

    move-result-object v11

    if-eqz v11, :cond_a

    .line 1092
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

    .line 1093
    invoke-static {v11, v13}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v13

    goto :goto_a

    :cond_b
    const/4 v13, 0x0

    .line 1094
    :goto_a
    new-instance v14, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/cop/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v15

    const/16 v20, 0x1

    const-string v4, "early.txt"

    invoke-direct {v14, v15, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    if-nez v12, :cond_c

    .line 1095
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-virtual {v14}, Ljava/io/File;->lastModified()J

    move-result-wide v21

    sub-long v23, v1, v18

    cmp-long v4, v21, v23

    if-ltz v4, :cond_c

    const v4, 0xf000

    invoke-static {v14, v4}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_b

    :cond_c
    const/4 v4, 0x0

    .line 1096
    :goto_b
    invoke-static {v13}, Lru/stalker/cop/GameFiles;->fatalAt(Ljava/lang/String;)I

    move-result v14

    if-gez v14, :cond_e

    invoke-static {v4}, Lru/stalker/cop/GameFiles;->fatalAt(Ljava/lang/String;)I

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

    .line 1097
    invoke-static {v11}, Lru/stalker/cop/CrashReporter;->reachedMenu(Ljava/io/File;)Z

    move-result v11

    if-eqz v11, :cond_f

    move/from16 v11, v20

    goto :goto_e

    :cond_f
    move/from16 v11, v17

    .line 1100
    :goto_e
    new-instance v14, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/cop/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v15

    invoke-virtual {v15}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v15

    move/from16 p3, v4

    const-string v4, "frame_trace.txt"

    invoke-direct {v14, v15, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1101
    invoke-virtual {v14}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_10

    invoke-virtual {v14}, Ljava/io/File;->lastModified()J

    move-result-wide v21

    sub-long v23, v1, v18

    cmp-long v4, v21, v23

    if-ltz v4, :cond_10

    const/high16 v4, 0x10000

    invoke-static {v14, v4}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_f

    :cond_10
    const/4 v4, 0x0

    .line 1102
    :goto_f
    invoke-static {v3, v1, v2}, Lru/stalker/cop/GameFiles;->tracedNote(Ljava/io/File;J)Ljava/lang/String;

    move-result-object v14

    .line 1108
    new-instance v15, Ljava/io/File;

    invoke-static {v3}, Lru/stalker/cop/GameFiles;->crashFile(Ljava/io/File;)Ljava/io/File;

    move-result-object v21

    move-object/from16 p4, v4

    invoke-virtual/range {v21 .. v21}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    move/from16 v21, v7

    const-string v7, "status.txt"

    invoke-direct {v15, v4, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1109
    invoke-virtual {v15}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_11

    invoke-virtual {v15}, Ljava/io/File;->lastModified()J

    move-result-wide v22

    sub-long v18, v1, v18

    cmp-long v4, v22, v18

    if-ltz v4, :cond_11

    const/16 v4, 0x100

    invoke-static {v15, v4}, Lru/stalker/cop/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v4

    goto :goto_10

    :cond_11
    const/4 v4, 0x0

    :goto_10
    if-eqz v4, :cond_15

    .line 1113
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    const-string v15, "\\s+"

    invoke-virtual {v7, v15}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 1114
    array-length v15, v7

    move-object/from16 v18, v4

    const/4 v4, 0x2

    if-lt v15, v4, :cond_12

    const-string v4, "stall"

    aget-object v15, v7, v17

    invoke-virtual {v4, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_12

    .line 1115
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

    .line 1119
    invoke-static {v13}, Lru/stalker/cop/LauncherActivity;->endedStalled(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_14

    invoke-static/range {p4 .. p4}, Lru/stalker/cop/LauncherActivity;->endedStalled(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_13

    goto :goto_12

    .line 1122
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

    .line 1123
    const-string v7, "no_log"

    goto :goto_14

    :cond_1a
    if-nez v11, :cond_1b

    const-string v7, "no_menu"

    goto :goto_14

    :cond_1b
    const-string v7, "ok"

    .line 1127
    :goto_14
    iget-object v8, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0, v8, v7, v3}, Lru/stalker/cop/CrashReporter;->base(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v21, :cond_1c

    .line 1128
    :try_start_7
    const-string v11, "closed_by_user"

    move/from16 v12, v20

    invoke-virtual {v8, v11, v12}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_1

    .line 1130
    :catch_1
    :cond_1c
    :try_start_8
    iget-object v11, v0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v12, "launched_ver"

    const/4 v14, 0x0

    invoke-interface {v11, v12, v14}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_1d

    .line 1131
    const-string v12, "session_version"

    invoke-virtual {v8, v12, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1d
    if-eqz v10, :cond_1e

    .line 1132
    invoke-virtual {v8, v4, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1e
    if-eqz v13, :cond_1f

    .line 1133
    const-string v4, "log_tail"

    invoke-virtual {v8, v4, v13}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_1f
    if-eqz v5, :cond_20

    .line 1134
    const-string v4, "exit_info"

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_20
    if-eqz v6, :cond_21

    .line 1135
    const-string v4, "tombstone"

    invoke-virtual {v8, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_21
    if-eqz v18, :cond_22

    .line 1136
    const-string v4, "status_line"

    invoke-virtual/range {v18 .. v18}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v8, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1137
    :cond_22
    invoke-static {v8, v3, v1, v2}, Lru/stalker/cop/LauncherActivity;->attachSideLogs(Lorg/json/JSONObject;Ljava/io/File;J)V

    .line 1138
    const-string v3, "session_sec"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    sub-long/2addr v4, v1

    const-wide/16 v1, 0x3e8

    div-long/2addr v4, v1

    invoke-virtual {v8, v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_2

    .line 1140
    :catch_2
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda88;

    invoke-direct {v1, v0, v7, v9}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda88;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;Z)V

    invoke-static {v0, v8, v1}, Lru/stalker/cop/CrashReporter;->send(Landroid/content/Context;Lorg/json/JSONObject;Lru/stalker/cop/CrashReporter$Result;)V

    return-void
.end method

.method synthetic lambda$shopPacksBeforeStart$57$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/ShopPacks$Pack;)V
    .locals 3

    .line 2249
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    iget-object p1, p1, Lru/stalker/cop/ShopPacks$Pack;->title:Ljava/lang/String;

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

.method synthetic lambda$showBroadcastDialog$7$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/Broadcasts$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 403
    invoke-static {p0, p1, p2}, Lru/stalker/cop/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/cop/Broadcasts$Item;Z)V

    return-void
.end method

.method synthetic lambda$showBroadcastDialog$8$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/Broadcasts$Button;Lru/stalker/cop/Broadcasts$Item;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 408
    iget-object p1, p1, Lru/stalker/cop/Broadcasts$Button;->url:Ljava/lang/String;

    invoke-static {p0, p1}, Lru/stalker/cop/Broadcasts;->resolveUrl(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p3, 0x1

    goto :goto_0

    :cond_0
    const/4 p3, 0x0

    .line 409
    :goto_0
    invoke-static {p0, p2, p3}, Lru/stalker/cop/Broadcasts;->markClicked(Landroid/content/Context;Lru/stalker/cop/Broadcasts$Item;Z)V

    if-eqz p1, :cond_1

    .line 410
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->openUrl(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$showCoopEnded$70$ru-stalker-cop-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2684
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    invoke-virtual {p1}, Lru/stalker/cop/SocialPage;->openCoop()V

    :cond_0
    return-void
.end method

.method synthetic lambda$showFirstLaunchGuide$80$ru-stalker-cop-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2988
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "setup_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2989
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$showFirstLaunchGuide$81$ru-stalker-cop-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2992
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "setup_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2993
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->downloadPage:Landroid/view/View;

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->showPage(Landroid/view/View;)V

    .line 2994
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->askDir()V

    return-void
.end method

.method synthetic lambda$showLowRamGuide$82$ru-stalker-cop-LauncherActivity(Landroid/content/DialogInterface;I)V
    .locals 1

    .line 3010
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "low_ram_guide_seen"

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 3011
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->play()V

    return-void
.end method

.method synthetic lambda$showMovedNotice$17$ru-stalker-cop-LauncherActivity(Landroid/content/Intent;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 609
    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method synthetic lambda$showPage$58$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 2290
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mainExtras:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$showPlace$50$ru-stalker-cop-LauncherActivity([Ljava/lang/String;)V
    .locals 2

    .line 2088
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->place:Landroid/widget/TextView;

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2089
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    iget-object v0, v0, Lru/stalker/cop/CopHome$Hud;->sub:Landroid/widget/TextView;

    const/4 v1, 0x1

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2090
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->pda:Lru/stalker/cop/CopHome$Hud;

    iget-object p1, p1, Lru/stalker/cop/CopHome$Hud;->place:Landroid/widget/TextView;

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

.method synthetic lambda$showStaticLightNotice$68$ru-stalker-cop-LauncherActivity(Ljava/io/File;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2648
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 2649
    const-string p3, "renderer"

    const-string v0, "renderer_r3"

    invoke-interface {p2, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2650
    invoke-static {p0, p1, p2}, Lru/stalker/cop/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$10$ru-stalker-cop-LauncherActivity()V
    .locals 2

    .line 432
    const-string v0, "link.channel"

    const-string v1, "https://t.me/stalker_mobile_official"

    invoke-static {p0, v0, v1}, Lru/stalker/cop/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$9$ru-stalker-cop-LauncherActivity(Lru/stalker/cop/UpdateChecker$Info;)V
    .locals 0

    .line 431
    invoke-virtual {p1}, Lru/stalker/cop/UpdateChecker$Info;->downloadUrl()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startDirSearch$34$ru-stalker-cop-LauncherActivity(ZLjava/io/File;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 1540
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->dirSearching:Z

    .line 1541
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cop/LauncherActivity;->dirSearchedAt:J

    .line 1542
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_2

    if-eqz p1, :cond_0

    if-eqz p2, :cond_2

    .line 1543
    :cond_0
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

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

    .line 1544
    :cond_2
    iput-object p2, p0, Lru/stalker/cop/LauncherActivity;->foundDir:Ljava/io/File;

    if-eqz p2, :cond_3

    .line 1548
    invoke-static {p2}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result p1

    sget v0, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    if-lt p1, v0, :cond_3

    .line 1549
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "game_dir"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1550
    :cond_3
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_4

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    :cond_4
    if-eqz p2, :cond_5

    .line 1552
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    if-eqz p1, :cond_5

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_5

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    invoke-virtual {p1}, Lru/stalker/cop/ShopPage;->onShow()V

    .line 1554
    :cond_5
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    if-eqz p1, :cond_6

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_6

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_6

    .line 1555
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    const/4 p2, 0x0

    .line 1556
    iput-object p2, p0, Lru/stalker/cop/LauncherActivity;->hubPendingPage:Ljava/lang/String;

    .line 1557
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->openHubPage(Ljava/lang/String;)V

    :cond_6
    return-void
.end method

.method synthetic lambda$startDirSearch$35$ru-stalker-cop-LauncherActivity(Z)V
    .locals 2

    .line 1537
    :try_start_0
    invoke-static {p0, p1}, Lru/stalker/cop/GameFiles;->findGameDir(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 1539
    :goto_0
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda76;

    invoke-direct {v1, p0, p1, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda76;-><init>(Lru/stalker/cop/LauncherActivity;ZLjava/io/File;)V

    invoke-virtual {p0, v1}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$startHelp$79$ru-stalker-cop-LauncherActivity(Ljava/lang/String;)V
    .locals 0

    .line 2889
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->startHelp(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$updateFound$66$ru-stalker-cop-LauncherActivity(ILandroid/widget/TextView;ZLjava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 2470
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_3

    iget v0, p0, Lru/stalker/cop/LauncherActivity;->fileCheckNumber:I

    if-ne p1, v0, :cond_3

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->dlFound:Landroid/widget/TextView;

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 2471
    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const/4 p3, 0x0

    const-string v0, "game_dir"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 2472
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-virtual {p4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 2473
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->isDestroyed()Z

    move-result p1

    if-nez p1, :cond_1

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    .line 2475
    :cond_1
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->dlFound:Landroid/widget/TextView;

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

.method synthetic lambda$updateFound$67$ru-stalker-cop-LauncherActivity(Ljava/io/File;ILandroid/widget/TextView;)V
    .locals 10

    .line 0
    const/4 v0, 0x1

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 2447
    invoke-static {p1}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v3

    sget v4, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    if-lt v3, v4, :cond_0

    invoke-static {p1}, Lru/stalker/cop/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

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

    .line 2448
    :cond_1
    invoke-static {p0, v2}, Lru/stalker/cop/GameFiles;->findGameDir(Landroid/content/Context;Z)Ljava/io/File;

    move-result-object v4

    :goto_1
    if-eqz p1, :cond_2

    .line 2449
    invoke-static {p1}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v5

    invoke-static {v4}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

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

    .line 2451
    :cond_3
    invoke-static {v5}, Lru/stalker/cop/GameFiles;->restoreLevelsDb0(Ljava/io/File;)Ljava/lang/String;

    move-result-object v6

    :goto_3
    if-eqz v5, :cond_4

    .line 2453
    invoke-static {v5}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v7

    sget v8, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

    if-lt v7, v8, :cond_4

    move v7, v0

    goto :goto_4

    :cond_4
    move v7, v2

    :goto_4
    if-eqz v7, :cond_5

    if-nez v3, :cond_5

    .line 2454
    invoke-static {v5}, Lru/stalker/cop/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    :cond_5
    if-eqz v7, :cond_6

    if-nez v4, :cond_6

    goto :goto_5

    :cond_6
    move v0, v2

    :goto_5
    if-nez v5, :cond_7

    .line 2459
    invoke-static {}, Lru/stalker/cop/GameFiles;->storageRoot()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->downloadDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "\u0424\u0430\u0439\u043b\u043e\u0432 \u00ab\u0417\u043e\u0432\u0430 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb \u0432 \u043f\u0430\u043c\u044f\u0442\u0438 \u043d\u0435 \u043d\u0430\u0448\u043b\u0438. \u0415\u0441\u043b\u0438 \u0432\u044b \u0438\u0445 \u0443\u0436\u0435 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043b\u0438 \u2014 \u043d\u0443\u0436\u043d\u044b \u043f\u0430\u043f\u043a\u0438 resources, levels, localization \u0438 patches \u0432 \u043e\u0434\u043d\u043e\u0439 \u043f\u0430\u043f\u043a\u0435, \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 "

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

    .line 2462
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

    .line 2466
    :cond_9
    invoke-virtual {v5}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5}, Lru/stalker/cop/GameFiles;->lackSummary(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5}, Lru/stalker/cop/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v4

    sget v7, Lru/stalker/cop/GameFiles;->FULL_ARCHIVES:I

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

    .line 2469
    :goto_7
    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;

    move-object v1, p0

    move v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v7}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;-><init>(Lru/stalker/cop/LauncherActivity;ILandroid/widget/TextView;ZLjava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lru/stalker/cop/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 3

    .line 67
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/16 v0, 0x1269

    const/4 v1, -0x1

    if-ne p1, v0, :cond_0

    if-ne p2, v1, :cond_4

    if-eqz p3, :cond_4

    .line 69
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_4

    .line 70
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->installModZip(Landroid/net/Uri;)V

    return-void

    :cond_0
    const/16 v0, 0x1267

    if-ne p1, v0, :cond_2

    .line 73
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    if-eqz v0, :cond_2

    const/4 v2, 0x0

    .line 75
    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->pickCb:Ljava/util/function/Consumer;

    if-ne p2, v1, :cond_1

    if-eqz p3, :cond_1

    .line 76
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    :cond_1
    invoke-interface {v0, v2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_2
    const/16 v0, 0x1268

    if-ne p1, v0, :cond_4

    if-ne p2, v1, :cond_3

    if-eqz p3, :cond_3

    .line 80
    const-string p1, "load"

    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_3

    iget-object p2, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz p2, :cond_3

    const/4 p2, 0x0

    .line 81
    iput-boolean p2, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    .line 82
    invoke-virtual {p3, p1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "-start server("

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/single/alife/load) client(localhost)"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 83
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->play()V

    return-void

    .line 84
    :cond_3
    iget-boolean p1, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    if-eqz p1, :cond_4

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->finish()V

    :cond_4
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 714
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 715
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    invoke-virtual {v0}, Lru/stalker/cop/ShopPage;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->closeShop()V

    return-void

    .line 718
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    .line 719
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cop/SocialPage;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->backToMain()V

    return-void

    .line 722
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mpPage:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    .line 723
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mpUi:Lru/stalker/cop/MpLobby;

    invoke-virtual {v0}, Lru/stalker/cop/MpLobby;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->backToMain()V

    return-void

    .line 726
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->modsPage:Landroid/view/View;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    .line 727
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->modsUi:Lru/stalker/cop/ModsPage;

    invoke-virtual {v0}, Lru/stalker/cop/ModsPage;->back()Z

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->backToMain()V

    return-void

    .line 730
    :cond_3
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez v0, :cond_5

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->hubReturn()Z

    move-result v0

    if-eqz v0, :cond_5

    :cond_4
    return-void

    .line 731
    :cond_5
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_6

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->backToMain()V

    return-void

    .line 732
    :cond_6
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 191
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/4 v0, 0x1

    .line 194
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    .line 195
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "hub"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 196
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    if-nez p1, :cond_1

    .line 197
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "page"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "autoplay"

    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    .line 198
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "coop_ended"

    invoke-virtual {v1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v4, "mp"

    invoke-virtual {v1, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    .line 201
    :cond_0
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "hub_game"

    const-string v1, "cop"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 202
    :try_start_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    const-string v0, "ru.stalker.hub.HubActivity"

    invoke-virtual {p1, p0, v0}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0x34000000

    .line 203
    invoke-virtual {p1, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 202
    invoke-virtual {p0, p1}, Lru/stalker/cop/LauncherActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 204
    :catch_0
    invoke-super {p0}, Landroid/app/Activity;->finish()V

    return-void

    :cond_1
    :goto_0
    if-eqz p1, :cond_2

    .line 213
    const-string v1, "autoplay_intent_used"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v0

    goto :goto_1

    :cond_2
    move v1, v2

    :goto_1
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->autoplayIntentUsed:Z

    if-eqz p1, :cond_3

    .line 215
    const-string v1, "hub_armed"

    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    :cond_3
    if-eqz p1, :cond_4

    .line 216
    const-string v1, "autoplay_pending"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 217
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    .line 218
    const-string v1, "autoplay_args"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/cop/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 219
    const-string v1, "autoplay_coop"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 221
    :cond_4
    const-string v1, "launcher_cop"

    const/4 v3, 0x4

    invoke-virtual {p0, v1, v3}, Lru/stalker/cop/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    .line 222
    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda67;

    invoke-direct {v1, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda67;-><init>(Lru/stalker/cop/LauncherActivity;)V

    new-instance v3, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda68;

    invoke-direct {v3, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda68;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-static {p0, v1, v3}, Lru/stalker/cop/CloudSaves;->attach(Landroid/app/Activity;Lru/stalker/cop/CloudSaves$Dialogs;Ljava/util/function/BooleanSupplier;)V

    .line 223
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->migrateFpsUnlimited(Landroid/content/SharedPreferences;)V

    .line 224
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->migrateGlStrictOff(Landroid/content/SharedPreferences;)V

    .line 225
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->restoreOwnGunslinger()V

    .line 226
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "gunslinger_mode"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    .line 227
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v3, "coc_mode"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lru/stalker/cop/CocFiles;->chosen:Z

    .line 228
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->buildUi()Landroid/view/View;

    move-result-object v1

    invoke-virtual {p0, v1}, Lru/stalker/cop/LauncherActivity;->setContentView(Landroid/view/View;)V

    .line 229
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->hideBars()V

    .line 230
    invoke-static {p0}, Lru/stalker/cop/CrashReporter;->flushPending(Landroid/content/Context;)V

    .line 231
    new-instance v1, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda69;

    invoke-direct {v3, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda69;-><init>(Lru/stalker/cop/LauncherActivity;)V

    const-string v4, "gpu-probe"

    invoke-direct {v1, v3, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 232
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/cop/CrashReporter;->consentAsked(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-nez v1, :cond_5

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    new-instance v3, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda70;

    invoke-direct {v3, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda70;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    goto :goto_2

    .line 233
    :cond_5
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    new-instance v3, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda71;

    invoke-direct {v3, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda71;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v1, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 234
    :goto_2
    invoke-static {p0}, Lru/stalker/cop/UpdateChecker;->schedule(Landroid/content/Context;)V

    .line 235
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    if-eqz v1, :cond_6

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v3, "show_update"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_3

    :cond_6
    move v0, v2

    :goto_3
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->forceUpdateDialog:Z

    if-nez p1, :cond_7

    .line 238
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->resumeRunningGame()V

    :cond_7
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    .line 263
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 264
    const-string v1, "help_id"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    if-lez v2, :cond_0

    .line 265
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 266
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 267
    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->answerHelp(I)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 270
    const-string v1, "help_room"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 272
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 273
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 274
    iput-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    const/4 p1, 0x0

    .line 275
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 276
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 277
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda101;

    invoke-direct {v0, p0, v2}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda101;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v1, 0x384

    invoke-virtual {p1, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_1
    if-eqz p1, :cond_2

    .line 280
    const-string v1, "coop_ended"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 281
    invoke-virtual {p1, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 282
    invoke-virtual {p1, v1}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 283
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    new-instance v1, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda102;

    invoke-direct {v1, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda102;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v2, 0x258

    invoke-virtual {p1, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 286
    :cond_2
    invoke-direct {p0, p1}, Lru/stalker/cop/LauncherActivity;->startTestDownload(Landroid/content/Intent;)V

    if-eqz p1, :cond_3

    .line 287
    const-string v1, "show_update"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    .line 288
    iput-boolean p1, p0, Lru/stalker/cop/LauncherActivity;->forceUpdateDialog:Z

    return-void

    .line 291
    :cond_3
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->resumeRunningGame()V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 583
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 584
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 585
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 586
    invoke-static {}, Lru/stalker/cop/SocialApi;->stopPresence()V

    .line 587
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cop/SocialPage;->onHide()V

    :cond_0
    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 0

    .line 1405
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    return-void
.end method

.method protected onResume()V
    .locals 8

    .line 458
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 459
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->checkShopPacks()V

    .line 462
    :cond_0
    const-string v0, "launcher_cop"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/cop/LauncherActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    .line 463
    invoke-static {p0}, Lru/stalker/cop/UpdateChecker;->schedule(Landroid/content/Context;)V

    .line 464
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->hideBars()V

    .line 466
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->handedOff:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 467
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->handedOff:Z

    .line 468
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    .line 469
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->restoreOwnGunslinger()V

    .line 470
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const-string v2, ""

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 471
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->statusText:Landroid/widget/TextView;

    const v2, -0x131c38

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 472
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->hubReturn()Z

    .line 474
    :cond_1
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v3, "help_room"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 476
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 477
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 478
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    .line 479
    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 480
    iput-object v2, p0, Lru/stalker/cop/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 481
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    new-instance v4, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda45;

    invoke-direct {v4, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda45;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    const-wide/16 v5, 0x384

    invoke-virtual {v3, v4, v5, v6}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 483
    :cond_2
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-wide/16 v3, 0x258

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "coop_ended"

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 484
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 485
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 486
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v5

    invoke-virtual {v5}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v5

    new-instance v6, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda46;

    invoke-direct {v6, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda46;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {v5, v6, v3, v4}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 489
    :cond_3
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_4

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "dogon_topup"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 490
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 491
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v5, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda47;

    invoke-direct {v5, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda47;-><init>(Lru/stalker/cop/LauncherActivity;)V

    const-wide/16 v6, 0x2bc

    invoke-virtual {v0, v5, v6, v7}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 496
    :cond_4
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v5, "open_shop"

    invoke-virtual {v0, v5, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-static {}, Lru/stalker/cop/ShopApi;->devDevice()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 497
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 498
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v5, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda48;

    invoke-direct {v5, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda48;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v0, v5, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 501
    :cond_5
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    const/4 v3, 0x1

    if-nez v0, :cond_6

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "moved_to_unified"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_6

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "moved_notice_shown"

    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_6

    .line 502
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 503
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v4, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda49;

    invoke-direct {v4, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda49;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 505
    :cond_6
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "page"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    .line 506
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 507
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 508
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "sub"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/cop/LauncherActivity;->hubSub:Ljava/lang/String;

    .line 509
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4, v5}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 511
    iget-object v4, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v4, :cond_7

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/view/View;->setAlpha(F)V

    .line 512
    :cond_7
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getWindow()Landroid/view/Window;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v4

    new-instance v5, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda50;

    invoke-direct {v5, p0, v0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda50;-><init>(Lru/stalker/cop/LauncherActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 514
    :cond_8
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "help_id"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_9

    .line 515
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 516
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 517
    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->answerHelp(I)V

    .line 519
    :cond_9
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_11

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "autoplay"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->autoplayIntentUsed:Z

    if-nez v0, :cond_11

    .line 520
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 521
    iput-boolean v3, p0, Lru/stalker/cop/LauncherActivity;->autoplayIntentUsed:Z

    .line 522
    iput-boolean v3, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    .line 523
    invoke-static {}, Lru/stalker/cop/ShopApi;->devDevice()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "args_extra"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_a
    move-object v0, v2

    :goto_0
    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->testArgs:Ljava/lang/String;

    .line 524
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "coop_role"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_b

    move-object v0, v2

    goto :goto_1

    :cond_b
    new-instance v0, Landroid/os/Bundle;

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    :goto_1
    iput-object v0, p0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    .line 526
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "coop_social"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 527
    invoke-static {}, Lru/stalker/cop/ShopApi;->devDevice()Z

    move-result v5

    if-eqz v5, :cond_c

    .line 528
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 529
    iput-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    .line 530
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v4

    const-string v5, "coop_nick"

    invoke-virtual {v4, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v0, v4}, Lru/stalker/cop/LauncherActivity;->coopSocialTest(Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    :cond_c
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "gunslinger"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    .line 534
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    .line 535
    sget-boolean v0, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    if-eqz v0, :cond_d

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0, v1}, Lru/stalker/cop/CocFiles;->choose(Landroid/content/SharedPreferences;Z)V

    .line 536
    :cond_d
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v4, "gunslinger_mode"

    sget-boolean v5, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 538
    :cond_e
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "coc"

    invoke-virtual {v0, v4}, Landroid/content/Intent;->hasExtra(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v5

    invoke-virtual {v5, v4, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v4

    invoke-static {v0, v4}, Lru/stalker/cop/CocFiles;->choose(Landroid/content/SharedPreferences;Z)V

    .line 539
    :cond_f
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v4, "render_height"

    invoke-virtual {v0, v4, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_10

    .line 540
    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v4, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 541
    :cond_10
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "launched_at"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 543
    :cond_11
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->hubStatus:Landroid/widget/TextView;

    if-nez v0, :cond_12

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->hubLaunchScreen()V

    .line 544
    :cond_12
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cop/LauncherActivity;->startTestDownload(Landroid/content/Intent;)V

    .line 545
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refresh()V

    .line 546
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->reportLastRun()V

    .line 547
    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda51;

    invoke-direct {v0, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda51;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-static {p0, v0}, Lru/stalker/cop/UpdateChecker;->checkAsync(Landroid/content/Context;Lru/stalker/cop/UpdateChecker$Result;)V

    .line 551
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 552
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 553
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 554
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->ticker:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->onlinePoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 555
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    if-eqz v0, :cond_13

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_13

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->shopUi:Lru/stalker/cop/ShopPage;

    invoke-virtual {v0}, Lru/stalker/cop/ShopPage;->onResume()V

    .line 556
    :cond_13
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_14

    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refreshShopTile()V

    .line 557
    :cond_14
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    if-eqz v0, :cond_17

    .line 558
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->socialHostDir()Ljava/io/File;

    move-result-object v0

    invoke-static {p0, v0}, Lru/stalker/cop/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 561
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    if-eqz v0, :cond_15

    sget-object v0, Lru/stalker/cop/SocialApi;->statsFile:Ljava/io/File;

    if-nez v0, :cond_15

    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    iget-object v4, p0, Lru/stalker/cop/LauncherActivity;->gameDir:Ljava/io/File;

    invoke-static {v4}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    const-string v5, "shop"

    invoke-direct {v1, v4, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v4, "stats.json"

    invoke-direct {v0, v1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lru/stalker/cop/SocialApi;->statsFile:Ljava/io/File;

    .line 562
    :cond_15
    const-string v0, "launcher"

    invoke-static {v0, v2}, Lru/stalker/cop/SocialApi;->startPresence(Ljava/lang/String;Lru/stalker/cop/SocialApi$LevelSource;)V

    .line 563
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->gameProcessAlive()Z

    move-result v0

    invoke-static {p0, v0}, Lru/stalker/cop/CoopLog;->recover(Landroid/content/Context;Z)V

    .line 564
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialPage:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_16

    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cop/SocialPage;->onShow()V

    goto :goto_2

    .line 565
    :cond_16
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->socialUi:Lru/stalker/cop/SocialPage;

    invoke-virtual {v0}, Lru/stalker/cop/SocialPage;->pollBadge()V

    .line 569
    :cond_17
    :goto_2
    iget-wide v0, p0, Lru/stalker/cop/LauncherActivity;->me404At:J

    const-wide/16 v4, 0x0

    cmp-long v0, v0, v4

    if-eqz v0, :cond_18

    sget-wide v0, Lru/stalker/cop/SocialApi;->profileChangedAt:J

    iget-wide v4, p0, Lru/stalker/cop/LauncherActivity;->me404At:J

    cmp-long v0, v0, v4

    if-gtz v0, :cond_18

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v4, p0, Lru/stalker/cop/LauncherActivity;->me404At:J

    sub-long/2addr v0, v4

    const-wide/32 v4, 0x927c0

    cmp-long v0, v0, v4

    if-lez v0, :cond_19

    :cond_18
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->refreshGoogle()V

    .line 570
    :cond_19
    invoke-direct {p0}, Lru/stalker/cop/LauncherActivity;->applyRemoteTexts()V

    .line 571
    new-instance v0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda52;

    invoke-direct {v0, p0}, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda52;-><init>(Lru/stalker/cop/LauncherActivity;)V

    invoke-static {p0, v0}, Lru/stalker/cop/RemoteConfig;->refreshAsync(Landroid/content/Context;Ljava/lang/Runnable;)V

    .line 573
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->walletTouched:Z

    if-nez v0, :cond_1a

    .line 574
    iput-boolean v3, p0, Lru/stalker/cop/LauncherActivity;->walletTouched:Z

    .line 575
    invoke-static {p0}, Lru/stalker/cop/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "wallet "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "StalkerShop"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a
    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 171
    invoke-super {p0, p1}, Landroid/app/Activity;->onSaveInstanceState(Landroid/os/Bundle;)V

    .line 172
    const-string v0, "autoplay_intent_used"

    iget-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->autoplayIntentUsed:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 173
    const-string v0, "hub_armed"

    iget-boolean v1, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 174
    iget-boolean v0, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    if-eqz v0, :cond_0

    .line 175
    const-string v0, "autoplay_pending"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 176
    const-string v0, "autoplay_args"

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity;->testArgs:Ljava/lang/String;

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 177
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity;->coopExtras:Landroid/os/Bundle;

    if-eqz v0, :cond_0

    const-string v1, "autoplay_coop"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_0
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 705
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_2

    .line 706
    iget-boolean p1, p0, Lru/stalker/cop/LauncherActivity;->hubMode:Z

    if-eqz p1, :cond_2

    iget-boolean p1, p0, Lru/stalker/cop/LauncherActivity;->hubArmed:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->mainPage:Landroid/view/View;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lru/stalker/cop/LauncherActivity;->starting:Z

    if-nez p1, :cond_2

    iget-boolean p1, p0, Lru/stalker/cop/LauncherActivity;->autoplay:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->launchGuide:Landroid/app/AlertDialog;

    if-eqz p1, :cond_0

    .line 707
    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_2

    :cond_0
    iget-object p1, p0, Lru/stalker/cop/LauncherActivity;->downloadPage:Landroid/view/View;

    if-eqz p1, :cond_1

    .line 708
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_2

    :cond_1
    iget-boolean p1, p0, Lru/stalker/cop/LauncherActivity;->autoplayPosted:Z

    if-nez p1, :cond_2

    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean p1, p1, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez p1, :cond_2

    .line 709
    invoke-virtual {p0}, Lru/stalker/cop/LauncherActivity;->finish()V

    :cond_2
    return-void
.end method
