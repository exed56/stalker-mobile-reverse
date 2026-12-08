.class final Lru/stalker/soc/ShopPage;
.super Ljava/lang/Object;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/ShopPage$Item;,
        Lru/stalker/soc/ShopPage$Host;,
        Lru/stalker/soc/ShopPage$TokenDrawable;,
        Lru/stalker/soc/ShopPage$BalanceChip;,
        Lru/stalker/soc/ShopPage$GiftBanner;,
        Lru/stalker/soc/ShopPage$Grid;,
        Lru/stalker/soc/ShopPage$GiftItem;,
        Lru/stalker/soc/ShopPage$GiftSender;,
        Lru/stalker/soc/ShopPage$Stage;,
        Lru/stalker/soc/ShopPage$MercTab;,
        Lru/stalker/soc/ShopPage$CatTab;,
        Lru/stalker/soc/ShopPage$Card;,
        Lru/stalker/soc/ShopPage$DetailBg;,
        Lru/stalker/soc/ShopPage$Stats;,
        Lru/stalker/soc/ShopPage$CenteredImageSpan;,
        Lru/stalker/soc/ShopPage$CheckDrawable;,
        Lru/stalker/soc/ShopPage$PackTile;,
        Lru/stalker/soc/ShopPage$Row;
    }
.end annotation


# static fields
.field private static final BAD:I = -0x1a9fb6

.field static final CATS:[Ljava/lang/String;

.field private static final CAT_ADDON:I = 0x6

.field private static final CAT_AMMO:I = 0x1

.field private static final CAT_ARMOR:I = 0x2

.field private static final CAT_ART:I = 0x7

.field private static final CAT_FOOD:I = 0x4

.field private static final CAT_GEAR:I = 0x8

.field private static final CAT_ICON:[Ljava/lang/String;

.field private static final CAT_MED:I = 0x3

.field private static final CAT_NADE:I = 0x5

.field private static final CAT_PARTS:I = 0x9

.field private static final CAT_SUB:[Ljava/lang/String;

.field private static final CAT_WEAPON:I = 0x0

.field private static final GOOD:I = -0x7936a6

.field private static final HISTORY_GAMES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field static final NS:Z

.field private static final NS_MAG:Ljava/util/regex/Pattern;

.field private static final NS_NAMES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PACKS:[[I

.field private static final PAGE_HOME:I = 0x1

.field private static final PAGE_KITS:I = 0x2

.field private static final PAGE_NONE:I = 0x0

.field private static final PAGE_SERVICES:I = 0x3

.field private static final SECTION_CATS:[[Ljava/lang/String;

.field private static final TAB_BAGS:I = -0x5

.field private static final TAB_HOME:I = -0x1

.field private static final TAB_KITS:I = -0x2

.field private static final TAB_MERCS:I = -0x4

.field private static final TAB_SERVICES:I = -0x3

.field static final TIER_COLOR:[I

.field private static final TIER_GLOW:[F

.field static final TIER_NAME:[Ljava/lang/String;

.field private static final WEAPON_SUBS:[Ljava/lang/String;

.field static coinArt:Landroid/graphics/Bitmap;


# instance fields
.field private final anim:Landroid/animation/ValueAnimator;

.field private final animated:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Card;",
            ">;"
        }
    .end annotation
.end field

.field private armory:Lru/stalker/soc/Armory;

.field private armoryAuto:Z

.field private atlasLoaded:Z

.field private awaitTopupUntil:J

.field private final bagDefs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[I>;"
        }
    .end annotation
.end field

.field private bagKg:I

.field private final bagNames:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private balance:J

.field private final balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

.field private bundleOff:I

.field private busy:Z

.field private final bySection:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;"
        }
    .end annotation
.end field

.field private cat:I

.field private cheapFirst:Z

.field private final chipRow:Landroid/widget/LinearLayout;

.field private final chipScroll:Landroid/widget/HorizontalScrollView;

.field private final chips:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field private final clip:Landroid/graphics/Path;

.field private final ctx:Landroid/content/Context;

.field private customBonus:[[I

.field private customMax:I

.field private customMin:I

.field private demo:Z

.field private final detailLayer:Landroid/widget/FrameLayout;

.field private detailStage:Lru/stalker/soc/ShopPage$Stage;

.field private dlPacks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPacks$Pack;",
            ">;"
        }
    .end annotation
.end field

.field private final emptyText:Landroid/widget/TextView;

.field private final filtersRow:Landroid/view/View;

.field private final giftBanner:Lru/stalker/soc/ShopPage$GiftBanner;

.field private giftNick:Ljava/lang/String;

.field private gifter:Lru/stalker/soc/ShopPage$GiftSender;

.field private final grid:Lru/stalker/soc/ShopPage$Grid;

.field private final gridArea:Landroid/view/View;

.field private final gridScroll:Landroid/widget/ScrollView;

.field private hitSection:Ljava/lang/String;

.field private final home:Lru/stalker/soc/ShopHome;

.field private final host:Lru/stalker/soc/ShopPage$Host;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;"
        }
    .end annotation
.end field

.field private final kits:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopHome$Offer;",
            ">;"
        }
    .end annotation
.end field

.field private loadedStamp:Ljava/lang/String;

.field private final maxCache:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Float;",
            ">;"
        }
    .end annotation
.end field

.field private final mercPanel:Lru/stalker/soc/MercPanel;

.field private mercShown:Z

.field private mercTab:Lru/stalker/soc/ShopPage$MercTab;

.field private packBusy:Z

.field private packCards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;"
        }
    .end annotation
.end field

.field private packs:[[I

.field private page:I

.field private final pageArea:Landroid/widget/FrameLayout;

.field private final paint:Landroid/graphics/Paint;

.field private payNote:Ljava/lang/String;

.field private payReady:Z

.field private final peace:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopHome$Offer;",
            ">;"
        }
    .end annotation
.end field

.field private pendingBuy:Lru/stalker/soc/ShopPage$Item;

.field private pendingQty:I

.field private pendingSection:Ljava/lang/String;

.field private phase:F

.field private final popMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final popular:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private promos:Lorg/json/JSONArray;

.field private final rf:Landroid/graphics/RectF;

.field private final root:Landroid/widget/FrameLayout;

.field private serverLoadedAt:J

.field private serverPrices:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "[I>;"
        }
    .end annotation
.end field

.field private final services:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopHome$Offer;",
            ">;"
        }
    .end annotation
.end field

.field private shown:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;"
        }
    .end annotation
.end field

.field private final sortChip:Landroid/widget/TextView;

.field private sub:I

.field private final subtitle:Landroid/widget/TextView;

.field private final tabList:Landroid/widget/LinearLayout;

.field private final tabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$CatTab;",
            ">;"
        }
    .end annotation
.end field

.field private final title:Landroid/widget/TextView;

.field private final toast:Landroid/widget/TextView;

.field private final togetherMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field private final topupLayer:Landroid/widget/FrameLayout;

.field private final topupPoll:Ljava/lang/Runnable;

.field private topupUi:Ljava/lang/String;

.field private topupWeb:Lru/stalker/soc/TopupWeb;

.field private topupWebOffUntil:J

.field private final ui:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$0aeNoecZJTuOzAC_csYam6NLDAQ(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->showMercs()V

    return-void
.end method

.method public static synthetic $r8$lambda$QpgBE5tdgyJA2EaeofIHuGN1P2g(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeDetail()V

    return-void
.end method

.method public static synthetic $r8$lambda$bbZ7jmflehhKKcSGznTM4QWJyac(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetawaitTopupUntil(Lru/stalker/soc/ShopPage;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/soc/ShopPage;->awaitTopupUntil:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetbagKg(Lru/stalker/soc/ShopPage;)I
    .locals 0

    iget p0, p0, Lru/stalker/soc/ShopPage;->bagKg:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetbalance(Lru/stalker/soc/ShopPage;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/soc/ShopPage;->balance:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetbalanceChip(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$BalanceChip;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetbundleOff(Lru/stalker/soc/ShopPage;)I
    .locals 0

    iget p0, p0, Lru/stalker/soc/ShopPage;->bundleOff:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetbySection(Lru/stalker/soc/ShopPage;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->bySection:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetclip(Lru/stalker/soc/ShopPage;)Landroid/graphics/Path;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->clip:Landroid/graphics/Path;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetctx(Lru/stalker/soc/ShopPage;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetdemo(Lru/stalker/soc/ShopPage;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/ShopPage;->demo:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetgiftNick(Lru/stalker/soc/ShopPage;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->giftNick:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethitSection(Lru/stalker/soc/ShopPage;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->hitSection:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Host;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetio(Lru/stalker/soc/ShopPage;)Ljava/util/concurrent/ExecutorService;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetkits(Lru/stalker/soc/ShopPage;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->kits:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmercPanel(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/MercPanel;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpacks(Lru/stalker/soc/ShopPage;)[[I
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->packs:[[I

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpaint(Lru/stalker/soc/ShopPage;)Landroid/graphics/Paint;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpayNote(Lru/stalker/soc/ShopPage;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->payNote:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpeace(Lru/stalker/soc/ShopPage;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->peace:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpendingBuy(Lru/stalker/soc/ShopPage;)Lru/stalker/soc/ShopPage$Item;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->pendingBuy:Lru/stalker/soc/ShopPage$Item;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpendingQty(Lru/stalker/soc/ShopPage;)I
    .locals 0

    iget p0, p0, Lru/stalker/soc/ShopPage;->pendingQty:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetphase(Lru/stalker/soc/ShopPage;)F
    .locals 0

    iget p0, p0, Lru/stalker/soc/ShopPage;->phase:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpopMap(Lru/stalker/soc/ShopPage;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->popMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpopular(Lru/stalker/soc/ShopPage;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->popular:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpromos(Lru/stalker/soc/ShopPage;)Lorg/json/JSONArray;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->promos:Lorg/json/JSONArray;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrf(Lru/stalker/soc/ShopPage;)Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetroot(Lru/stalker/soc/ShopPage;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->root:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetserverPrices(Lru/stalker/soc/ShopPage;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->serverPrices:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetservices(Lru/stalker/soc/ShopPage;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->services:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lru/stalker/soc/ShopPage;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->shown:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgettogetherMap(Lru/stalker/soc/ShopPage;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->togetherMap:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/soc/ShopPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputbalance(Lru/stalker/soc/ShopPage;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/soc/ShopPage;->balance:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpendingBuy(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopPage$Item;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/soc/ShopPage;->pendingBuy:Lru/stalker/soc/ShopPage$Item;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputpendingQty(Lru/stalker/soc/ShopPage;I)V
    .locals 0

    iput p1, p0, Lru/stalker/soc/ShopPage;->pendingQty:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtopupWeb(Lru/stalker/soc/ShopPage;Lru/stalker/soc/TopupWeb;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/soc/ShopPage;->topupWeb:Lru/stalker/soc/TopupWeb;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputtopupWebOffUntil(Lru/stalker/soc/ShopPage;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/soc/ShopPage;->topupWebOffUntil:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mbagItems(Lru/stalker/soc/ShopPage;)Ljava/util/List;
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->bagItems()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mbuy(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/soc/ShopPage;->buy(Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbuyBundle(Lru/stalker/soc/ShopPage;Ljava/util/List;[IILandroid/widget/TextView;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lru/stalker/soc/ShopPage;->buyBundle(Ljava/util/List;[IILandroid/widget/TextView;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseArmory(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeArmory()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseTopup(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeTopup()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdrawItem(Lru/stalker/soc/ShopPage;Landroid/graphics/Canvas;Lru/stalker/soc/ShopPage$Item;FFFFFFZ)V
    .locals 0

    invoke-direct/range {p0 .. p9}, Lru/stalker/soc/ShopPage;->drawItem(Landroid/graphics/Canvas;Lru/stalker/soc/ShopPage$Item;FFFFFFZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdropTopupWeb(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->dropTopupWeb()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfresh(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->fresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mnsBags(Lru/stalker/soc/ShopPage;)Ljava/util/List;
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->nsBags()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mofferItem(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopHome$Offer;)Lru/stalker/soc/ShopPage$Item;
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->offerItem(Lru/stalker/soc/ShopHome$Offer;)Lru/stalker/soc/ShopPage$Item;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mopenArmoryCat(Lru/stalker/soc/ShopPage;I)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenCustom(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openCustom()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenDetail(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopPage$Item;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->openDetail(Lru/stalker/soc/ShopPage$Item;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenOfferDetail(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopHome$Offer;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->openOfferDetail(Lru/stalker/soc/ShopHome$Offer;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenTopup(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpackToGet(Lru/stalker/soc/ShopPage;Ljava/lang/String;)Lru/stalker/soc/ShopPacks$Pack;
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->packToGet(Ljava/lang/String;)Lru/stalker/soc/ShopPacks$Pack;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpx(Lru/stalker/soc/ShopPage;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrefreshWallet(Lru/stalker/soc/ShopPage;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->refreshWallet(Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrows(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopPage$Item;)Ljava/util/List;
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->rows(Lru/stalker/soc/ShopPage$Item;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mrubFor(Lru/stalker/soc/ShopPage;J)I
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ShopPage;->rubFor(J)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mshowHistory(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->showHistory()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowMercs(Lru/stalker/soc/ShopPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->showMercs()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowPage(Lru/stalker/soc/ShopPage;I)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->showPage(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowToast(Lru/stalker/soc/ShopPage;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msp(Lru/stalker/soc/ShopPage;F)F
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->sp(F)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mtopup(Lru/stalker/soc/ShopPage;Ljava/lang/String;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ShopPage;->topup(Ljava/lang/String;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetWEAPON_SUBS()[Ljava/lang/String;
    .locals 1

    sget-object v0, Lru/stalker/soc/ShopPage;->WEAPON_SUBS:[Ljava/lang/String;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smkind(Lru/stalker/soc/ShopPage$Item;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/soc/ShopPage;->kind(Lru/stalker/soc/ShopPage$Item;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 12

    .line 98
    const-string v8, "\u0421\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u0435"

    const-string v9, "\u0422\u0440\u043e\u0444\u0435\u0438"

    const-string v0, "\u041e\u0440\u0443\u0436\u0438\u0435"

    const-string v1, "\u041f\u0430\u0442\u0440\u043e\u043d\u044b"

    const-string v2, "\u0411\u0440\u043e\u043d\u044f"

    const-string v3, "\u041c\u0435\u0434\u0438\u0446\u0438\u043d\u0430"

    const-string v4, "\u0415\u0434\u0430"

    const-string v5, "\u0413\u0440\u0430\u043d\u0430\u0442\u044b"

    const-string v6, "\u041e\u0431\u0432\u0435\u0441\u044b"

    const-string v7, "\u0410\u0440\u0442\u0435\u0444\u0430\u043a\u0442\u044b"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/ShopPage;->CATS:[Ljava/lang/String;

    .line 99
    const-string v9, "detector_elite"

    const-string v10, "mutant_flesh_eye"

    const-string v1, "wpn_ak74"

    const-string v2, "ammo_5.45x39_fmj"

    const-string v3, "exo_outfit"

    const-string v4, "medkit"

    const-string v5, "conserva"

    const-string v6, "grenade_f1"

    const-string v7, "wpn_addon_scope"

    const-string v8, "af_fireball"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/ShopPage;->CAT_ICON:[Ljava/lang/String;

    .line 101
    const-string v9, "\u0414\u0435\u0442\u0435\u043a\u0442\u043e\u0440\u044b, \u0444\u043e\u043d\u0430\u0440\u0438\u043a, \u0431\u0438\u043d\u043e\u043a\u043b\u044c"

    const-string v10, "\u0427\u0430\u0441\u0442\u0438 \u043c\u0443\u0442\u0430\u043d\u0442\u043e\u0432"

    const-string v1, "\u041e\u0442 \u043f\u0438\u0441\u0442\u043e\u043b\u0435\u0442\u0430 \u0434\u043e \u0433\u0430\u0443\u0441\u0441-\u043f\u0443\u0448\u043a\u0438"

    const-string v2, "\u041f\u0430\u0447\u043a\u0438 \u043f\u0430\u0442\u0440\u043e\u043d\u043e\u0432 \u0438 \u0437\u0430\u0440\u044f\u0434\u044b \u043a \u0433\u0440\u0430\u043d\u0430\u0442\u043e\u043c\u0451\u0442\u0430\u043c"

    const-string v3, "\u041a\u0443\u0440\u0442\u043a\u0438, \u043a\u043e\u043c\u0431\u0438\u043d\u0435\u0437\u043e\u043d\u044b \u0438 \u0431\u0440\u043e\u043d\u0435\u043a\u043e\u0441\u0442\u044e\u043c\u044b"

    const-string v4, "\u0410\u043f\u0442\u0435\u0447\u043a\u0438, \u0431\u0438\u043d\u0442\u044b \u0438 \u0430\u043d\u0442\u0438\u0440\u0430\u0434"

    const-string v5, "\u0415\u0434\u0430 \u0438 \u043d\u0430\u043f\u0438\u0442\u043a\u0438"

    const-string v6, "\u0420\u0443\u0447\u043d\u044b\u0435 \u0433\u0440\u0430\u043d\u0430\u0442\u044b"

    const-string v7, "\u041f\u0440\u0438\u0446\u0435\u043b\u044b, \u0433\u043b\u0443\u0448\u0438\u0442\u0435\u043b\u0438 \u0438 \u043f\u043e\u0434\u0441\u0442\u0432\u043e\u043b\u044c\u043d\u0438\u043a\u0438"

    const-string v8, "\u041d\u0430\u0445\u043e\u0434\u043a\u0438 \u0438\u0437 \u0430\u043d\u043e\u043c\u0430\u043b\u0438\u0439"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/ShopPage;->CAT_SUB:[Ljava/lang/String;

    .line 113
    const-string v7, "\u0422\u044f\u0436\u0451\u043b\u043e\u0435"

    const-string v8, "\u041d\u043e\u0436"

    const-string v1, "\u0412\u0441\u0435"

    const-string v2, "\u041f\u0438\u0441\u0442\u043e\u043b\u0435\u0442\u044b"

    const-string v3, "\u041a\u043e\u043c\u043f\u0430\u043a\u0442\u043d\u044b\u0435"

    const-string v4, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442\u044b"

    const-string v5, "\u0414\u0440\u043e\u0431\u043e\u0432\u0438\u043a\u0438"

    const-string v6, "\u0421\u043d\u0430\u0439\u043f\u0435\u0440\u0441\u043a\u0438\u0435"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/ShopPage;->WEAPON_SUBS:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 118
    sput-boolean v0, Lru/stalker/soc/ShopPage;->NS:Z

    .line 176
    const-string v1, "mag_\\d+_([a-z0-9]+)_ammo_"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    sput-object v1, Lru/stalker/soc/ShopPage;->NS_MAG:Ljava/util/regex/Pattern;

    .line 182
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lru/stalker/soc/ShopPage;->NS_NAMES:Ljava/util/Map;

    .line 185
    const-string v2, "\u0420\u044e\u043a\u0437\u0430\u043a \u044d\u043a\u043e\u043b\u043e\u0433\u0430"

    const-string v3, "\u0420\u044e\u043a\u0437\u0430\u043a \u0438\u0437 \u0441\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u044f \u044d\u043a\u043e\u043b\u043e\u0433\u043e\u0432. \u041f\u043e\u0442\u0451\u0440\u0442\u044b\u0439, \u043d\u043e \u0435\u0449\u0451 \u043f\u043e\u0441\u043b\u0443\u0436\u0438\u0442 \u2014 \u043e\u0441\u043e\u0431\u0435\u043d\u043d\u043e \u0442\u043e\u043c\u0443, \u043a\u0442\u043e \u0437\u043d\u0430\u0435\u0442 \u0442\u043e\u043b\u043a \u0432 \u0432\u044b\u0436\u0438\u0432\u0430\u043d\u0438\u0438."

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "itm_backpack_ecolog"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 186
    const-string v2, "\u0420\u044e\u043a\u0437\u0430\u043a \u00ab\u0413\u0440\u0435\u0445\u0430\u00bb"

    const-string v3, "\u0420\u044e\u043a\u0437\u0430\u043a \u0438\u0437 \u0441\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u044f \u0433\u0440\u0443\u043f\u043f\u0438\u0440\u043e\u0432\u043a\u0438. \u041f\u043e\u0442\u0451\u0440\u0442\u044b\u0439, \u043d\u043e \u0435\u0449\u0451 \u043f\u043e\u0441\u043b\u0443\u0436\u0438\u0442 \u2014 \u043e\u0441\u043e\u0431\u0435\u043d\u043d\u043e \u0442\u043e\u043c\u0443, \u043a\u0442\u043e \u0437\u043d\u0430\u0435\u0442 \u0442\u043e\u043b\u043a \u0432 \u0432\u044b\u0436\u0438\u0432\u0430\u043d\u0438\u0438."

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v4, "itm_backpack_greh"

    invoke-interface {v1, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 187
    const-string v2, "\u0420\u044e\u043a\u0437\u0430\u043a \u0418\u0421\u0413"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "itm_backpack_isg"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 188
    const-string v2, "\u0420\u044e\u043a\u0437\u0430\u043a \u0440\u0435\u043d\u0435\u0433\u0430\u0442\u0430"

    const-string v3, "\u0420\u044e\u043a\u0437\u0430\u043a \u0438\u0437 \u0441\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u044f \u0440\u0435\u043d\u0435\u0433\u0430\u0442\u043e\u0432. \u041f\u043e\u0442\u0451\u0440\u0442\u044b\u0439, \u043d\u043e \u0435\u0449\u0451 \u043f\u043e\u0441\u043b\u0443\u0436\u0438\u0442 \u2014 \u043e\u0441\u043e\u0431\u0435\u043d\u043d\u043e \u0442\u043e\u043c\u0443, \u043a\u0442\u043e \u0437\u043d\u0430\u0435\u0442 \u0442\u043e\u043b\u043a \u0432 \u0432\u044b\u0436\u0438\u0432\u0430\u043d\u0438\u0438."

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "itm_backpack_renegade"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 189
    const-string v2, "\u0420\u044e\u043a\u0437\u0430\u043a \u0437\u043e\u043c\u0431\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u043e\u0433\u043e"

    const-string v3, "\u0420\u044e\u043a\u0437\u0430\u043a, \u0441\u043d\u044f\u0442\u044b\u0439 \u0441 \u0437\u043e\u043c\u0431\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u043e\u0433\u043e \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430. \u041f\u043e\u0442\u0451\u0440\u0442\u044b\u0439, \u043d\u043e \u0435\u0449\u0451 \u043f\u043e\u0441\u043b\u0443\u0436\u0438\u0442 \u2014 \u043e\u0441\u043e\u0431\u0435\u043d\u043d\u043e \u0442\u043e\u043c\u0443, \u043a\u0442\u043e \u0437\u043d\u0430\u0435\u0442 \u0442\u043e\u043b\u043a \u0432 \u0432\u044b\u0436\u0438\u0432\u0430\u043d\u0438\u0438."

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "itm_backpack_zombined"

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v1, -0x417b0c

    const/16 v2, -0x4acc

    const v3, -0x575970

    const v4, -0x7936a6

    const v5, -0xad5111

    .line 263
    filled-new-array {v3, v4, v5, v1, v2}, [I

    move-result-object v1

    sput-object v1, Lru/stalker/soc/ShopPage;->TIER_COLOR:[I

    .line 264
    const-string v1, "\u041e\u0441\u043e\u0431\u043e\u0435"

    const-string v2, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430\u0440\u043d\u043e\u0435"

    const-string v3, "\u041e\u0431\u044b\u0447\u043d\u043e\u0435"

    const-string v4, "\u0425\u043e\u0440\u043e\u0448\u0435\u0435"

    const-string v5, "\u0420\u0435\u0434\u043a\u043e\u0435"

    filled-new-array {v3, v4, v5, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lru/stalker/soc/ShopPage;->TIER_NAME:[Ljava/lang/String;

    const/4 v1, 0x5

    .line 266
    new-array v1, v1, [F

    fill-array-data v1, :array_0

    sput-object v1, Lru/stalker/soc/ShopPage;->TIER_GLOW:[F

    .line 892
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lru/stalker/soc/ShopPage;->HISTORY_GAMES:Ljava/util/Map;

    .line 894
    const-string v10, "coc"

    const-string v11, "CoC"

    const-string v2, "soc"

    const-string v3, "\u00ab\u0422\u0435\u043d\u044c\u00bb"

    const-string v4, "cop"

    const-string v5, "\u00ab\u0417\u043e\u0432\u00bb"

    const-string v6, "cs"

    const-string v7, "\u00ab\u041d\u0435\u0431\u043e\u00bb"

    const-string v8, "anomaly"

    const-string v9, "Anomaly"

    filled-new-array/range {v2 .. v11}, [Ljava/lang/String;

    move-result-object v1

    move v2, v0

    :goto_0
    add-int/lit8 v3, v2, 0x1

    const/16 v4, 0xa

    if-ge v3, v4, :cond_0

    .line 895
    sget-object v4, Lru/stalker/soc/ShopPage;->HISTORY_GAMES:Ljava/util/Map;

    aget-object v5, v1, v2

    aget-object v3, v1, v3

    invoke-interface {v4, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v2, v2, 0x2

    goto :goto_0

    :cond_0
    const/16 v1, 0x64

    .line 2080
    filled-new-array {v1, v1, v0}, [I

    move-result-object v0

    const/16 v1, 0x12c

    const/16 v2, 0x14a

    filled-new-array {v1, v2, v4}, [I

    move-result-object v1

    const/16 v2, 0x325

    const/16 v3, 0xf

    const/16 v4, 0x2bc

    filled-new-array {v4, v2, v3}, [I

    move-result-object v2

    const/16 v3, 0x708

    const/16 v4, 0x14

    const/16 v5, 0x5dc

    filled-new-array {v5, v3, v4}, [I

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [[I

    move-result-object v0

    sput-object v0, Lru/stalker/soc/ShopPage;->PACKS:[[I

    .line 2123
    const-string v0, "weapons"

    const-string v1, "\u041e\u0440\u0443\u0436\u0438\u0435"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "ammo"

    const-string v1, "\u041f\u0430\u0442\u0440\u043e\u043d\u044b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "armor"

    const-string v1, "\u0411\u0440\u043e\u043d\u044f"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "med"

    const-string v1, "\u041c\u0435\u0434\u0438\u0446\u0438\u043d\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "food"

    const-string v1, "\u0415\u0434\u0430"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "grenades"

    const-string v1, "\u0413\u0440\u0430\u043d\u0430\u0442\u044b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "addons"

    const-string v1, "\u041e\u0431\u0432\u0435\u0441\u044b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "artifacts"

    const-string v1, "\u0410\u0440\u0442\u0435\u0444\u0430\u043a\u0442\u044b"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "gear"

    const-string v1, "\u0421\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u0435"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "trophies"

    const-string v1, "\u0422\u0440\u043e\u0444\u0435\u0438"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    filled-new-array/range {v2 .. v11}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/ShopPage;->SECTION_CATS:[[Ljava/lang/String;

    return-void

    :array_0
    .array-data 4
        0x3d8f5c29    # 0.07f
        0x3e051eb8    # 0.13f
        0x3e4ccccd    # 0.2f
        0x3e851eb8    # 0.26f
        0x3ea3d70a    # 0.32f
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/soc/ShopPage$Host;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 407
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 318
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    .line 319
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    .line 333
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    .line 334
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->chips:Ljava/util/List;

    .line 335
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->animated:Ljava/util/List;

    .line 336
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->maxCache:Ljava/util/Map;

    .line 337
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x3

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    .line 338
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    .line 339
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->clip:Landroid/graphics/Path;

    .line 343
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->items:Ljava/util/List;

    .line 345
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->shown:Ljava/util/List;

    .line 346
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->bySection:Ljava/util/Map;

    const/4 v3, 0x1

    .line 353
    iput v3, v0, Lru/stalker/soc/ShopPage;->page:I

    .line 354
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lru/stalker/soc/ShopPage;->kits:Ljava/util/List;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lru/stalker/soc/ShopPage;->services:Ljava/util/List;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lru/stalker/soc/ShopPage;->peace:Ljava/util/List;

    .line 356
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lru/stalker/soc/ShopPage;->popular:Ljava/util/List;

    .line 358
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lru/stalker/soc/ShopPage;->dlPacks:Ljava/util/List;

    .line 359
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lru/stalker/soc/ShopPage;->packCards:Ljava/util/List;

    .line 366
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, v0, Lru/stalker/soc/ShopPage;->popMap:Ljava/util/Map;

    .line 367
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, v0, Lru/stalker/soc/ShopPage;->togetherMap:Ljava/util/Map;

    .line 370
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lru/stalker/soc/ShopPage;->bagDefs:Ljava/util/List;

    .line 371
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Lru/stalker/soc/ShopPage;->bagNames:Ljava/util/List;

    const/4 v4, -0x1

    .line 372
    iput v4, v0, Lru/stalker/soc/ShopPage;->bagKg:I

    const/4 v5, 0x0

    .line 379
    iput-boolean v5, v0, Lru/stalker/soc/ShopPage;->mercShown:Z

    .line 383
    iput v5, v0, Lru/stalker/soc/ShopPage;->cat:I

    iput v5, v0, Lru/stalker/soc/ShopPage;->sub:I

    .line 384
    iput-boolean v3, v0, Lru/stalker/soc/ShopPage;->cheapFirst:Z

    const-wide/16 v6, -0x1

    .line 385
    iput-wide v6, v0, Lru/stalker/soc/ShopPage;->balance:J

    .line 391
    sget-object v6, Lru/stalker/soc/ShopPage;->PACKS:[[I

    iput-object v6, v0, Lru/stalker/soc/ShopPage;->packs:[[I

    .line 399
    new-instance v6, Lru/stalker/soc/ShopPage$1;

    invoke-direct {v6, v0}, Lru/stalker/soc/ShopPage$1;-><init>(Lru/stalker/soc/ShopPage;)V

    iput-object v6, v0, Lru/stalker/soc/ShopPage;->topupPoll:Ljava/lang/Runnable;

    const/16 v6, 0x32

    .line 2082
    iput v6, v0, Lru/stalker/soc/ShopPage;->customMin:I

    const/16 v6, 0x3a98

    iput v6, v0, Lru/stalker/soc/ShopPage;->customMax:I

    const/16 v6, 0x5dc

    const/16 v7, 0x14

    .line 2083
    filled-new-array {v6, v7}, [I

    move-result-object v6

    const/16 v7, 0x2bc

    const/16 v8, 0xf

    filled-new-array {v7, v8}, [I

    move-result-object v7

    const/16 v8, 0x12c

    const/16 v9, 0xa

    filled-new-array {v8, v9}, [I

    move-result-object v8

    filled-new-array {v6, v7, v8}, [[I

    move-result-object v6

    iput-object v6, v0, Lru/stalker/soc/ShopPage;->customBonus:[[I

    .line 408
    iput-object v1, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    .line 409
    iput-object v2, v0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    .line 410
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lru/stalker/soc/ShopPage;->root:Landroid/widget/FrameLayout;

    .line 411
    invoke-virtual {v6, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 413
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 414
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 415
    invoke-interface {v2}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result v8

    const/high16 v9, 0x42080000    # 34.0f

    if-nez v8, :cond_0

    .line 417
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 418
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    sget-object v11, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v12, -0x3ff4f4f8

    const v13, -0xff4f4f8

    const v14, 0xb0b08

    filled-new-array {v14, v12, v13}, [I

    move-result-object v12

    invoke-direct {v10, v11, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v8, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 419
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v11

    invoke-direct {v10, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 421
    :cond_0
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 422
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 423
    new-instance v10, Lru/stalker/soc/ShopHome$BunkerBg;

    invoke-interface {v2}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result v11

    invoke-direct {v10, v1, v11}, Lru/stalker/soc/ShopHome$BunkerBg;-><init>(Landroid/content/Context;Z)V

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 424
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v5, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 425
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 428
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 429
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v10, 0x41200000    # 10.0f

    .line 430
    invoke-direct {v0, v10}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v12

    invoke-direct {v0, v10}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    invoke-virtual {v7, v5, v12, v5, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 431
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    sget-object v13, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v14, -0x19f7f8fb

    const v15, -0x3ff4f5f9

    filled-new-array {v14, v15}, [I

    move-result-object v14

    invoke-direct {v12, v13, v14}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v7, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 433
    const-string v12, "\u041c\u0410\u0413\u0410\u0417\u0418\u041d"

    const v13, -0xc183a

    const/high16 v14, 0x41a80000    # 21.0f

    invoke-direct {v0, v12, v14, v13, v3}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    const v13, 0x3e23d70a    # 0.16f

    .line 434
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v13, 0x11

    .line 435
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v15, 0x40400000    # 3.0f

    .line 436
    invoke-direct {v0, v15}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    int-to-float v15, v15

    invoke-direct {v0, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    int-to-float v13, v13

    const/high16 v9, -0x1000000

    const/4 v14, 0x0

    invoke-virtual {v12, v15, v14, v13, v9}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 437
    new-instance v9, Lru/stalker/soc/ShopHome$FrameBg;

    sget-object v13, Lru/stalker/soc/ShopHome;->TITLE:Lru/stalker/soc/ShopHome$Frame;

    invoke-direct {v9, v1, v13, v10}, Lru/stalker/soc/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/soc/ShopHome$Frame;F)V

    invoke-virtual {v12, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 438
    const-string v9, "sh_coin"

    invoke-static {v1, v9}, Lru/stalker/soc/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    if-eqz v9, :cond_1

    .line 439
    new-instance v13, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-direct {v13, v15, v9}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_1
    new-instance v13, Lru/stalker/soc/ShopPage$TokenDrawable;

    invoke-direct {v13}, Lru/stalker/soc/ShopPage$TokenDrawable;-><init>()V

    :goto_0
    const/high16 v9, 0x41d00000    # 26.0f

    .line 440
    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    invoke-virtual {v13, v5, v5, v15, v9}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 v9, 0x0

    .line 441
    invoke-virtual {v12, v13, v9, v9, v9}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v13, 0x41000000    # 8.0f

    .line 442
    invoke-direct {v0, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const/high16 v15, 0x41600000    # 14.0f

    .line 443
    invoke-direct {v0, v15}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    invoke-direct {v0, v15}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    const/high16 v15, 0x40000000    # 2.0f

    invoke-direct {v0, v15}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    invoke-virtual {v12, v9, v5, v14, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 444
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42480000    # 50.0f

    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    invoke-direct {v9, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x40c00000    # 6.0f

    .line 445
    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v10

    invoke-virtual {v9, v15, v5, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 446
    invoke-virtual {v7, v12, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 447
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lru/stalker/soc/ShopPage;->tabList:Landroid/widget/LinearLayout;

    .line 448
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 449
    new-instance v10, Lru/stalker/soc/SocialViews$Scroll;

    invoke-direct {v10, v1}, Lru/stalker/soc/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    .line 450
    invoke-virtual {v10, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 451
    invoke-virtual {v10, v9}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 452
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    invoke-interface {v2}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result v9

    if-eqz v9, :cond_2

    const-string v9, "\u0412 \u0438\u0433\u0440\u0443"

    goto :goto_1

    :cond_2
    const-string v9, "\u041d\u0430\u0437\u0430\u0434"

    :goto_1
    const/high16 v10, 0x42200000    # 40.0f

    invoke-interface {v2, v9, v5, v10}, Lru/stalker/soc/ShopPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v9

    const/high16 v10, 0x41700000    # 15.0f

    .line 454
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 455
    new-instance v10, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda2;

    invoke-direct {v10, v2}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/ShopPage$Host;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 456
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v2, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41400000    # 12.0f

    .line 457
    invoke-direct {v0, v12}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    invoke-direct {v0, v12}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    invoke-virtual {v2, v13, v15, v14, v5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 458
    invoke-virtual {v7, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x43380000    # 184.0f

    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    invoke-direct {v2, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v7, -0xdbdde6

    .line 461
    invoke-virtual {v2, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 462
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    invoke-direct {v7, v9, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 466
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v7, 0x41800000    # 16.0f

    .line 467
    invoke-direct {v0, v7}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    const/high16 v13, 0x41200000    # 10.0f

    invoke-direct {v0, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    invoke-direct {v0, v7}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    invoke-virtual {v2, v9, v14, v13, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 468
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 469
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    .line 470
    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 471
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 472
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 473
    const-string v15, ""

    const v7, -0x131c38

    const/high16 v13, 0x41a80000    # 21.0f

    invoke-direct {v0, v15, v13, v7, v3}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    iput-object v13, v0, Lru/stalker/soc/ShopPage;->title:Landroid/widget/TextView;

    const v7, 0x3df5c28f    # 0.12f

    .line 474
    invoke-virtual {v13, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 475
    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 476
    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v7, -0x65697c

    .line 477
    invoke-direct {v0, v15, v12, v7, v5}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lru/stalker/soc/ShopPage;->subtitle:Landroid/widget/TextView;

    .line 478
    invoke-virtual {v7, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 479
    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 480
    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 481
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v5, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 482
    new-instance v7, Lru/stalker/soc/ShopPage$BalanceChip;

    invoke-direct {v7, v0, v1}, Lru/stalker/soc/ShopPage$BalanceChip;-><init>(Lru/stalker/soc/ShopPage;Landroid/content/Context;)V

    iput-object v7, v0, Lru/stalker/soc/ShopPage;->balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

    .line 483
    new-instance v12, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda3;

    invoke-direct {v12, v0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda3;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v7, v12}, Lru/stalker/soc/ShopPage$BalanceChip;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 484
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42100000    # 36.0f

    invoke-direct {v0, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    invoke-direct {v12, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 485
    new-instance v7, Lru/stalker/soc/ShopPage$GiftBanner;

    invoke-direct {v7, v0, v1}, Lru/stalker/soc/ShopPage$GiftBanner;-><init>(Lru/stalker/soc/ShopPage;Landroid/content/Context;)V

    iput-object v7, v0, Lru/stalker/soc/ShopPage;->giftBanner:Lru/stalker/soc/ShopPage$GiftBanner;

    const/16 v12, 0x8

    .line 486
    invoke-virtual {v7, v12}, Lru/stalker/soc/ShopPage$GiftBanner;->setVisibility(I)V

    .line 487
    new-instance v13, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda4;

    invoke-direct {v13, v0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda4;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v7, v13}, Lru/stalker/soc/ShopPage$GiftBanner;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 488
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42380000    # 46.0f

    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    invoke-direct {v13, v4, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x41000000    # 8.0f

    .line 489
    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v3

    iput v3, v13, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 490
    invoke-virtual {v2, v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 491
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 494
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 495
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 496
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 497
    new-instance v7, Landroid/widget/HorizontalScrollView;

    invoke-direct {v7, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v7, v0, Lru/stalker/soc/ShopPage;->chipScroll:Landroid/widget/HorizontalScrollView;

    .line 498
    invoke-virtual {v7, v5}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 499
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lru/stalker/soc/ShopPage;->chipRow:Landroid/widget/LinearLayout;

    .line 500
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 501
    invoke-virtual {v7, v9}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 502
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v5, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 503
    invoke-direct {v0, v15, v5}, Lru/stalker/soc/ShopPage;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lru/stalker/soc/ShopPage;->sortChip:Landroid/widget/TextView;

    .line 504
    new-instance v9, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda5;

    invoke-direct {v9, v0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda5;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 508
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x41000000    # 8.0f

    .line 509
    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    iput v13, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 510
    invoke-virtual {v3, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 511
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42080000    # 34.0f

    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    invoke-direct {v7, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 512
    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 513
    invoke-virtual {v2, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    new-instance v7, Landroid/widget/FrameLayout;

    invoke-direct {v7, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 516
    new-instance v9, Lru/stalker/soc/SocialViews$Scroll;

    invoke-direct {v9, v1}, Lru/stalker/soc/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lru/stalker/soc/ShopPage;->gridScroll:Landroid/widget/ScrollView;

    .line 517
    invoke-virtual {v9, v5}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 518
    invoke-virtual {v9, v5}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    const/high16 v14, 0x41000000    # 8.0f

    .line 519
    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    const/high16 v14, 0x41600000    # 14.0f

    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v11

    invoke-virtual {v9, v5, v13, v5, v11}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 520
    new-instance v11, Lru/stalker/soc/ShopPage$Grid;

    invoke-direct {v11, v0, v1}, Lru/stalker/soc/ShopPage$Grid;-><init>(Lru/stalker/soc/ShopPage;Landroid/content/Context;)V

    iput-object v11, v0, Lru/stalker/soc/ShopPage;->grid:Lru/stalker/soc/ShopPage$Grid;

    .line 521
    new-instance v13, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v13, v4, v10}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v11, v13}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v9, -0x171b28

    const/high16 v14, 0x41600000    # 14.0f

    .line 523
    invoke-direct {v0, v15, v14, v9, v5}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/soc/ShopPage;->emptyText:Landroid/widget/TextView;

    const/16 v11, 0x11

    .line 524
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setGravity(I)V

    const v11, 0x3f933333    # 1.15f

    const/4 v13, 0x0

    .line 525
    invoke-virtual {v9, v13, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v11, 0x41f00000    # 30.0f

    .line 526
    invoke-direct {v0, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    invoke-direct {v0, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v11

    invoke-virtual {v9, v13, v5, v11, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 527
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setVisibility(I)V

    .line 528
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v11, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 529
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v4, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 530
    iput-object v3, v0, Lru/stalker/soc/ShopPage;->filtersRow:Landroid/view/View;

    .line 531
    iput-object v7, v0, Lru/stalker/soc/ShopPage;->gridArea:Landroid/view/View;

    .line 532
    new-instance v3, Lru/stalker/soc/MercPanel;

    invoke-direct {v0}, Lru/stalker/soc/ShopPage;->mercHost()Lru/stalker/soc/MercPanel$Host;

    move-result-object v7

    invoke-direct {v3, v1, v7}, Lru/stalker/soc/MercPanel;-><init>(Landroid/content/Context;Lru/stalker/soc/MercPanel$Host;)V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    .line 533
    invoke-virtual {v3, v12}, Lru/stalker/soc/MercPanel;->setVisibility(I)V

    .line 534
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->pageArea:Landroid/widget/FrameLayout;

    .line 536
    invoke-virtual {v3, v12}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 537
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v4, v5, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 538
    new-instance v3, Lru/stalker/soc/ShopHome;

    invoke-direct {v0}, Lru/stalker/soc/ShopPage;->homeHost()Lru/stalker/soc/ShopHome$Host;

    move-result-object v7

    invoke-direct {v3, v1, v7}, Lru/stalker/soc/ShopHome;-><init>(Landroid/content/Context;Lru/stalker/soc/ShopHome$Host;)V

    iput-object v3, v0, Lru/stalker/soc/ShopPage;->home:Lru/stalker/soc/ShopHome;

    .line 539
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v5, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 541
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    .line 542
    invoke-virtual {v2, v12}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 543
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 544
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    .line 545
    invoke-virtual {v2, v12}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 546
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, -0x131c38

    const/4 v3, 0x1

    const/high16 v14, 0x41600000    # 14.0f

    .line 548
    invoke-direct {v0, v15, v14, v2, v3}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    const/16 v7, 0x10

    .line 549
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 550
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v5, 0x41a00000    # 20.0f

    .line 551
    invoke-direct {v0, v5}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v5, -0xfebe5f0

    .line 552
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v11, 0x3f800000    # 1.0f

    .line 553
    invoke-direct {v0, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    const v7, -0x9040b6

    invoke-virtual {v3, v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 554
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 555
    invoke-direct {v0, v3}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v3

    const/high16 v5, 0x41100000    # 9.0f

    invoke-direct {v0, v5}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    const/high16 v7, 0x41900000    # 18.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v7

    const/high16 v13, 0x41200000    # 10.0f

    invoke-direct {v0, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    invoke-virtual {v2, v3, v5, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 556
    invoke-direct {v0, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 557
    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setVisibility(I)V

    .line 558
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x31

    invoke-direct {v3, v10, v10, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v14, 0x41600000    # 14.0f

    .line 559
    invoke-direct {v0, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 560
    invoke-virtual {v6, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x2

    .line 562
    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/ShopPage;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v7, 0x2328

    .line 563
    invoke-virtual {v2, v7, v8}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 564
    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    const/4 v3, 0x0

    .line 565
    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 566
    new-instance v3, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda6;

    invoke-direct {v3, v0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda6;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 572
    invoke-direct {v0}, Lru/stalker/soc/ShopPage;->updateSort()V

    .line 573
    new-instance v2, Lru/stalker/soc/Armory;

    invoke-direct {v0}, Lru/stalker/soc/ShopPage;->armoryHost()Lru/stalker/soc/Armory$Host;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Lru/stalker/soc/Armory;-><init>(Landroid/content/Context;Lru/stalker/soc/Armory$Host;)V

    iput-object v2, v0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    .line 574
    invoke-virtual {v2, v12}, Lru/stalker/soc/Armory;->setVisibility(I)V

    .line 575
    iget-object v1, v0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v3, 0x1

    invoke-virtual {v6, v1, v3, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private addEffect(Ljava/util/List;Lru/stalker/soc/ShopPage$Item;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Row;",
            ">;",
            "Lru/stalker/soc/ShopPage$Item;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Z)V"
        }
    .end annotation

    .line 2682
    invoke-virtual {p2, p3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result p2

    .line 2683
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p3

    const v0, 0x38d1b717    # 1.0E-4f

    cmpg-float p3, p3, v0

    if-gez p3, :cond_0

    return-void

    :cond_0
    const/4 p3, 0x1

    const/4 v0, 0x0

    const/4 v1, 0x0

    if-eqz p5, :cond_1

    cmpg-float p5, p2, v1

    if-gez p5, :cond_2

    goto :goto_0

    :cond_1
    cmpl-float p5, p2, v1

    if-lez p5, :cond_2

    goto :goto_0

    :cond_2
    move p3, v0

    :goto_0
    const/high16 p5, 0x42c80000    # 100.0f

    mul-float/2addr p5, p2

    .line 2685
    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result p5

    .line 2686
    new-instance v0, Lru/stalker/soc/ShopPage$Row;

    if-lez p5, :cond_3

    const-string v1, "+"

    goto :goto_1

    :cond_3
    const-string v1, ""

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p5, "%"

    invoke-virtual {v2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p2

    invoke-static {v1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const v1, 0x3dcccccd    # 0.1f

    invoke-static {v1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    if-eqz p3, :cond_4

    const p3, -0x7936a6

    goto :goto_2

    :cond_4
    const p3, -0x1a9fb6

    :goto_2
    invoke-direct {v0, p4, p5, p2, p3}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private addTab(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V
    .locals 7

    .line 1312
    new-instance v0, Lru/stalker/soc/ShopPage$CatTab;

    iget-object v2, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    move-object v1, p0

    move v3, p1

    move-object v4, p2

    move-object v5, p3

    move v6, p4

    invoke-direct/range {v0 .. v6}, Lru/stalker/soc/ShopPage$CatTab;-><init>(Lru/stalker/soc/ShopPage;Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;I)V

    .line 1313
    new-instance p1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda45;

    invoke-direct {p1, p5}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda45;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Lru/stalker/soc/ShopPage$CatTab;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1314
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42400000    # 48.0f

    invoke-direct {p0, p2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result p2

    const/4 p3, -0x1

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x40c00000    # 6.0f

    .line 1315
    invoke-direct {p0, p2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result p3

    const/high16 p4, 0x40000000    # 2.0f

    invoke-direct {p0, p4}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result p4

    invoke-direct {p0, p2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result p2

    const/high16 p5, 0x40400000    # 3.0f

    invoke-direct {p0, p5}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result p5

    invoke-virtual {p1, p3, p4, p2, p5}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1316
    iget-object p2, v1, Lru/stalker/soc/ShopPage;->tabList:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1317
    iget-object p1, v1, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private ammoNames(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 2699
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2700
    const-string v2, ","

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v2, p1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, p1, v3

    .line 2701
    iget-object v5, p0, Lru/stalker/soc/ShopPage;->bySection:Ljava/util/Map;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/soc/ShopPage$Item;

    if-eqz v4, :cond_1

    .line 2702
    iget-object v5, v4, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    iget-object v4, v4, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-static {v4}, Lru/stalker/soc/ShopPage;->shortAmmo(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2704
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    return-object v0

    :cond_3
    const-string p1, ", "

    invoke-static {p1, v1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private applySection()Z
    .locals 13

    .line 2135
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->pendingSection:Ljava/lang/String;

    const/4 v1, 0x0

    .line 2136
    iput-object v1, p0, Lru/stalker/soc/ShopPage;->pendingSection:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 2138
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, -0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v2, "services"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto :goto_0

    :cond_1
    const/4 v4, 0x5

    goto :goto_0

    :sswitch_1
    const-string v2, "topup"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x4

    goto :goto_0

    :sswitch_2
    const-string v2, "mercs"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto :goto_0

    :cond_3
    const/4 v4, 0x3

    goto :goto_0

    :sswitch_3
    const-string v2, "kits"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_0

    :cond_4
    const/4 v4, 0x2

    goto :goto_0

    :sswitch_4
    const-string v2, "home"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_0

    :cond_5
    move v4, v3

    goto :goto_0

    :sswitch_5
    const-string v2, "bags"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_0

    :cond_6
    move v4, v1

    :goto_0
    const/16 v2, 0x66

    packed-switch v4, :pswitch_data_0

    .line 2147
    sget-object v4, Lru/stalker/soc/ShopPage;->SECTION_CATS:[[Ljava/lang/String;

    array-length v5, v4

    move v6, v1

    :goto_1
    if-ge v6, v5, :cond_a

    aget-object v7, v4, v6

    .line 2148
    aget-object v8, v7, v1

    invoke-virtual {v8, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_7

    goto :goto_2

    .line 2149
    :cond_7
    iget-object v8, p0, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_8
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_9

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lru/stalker/soc/ShopPage$CatTab;

    .line 2150
    iget v10, v9, Lru/stalker/soc/ShopPage$CatTab;->idx:I

    if-ltz v10, :cond_8

    iget v10, v9, Lru/stalker/soc/ShopPage$CatTab;->idx:I

    sget-object v11, Lru/stalker/soc/ShopPage;->CATS:[Ljava/lang/String;

    array-length v12, v11

    if-ge v10, v12, :cond_8

    iget v10, v9, Lru/stalker/soc/ShopPage$CatTab;->idx:I

    aget-object v10, v11, v10

    aget-object v11, v7, v3

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 2151
    iput-boolean v1, p0, Lru/stalker/soc/ShopPage;->mercShown:Z

    .line 2153
    invoke-direct {p0, v3}, Lru/stalker/soc/ShopPage;->showPage(I)V

    .line 2154
    iget v0, v9, Lru/stalker/soc/ShopPage$CatTab;->idx:I

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return v3

    :cond_9
    :goto_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 2159
    :cond_a
    invoke-direct {p0, v2}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return v3

    .line 2141
    :pswitch_0
    invoke-direct {p0, v3}, Lru/stalker/soc/ShopPage;->showPage(I)V

    const/16 v0, 0x68

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return v3

    .line 2143
    :pswitch_1
    invoke-direct {p0, v2}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda27;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return v3

    .line 2142
    :pswitch_2
    invoke-direct {p0, v3}, Lru/stalker/soc/ShopPage;->showPage(I)V

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->ready()Z

    move-result v0

    if-eqz v0, :cond_b

    const/16 v2, 0x69

    :cond_b
    invoke-direct {p0, v2}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return v3

    .line 2140
    :pswitch_3
    invoke-direct {p0, v3}, Lru/stalker/soc/ShopPage;->showPage(I)V

    const/16 v0, 0x67

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return v3

    .line 2139
    :pswitch_4
    invoke-direct {p0, v3}, Lru/stalker/soc/ShopPage;->showPage(I)V

    invoke-direct {p0, v2}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return v3

    .line 2144
    :pswitch_5
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->bagDefs:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d

    sget-boolean v0, Lru/stalker/soc/ShopPage;->NS:Z

    if-eqz v0, :cond_c

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->nsBags()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_c

    goto :goto_3

    :cond_c
    invoke-direct {p0, v2}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return v3

    :cond_d
    :goto_3
    invoke-direct {p0, v3}, Lru/stalker/soc/ShopPage;->showPage(I)V

    const/16 v0, 0x64

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return v3

    :sswitch_data_0
    .sparse-switch
        0x2e056b -> :sswitch_5
        0x30f4df -> :sswitch_4
        0x323c5d -> :sswitch_3
        0x62fa3ca -> :sswitch_2
        0x696ceb0 -> :sswitch_1
        0x5235105e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private armoryHost()Lru/stalker/soc/Armory$Host;
    .locals 1

    .line 1777
    new-instance v0, Lru/stalker/soc/ShopPage$6;

    invoke-direct {v0, p0}, Lru/stalker/soc/ShopPage$6;-><init>(Lru/stalker/soc/ShopPage;)V

    return-object v0
.end method

.method private bagItems()Ljava/util/List;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 1958
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1959
    iget v1, p0, Lru/stalker/soc/ShopPage;->bagKg:I

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 1960
    iget-object v3, p0, Lru/stalker/soc/ShopPage;->bagDefs:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, v2

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eqz v5, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    aget v7, v5, v7

    if-gt v7, v1, :cond_0

    aget v5, v5, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_0

    :cond_1
    move v3, v2

    .line 1961
    :goto_1
    iget-object v5, p0, Lru/stalker/soc/ShopPage;->bagDefs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v3, v5, :cond_3

    .line 1962
    iget-object v5, p0, Lru/stalker/soc/ShopPage;->bagDefs:Ljava/util/List;

    invoke-interface {v5, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    .line 1963
    new-instance v8, Lru/stalker/soc/ShopPage$Item;

    invoke-direct {v8}, Lru/stalker/soc/ShopPage$Item;-><init>()V

    .line 1964
    aget v9, v5, v2

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "pack:"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    iput-object v9, v8, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    .line 1965
    const-string v9, ""

    iput-object v9, v8, Lru/stalker/soc/ShopPage$Item;->cls:Ljava/lang/String;

    .line 1966
    iget-object v10, p0, Lru/stalker/soc/ShopPage;->bagNames:Ljava/util/List;

    invoke-interface {v10, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    iput-object v10, v8, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    .line 1967
    iput-object v9, v8, Lru/stalker/soc/ShopPage$Item;->desc:Ljava/lang/String;

    const/4 v9, -0x1

    .line 1968
    iput v9, v8, Lru/stalker/soc/ShopPage$Item;->cat:I

    .line 1969
    aget v9, v5, v2

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    const/4 v10, 0x4

    invoke-static {v10, v9}, Ljava/lang/Math;->min(II)I

    move-result v9

    iput v9, v8, Lru/stalker/soc/ShopPage$Item;->tier:I

    .line 1970
    aget v9, v5, v7

    if-gt v9, v1, :cond_2

    move v9, v2

    goto :goto_2

    :cond_2
    aget v9, v5, v6

    sub-int/2addr v9, v4

    invoke-static {v7, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    :goto_2
    iput v9, v8, Lru/stalker/soc/ShopPage$Item;->price:I

    .line 1971
    iput v7, v8, Lru/stalker/soc/ShopPage$Item;->maxQty:I

    .line 1972
    iget-object v9, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    aget v5, v5, v2

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "sh_bp"

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v9, v5}, Lru/stalker/soc/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    iput-object v5, v8, Lru/stalker/soc/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    .line 1973
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_3
    return-object v0
.end method

.method private static bagKgOf(Ljava/lang/String;)I
    .locals 3

    const/16 v0, 0x3a

    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1913
    :try_start_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move p0, v2

    :goto_0
    if-ne p0, v1, :cond_0

    const/16 v2, 0xa

    goto :goto_1

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const/16 v2, 0x14

    goto :goto_1

    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const/16 v2, 0x23

    goto :goto_1

    :cond_2
    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    const/16 v2, 0x32

    :cond_3
    :goto_1
    return v2
.end method

.method private bonusFor(I)I
    .locals 6

    .line 2086
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->customBonus:[[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    aget v5, v4, v2

    if-lt p1, v5, :cond_0

    const/4 p1, 0x1

    aget p1, v4, p1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private boughtText(Lru/stalker/soc/ShopPage$Item;I)Ljava/lang/String;
    .locals 5

    .line 1716
    iget-object v0, p1, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v1, "merc:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v1, " \u00d7"

    const-string v2, ""

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    .line 1717
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u041d\u0430\u043d\u044f\u0442: "

    goto :goto_0

    :cond_0
    const-string v0, "\u0412\u0441\u0442\u0440\u0435\u0442\u0438\u0442 \u0432\u0430\u0441 \u0432 \u0438\u0433\u0440\u0435: "

    :goto_0
    iget-object v4, p1, Lru/stalker/soc/ShopPage$Item;->buyLabel:Ljava/lang/String;

    if-eqz v4, :cond_1

    iget-object p1, p1, Lru/stalker/soc/ShopPage$Item;->buyLabel:Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object p1, p1, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    :goto_1
    if-le p2, v3, :cond_2

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1718
    :cond_3
    iget-object v0, p1, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v4, "svc:"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-object p2, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {p2}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "\u0421\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432 \u0438\u0433\u0440\u0435: "

    goto :goto_2

    :cond_4
    const-string p2, "\u0421\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u043f\u0440\u0438 \u0432\u0445\u043e\u0434\u0435 \u0432 \u0438\u0433\u0440\u0443: "

    :goto_2
    iget-object p1, p1, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1719
    :cond_5
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "\u041a\u0443\u043f\u043b\u0435\u043d\u043e: "

    goto :goto_3

    :cond_6
    const-string v0, "\u0416\u0434\u0451\u0442 \u0432\u0430\u0441 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a\u0435: "

    :goto_3
    iget-object p1, p1, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    if-le p2, v3, :cond_7

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_7
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private buy(Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V
    .locals 10

    .line 1632
    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 1633
    :cond_0
    iget v0, p1, Lru/stalker/soc/ShopPage$Item;->price:I

    int-to-long v0, v0

    int-to-long v2, p2

    mul-long v7, v0, v2

    .line 1634
    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->demo:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_3

    .line 1636
    iget-wide v2, p0, Lru/stalker/soc/ShopPage;->balance:J

    cmp-long v0, v7, v2

    if-lez v0, :cond_1

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void

    .line 1637
    :cond_1
    iget-object v0, p1, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->packToGet(Ljava/lang/String;)Lru/stalker/soc/ShopPacks$Pack;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1638
    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1, p2, p3}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda16;-><init>(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V

    invoke-direct {p0, v0, p3, v1}, Lru/stalker/soc/ShopPage;->downloadThen(Lru/stalker/soc/ShopPacks$Pack;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    return-void

    .line 1639
    :cond_2
    iget-wide v2, p0, Lru/stalker/soc/ShopPage;->balance:J

    sub-long v4, v2, v7

    .line 1640
    iput-wide v4, p0, Lru/stalker/soc/ShopPage;->balance:J

    .line 1641
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

    invoke-virtual {v0, v2, v3, v4, v5}, Lru/stalker/soc/ShopPage$BalanceChip;->animateTo(JJ)V

    .line 1642
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeDetail()V

    .line 1643
    invoke-direct/range {p0 .. p2}, Lru/stalker/soc/ShopPage;->boughtText(Lru/stalker/soc/ShopPage$Item;I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v1}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 1646
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->serverPrices:Ljava/util/Map;

    if-eqz v0, :cond_7

    iget-wide v2, p0, Lru/stalker/soc/ShopPage;->balance:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_4

    goto :goto_0

    :cond_4
    cmp-long v0, v7, v2

    if-lez v0, :cond_5

    .line 1652
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void

    .line 1655
    :cond_5
    iget-object v0, p1, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->packToGet(Ljava/lang/String;)Lru/stalker/soc/ShopPacks$Pack;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 1657
    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, p1, p2, p3}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda17;-><init>(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V

    invoke-direct {p0, v0, p3, v1}, Lru/stalker/soc/ShopPage;->downloadThen(Lru/stalker/soc/ShopPacks$Pack;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    return-void

    .line 1660
    :cond_6
    iput-boolean v1, p0, Lru/stalker/soc/ShopPage;->busy:Z

    .line 1661
    const-string v0, "\u041e\u0444\u043e\u0440\u043c\u043b\u044f\u0435\u043c\u2026"

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x3f333333    # 0.7f

    .line 1662
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1663
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v5

    .line 1664
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v2

    .line 1665
    iget-object v9, p0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda18;

    move-object v1, p0

    move-object v3, p1

    move v4, p2

    move-object v6, p3

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda18;-><init>(Lru/stalker/soc/ShopPage;Ljava/lang/String;Lru/stalker/soc/ShopPage$Item;ILjava/io/File;Landroid/widget/TextView;J)V

    invoke-interface {v9, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 1647
    :cond_7
    :goto_0
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043c\u0430\u0433\u0430\u0437\u0438\u043d \u0435\u0449\u0451 \u0440\u0430\u0437"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    .line 1648
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->loadServer()V

    return-void
.end method

.method private buyBundle(Ljava/util/List;[IILandroid/widget/TextView;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;[II",
            "Landroid/widget/TextView;",
            ")V"
        }
    .end annotation

    .line 1990
    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 1991
    :cond_0
    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->demo:Z

    if-nez v0, :cond_5

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->serverPrices:Ljava/util/Map;

    if-eqz v0, :cond_5

    iget-wide v2, p0, Lru/stalker/soc/ShopPage;->balance:J

    const-wide/16 v4, 0x0

    cmp-long v0, v2, v4

    if-gez v0, :cond_1

    goto :goto_0

    :cond_1
    int-to-long v5, p3

    cmp-long v0, v5, v2

    if-lez v0, :cond_2

    .line 1996
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void

    .line 1999
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/ShopPage$Item;

    .line 2000
    iget-object v2, v2, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-direct {p0, v2}, Lru/stalker/soc/ShopPage;->packToGet(Ljava/lang/String;)Lru/stalker/soc/ShopPacks$Pack;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 2002
    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda66;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move-object v5, p4

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda66;-><init>(Lru/stalker/soc/ShopPage;Ljava/util/List;[IILandroid/widget/TextView;)V

    invoke-direct {p0, v6, p4, v0}, Lru/stalker/soc/ShopPage;->downloadThen(Lru/stalker/soc/ShopPacks$Pack;Landroid/widget/TextView;Ljava/lang/Runnable;)V

    return-void

    :cond_4
    const/4 v0, 0x1

    .line 2006
    iput-boolean v0, p0, Lru/stalker/soc/ShopPage;->busy:Z

    .line 2007
    invoke-virtual {p4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    .line 2008
    const-string v0, "\u041e\u0444\u043e\u0440\u043c\u043b\u044f\u0435\u043c\u2026"

    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x3f333333    # 0.7f

    .line 2009
    invoke-virtual {p4, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 2010
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v6

    .line 2011
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v2

    .line 2012
    iget-object v9, p0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda67;

    move-object v1, p0

    move-object v3, p1

    move-object v4, p2

    move v5, p3

    move-object v7, p4

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda67;-><init>(Lru/stalker/soc/ShopPage;Ljava/lang/String;Ljava/util/List;[IILjava/io/File;Landroid/widget/TextView;Ljava/lang/CharSequence;)V

    invoke-interface {v9, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 1992
    :cond_5
    :goto_0
    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043c\u0430\u0433\u0430\u0437\u0438\u043d \u0435\u0449\u0451 \u0440\u0430\u0437"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v2}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void
.end method

.method private buyPending()V
    .locals 6

    .line 1980
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->pendingBuy:Lru/stalker/soc/ShopPage$Item;

    .line 1981
    iget v1, p0, Lru/stalker/soc/ShopPage;->pendingQty:I

    const/4 v2, 0x0

    .line 1982
    iput-object v2, p0, Lru/stalker/soc/ShopPage;->pendingBuy:Lru/stalker/soc/ShopPage$Item;

    if-eqz v0, :cond_2

    .line 1983
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v2}, Lru/stalker/soc/Armory;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_0

    goto :goto_0

    .line 1984
    :cond_0
    iget v2, v0, Lru/stalker/soc/ShopPage$Item;->price:I

    int-to-long v2, v2

    int-to-long v4, v1

    mul-long/2addr v2, v4

    iget-wide v4, p0, Lru/stalker/soc/ShopPage;->balance:J

    cmp-long v2, v2, v4

    if-lez v2, :cond_1

    goto :goto_0

    .line 1985
    :cond_1
    new-instance v2, Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, v0, v1, v2}, Lru/stalker/soc/ShopPage;->buy(Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static chan(II)I
    .locals 4

    if-nez p1, :cond_0

    const/4 p0, 0x0

    return p0

    .line 3535
    :cond_0
    invoke-static {p1}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v0

    ushr-int v1, p1, v0

    and-int/2addr p0, p1

    ushr-int/2addr p0, v0

    int-to-long p0, p0

    const-wide/16 v2, 0xff

    mul-long/2addr p0, v2

    int-to-long v0, v1

    .line 3537
    div-long/2addr p0, v0

    long-to-int p0, p0

    return p0
.end method

.method private checkDogon()V
    .locals 4

    .line 2106
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    .line 2107
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v1}, Lru/stalker/soc/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v1

    .line 2108
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda65;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda65;-><init>(Lru/stalker/soc/ShopPage;Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private chip(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 3

    if-eqz p2, :cond_0

    const v0, -0xe5e5ec

    goto :goto_0

    :cond_0
    const v0, -0x131c38

    :goto_0
    const/4 v1, 0x1

    const/high16 v2, 0x41500000    # 13.0f

    .line 3671
    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3d75c28f    # 0.06f

    .line 3672
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v0, 0x11

    .line 3673
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 3674
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41600000    # 14.0f

    .line 3675
    invoke-direct {p0, v1}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_1

    const p2, -0x670da8

    const v1, -0x9a37e2

    .line 3677
    filled-new-array {p2, v1}, [I

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColors([I)V

    .line 3678
    sget-object p2, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setOrientation(Landroid/graphics/drawable/GradientDrawable$Orientation;)V

    goto :goto_1

    :cond_1
    const p2, -0xeaebf1

    .line 3680
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 3681
    invoke-direct {p0, p2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result p2

    const v1, -0xc5c7d4

    invoke-virtual {v0, p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 3683
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 3684
    invoke-direct {p0, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result p2

    const/high16 v0, 0x40800000    # 4.0f

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v0

    invoke-direct {p0, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v1

    const/high16 v2, 0x40a00000    # 5.0f

    invoke-direct {p0, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v2

    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 p2, 0x41e00000    # 28.0f

    .line 3685
    invoke-direct {p0, p2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    return-object p1
.end method

.method private static classify(Ljava/lang/String;Ljava/lang/String;)I
    .locals 10

    .line 122
    sget-boolean v0, Lru/stalker/soc/ShopPage;->NS:Z

    if-eqz v0, :cond_0

    invoke-static {p0, p1}, Lru/stalker/soc/ShopPage;->classifyNs(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0

    .line 123
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x7

    const/4 v2, 0x6

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    const/4 v7, 0x1

    const/4 v8, -0x1

    sparse-switch v0, :sswitch_data_0

    :goto_0
    move v0, v8

    goto/16 :goto_1

    :sswitch_0
    const-string v0, "G_RGD5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x25

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "WP_WALTH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/16 v0, 0x24

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "WP_USP45"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/16 v0, 0x23

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "WP_SHOTG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/16 v0, 0x22

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "WP_SCOPE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/16 v0, 0x21

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "WP_LR300"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    const/16 v0, 0x20

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "WP_KNIFE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    :cond_7
    const/16 v0, 0x1f

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "WP_GROZA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_0

    :cond_8
    const/16 v0, 0x1e

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "WP_BINOC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_0

    :cond_9
    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "E_STLK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_0

    :cond_a
    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "W_GLAUNC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto/16 :goto_0

    :cond_b
    const/16 v0, 0x1b

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "II_MEDKI"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_0

    :cond_c
    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "II_BOTTL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_0

    :cond_d
    const/16 v0, 0x19

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "II_BANDG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_0

    :cond_e
    const/16 v0, 0x18

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "II_ATTCH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_0

    :cond_f
    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "II_ANTIR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_0

    :cond_10
    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "EQU_STLK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_0

    :cond_11
    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "EQU_SCIE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_0

    :cond_12
    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "EQU_MLTR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_0

    :cond_13
    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "SCRPTART"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_0

    :cond_14
    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "WP_PM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto/16 :goto_0

    :cond_15
    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "G_F1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto/16 :goto_0

    :cond_16
    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "AMMO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto/16 :goto_0

    :cond_17
    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "TORCH_S"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto/16 :goto_0

    :cond_18
    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "ARTEFACT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    goto/16 :goto_0

    :cond_19
    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "EQU_EXO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto/16 :goto_0

    :cond_1a
    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_1a
    const-string v0, "D_SIMDET"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto/16 :goto_0

    :cond_1b
    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_1b
    const-string v0, "WP_VAL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto/16 :goto_0

    :cond_1c
    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_1c
    const-string v0, "WP_SVU"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto/16 :goto_0

    :cond_1d
    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_1d
    const-string v0, "WP_SVD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    goto/16 :goto_0

    :cond_1e
    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_1e
    const-string v0, "WP_RG6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    goto/16 :goto_0

    :cond_1f
    move v0, v1

    goto :goto_1

    :sswitch_1f
    const-string v0, "II_FOOD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    goto/16 :goto_0

    :cond_20
    move v0, v2

    goto :goto_1

    :sswitch_20
    const-string v0, "WP_VINT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    goto/16 :goto_0

    :cond_21
    move v0, v3

    goto :goto_1

    :sswitch_21
    const-string v0, "WP_RPG7"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    goto/16 :goto_0

    :cond_22
    move v0, v4

    goto :goto_1

    :sswitch_22
    const-string v0, "WP_HPSA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    goto/16 :goto_0

    :cond_23
    move v0, v5

    goto :goto_1

    :sswitch_23
    const-string v0, "WP_BM16"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    goto/16 :goto_0

    :cond_24
    move v0, v6

    goto :goto_1

    :sswitch_24
    const-string v0, "WP_AK74"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    goto/16 :goto_0

    :cond_25
    move v0, v7

    goto :goto_1

    :sswitch_25
    const-string v0, "W_SILENC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    goto/16 :goto_0

    :cond_26
    const/4 v0, 0x0

    :goto_1
    const/16 v9, 0x64

    packed-switch v0, :pswitch_data_0

    .line 140
    const-string p1, "A_"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_27

    return v9

    :cond_27
    return v8

    :pswitch_0
    return v6

    :pswitch_1
    return v1

    .line 139
    :pswitch_2
    const-string p0, "mutant_"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_28

    const/16 p0, 0x384

    return p0

    :cond_28
    return v8

    :pswitch_3
    const/16 p0, 0x12c

    return p0

    :pswitch_4
    const/16 p0, 0x1f4

    return p0

    :pswitch_5
    return v9

    :pswitch_6
    const/16 p0, 0x2bc

    return p0

    :pswitch_7
    const/16 p0, 0xc8

    return p0

    :pswitch_8
    const/16 p0, 0x320

    return p0

    :pswitch_9
    const/16 p0, 0x190

    return p0

    :pswitch_a
    return v3

    :pswitch_b
    return v2

    :pswitch_c
    return v7

    :pswitch_d
    return v4

    :pswitch_e
    return v5

    :pswitch_f
    const/16 p0, 0x258

    return p0

    :sswitch_data_0
    .sparse-switch
        -0x7f3f3ad4 -> :sswitch_25
        -0x77e4c5d3 -> :sswitch_24
        -0x77e44aaa -> :sswitch_23
        -0x77e18104 -> :sswitch_22
        -0x77dcf6cc -> :sswitch_21
        -0x77db3ea1 -> :sswitch_20
        -0x686b97e3 -> :sswitch_1f
        -0x66f69dc5 -> :sswitch_1e
        -0x66f69825 -> :sswitch_1d
        -0x66f69814 -> :sswitch_1c
        -0x66f68f65 -> :sswitch_1b
        -0x34f51fc9 -> :sswitch_1a
        -0x2edf721a -> :sswitch_19
        -0x1ad06832 -> :sswitch_18
        -0x19029f50 -> :sswitch_17
        0x1eb6ce -> :sswitch_16
        0x21b3a3 -> :sswitch_15
        0x4efc923 -> :sswitch_14
        0x16bef6fd -> :sswitch_13
        0x52f4a5b3 -> :sswitch_12
        0x52f73cc2 -> :sswitch_11
        0x52f77cf6 -> :sswitch_10
        0x5ab1c551 -> :sswitch_f
        0x5ab47ec7 -> :sswitch_e
        0x5ab9dcd3 -> :sswitch_d
        0x5ac05280 -> :sswitch_c
        0x5b568c2b -> :sswitch_b
        0x6c6c2036 -> :sswitch_a
        0x7b201b5a -> :sswitch_9
        0x7b599415 -> :sswitch_8
        0x7ba42605 -> :sswitch_7
        0x7bda999f -> :sswitch_6
        0x7bea2d47 -> :sswitch_5
        0x7c466d4e -> :sswitch_4
        0x7c48b3a7 -> :sswitch_3
        0x7c69e28d -> :sswitch_2
        0x7c7dd7d0 -> :sswitch_1
        0x7e89265e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_b
        :pswitch_a
        :pswitch_a
        :pswitch_e
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_8
        :pswitch_5
        :pswitch_4
        :pswitch_c
        :pswitch_6
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_3
        :pswitch_2
        :pswitch_3
        :pswitch_9
        :pswitch_3
        :pswitch_f
        :pswitch_7
        :pswitch_8
        :pswitch_e
        :pswitch_1
        :pswitch_0
        :pswitch_f
        :pswitch_d
        :pswitch_c
        :pswitch_c
        :pswitch_4
    .end packed-switch
.end method

.method private static classifyNs(Ljava/lang/String;Ljava/lang/String;)I
    .locals 13

    .line 150
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x7

    const/4 v2, 0x6

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x1

    const/4 v7, -0x1

    sparse-switch v0, :sswitch_data_0

    :goto_0
    move v0, v7

    goto/16 :goto_1

    :sswitch_0
    const-string v0, "G_RGD5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/16 v0, 0x2e

    goto/16 :goto_1

    :sswitch_1
    const-string v0, "WP_WALTH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/16 v0, 0x2d

    goto/16 :goto_1

    :sswitch_2
    const-string v0, "WP_USP45"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/16 v0, 0x2c

    goto/16 :goto_1

    :sswitch_3
    const-string v0, "WP_SHOTG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    const/16 v0, 0x2b

    goto/16 :goto_1

    :sswitch_4
    const-string v0, "WP_SCOPE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    goto :goto_0

    :cond_4
    const/16 v0, 0x2a

    goto/16 :goto_1

    :sswitch_5
    const-string v0, "WP_LR300"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_0

    :cond_5
    const/16 v0, 0x29

    goto/16 :goto_1

    :sswitch_6
    const-string v0, "WP_KNIFE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_0

    :cond_6
    const/16 v0, 0x28

    goto/16 :goto_1

    :sswitch_7
    const-string v0, "WP_GROZA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_0

    :cond_7
    const/16 v0, 0x27

    goto/16 :goto_1

    :sswitch_8
    const-string v0, "WP_BINOC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_0

    :cond_8
    const/16 v0, 0x26

    goto/16 :goto_1

    :sswitch_9
    const-string v0, "E_STLK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto/16 :goto_0

    :cond_9
    const/16 v0, 0x25

    goto/16 :goto_1

    :sswitch_a
    const-string v0, "E_HLMT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto/16 :goto_0

    :cond_a
    const/16 v0, 0x24

    goto/16 :goto_1

    :sswitch_b
    const-string v0, "DET_SIMP"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b

    goto/16 :goto_0

    :cond_b
    const/16 v0, 0x23

    goto/16 :goto_1

    :sswitch_c
    const-string v0, "DET_SCIE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    goto/16 :goto_0

    :cond_c
    const/16 v0, 0x22

    goto/16 :goto_1

    :sswitch_d
    const-string v0, "DET_ELIT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    goto/16 :goto_0

    :cond_d
    const/16 v0, 0x21

    goto/16 :goto_1

    :sswitch_e
    const-string v0, "DET_ADVA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e

    goto/16 :goto_0

    :cond_e
    const/16 v0, 0x20

    goto/16 :goto_1

    :sswitch_f
    const-string v0, "W_GLAUNC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto/16 :goto_0

    :cond_f
    const/16 v0, 0x1f

    goto/16 :goto_1

    :sswitch_10
    const-string v0, "II_USEAB"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_0

    :cond_10
    const/16 v0, 0x1e

    goto/16 :goto_1

    :sswitch_11
    const-string v0, "II_MEDKI"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    goto/16 :goto_0

    :cond_11
    const/16 v0, 0x1d

    goto/16 :goto_1

    :sswitch_12
    const-string v0, "II_EXPLO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12

    goto/16 :goto_0

    :cond_12
    const/16 v0, 0x1c

    goto/16 :goto_1

    :sswitch_13
    const-string v0, "II_BOTTL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    goto/16 :goto_0

    :cond_13
    const/16 v0, 0x1b

    goto/16 :goto_1

    :sswitch_14
    const-string v0, "II_BANDG"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    goto/16 :goto_0

    :cond_14
    const/16 v0, 0x1a

    goto/16 :goto_1

    :sswitch_15
    const-string v0, "II_ATTCH"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto/16 :goto_0

    :cond_15
    const/16 v0, 0x19

    goto/16 :goto_1

    :sswitch_16
    const-string v0, "II_ANTIR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16

    goto/16 :goto_0

    :cond_16
    const/16 v0, 0x18

    goto/16 :goto_1

    :sswitch_17
    const-string v0, "EQU_STLK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17

    goto/16 :goto_0

    :cond_17
    const/16 v0, 0x17

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "EQU_SCIE"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto/16 :goto_0

    :cond_18
    const/16 v0, 0x16

    goto/16 :goto_1

    :sswitch_19
    const-string v0, "EQU_MLTR"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19

    goto/16 :goto_0

    :cond_19
    const/16 v0, 0x15

    goto/16 :goto_1

    :sswitch_1a
    const-string v0, "O_BACKPK"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a

    goto/16 :goto_0

    :cond_1a
    const/16 v0, 0x14

    goto/16 :goto_1

    :sswitch_1b
    const-string v0, "SCRPTART"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b

    goto/16 :goto_0

    :cond_1b
    const/16 v0, 0x13

    goto/16 :goto_1

    :sswitch_1c
    const-string v0, "WP_PM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c

    goto/16 :goto_0

    :cond_1c
    const/16 v0, 0x12

    goto/16 :goto_1

    :sswitch_1d
    const-string v0, "G_F1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d

    goto/16 :goto_0

    :cond_1d
    const/16 v0, 0x11

    goto/16 :goto_1

    :sswitch_1e
    const-string v0, "AMMO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e

    goto/16 :goto_0

    :cond_1e
    const/16 v0, 0x10

    goto/16 :goto_1

    :sswitch_1f
    const-string v0, "TORCH_S"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f

    goto/16 :goto_0

    :cond_1f
    const/16 v0, 0xf

    goto/16 :goto_1

    :sswitch_20
    const-string v0, "ARTEFACT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    goto/16 :goto_0

    :cond_20
    const/16 v0, 0xe

    goto/16 :goto_1

    :sswitch_21
    const-string v0, "EQU_EXO"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21

    goto/16 :goto_0

    :cond_21
    const/16 v0, 0xd

    goto/16 :goto_1

    :sswitch_22
    const-string v0, "D_SIMDET"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22

    goto/16 :goto_0

    :cond_22
    const/16 v0, 0xc

    goto/16 :goto_1

    :sswitch_23
    const-string v0, "D_FLALIT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    goto/16 :goto_0

    :cond_23
    const/16 v0, 0xb

    goto/16 :goto_1

    :sswitch_24
    const-string v0, "WP_VAL"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    goto/16 :goto_0

    :cond_24
    const/16 v0, 0xa

    goto/16 :goto_1

    :sswitch_25
    const-string v0, "WP_SVU"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25

    goto/16 :goto_0

    :cond_25
    const/16 v0, 0x9

    goto/16 :goto_1

    :sswitch_26
    const-string v0, "WP_SVD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26

    goto/16 :goto_0

    :cond_26
    const/16 v0, 0x8

    goto/16 :goto_1

    :sswitch_27
    const-string v0, "WP_RG6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_27

    goto/16 :goto_0

    :cond_27
    move v0, v1

    goto :goto_1

    :sswitch_28
    const-string v0, "II_FOOD"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_28

    goto/16 :goto_0

    :cond_28
    move v0, v2

    goto :goto_1

    :sswitch_29
    const-string v0, "WP_VINT"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_29

    goto/16 :goto_0

    :cond_29
    move v0, v3

    goto :goto_1

    :sswitch_2a
    const-string v0, "WP_RPG7"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a

    goto/16 :goto_0

    :cond_2a
    move v0, v4

    goto :goto_1

    :sswitch_2b
    const-string v0, "WP_HPSA"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b

    goto/16 :goto_0

    :cond_2b
    move v0, v5

    goto :goto_1

    :sswitch_2c
    const-string v0, "WP_BM16"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c

    goto/16 :goto_0

    :cond_2c
    const/4 v0, 0x2

    goto :goto_1

    :sswitch_2d
    const-string v0, "WP_AK74"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    goto/16 :goto_0

    :cond_2d
    move v0, v6

    goto :goto_1

    :sswitch_2e
    const-string v0, "W_SILENC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    goto/16 :goto_0

    :cond_2e
    const/4 v0, 0x0

    :goto_1
    const/16 v8, 0x320

    const/16 v9, 0x2bc

    const/16 v10, 0x1f4

    const/16 v11, 0x190

    const/16 v12, 0x64

    packed-switch v0, :pswitch_data_0

    .line 172
    const-string p1, "A_"

    invoke-virtual {p0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_2f

    return v12

    :cond_2f
    return v7

    :pswitch_0
    return v1

    .line 167
    :pswitch_1
    const-string p0, "mutant_"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_37

    const-string p0, "bezoar"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_37

    const-string p0, "mushroom"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_37

    const-string p0, "primanka_2"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_30

    goto :goto_5

    .line 168
    :cond_30
    const-string p0, "cigara"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_36

    const-string p0, "box_cigara"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_31

    goto :goto_4

    .line 169
    :cond_31
    const-string p0, "arc_art_box"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_35

    const-string p0, "caps_"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_32

    goto :goto_3

    .line 170
    :cond_32
    const-string p0, "bomba_timer"

    invoke-virtual {p1, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_34

    const-string p0, "detonator"

    invoke-virtual {p1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_33

    goto :goto_2

    :cond_33
    return v8

    :cond_34
    :goto_2
    return v10

    :cond_35
    :goto_3
    return v9

    :cond_36
    :goto_4
    return v11

    :cond_37
    :goto_5
    const/16 p0, 0x384

    return p0

    :pswitch_2
    const/16 p0, 0x12c

    return p0

    :pswitch_3
    return v10

    :pswitch_4
    return v12

    :pswitch_5
    return v9

    :pswitch_6
    const/16 p0, 0xc8

    return p0

    :pswitch_7
    return v8

    :pswitch_8
    return v11

    :pswitch_9
    return v3

    :pswitch_a
    return v2

    :pswitch_b
    return v6

    :pswitch_c
    return v4

    :pswitch_d
    return v5

    :pswitch_e
    const/16 p0, 0x258

    return p0

    :sswitch_data_0
    .sparse-switch
        -0x7f3f3ad4 -> :sswitch_2e
        -0x77e4c5d3 -> :sswitch_2d
        -0x77e44aaa -> :sswitch_2c
        -0x77e18104 -> :sswitch_2b
        -0x77dcf6cc -> :sswitch_2a
        -0x77db3ea1 -> :sswitch_29
        -0x686b97e3 -> :sswitch_28
        -0x66f69dc5 -> :sswitch_27
        -0x66f69825 -> :sswitch_26
        -0x66f69814 -> :sswitch_25
        -0x66f68f65 -> :sswitch_24
        -0x4aff2f49 -> :sswitch_23
        -0x34f51fc9 -> :sswitch_22
        -0x2edf721a -> :sswitch_21
        -0x1ad06832 -> :sswitch_20
        -0x19029f50 -> :sswitch_1f
        0x1eb6ce -> :sswitch_1e
        0x21b3a3 -> :sswitch_1d
        0x4efc923 -> :sswitch_1c
        0x16bef6fd -> :sswitch_1b
        0x24403f12 -> :sswitch_1a
        0x52f4a5b3 -> :sswitch_19
        0x52f73cc2 -> :sswitch_18
        0x52f77cf6 -> :sswitch_17
        0x5ab1c551 -> :sswitch_16
        0x5ab47ec7 -> :sswitch_15
        0x5ab9dcd3 -> :sswitch_14
        0x5ac05280 -> :sswitch_13
        0x5aeea061 -> :sswitch_12
        0x5b568c2b -> :sswitch_11
        0x5bcda7e9 -> :sswitch_10
        0x6c6c2036 -> :sswitch_f
        0x6e8e46da -> :sswitch_e
        0x6e9034de -> :sswitch_d
        0x6e967038 -> :sswitch_c
        0x6e968745 -> :sswitch_b
        0x7b1afd65 -> :sswitch_a
        0x7b201b5a -> :sswitch_9
        0x7b599415 -> :sswitch_8
        0x7ba42605 -> :sswitch_7
        0x7bda999f -> :sswitch_6
        0x7bea2d47 -> :sswitch_5
        0x7c466d4e -> :sswitch_4
        0x7c48b3a7 -> :sswitch_3
        0x7c69e28d -> :sswitch_2
        0x7c7dd7d0 -> :sswitch_1
        0x7e89265e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_a
        :pswitch_9
        :pswitch_9
        :pswitch_d
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_7
        :pswitch_4
        :pswitch_3
        :pswitch_b
        :pswitch_5
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_6
        :pswitch_2
        :pswitch_1
        :pswitch_2
        :pswitch_8
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_e
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_7
        :pswitch_6
        :pswitch_6
        :pswitch_7
        :pswitch_d
        :pswitch_0
        :pswitch_d
        :pswitch_e
        :pswitch_c
        :pswitch_b
        :pswitch_b
        :pswitch_3
    .end packed-switch
.end method

.method private static cleanText(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 1037
    const-string v0, "\\n"

    const-string v1, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "%c\\[[^\\]]*\\]"

    const-string v2, ""

    invoke-virtual {p0, v0, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "[ \t]*\n[ \t]*"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\n{3,}"

    const-string v1, "\n\n"

    .line 1038
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private closeArmory()V
    .locals 2

    .line 1771
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0}, Lru/stalker/soc/Armory;->onHide()V

    .line 1772
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lru/stalker/soc/Armory;->setVisibility(I)V

    const/4 v0, 0x0

    .line 1773
    iput-object v0, p0, Lru/stalker/soc/ShopPage;->pendingBuy:Lru/stalker/soc/ShopPage$Item;

    return-void
.end method

.method private closeDetail()V
    .locals 4

    .line 1602
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_0

    goto :goto_0

    .line 1603
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 1604
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xa0

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1605
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/ShopPage;)V

    .line 1606
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 1610
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private closeTopup()V
    .locals 3

    .line 2541
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->hideKeyboard()V

    .line 2542
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x96

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda19;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2547
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private downloadThen(Lru/stalker/soc/ShopPacks$Pack;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 8

    .line 1101
    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->packBusy:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1102
    iput-boolean v0, p0, Lru/stalker/soc/ShopPage;->packBusy:Z

    .line 1103
    invoke-virtual {p2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    .line 1104
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043c\u043e\u0434\u0435\u043b\u0438\u2026"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x3f4ccccd    # 0.8f

    .line 1105
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1106
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->gameDir()Ljava/io/File;

    move-result-object v3

    .line 1107
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda64;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda64;-><init>(Lru/stalker/soc/ShopPage;Ljava/io/File;Lru/stalker/soc/ShopPacks$Pack;Landroid/widget/TextView;Ljava/lang/CharSequence;Ljava/lang/Runnable;)V

    const-string p1, "shop-pack"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1136
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private drawItem(Landroid/graphics/Canvas;Lru/stalker/soc/ShopPage$Item;FFFFFFZ)V
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 2729
    sget-object v3, Lru/stalker/soc/ShopPage;->TIER_COLOR:[I

    iget v4, v2, Lru/stalker/soc/ShopPage$Item;->tier:I

    aget v10, v3, v4

    add-float v3, p3, p5

    const/high16 v11, 0x40000000    # 2.0f

    div-float v13, v3, v11

    add-float v3, p4, p6

    div-float v14, v3, v11

    .line 2731
    invoke-virtual {v2}, Lru/stalker/soc/ShopPage$Item;->special()Z

    move-result v3

    const/4 v4, 0x0

    if-eqz v3, :cond_0

    iget v3, v0, Lru/stalker/soc/ShopPage;->phase:F

    float-to-double v5, v3

    const-wide v7, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    mul-double/2addr v5, v7

    const-wide/high16 v7, 0x4008000000000000L    # 3.0

    mul-double/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v3, v5

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v3, v5

    add-float/2addr v3, v5

    goto :goto_0

    :cond_0
    move v3, v4

    .line 2732
    :goto_0
    iget-object v12, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    move v5, v3

    new-instance v3, Landroid/graphics/RadialGradient;

    sget-object v6, Lru/stalker/soc/ShopPage;->TIER_GLOW:[F

    iget v7, v2, Lru/stalker/soc/ShopPage$Item;->tier:I

    aget v6, v6, v7

    if-eqz p9, :cond_1

    const v4, 0x3da3d70a    # 0.08f

    :cond_1
    add-float/2addr v6, v4

    const v4, 0x3dcccccd    # 0.1f

    mul-float/2addr v4, v5

    add-float/2addr v6, v4

    invoke-static {v10, v6}, Lru/stalker/soc/SettingsWidgets;->alpha(IF)I

    move-result v7

    const/4 v8, 0x0

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move/from16 v6, p7

    move v4, v13

    move v5, v14

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2733
    iget-object v3, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v14, v6, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2734
    iget-object v3, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2735
    invoke-virtual {v2}, Lru/stalker/soc/ShopPage$Item;->special()Z

    move-result v3

    const/4 v5, 0x0

    if-eqz v3, :cond_5

    const/16 v3, 0x1d

    .line 2737
    new-array v3, v3, [I

    move v7, v5

    :goto_1
    const/16 v8, 0x1c

    if-ge v7, v8, :cond_4

    and-int/lit8 v8, v7, 0x1

    if-nez v8, :cond_3

    if-eqz p9, :cond_2

    const v8, 0x3e6147ae    # 0.22f

    goto :goto_2

    :cond_2
    const v8, 0x3e23d70a    # 0.16f

    .line 2738
    :goto_2
    invoke-static {v10, v8}, Lru/stalker/soc/SettingsWidgets;->alpha(IF)I

    move-result v8

    goto :goto_3

    :cond_3
    move v8, v5

    :goto_3
    aput v8, v3, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 2739
    :cond_4
    aget v7, v3, v5

    aput v7, v3, v8

    .line 2740
    new-instance v7, Landroid/graphics/SweepGradient;

    invoke-direct {v7, v13, v14, v3, v4}, Landroid/graphics/SweepGradient;-><init>(FF[I[F)V

    .line 2741
    new-instance v12, Landroid/graphics/RadialGradient;

    const v3, 0x3f866666    # 1.05f

    mul-float v15, v6, v3

    const/16 v17, 0x0

    sget-object v18, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/high16 v16, -0x1000000

    invoke-direct/range {v12 .. v18}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    .line 2742
    iget-object v3, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    new-instance v6, Landroid/graphics/ComposeShader;

    sget-object v8, Landroid/graphics/PorterDuff$Mode;->DST_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v6, v7, v12, v8}, Landroid/graphics/ComposeShader;-><init>(Landroid/graphics/Shader;Landroid/graphics/Shader;Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2743
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 2744
    iget v3, v0, Lru/stalker/soc/ShopPage;->phase:F

    const/high16 v6, 0x43b40000    # 360.0f

    mul-float/2addr v3, v6

    invoke-virtual {v1, v3, v13, v14}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 2745
    iget-object v3, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v13, v14, v15, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 2746
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 2747
    iget-object v3, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 2749
    :cond_5
    iget-object v3, v2, Lru/stalker/soc/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    if-nez v3, :cond_6

    return-void

    .line 2750
    :cond_6
    iget-object v3, v2, Lru/stalker/soc/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget-object v6, v2, Lru/stalker/soc/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    int-to-float v6, v6

    sub-float v7, p5, p3

    div-float/2addr v7, v3

    sub-float v8, p6, p4

    div-float/2addr v8, v6

    .line 2751
    invoke-static {v7, v8}, Ljava/lang/Math;->min(FF)F

    move-result v7

    move/from16 v8, p8

    invoke-static {v8, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    mul-float/2addr v3, v7

    mul-float/2addr v6, v7

    .line 2753
    iget-object v8, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    div-float v9, v3, v11

    sub-float v10, v13, v9

    div-float v11, v6, v11

    sub-float v12, v14, v11

    add-float/2addr v13, v9

    add-float/2addr v14, v11

    invoke-virtual {v8, v10, v12, v13, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 2755
    iget-object v8, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2756
    iget-object v8, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    const v9, 0x3f333333    # 0.7f

    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    int-to-float v9, v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 2757
    iget-object v8, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    if-eqz p9, :cond_7

    const v9, 0x16fff0c8

    goto :goto_4

    :cond_7
    const v9, 0x10fff0c8

    :goto_4
    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setColor(I)V

    .line 2758
    iget v8, v2, Lru/stalker/soc/ShopPage$Item;->gw:I

    int-to-float v8, v8

    div-float/2addr v3, v8

    iget v8, v2, Lru/stalker/soc/ShopPage$Item;->gh:I

    int-to-float v8, v8

    div-float/2addr v6, v8

    move v8, v5

    .line 2759
    :goto_5
    iget v9, v2, Lru/stalker/soc/ShopPage$Item;->gw:I

    if-gt v8, v9, :cond_8

    iget-object v9, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget v9, v9, Landroid/graphics/RectF;->left:F

    int-to-float v10, v8

    mul-float/2addr v10, v3

    add-float/2addr v9, v10

    iget-object v11, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    iget-object v12, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget v12, v12, Landroid/graphics/RectF;->left:F

    add-float/2addr v12, v10

    iget-object v10, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->bottom:F

    iget-object v13, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    move-object/from16 p3, v1

    move/from16 p4, v9

    move/from16 p7, v10

    move/from16 p5, v11

    move/from16 p6, v12

    move-object/from16 p8, v13

    invoke-virtual/range {p3 .. p8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v8, v8, 0x1

    move-object/from16 v1, p1

    goto :goto_5

    :cond_8
    move v1, v5

    .line 2760
    :goto_6
    iget v3, v2, Lru/stalker/soc/ShopPage$Item;->gh:I

    if-gt v1, v3, :cond_9

    iget-object v3, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v8, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    int-to-float v9, v1

    mul-float/2addr v9, v6

    add-float/2addr v8, v9

    iget-object v10, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget v10, v10, Landroid/graphics/RectF;->right:F

    iget-object v11, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget v11, v11, Landroid/graphics/RectF;->top:F

    add-float/2addr v11, v9

    iget-object v9, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    move-object/from16 p3, p1

    move/from16 p4, v3

    move/from16 p5, v8

    move-object/from16 p8, v9

    move/from16 p6, v10

    move/from16 p7, v11

    invoke-virtual/range {p3 .. p8}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object/from16 v3, p3

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_9
    move-object/from16 v3, p1

    .line 2761
    iget-object v1, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 2762
    iget-object v1, v2, Lru/stalker/soc/ShopPage$Item;->shadow:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_b

    .line 2763
    iget-object v1, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    const/high16 v6, -0x40000000    # -2.0f

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 2764
    iget-object v1, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v6, v2, Lru/stalker/soc/ShopPage$Item;->shadowOff:[I

    aget v6, v6, v5

    int-to-float v6, v6

    mul-float/2addr v6, v7

    add-float/2addr v1, v6

    iget-object v6, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->top:F

    iget-object v8, v2, Lru/stalker/soc/ShopPage$Item;->shadowOff:[I

    const/4 v9, 0x1

    aget v8, v8, v9

    int-to-float v8, v8

    mul-float/2addr v8, v7

    add-float/2addr v6, v8

    if-eqz p9, :cond_a

    const/high16 v8, 0x40a00000    # 5.0f

    goto :goto_7

    :cond_a
    const/high16 v8, 0x40400000    # 3.0f

    :goto_7
    invoke-direct {v0, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    int-to-float v8, v8

    add-float/2addr v6, v8

    .line 2765
    new-instance v8, Landroid/graphics/Rect;

    iget-object v9, v2, Lru/stalker/soc/ShopPage$Item;->shadow:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    iget-object v10, v2, Lru/stalker/soc/ShopPage$Item;->shadow:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    invoke-direct {v8, v5, v5, v9, v10}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 2766
    new-instance v5, Landroid/graphics/RectF;

    iget-object v9, v2, Lru/stalker/soc/ShopPage$Item;->shadow:Landroid/graphics/Bitmap;

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    mul-float/2addr v9, v7

    add-float/2addr v9, v1

    iget-object v10, v2, Lru/stalker/soc/ShopPage$Item;->shadow:Landroid/graphics/Bitmap;

    invoke-virtual {v10}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v10

    int-to-float v10, v10

    mul-float/2addr v10, v7

    add-float/2addr v10, v6

    invoke-direct {v5, v1, v6, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2767
    iget-object v1, v2, Lru/stalker/soc/ShopPage$Item;->shadow:Landroid/graphics/Bitmap;

    iget-object v6, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, v8, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 2769
    :cond_b
    iget-object v1, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 2770
    iget-object v1, v2, Lru/stalker/soc/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    iget-object v2, v0, Lru/stalker/soc/ShopPage;->rf:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v1, v4, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method static drawToken(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V
    .locals 11

    .line 3396
    sget-object v0, Lru/stalker/soc/ShopPage;->coinArt:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 3397
    invoke-virtual {p1}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v0

    .line 3398
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3399
    sget-object v2, Lru/stalker/soc/ShopPage;->coinArt:Landroid/graphics/Bitmap;

    new-instance v3, Landroid/graphics/RectF;

    const v4, 0x3f8f5c29    # 1.12f

    mul-float/2addr p4, v4

    sub-float v4, p2, p4

    sub-float v5, p3, p4

    add-float/2addr p2, p4

    add-float/2addr p3, p4

    invoke-direct {v3, v4, v5, p2, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p0, v2, v1, v3, p1}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 3400
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void

    .line 3403
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v0

    .line 3404
    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3405
    new-instance v3, Landroid/graphics/LinearGradient;

    sub-float v5, p3, p4

    add-float v7, p3, p4

    const v9, -0xa84dea

    sget-object v10, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v8, -0x52008e

    move v6, p2

    move v4, p2

    invoke-direct/range {v3 .. v10}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p1, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3406
    invoke-virtual {p0, v4, p3, p4, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 3407
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3408
    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p2, 0x3dcccccd    # 0.1f

    mul-float/2addr p2, p4

    .line 3409
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p2, -0xbb75ee

    .line 3410
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    const p2, 0x3f51eb85    # 0.82f

    mul-float/2addr p2, p4

    .line 3411
    invoke-virtual {p0, v4, p3, p2, p1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 3412
    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const p2, -0xdcb5f8

    .line 3413
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 3414
    new-instance v6, Landroid/graphics/RectF;

    const v1, 0x3f19999a    # 0.6f

    mul-float/2addr v1, p4

    sub-float v2, v4, v1

    sub-float v3, p3, v1

    add-float v5, v4, v1

    add-float/2addr v1, p3

    invoke-direct {v6, v2, v3, v5, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v1, 0x0

    :goto_0
    const/4 v2, 0x3

    if-ge v1, v2, :cond_1

    mul-int/lit8 v2, v1, 0x78

    add-int/lit16 v2, v2, -0xb4

    int-to-float v7, v2

    const/high16 v8, 0x42700000    # 60.0f

    const/4 v9, 0x1

    move-object v5, p0

    move-object v10, p1

    .line 3415
    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    move-object v5, p0

    move-object v10, p1

    const p0, -0x7917c0

    .line 3416
    invoke-virtual {v10, p0}, Landroid/graphics/Paint;->setColor(I)V

    const p0, 0x3e570a3d    # 0.21f

    mul-float/2addr p0, p4

    .line 3417
    invoke-virtual {v5, v4, p3, p0, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 3418
    invoke-virtual {v10, p2}, Landroid/graphics/Paint;->setColor(I)V

    const p0, 0x3df5c28f    # 0.12f

    mul-float/2addr p4, p0

    .line 3419
    invoke-virtual {v5, v4, p3, p4, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 3420
    invoke-virtual {v10, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private dropTopupWeb()V
    .locals 1

    .line 2193
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->topupWeb:Lru/stalker/soc/TopupWeb;

    if-eqz v0, :cond_0

    .line 2194
    invoke-virtual {v0}, Lru/stalker/soc/TopupWeb;->destroy()V

    const/4 v0, 0x0

    .line 2195
    iput-object v0, p0, Lru/stalker/soc/ShopPage;->topupWeb:Lru/stalker/soc/TopupWeb;

    :cond_0
    return-void
.end method

.method private static dxt([BIII[III)V
    .locals 29

    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v2, p5

    move/from16 v3, p6

    .line 3541
    div-int v4, v0, v3

    div-int v5, v1, v3

    const/4 v6, 0x4

    .line 3542
    new-array v7, v6, [I

    const/16 v8, 0x8

    new-array v9, v8, [I

    move/from16 v11, p1

    const/4 v12, 0x0

    :goto_0
    add-int/lit8 v13, v1, 0x3

    .line 3543
    div-int/2addr v13, v6

    if-ge v12, v13, :cond_11

    const/4 v13, 0x0

    :goto_1
    add-int/lit8 v14, v0, 0x3

    .line 3544
    div-int/2addr v14, v6

    if-ge v13, v14, :cond_10

    const/4 v14, 0x5

    const/16 v6, 0xff

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    if-ne v2, v14, :cond_3

    const/16 p1, 0x1

    .line 3547
    aget-byte v10, p0, v11

    and-int/2addr v10, v6

    add-int/lit8 v19, v11, 0x1

    aget-byte v8, p0, v19

    and-int/2addr v8, v6

    move/from16 v15, v16

    :goto_2
    const/4 v14, 0x6

    if-ge v15, v14, :cond_0

    add-int/lit8 v14, v11, 0x2

    add-int/2addr v14, v15

    .line 3548
    aget-byte v14, p0, v14

    and-int/2addr v14, v6

    move/from16 v23, v6

    move-object/from16 v22, v7

    int-to-long v6, v14

    mul-int/lit8 v14, v15, 0x8

    shl-long/2addr v6, v14

    or-long v17, v17, v6

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v7, v22

    move/from16 v6, v23

    goto :goto_2

    :cond_0
    move/from16 v23, v6

    move-object/from16 v22, v7

    .line 3549
    aput v10, v9, v16

    .line 3550
    aput v8, v9, p1

    const/4 v6, 0x7

    if-le v10, v8, :cond_1

    move/from16 v7, p1

    :goto_3
    if-ge v7, v6, :cond_4

    add-int/lit8 v14, v7, 0x1

    rsub-int/lit8 v15, v7, 0x7

    mul-int/2addr v15, v10

    mul-int/2addr v7, v8

    add-int/2addr v15, v7

    .line 3551
    div-int/2addr v15, v6

    aput v15, v9, v14

    move v7, v14

    goto :goto_3

    :cond_1
    move/from16 v7, p1

    :goto_4
    const/4 v15, 0x5

    if-ge v7, v15, :cond_2

    add-int/lit8 v24, v7, 0x1

    rsub-int/lit8 v21, v7, 0x5

    mul-int v21, v21, v10

    mul-int/2addr v7, v8

    add-int v21, v21, v7

    .line 3553
    div-int/lit8 v7, v21, 0x5

    aput v7, v9, v24

    move/from16 v7, v24

    goto :goto_4

    .line 3554
    :cond_2
    aput v16, v9, v14

    .line 3555
    aput v23, v9, v6

    goto :goto_6

    :cond_3
    move/from16 v23, v6

    move-object/from16 v22, v7

    const/16 p1, 0x1

    const/4 v6, 0x3

    if-ne v2, v6, :cond_5

    move/from16 v6, v16

    :goto_5
    const/16 v7, 0x8

    if-ge v6, v7, :cond_4

    add-int v7, v11, v6

    .line 3559
    aget-byte v7, p0, v7

    move/from16 v8, v23

    and-int/2addr v7, v8

    int-to-long v7, v7

    mul-int/lit8 v10, v6, 0x8

    shl-long/2addr v7, v10

    or-long v17, v17, v7

    add-int/lit8 v6, v6, 0x1

    const/16 v23, 0xff

    goto :goto_5

    :cond_4
    :goto_6
    add-int/lit8 v11, v11, 0x8

    .line 3562
    :cond_5
    aget-byte v6, p0, v11

    const/16 v8, 0xff

    and-int/2addr v6, v8

    add-int/lit8 v7, v11, 0x1

    aget-byte v7, p0, v7

    and-int/2addr v7, v8

    const/16 v20, 0x8

    shl-int/lit8 v7, v7, 0x8

    or-int/2addr v6, v7

    add-int/lit8 v7, v11, 0x2

    aget-byte v7, p0, v7

    and-int/2addr v7, v8

    add-int/lit8 v10, v11, 0x3

    aget-byte v10, p0, v10

    and-int/2addr v10, v8

    shl-int/lit8 v10, v10, 0x8

    or-int/2addr v7, v10

    add-int/lit8 v10, v11, 0x4

    .line 3563
    aget-byte v10, p0, v10

    and-int/2addr v10, v8

    add-int/lit8 v14, v11, 0x5

    aget-byte v14, p0, v14

    and-int/2addr v14, v8

    shl-int/lit8 v14, v14, 0x8

    or-int/2addr v10, v14

    add-int/lit8 v14, v11, 0x6

    aget-byte v14, p0, v14

    and-int/2addr v14, v8

    const/16 v15, 0x10

    shl-int/2addr v14, v15

    or-int/2addr v10, v14

    add-int/lit8 v14, v11, 0x7

    aget-byte v14, p0, v14

    and-int/2addr v14, v8

    shl-int/lit8 v14, v14, 0x18

    or-int/2addr v10, v14

    const/16 v20, 0x8

    add-int/lit8 v11, v11, 0x8

    .line 3565
    invoke-static {v6}, Lru/stalker/soc/ShopPage;->rgb565(I)I

    move-result v14

    aput v14, v22, v16

    .line 3566
    invoke-static {v7}, Lru/stalker/soc/ShopPage;->rgb565(I)I

    move-result v14

    aput v14, v22, p1

    move/from16 v8, p1

    if-ne v2, v8, :cond_7

    if-le v6, v7, :cond_6

    goto :goto_7

    :cond_6
    move/from16 v6, v16

    goto :goto_8

    :cond_7
    :goto_7
    move v6, v8

    :goto_8
    if-eqz v6, :cond_8

    .line 3569
    aget v15, v22, v16

    const/4 v7, 0x3

    const/16 v25, 0x2

    invoke-static {v15, v14, v8, v7}, Lru/stalker/soc/ShopPage;->lerp(IIII)I

    move-result v14

    aput v14, v22, v25

    .line 3570
    aget v14, v22, v16

    aget v15, v22, v8

    move/from16 v8, v25

    invoke-static {v14, v15, v8, v7}, Lru/stalker/soc/ShopPage;->lerp(IIII)I

    move-result v8

    aput v8, v22, v7

    goto :goto_9

    :cond_8
    const/4 v7, 0x3

    const/4 v8, 0x2

    .line 3572
    aget v15, v22, v16

    move/from16 v19, v7

    const/4 v7, 0x1

    invoke-static {v15, v14, v7, v8}, Lru/stalker/soc/ShopPage;->lerp(IIII)I

    move-result v14

    aput v14, v22, v8

    .line 3573
    aput v16, v22, v19

    :goto_9
    move/from16 v7, v16

    :goto_a
    const/16 v8, 0x10

    if-ge v7, v8, :cond_f

    mul-int/lit8 v14, v13, 0x4

    and-int/lit8 v15, v7, 0x3

    add-int/2addr v14, v15

    mul-int/lit8 v15, v12, 0x4

    shr-int/lit8 v24, v7, 0x2

    add-int v15, v15, v24

    if-ge v14, v0, :cond_e

    if-lt v15, v1, :cond_9

    goto :goto_d

    :cond_9
    const/4 v8, 0x1

    if-le v3, v8, :cond_a

    .line 3578
    rem-int v25, v14, v3

    if-nez v25, :cond_e

    rem-int v25, v15, v3

    if-nez v25, :cond_e

    div-int v8, v14, v3

    if-ge v8, v4, :cond_e

    div-int v8, v15, v3

    if-lt v8, v5, :cond_a

    goto :goto_d

    :cond_a
    mul-int/lit8 v8, v7, 0x2

    ushr-int v8, v10, v8

    const/4 v0, 0x3

    and-int/2addr v8, v0

    const/4 v0, 0x5

    if-ne v2, v0, :cond_b

    mul-int/lit8 v21, v7, 0x3

    ushr-long v25, v17, v21

    const-wide/16 v27, 0x7

    and-long v0, v25, v27

    long-to-int v0, v0

    .line 3581
    aget v0, v9, v0

    :goto_b
    move v1, v0

    const/4 v0, 0x3

    goto :goto_c

    :cond_b
    const/4 v0, 0x3

    if-ne v2, v0, :cond_c

    mul-int/lit8 v1, v7, 0x4

    ushr-long v25, v17, v1

    const-wide/16 v27, 0xf

    and-long v0, v25, v27

    long-to-int v0, v0

    mul-int/lit8 v0, v0, 0x11

    goto :goto_b

    :cond_c
    const/4 v0, 0x3

    if-nez v6, :cond_d

    if-ne v8, v0, :cond_d

    move/from16 v1, v16

    goto :goto_c

    :cond_d
    const/16 v1, 0xff

    .line 3584
    :goto_c
    div-int/2addr v15, v3

    mul-int/2addr v15, v4

    div-int/2addr v14, v3

    add-int/2addr v15, v14

    shl-int/lit8 v1, v1, 0x18

    aget v8, v22, v8

    const v14, 0xffffff

    and-int/2addr v8, v14

    or-int/2addr v1, v8

    aput v1, p4, v15

    goto :goto_e

    :cond_e
    :goto_d
    const/4 v0, 0x3

    :goto_e
    add-int/lit8 v7, v7, 0x1

    move/from16 v0, p2

    move/from16 v1, p3

    goto :goto_a

    :cond_f
    add-int/lit8 v13, v13, 0x1

    move/from16 v0, p2

    move/from16 v1, p3

    move/from16 v8, v20

    move-object/from16 v7, v22

    const/4 v6, 0x4

    goto/16 :goto_1

    :cond_10
    move-object/from16 v22, v7

    move/from16 v20, v8

    const/16 v16, 0x0

    add-int/lit8 v12, v12, 0x1

    move/from16 v0, p2

    move/from16 v1, p3

    const/4 v6, 0x4

    goto/16 :goto_0

    :cond_11
    return-void
.end method

.method static fmt(J)Ljava/lang/String;
    .locals 4

    .line 3628
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    .line 3629
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 3630
    :goto_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    if-lez v2, :cond_0

    .line 3631
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    sub-int/2addr v3, v2

    rem-int/lit8 v3, v3, 0x3

    if-nez v3, :cond_0

    const/16 v3, 0x202f

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 3632
    :cond_0
    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const-wide/16 v2, 0x0

    cmp-long p0, p0, v2

    if-gez p0, :cond_2

    .line 3634
    const-string p0, "\u2212"

    goto :goto_1

    :cond_2
    const-string p0, ""

    :goto_1
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static fmt1(F)Ljava/lang/String;
    .locals 2

    .line 3638
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.1f"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 3639
    const-string v0, ".0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x2

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    const/16 v0, 0x2e

    const/16 v1, 0x2c

    .line 3640
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static fmt2(F)Ljava/lang/String;
    .locals 2

    .line 3644
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.2f"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 3645
    :goto_0
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "0"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_1
    const/16 v0, 0x2e

    const/16 v1, 0x2c

    .line 3646
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static fmtWeight(F)Ljava/lang/String;
    .locals 1

    .line 3650
    invoke-static {p0}, Lru/stalker/soc/ShopPage;->fmt2(F)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u043a\u0433"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static frac(FF)F
    .locals 2

    const/4 v0, 0x0

    cmpg-float v1, p1, v0

    if-gtz v1, :cond_0

    return v0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    div-float/2addr p0, p1

    .line 2694
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const p1, 0x3d23d70a    # 0.04f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private fresh()V
    .locals 2

    .line 3692
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 3693
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 3694
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 3695
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private giftItem(Lru/stalker/soc/ShopPage$Item;)Lru/stalker/soc/ShopPage$GiftItem;
    .locals 5

    .line 650
    new-instance v0, Lru/stalker/soc/ShopPage$GiftItem;

    invoke-direct {v0}, Lru/stalker/soc/ShopPage$GiftItem;-><init>()V

    .line 651
    iget-object v1, p1, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    iput-object v1, v0, Lru/stalker/soc/ShopPage$GiftItem;->s:Ljava/lang/String;

    .line 652
    iget-object v1, p1, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    iput-object v1, v0, Lru/stalker/soc/ShopPage$GiftItem;->name:Ljava/lang/String;

    .line 653
    invoke-static {p1}, Lru/stalker/soc/ShopPage;->kind(Lru/stalker/soc/ShopPage$Item;)Ljava/lang/String;

    move-result-object v1

    iget v2, p1, Lru/stalker/soc/ShopPage$Item;->weight:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-lez v2, :cond_0

    iget v2, p1, Lru/stalker/soc/ShopPage$Item;->weight:F

    invoke-static {v2}, Lru/stalker/soc/ShopPage;->fmtWeight(F)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_0
    const-string v2, ""

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/soc/ShopPage$GiftItem;->sub:Ljava/lang/String;

    .line 654
    sget-object v1, Lru/stalker/soc/ShopPage;->TIER_NAME:[Ljava/lang/String;

    iget v2, p1, Lru/stalker/soc/ShopPage$Item;->tier:I

    aget-object v1, v1, v2

    iput-object v1, v0, Lru/stalker/soc/ShopPage$GiftItem;->tier:Ljava/lang/String;

    .line 655
    sget-object v1, Lru/stalker/soc/ShopPage;->TIER_COLOR:[I

    iget v2, p1, Lru/stalker/soc/ShopPage$Item;->tier:I

    aget v1, v1, v2

    iput v1, v0, Lru/stalker/soc/ShopPage$GiftItem;->tierColor:I

    .line 656
    iget v1, p1, Lru/stalker/soc/ShopPage$Item;->price:I

    iput v1, v0, Lru/stalker/soc/ShopPage$GiftItem;->price:I

    .line 657
    invoke-virtual {p1}, Lru/stalker/soc/ShopPage$Item;->stackable()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_1

    iget v1, p1, Lru/stalker/soc/ShopPage$Item;->maxQty:I

    if-le v1, v2, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    iput-boolean v1, v0, Lru/stalker/soc/ShopPage$GiftItem;->stackable:Z

    .line 658
    iget-boolean v1, v0, Lru/stalker/soc/ShopPage$GiftItem;->stackable:Z

    if-eqz v1, :cond_2

    const/16 v1, 0xa

    iget v2, p1, Lru/stalker/soc/ShopPage$Item;->maxQty:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    :cond_2
    iput v2, v0, Lru/stalker/soc/ShopPage$GiftItem;->maxQty:I

    .line 659
    iget-object p1, p1, Lru/stalker/soc/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    iput-object p1, v0, Lru/stalker/soc/ShopPage$GiftItem;->icon:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method private gunsFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 7

    .line 2712
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 2713
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/ShopPage$Item;

    .line 2714
    iget v4, v2, Lru/stalker/soc/ShopPage$Item;->cat:I

    if-eqz v4, :cond_1

    goto :goto_0

    .line 2715
    :cond_1
    const-string v4, "ammo_class"

    invoke-virtual {v2, v4}, Lru/stalker/soc/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 2717
    :cond_2
    const-string v5, ","

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    array-length v5, v4

    :goto_1
    if-ge v3, v5, :cond_0

    aget-object v6, v4, v3

    .line 2718
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, v2, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_3

    iget-object v6, v2, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 2720
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    const/4 p1, 0x0

    return-object p1

    .line 2721
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    const-string v1, ", "

    const/4 v2, 0x4

    if-le p1, v2, :cond_6

    invoke-interface {v0, v3, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0438 \u0435\u0449\u0451 "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 2722
    :cond_6
    invoke-static {v1, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static hasCyrillic(Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 1042
    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1043
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x400

    if-lt v2, v3, :cond_0

    const/16 v3, 0x4ff

    if-gt v2, v3, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private static hasSynth(Ljava/util/List;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;)Z"
        }
    .end annotation

    .line 1050
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/soc/ShopPage$Item;

    iget-boolean v0, v0, Lru/stalker/soc/ShopPage$Item;->synth:Z

    if-eqz v0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private hideKeyboard()V
    .locals 3

    .line 2452
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    const-string v1, "input_method"

    .line 2453
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    .line 2454
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void
.end method

.method private hidePage()V
    .locals 2

    const/4 v0, 0x0

    .line 1347
    iput v0, p0, Lru/stalker/soc/ShopPage;->page:I

    .line 1348
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->home:Lru/stalker/soc/ShopHome;

    invoke-virtual {v0}, Lru/stalker/soc/ShopHome;->onHide()V

    .line 1349
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->pageArea:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1350
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->pageArea:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    return-void
.end method

.method private static historyText(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 10

    .line 899
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041f\u041e\u041a\u0423\u041f\u041a\u0418\n"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 900
    const-string v1, "orders"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v2, "topups"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    const/16 v2, 0xa

    .line 902
    const-string v3, "at"

    const/4 v4, 0x0

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-nez v5, :cond_0

    goto/16 :goto_3

    :cond_0
    move v5, v4

    .line 903
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_5

    .line 904
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v6, :cond_1

    goto :goto_2

    .line 906
    :cond_1
    invoke-virtual {v6, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/soc/ShopPage;->when(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u2014 "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "name"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 907
    const-string v7, "n"

    const/4 v8, 0x1

    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    if-le v9, v8, :cond_2

    const-string v8, " \u00d7"

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 908
    :cond_2
    const-string v7, ", "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "total"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-static {v7, v8}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u0436\u0435\u0442. \u00b7 "

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Lru/stalker/soc/ShopPage;->HISTORY_GAMES:Ljava/util/Map;

    const-string v8, "game"

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v7, v9, v8}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 909
    const-string v7, "delivered"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, ""

    goto :goto_1

    :cond_3
    const-string v6, " \u00b7 \u0436\u0434\u0451\u0442 \u0434\u043e\u0441\u0442\u0430\u0432\u043a\u0438 \u0432 \u0438\u0433\u0440\u0435"

    :goto_1
    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 902
    :cond_4
    :goto_3
    const-string v1, "\u041f\u043e\u043a\u0443\u043f\u043e\u043a \u043f\u043e\u043a\u0430 \u043d\u0435\u0442.\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 911
    :cond_5
    const-string v1, "\n\u041f\u041e\u041f\u041e\u041b\u041d\u0415\u041d\u0418\u042f \u0418 \u041f\u041e\u0414\u0410\u0420\u041a\u0418\n"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz p0, :cond_d

    .line 912
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_6

    goto/16 :goto_7

    .line 913
    :cond_6
    :goto_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v4, v1, :cond_e

    .line 914
    invoke-virtual {p0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_7

    goto :goto_6

    .line 916
    :cond_7
    const-string v5, "kind"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 917
    const-string v6, "topup"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    const-string v5, "\u043f\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u0435"

    goto :goto_5

    :cond_8
    const-string v6, "gift"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    const-string v5, "\u043f\u043e\u0434\u0430\u0440\u043e\u043a"

    goto :goto_5

    :cond_9
    const-string v6, "prize"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    const-string v5, "\u043f\u0440\u0438\u0437\u043e\u0432\u043e\u0439 \u0444\u043e\u043d\u0434"

    goto :goto_5

    .line 918
    :cond_a
    const-string v6, "welcome"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    const-string v5, "\u043f\u0440\u0438\u0432\u0435\u0442\u0441\u0442\u0432\u0435\u043d\u043d\u044b\u0435 \u0436\u0435\u0442\u043e\u043d\u044b"

    goto :goto_5

    :cond_b
    const-string v6, "legend"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_c

    const-string v5, "\u043b\u0435\u0433\u0435\u043d\u0434\u0430 \u0434\u043d\u044f"

    goto :goto_5

    :cond_c
    const-string v5, "\u043d\u0430\u0447\u0438\u0441\u043b\u0435\u043d\u0438\u0435"

    .line 919
    :goto_5
    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/soc/ShopPage;->when(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u2014 +"

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "tokens"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v6, v7}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0436\u0435\u0442., "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    :goto_6
    add-int/lit8 v4, v4, 0x1

    goto :goto_4

    .line 912
    :cond_d
    :goto_7
    const-string p0, "\u041f\u043e\u043a\u0430 \u043d\u0435\u0442.\n"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 921
    :cond_e
    const-string p0, "\n\u041a\u0443\u043f\u043b\u0435\u043d\u043d\u044b\u0435 \u0432\u0435\u0449\u0438 \u0434\u043e\u0441\u0442\u0430\u0432\u043b\u044f\u044e\u0442\u0441\u044f \u0432 \u0440\u044e\u043a\u0437\u0430\u043a \u0432 \u0438\u0433\u0440\u0435 \u043e\u0434\u0438\u043d \u0440\u0430\u0437; \u0436\u0435\u0442\u043e\u043d\u044b \u0438 \u0444\u043e\u0440\u043c\u044b \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d\u044b \u043a \u043a\u043e\u0448\u0435\u043b\u044c\u043a\u0443 \u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u044e\u0442\u0441\u044f \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 922
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private homeHost()Lru/stalker/soc/ShopHome$Host;
    .locals 1

    .line 1354
    new-instance v0, Lru/stalker/soc/ShopPage$4;

    invoke-direct {v0, p0}, Lru/stalker/soc/ShopPage$4;-><init>(Lru/stalker/soc/ShopPage;)V

    return-object v0
.end method

.method static iconCell(Landroid/graphics/Bitmap;II)I
    .locals 3

    const/4 v0, 0x1

    :goto_0
    if-lez p1, :cond_0

    if-lez p2, :cond_0

    mul-int/lit8 v1, p1, 0x32

    mul-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x2

    .line 3482
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    if-gt v1, v2, :cond_0

    mul-int/lit8 v1, p2, 0x32

    mul-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x2

    .line 3483
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-gt v1, v2, :cond_0

    mul-int/lit8 v0, v0, 0x2

    goto :goto_0

    :cond_0
    mul-int/lit8 v0, v0, 0x32

    return v0
.end method

.method private static kind(Lru/stalker/soc/ShopPage$Item;)Ljava/lang/String;
    .locals 21

    move-object/from16 v0, p0

    .line 200
    sget-boolean v1, Lru/stalker/soc/ShopPage;->NS:Z

    const-string v2, "\u041f\u0440\u0435\u0434\u043c\u0435\u0442"

    const-string v3, "\u0427\u0430\u0441\u0442\u044c \u043c\u0443\u0442\u0430\u043d\u0442\u0430"

    const-string v4, "\u0414\u0435\u0442\u0435\u043a\u0442\u043e\u0440"

    const-string v5, "WP_LR300"

    const-string v6, "II_ATTCH"

    const-string v7, "AMMO"

    const/16 v9, 0x9

    const/16 v10, 0x8

    const/4 v11, 0x7

    const/4 v12, 0x6

    const/4 v13, 0x5

    const/4 v14, 0x4

    const/4 v15, 0x3

    const/16 v16, 0x2

    const/16 v17, 0x1

    const/16 v18, 0x0

    const/16 v19, -0x1

    if-eqz v1, :cond_10

    .line 201
    iget-object v1, v0, Lru/stalker/soc/ShopPage$Item;->cls:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v20

    sparse-switch v20, :sswitch_data_0

    :goto_0
    move/from16 v8, v19

    goto/16 :goto_1

    :sswitch_0
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/16 v8, 0xa

    goto/16 :goto_1

    :sswitch_1
    const-string v8, "E_HLMT"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    move v8, v9

    goto/16 :goto_1

    :sswitch_2
    const-string v8, "DET_SIMP"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_0

    :cond_2
    move v8, v10

    goto/16 :goto_1

    :sswitch_3
    const-string v8, "DET_SCIE"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_0

    :cond_3
    move v8, v11

    goto :goto_1

    :sswitch_4
    const-string v8, "DET_ELIT"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    goto :goto_0

    :cond_4
    move v8, v12

    goto :goto_1

    :sswitch_5
    const-string v8, "DET_ADVA"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    goto :goto_0

    :cond_5
    move v8, v13

    goto :goto_1

    :sswitch_6
    const-string v8, "II_USEAB"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    goto :goto_0

    :cond_6
    move v8, v14

    goto :goto_1

    :sswitch_7
    const-string v8, "II_EXPLO"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    goto :goto_0

    :cond_7
    move v8, v15

    goto :goto_1

    :sswitch_8
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    goto :goto_0

    :cond_8
    move/from16 v8, v16

    goto :goto_1

    :sswitch_9
    const-string v8, "O_BACKPK"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    goto :goto_0

    :cond_9
    move/from16 v8, v17

    goto :goto_1

    :sswitch_a
    const-string v8, "D_FLALIT"

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_a

    goto :goto_0

    :cond_a
    move/from16 v8, v18

    :goto_1
    packed-switch v8, :pswitch_data_0

    .line 215
    iget-object v1, v0, Lru/stalker/soc/ShopPage$Item;->cls:Ljava/lang/String;

    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    iget-object v1, v0, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v8, "mag_"

    invoke-virtual {v1, v8}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    const-string v0, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d"

    return-object v0

    .line 205
    :pswitch_0
    const-string v0, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u043e\u0440\u0443\u0436\u0438\u0435"

    return-object v0

    .line 202
    :pswitch_1
    const-string v0, "\u0428\u043b\u0435\u043c"

    return-object v0

    :pswitch_2
    return-object v4

    .line 204
    :pswitch_3
    const-string v0, "\u0412\u0437\u0440\u044b\u0432\u0447\u0430\u0442\u043a\u0430"

    return-object v0

    .line 209
    :pswitch_4
    iget-object v1, v0, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v4, "mutant_"

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget-object v1, v0, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v5, "_cocoon"

    invoke-virtual {v1, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v0, "\u042d\u043c\u0431\u0440\u0438\u043e\u043d \u043c\u0443\u0442\u0430\u043d\u0442\u0430"

    return-object v0

    .line 210
    :cond_b
    iget-object v1, v0, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_c

    return-object v3

    .line 211
    :cond_c
    iget-object v1, v0, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v3, "arhara_obman"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_d

    const-string v0, "\u0422\u0435\u043b\u0435\u043f\u043e\u0440\u0442"

    return-object v0

    .line 212
    :cond_d
    iget-object v1, v0, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v3, "arc_art_box"

    invoke-virtual {v1, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_f

    iget-object v0, v0, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v1, "caps_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_2

    :cond_e
    return-object v2

    :cond_f
    :goto_2
    const-string v0, "\u041a\u043e\u043d\u0442\u0435\u0439\u043d\u0435\u0440"

    return-object v0

    .line 203
    :pswitch_5
    const-string v0, "\u0420\u044e\u043a\u0437\u0430\u043a"

    return-object v0

    .line 207
    :pswitch_6
    const-string v0, "\u0424\u043e\u043d\u0430\u0440\u044c"

    return-object v0

    .line 218
    :cond_10
    iget-object v1, v0, Lru/stalker/soc/ShopPage$Item;->cls:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v8

    sparse-switch v8, :sswitch_data_1

    :goto_3
    move/from16 v8, v19

    goto/16 :goto_4

    :sswitch_b
    const-string v5, "G_RGD5"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_11

    goto :goto_3

    :cond_11
    const/16 v8, 0x23

    goto/16 :goto_4

    :sswitch_c
    const-string v5, "WP_WALTH"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    goto :goto_3

    :cond_12
    const/16 v8, 0x22

    goto/16 :goto_4

    :sswitch_d
    const-string v5, "WP_USP45"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    goto :goto_3

    :cond_13
    const/16 v8, 0x21

    goto/16 :goto_4

    :sswitch_e
    const-string v5, "WP_SHOTG"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_14

    goto :goto_3

    :cond_14
    const/16 v8, 0x20

    goto/16 :goto_4

    :sswitch_f
    const-string v5, "WP_SCOPE"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_15

    goto :goto_3

    :cond_15
    const/16 v8, 0x1f

    goto/16 :goto_4

    :sswitch_10
    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_16

    goto :goto_3

    :cond_16
    const/16 v8, 0x1e

    goto/16 :goto_4

    :sswitch_11
    const-string v5, "WP_KNIFE"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    goto :goto_3

    :cond_17
    const/16 v8, 0x1d

    goto/16 :goto_4

    :sswitch_12
    const-string v5, "WP_GROZA"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_18

    goto :goto_3

    :cond_18
    const/16 v8, 0x1c

    goto/16 :goto_4

    :sswitch_13
    const-string v5, "WP_BINOC"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_19

    goto :goto_3

    :cond_19
    const/16 v8, 0x1b

    goto/16 :goto_4

    :sswitch_14
    const-string v5, "E_STLK"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    goto :goto_3

    :cond_1a
    const/16 v8, 0x1a

    goto/16 :goto_4

    :sswitch_15
    const-string v5, "W_GLAUNC"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    goto/16 :goto_3

    :cond_1b
    const/16 v8, 0x19

    goto/16 :goto_4

    :sswitch_16
    const-string v5, "II_MEDKI"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1c

    goto/16 :goto_3

    :cond_1c
    const/16 v8, 0x18

    goto/16 :goto_4

    :sswitch_17
    const-string v5, "II_BOTTL"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1d

    goto/16 :goto_3

    :cond_1d
    const/16 v8, 0x17

    goto/16 :goto_4

    :sswitch_18
    const-string v5, "II_BANDG"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1e

    goto/16 :goto_3

    :cond_1e
    const/16 v8, 0x16

    goto/16 :goto_4

    :sswitch_19
    invoke-virtual {v1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f

    goto/16 :goto_3

    :cond_1f
    const/16 v8, 0x15

    goto/16 :goto_4

    :sswitch_1a
    const-string v5, "II_ANTIR"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    goto/16 :goto_3

    :cond_20
    const/16 v8, 0x14

    goto/16 :goto_4

    :sswitch_1b
    const-string v5, "EQU_MLTR"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_21

    goto/16 :goto_3

    :cond_21
    const/16 v8, 0x13

    goto/16 :goto_4

    :sswitch_1c
    const-string v5, "SCRPTART"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_22

    goto/16 :goto_3

    :cond_22
    const/16 v8, 0x12

    goto/16 :goto_4

    :sswitch_1d
    const-string v5, "WP_PM"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_23

    goto/16 :goto_3

    :cond_23
    const/16 v8, 0x11

    goto/16 :goto_4

    :sswitch_1e
    const-string v5, "G_F1"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    goto/16 :goto_3

    :cond_24
    const/16 v8, 0x10

    goto/16 :goto_4

    :sswitch_1f
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_25

    goto/16 :goto_3

    :cond_25
    const/16 v8, 0xf

    goto/16 :goto_4

    :sswitch_20
    const-string v5, "TORCH_S"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_26

    goto/16 :goto_3

    :cond_26
    const/16 v8, 0xe

    goto/16 :goto_4

    :sswitch_21
    const-string v5, "ARTEFACT"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_27

    goto/16 :goto_3

    :cond_27
    const/16 v8, 0xd

    goto/16 :goto_4

    :sswitch_22
    const-string v5, "EQU_EXO"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_28

    goto/16 :goto_3

    :cond_28
    const/16 v8, 0xc

    goto/16 :goto_4

    :sswitch_23
    const-string v5, "D_SIMDET"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_29

    goto/16 :goto_3

    :cond_29
    const/16 v8, 0xb

    goto/16 :goto_4

    :sswitch_24
    const-string v5, "WP_VAL"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    goto/16 :goto_3

    :cond_2a
    const/16 v8, 0xa

    goto/16 :goto_4

    :sswitch_25
    const-string v5, "WP_SVU"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    goto/16 :goto_3

    :cond_2b
    move v8, v9

    goto/16 :goto_4

    :sswitch_26
    const-string v5, "WP_SVD"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2c

    goto/16 :goto_3

    :cond_2c
    move v8, v10

    goto/16 :goto_4

    :sswitch_27
    const-string v5, "WP_RG6"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2d

    goto/16 :goto_3

    :cond_2d
    move v8, v11

    goto :goto_4

    :sswitch_28
    const-string v5, "II_FOOD"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2e

    goto/16 :goto_3

    :cond_2e
    move v8, v12

    goto :goto_4

    :sswitch_29
    const-string v5, "WP_VINT"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    goto/16 :goto_3

    :cond_2f
    move v8, v13

    goto :goto_4

    :sswitch_2a
    const-string v5, "WP_RPG7"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_30

    goto/16 :goto_3

    :cond_30
    move v8, v14

    goto :goto_4

    :sswitch_2b
    const-string v5, "WP_HPSA"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_31

    goto/16 :goto_3

    :cond_31
    move v8, v15

    goto :goto_4

    :sswitch_2c
    const-string v5, "WP_BM16"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_32

    goto/16 :goto_3

    :cond_32
    move/from16 v8, v16

    goto :goto_4

    :sswitch_2d
    const-string v5, "WP_AK74"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_33

    goto/16 :goto_3

    :cond_33
    move/from16 v8, v17

    goto :goto_4

    :sswitch_2e
    const-string v5, "W_SILENC"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_34

    goto/16 :goto_3

    :cond_34
    move/from16 v8, v18

    .line 245
    :goto_4
    const-string v1, "\u0421\u043d\u0430\u0439\u043f\u0435\u0440\u0441\u043a\u0430\u044f \u0432\u0438\u043d\u0442\u043e\u0432\u043a\u0430"

    packed-switch v8, :pswitch_data_1

    iget-object v0, v0, Lru/stalker/soc/ShopPage$Item;->cls:Ljava/lang/String;

    const-string v1, "A_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_35

    const-string v0, "\u0417\u0430\u0440\u044f\u0434"

    return-object v0

    :cond_35
    return-object v2

    .line 237
    :pswitch_7
    const-string v0, "\u041e\u043f\u0442\u0438\u0447\u0435\u0441\u043a\u0438\u0439 \u043f\u0440\u0438\u0446\u0435\u043b"

    return-object v0

    .line 220
    :pswitch_8
    const-string v0, "\u041f\u0438\u0441\u0442\u043e\u043b\u0435\u0442-\u043f\u0443\u043b\u0435\u043c\u0451\u0442"

    return-object v0

    .line 227
    :pswitch_9
    const-string v0, "\u0425\u043e\u043b\u043e\u0434\u043d\u043e\u0435 \u043e\u0440\u0443\u0436\u0438\u0435"

    return-object v0

    .line 243
    :pswitch_a
    const-string v0, "\u0411\u0438\u043d\u043e\u043a\u043b\u044c"

    return-object v0

    .line 229
    :pswitch_b
    const-string v0, "\u0417\u0430\u0449\u0438\u0442\u043d\u044b\u0439 \u043a\u043e\u0441\u0442\u044e\u043c"

    return-object v0

    .line 238
    :pswitch_c
    const-string v0, "\u041f\u043e\u0434\u0441\u0442\u0432\u043e\u043b\u044c\u043d\u044b\u0439 \u0433\u0440\u0430\u043d\u0430\u0442\u043e\u043c\u0451\u0442"

    return-object v0

    .line 231
    :pswitch_d
    const-string v0, "\u0410\u043f\u0442\u0435\u0447\u043a\u0430"

    return-object v0

    .line 235
    :pswitch_e
    const-string v0, "\u041d\u0430\u043f\u0438\u0442\u043e\u043a"

    return-object v0

    .line 232
    :pswitch_f
    const-string v0, "\u041f\u0435\u0440\u0435\u0432\u044f\u0437\u043a\u0430"

    return-object v0

    :pswitch_10
    return-object v3

    .line 233
    :pswitch_11
    const-string v0, "\u041f\u0440\u0435\u043f\u0430\u0440\u0430\u0442"

    return-object v0

    .line 236
    :pswitch_12
    const-string v0, "\u0413\u0440\u0430\u043d\u0430\u0442\u0430"

    return-object v0

    .line 228
    :pswitch_13
    const-string v0, "\u041f\u0430\u0442\u0440\u043e\u043d\u044b"

    return-object v0

    .line 242
    :pswitch_14
    const-string v0, "\u0424\u043e\u043d\u0430\u0440\u0438\u043a"

    return-object v0

    .line 240
    :pswitch_15
    const-string v0, "\u0410\u0440\u0442\u0435\u0444\u0430\u043a\u0442"

    return-object v0

    .line 230
    :pswitch_16
    const-string v0, "\u0411\u0440\u043e\u043d\u0435\u043a\u043e\u0441\u0442\u044e\u043c"

    return-object v0

    :pswitch_17
    return-object v4

    .line 222
    :pswitch_18
    const-string v0, "\u0411\u0435\u0441\u0448\u0443\u043c\u043d\u044b\u0439 \u0430\u0432\u0442\u043e\u043c\u0430\u0442"

    return-object v0

    .line 224
    :pswitch_19
    iget-object v0, v0, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v2, "gauss"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_36

    const-string v0, "\u042d\u043a\u0441\u043f\u0435\u0440\u0438\u043c\u0435\u043d\u0442\u0430\u043b\u044c\u043d\u043e\u0435 \u043e\u0440\u0443\u0436\u0438\u0435"

    return-object v0

    :cond_36
    return-object v1

    .line 234
    :pswitch_1a
    const-string v0, "\u0415\u0434\u0430"

    return-object v0

    :pswitch_1b
    return-object v1

    .line 226
    :pswitch_1c
    const-string v0, "\u0413\u0440\u0430\u043d\u0430\u0442\u043e\u043c\u0451\u0442"

    return-object v0

    .line 219
    :pswitch_1d
    const-string v0, "\u041f\u0438\u0441\u0442\u043e\u043b\u0435\u0442"

    return-object v0

    .line 223
    :pswitch_1e
    const-string v0, "\u0414\u0440\u043e\u0431\u043e\u0432\u0438\u043a"

    return-object v0

    .line 221
    :pswitch_1f
    const-string v0, "\u0410\u0432\u0442\u043e\u043c\u0430\u0442"

    return-object v0

    .line 239
    :pswitch_20
    const-string v0, "\u0413\u043b\u0443\u0448\u0438\u0442\u0435\u043b\u044c"

    return-object v0

    :sswitch_data_0
    .sparse-switch
        -0x4aff2f49 -> :sswitch_a
        0x24403f12 -> :sswitch_9
        0x5ab47ec7 -> :sswitch_8
        0x5aeea061 -> :sswitch_7
        0x5bcda7e9 -> :sswitch_6
        0x6e8e46da -> :sswitch_5
        0x6e9034de -> :sswitch_4
        0x6e967038 -> :sswitch_3
        0x6e968745 -> :sswitch_2
        0x7b1afd65 -> :sswitch_1
        0x7bea2d47 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :sswitch_data_1
    .sparse-switch
        -0x7f3f3ad4 -> :sswitch_2e
        -0x77e4c5d3 -> :sswitch_2d
        -0x77e44aaa -> :sswitch_2c
        -0x77e18104 -> :sswitch_2b
        -0x77dcf6cc -> :sswitch_2a
        -0x77db3ea1 -> :sswitch_29
        -0x686b97e3 -> :sswitch_28
        -0x66f69dc5 -> :sswitch_27
        -0x66f69825 -> :sswitch_26
        -0x66f69814 -> :sswitch_25
        -0x66f68f65 -> :sswitch_24
        -0x34f51fc9 -> :sswitch_23
        -0x2edf721a -> :sswitch_22
        -0x1ad06832 -> :sswitch_21
        -0x19029f50 -> :sswitch_20
        0x1eb6ce -> :sswitch_1f
        0x21b3a3 -> :sswitch_1e
        0x4efc923 -> :sswitch_1d
        0x16bef6fd -> :sswitch_1c
        0x52f4a5b3 -> :sswitch_1b
        0x5ab1c551 -> :sswitch_1a
        0x5ab47ec7 -> :sswitch_19
        0x5ab9dcd3 -> :sswitch_18
        0x5ac05280 -> :sswitch_17
        0x5b568c2b -> :sswitch_16
        0x6c6c2036 -> :sswitch_15
        0x7b201b5a -> :sswitch_14
        0x7b599415 -> :sswitch_13
        0x7ba42605 -> :sswitch_12
        0x7bda999f -> :sswitch_11
        0x7bea2d47 -> :sswitch_10
        0x7c466d4e -> :sswitch_f
        0x7c48b3a7 -> :sswitch_e
        0x7c69e28d -> :sswitch_d
        0x7c7dd7d0 -> :sswitch_c
        0x7e89265e -> :sswitch_b
    .end sparse-switch

    :pswitch_data_1
    .packed-switch 0x0
        :pswitch_20
        :pswitch_1f
        :pswitch_1e
        :pswitch_1d
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_1c
        :pswitch_19
        :pswitch_1b
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_1d
        :pswitch_15
        :pswitch_16
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_1f
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_1e
        :pswitch_1d
        :pswitch_1d
        :pswitch_12
    .end packed-switch
.end method

.method static synthetic lambda$addTab$31(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1313
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$new$0(Lru/stalker/soc/ShopPage$Host;Landroid/view/View;)V
    .locals 0

    .line 455
    invoke-interface {p0}, Lru/stalker/soc/ShopPage$Host;->close()V

    return-void
.end method

.method static synthetic lambda$nsBags$50(Lru/stalker/soc/ShopPage$Item;Lru/stalker/soc/ShopPage$Item;)I
    .locals 0

    .line 1952
    iget p0, p0, Lru/stalker/soc/ShopPage$Item;->price:I

    iget p1, p1, Lru/stalker/soc/ShopPage$Item;->price:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$openCustom$63(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 2419
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$openCustom$64(Ljava/lang/Runnable;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 2421
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$setBagKg$49(Ljava/io/File;I)V
    .locals 2

    .line 1927
    :try_start_0
    new-instance v0, Ljava/io/File;

    const-string v1, "pack_kg"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1928
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    .line 1929
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_1

    .line 1930
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1931
    :cond_1
    invoke-virtual {p0}, Ljava/io/File;->mkdirs()Z

    .line 1932
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 1933
    const-string v0, "UTF-8"

    invoke-virtual {p1, v0}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 1934
    invoke-virtual {p0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_2
    return-void
.end method

.method private static le32([BI)I
    .locals 2

    .line 3603
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private static lerp(IIII)I
    .locals 4

    sub-int v0, p3, p2

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    mul-int/2addr v1, v0

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    mul-int/2addr v2, p2

    add-int/2addr v1, v2

    .line 3596
    div-int/2addr v1, p3

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    mul-int/2addr v2, v0

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    mul-int/2addr v3, p2

    add-int/2addr v2, v3

    .line 3597
    div-int/2addr v2, p3

    and-int/lit16 p0, p0, 0xff

    mul-int/2addr v0, p0

    and-int/lit16 p0, p1, 0xff

    mul-int/2addr p2, p0

    add-int/2addr v0, p2

    .line 3598
    div-int/2addr v0, p3

    shl-int/lit8 p0, v1, 0x10

    shl-int/lit8 p1, v2, 0x8

    or-int/2addr p0, p1

    or-int/2addr p0, v0

    return p0
.end method

.method private static level(F)Ljava/lang/String;
    .locals 1

    const v0, 0x3f28f5c3    # 0.66f

    cmpl-float v0, p0, v0

    if-lez v0, :cond_0

    .line 2690
    const-string p0, "\u0441\u0438\u043b\u044c\u043d\u043e"

    return-object p0

    :cond_0
    const v0, 0x3ea8f5c3    # 0.33f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_1

    const-string p0, "\u0437\u0430\u043c\u0435\u0442\u043d\u043e"

    return-object p0

    :cond_1
    const-string p0, "\u0441\u043b\u0430\u0431\u043e"

    return-object p0
.end method

.method private loadServer()V
    .locals 3

    .line 761
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    .line 762
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda54;

    invoke-direct {v2, p0, v0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda54;-><init>(Lru/stalker/soc/ShopPage;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private maxOf(IILjava/lang/String;Z)F
    .locals 6

    .line 2573
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2574
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->maxCache:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Float;

    if-eqz v1, :cond_0

    .line 2575
    invoke-virtual {v1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    return p1

    .line 2577
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/soc/ShopPage$Item;

    .line 2578
    iget v4, v3, Lru/stalker/soc/ShopPage$Item;->cat:I

    if-ne v4, p1, :cond_1

    if-ltz p2, :cond_2

    iget v4, v3, Lru/stalker/soc/ShopPage$Item;->sub:I

    if-ne v4, p2, :cond_1

    :cond_2
    if-nez p1, :cond_3

    if-gez p2, :cond_3

    iget v4, v3, Lru/stalker/soc/ShopPage$Item;->sub:I

    const/4 v5, 0x7

    if-eq v4, v5, :cond_1

    iget v4, v3, Lru/stalker/soc/ShopPage$Item;->sub:I

    const/4 v5, 0x6

    if-ne v4, v5, :cond_3

    goto :goto_0

    .line 2579
    :cond_3
    invoke-virtual {v3, p3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v3

    if-eqz p4, :cond_4

    .line 2580
    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    :cond_4
    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    goto :goto_0

    .line 2582
    :cond_5
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->maxCache:Ljava/util/Map;

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return v2
.end method

.method private maxOf(ILjava/lang/String;Z)F
    .locals 1

    const/4 v0, -0x1

    .line 2568
    invoke-direct {p0, p1, v0, p2, p3}, Lru/stalker/soc/ShopPage;->maxOf(IILjava/lang/String;Z)F

    move-result p1

    return p1
.end method

.method private mercHost()Lru/stalker/soc/MercPanel$Host;
    .locals 1

    .line 1457
    new-instance v0, Lru/stalker/soc/ShopPage$5;

    invoke-direct {v0, p0}, Lru/stalker/soc/ShopPage$5;-><init>(Lru/stalker/soc/ShopPage;)V

    return-object v0
.end method

.method private nsBags()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 1949
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1950
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->shown:Ljava/util/List;

    if-nez v1, :cond_0

    return-object v0

    .line 1951
    :cond_0
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/ShopPage$Item;

    const-string v3, "O_BACKPK"

    iget-object v4, v2, Lru/stalker/soc/ShopPage$Item;->cls:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1952
    :cond_2
    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda25;

    invoke-direct {v1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda25;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private static nsName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 194
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 195
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x2

    const-string v2, "\""

    if-le v0, v1, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v2}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u00ab"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\u00bb"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 196
    :cond_0
    const-string v0, ""

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private offerItem(Lru/stalker/soc/ShopHome$Offer;)Lru/stalker/soc/ShopPage$Item;
    .locals 4

    .line 1382
    new-instance v0, Lru/stalker/soc/ShopPage$Item;

    invoke-direct {v0}, Lru/stalker/soc/ShopPage$Item;-><init>()V

    .line 1383
    iget-object v1, p1, Lru/stalker/soc/ShopHome$Offer;->s:Ljava/lang/String;

    iput-object v1, v0, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    .line 1384
    iget v1, p1, Lru/stalker/soc/ShopHome$Offer;->kind:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    iget-object v1, p1, Lru/stalker/soc/ShopHome$Offer;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041c\u0438\u0440: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lru/stalker/soc/ShopHome$Offer;->name:Ljava/lang/String;

    :goto_0
    iput-object v1, v0, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    .line 1385
    iget-object v1, p1, Lru/stalker/soc/ShopHome$Offer;->desc:Ljava/lang/String;

    iput-object v1, v0, Lru/stalker/soc/ShopPage$Item;->desc:Ljava/lang/String;

    .line 1386
    iget v1, p1, Lru/stalker/soc/ShopHome$Offer;->price:I

    iput v1, v0, Lru/stalker/soc/ShopPage$Item;->price:I

    .line 1387
    iget p1, p1, Lru/stalker/soc/ShopHome$Offer;->maxQty:I

    iput p1, v0, Lru/stalker/soc/ShopPage$Item;->maxQty:I

    const/4 p1, -0x1

    .line 1388
    iput p1, v0, Lru/stalker/soc/ShopPage$Item;->cat:I

    return-object v0
.end method

.method private openArmoryCat(I)V
    .locals 2

    .line 1752
    invoke-virtual {p0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, p1, v1, v0}, Lru/stalker/soc/ShopPage;->showCat(IIZ)V

    return-void

    .line 1753
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0, v1}, Lru/stalker/soc/Armory;->setVisibility(I)V

    .line 1754
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0}, Lru/stalker/soc/Armory;->bringToFront()V

    .line 1755
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 1756
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 1757
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->bringToFront()V

    .line 1758
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0, p1}, Lru/stalker/soc/Armory;->openCat(I)V

    return-void
.end method

.method private openArmoryItem(Lru/stalker/soc/ShopPage$Item;)V
    .locals 2

    .line 1762
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/soc/Armory;->setVisibility(I)V

    .line 1763
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0}, Lru/stalker/soc/Armory;->bringToFront()V

    .line 1764
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 1765
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->bringToFront()V

    .line 1766
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->bringToFront()V

    .line 1767
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0, p1}, Lru/stalker/soc/Armory;->openItem(Lru/stalker/soc/ShopPage$Item;)V

    return-void
.end method

.method private openCustom()V
    .locals 17

    move-object/from16 v0, p0

    .line 2317
    iget-object v1, v0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 2318
    new-instance v1, Landroid/view/View;

    iget-object v2, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v2, -0x38000000    # -131072.0f

    .line 2319
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2320
    new-instance v2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda34;

    invoke-direct {v2, v0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda34;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2321
    iget-object v2, v0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2322
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 2323
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2324
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2325
    new-instance v3, Lru/stalker/soc/ShopPage$DetailBg;

    const v5, -0x861fd0

    invoke-direct {v3, v0, v5}, Lru/stalker/soc/ShopPage$DetailBg;-><init>(Lru/stalker/soc/ShopPage;I)V

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 2326
    invoke-direct {v0, v3}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    const/high16 v9, 0x41600000    # 14.0f

    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v10

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v12

    invoke-virtual {v1, v6, v8, v10, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2327
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 2328
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    .line 2329
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2330
    const-string v12, "\u0421\u0412\u041e\u042f \u0421\u0423\u041c\u041c\u0410"

    const/high16 v13, 0x41900000    # 18.0f

    const v14, -0x131c38

    invoke-direct {v0, v12, v13, v14, v2}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    const v13, 0x3e0f5c29    # 0.14f

    .line 2331
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2332
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v13, v8, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2333
    const-string v12, "\u2715"

    const/high16 v13, 0x41880000    # 17.0f

    invoke-direct {v0, v12, v13, v14, v2}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    const/16 v13, 0x11

    .line 2334
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 2335
    new-instance v4, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda35;

    invoke-direct {v4, v0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda35;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2336
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42100000    # 36.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    invoke-direct {v0, v3}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v3

    invoke-direct {v4, v13, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2337
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2339
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2340
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2341
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2342
    new-instance v4, Landroid/widget/EditText;

    iget-object v6, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x2

    .line 2343
    invoke-virtual {v4, v6}, Landroid/widget/EditText;->setInputType(I)V

    .line 2344
    new-array v10, v2, [Landroid/text/InputFilter;

    new-instance v12, Landroid/text/InputFilter$LengthFilter;

    const/4 v13, 0x5

    invoke-direct {v12, v13}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v12, v10, v8

    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    const v10, 0x12000006

    .line 2345
    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setImeOptions(I)V

    const/high16 v10, 0x41c00000    # 24.0f

    .line 2347
    invoke-virtual {v4, v10}, Landroid/widget/EditText;->setTextSize(F)V

    .line 2348
    sget-object v12, Lru/stalker/soc/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 2349
    invoke-virtual {v4, v14}, Landroid/widget/EditText;->setTextColor(I)V

    .line 2350
    const-string v12, "500"

    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v12, -0xa1a4b4

    .line 2351
    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 2352
    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    const v12, 0x800015

    .line 2353
    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setGravity(I)V

    .line 2354
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v13, 0x41000000    # 8.0f

    .line 2355
    invoke-direct {v0, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v12, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v8, -0xeaebf1

    .line 2356
    invoke-virtual {v12, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v8, 0x3fc00000    # 1.5f

    .line 2357
    invoke-direct {v0, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    const v11, 0x3f4ccccd    # 0.8f

    invoke-static {v5, v11}, Lru/stalker/soc/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v12, v8, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2358
    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2359
    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {v0, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v11

    invoke-direct {v0, v7}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v12

    invoke-direct {v0, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    invoke-virtual {v4, v5, v11, v12, v8}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 2360
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x43020000    # 130.0f

    invoke-direct {v0, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    const/high16 v11, 0x42400000    # 48.0f

    invoke-direct {v0, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v12

    invoke-direct {v5, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2361
    const-string v5, "\u20bd"

    invoke-direct {v0, v5, v10, v14, v2}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 2362
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2363
    invoke-direct {v0, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2364
    invoke-virtual {v3, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2365
    const-string v5, ""

    const/high16 v8, 0x41800000    # 16.0f

    const v10, -0x670da8

    invoke-direct {v0, v5, v8, v10, v2}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 2366
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2367
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v6, v12, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2368
    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2369
    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2370
    const-string v6, "\u041e\u041f\u041b\u0410\u0422\u0418\u0422\u042c"

    const v9, -0xe5e5ec

    invoke-direct {v0, v6, v8, v9, v2}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const v8, 0x3dcccccd    # 0.1f

    .line 2371
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v8, 0x11

    .line 2372
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 2373
    new-instance v8, Lru/stalker/soc/ShopPage$8;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v12, -0xa74fe6

    filled-new-array {v10, v12}, [I

    move-result-object v10

    invoke-direct {v8, v0, v9, v10}, Lru/stalker/soc/ShopPage$8;-><init>(Lru/stalker/soc/ShopPage;Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 2376
    invoke-direct {v0, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    invoke-direct {v0, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v10

    const/4 v12, 0x0

    invoke-virtual {v6, v9, v12, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2377
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    invoke-direct {v8, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2378
    invoke-direct {v0, v7}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2379
    invoke-virtual {v3, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2380
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v8, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 2381
    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2382
    invoke-virtual {v1, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2383
    new-instance v3, Ljava/lang/StringBuilder;

    iget v8, v0, Lru/stalker/soc/ShopPage;->customMin:I

    int-to-long v8, v8

    invoke-static {v8, v9}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v8

    iget v9, v0, Lru/stalker/soc/ShopPage;->customMax:I

    int-to-long v9, v9

    invoke-static {v9, v10}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u041e\u0442 "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u0434\u043e "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u20bd. \u0411\u043e\u043d\u0443\u0441:"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 2384
    iget-object v8, v0, Lru/stalker/soc/ShopPage;->customBonus:[[I

    array-length v8, v8

    sub-int/2addr v8, v2

    :goto_0
    if-ltz v8, :cond_1

    .line 2385
    iget-object v9, v0, Lru/stalker/soc/ShopPage;->customBonus:[[I

    array-length v9, v9

    sub-int/2addr v9, v2

    if-ne v8, v9, :cond_0

    const-string v9, " \u043e\u0442 "

    goto :goto_1

    :cond_0
    const-string v9, ", \u043e\u0442 "

    :goto_1
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lru/stalker/soc/ShopPage;->customBonus:[[I

    aget-object v9, v9, v8

    const/16 v16, 0x0

    aget v9, v9, v16

    int-to-long v9, v9

    invoke-static {v9, v10}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " \u20bd +"

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lru/stalker/soc/ShopPage;->customBonus:[[I

    aget-object v9, v9, v8

    aget v9, v9, v2

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v9, 0x25

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v8, v8, -0x1

    goto :goto_0

    .line 2386
    :cond_1
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, -0x65697c

    const/high16 v8, 0x41400000    # 12.0f

    const/4 v12, 0x0

    invoke-direct {v0, v2, v8, v3, v12}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 2387
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v3, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2388
    invoke-direct {v0, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2389
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2391
    new-instance v2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda36;

    invoke-direct {v2, v0, v4, v6, v5}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda36;-><init>(Lru/stalker/soc/ShopPage;Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 2408
    new-instance v3, Lru/stalker/soc/ShopPage$9;

    invoke-direct {v3, v0, v2}, Lru/stalker/soc/ShopPage$9;-><init>(Lru/stalker/soc/ShopPage;Ljava/lang/Runnable;)V

    invoke-virtual {v4, v3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 2413
    new-instance v3, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda37;

    invoke-direct {v3, v0, v4}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda37;-><init>(Lru/stalker/soc/ShopPage;Landroid/widget/EditText;)V

    .line 2419
    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda38;

    invoke-direct {v5, v3}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda38;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2420
    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda39;

    invoke-direct {v5, v3}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda39;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 2424
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    .line 2426
    iget-object v2, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 2427
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x44340000    # 720.0f

    invoke-direct {v0, v5}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    int-to-float v2, v2

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v2, v6

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v5, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/16 v5, 0x31

    invoke-direct {v3, v2, v15, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 2429
    invoke-direct {v0, v7}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v2

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 2430
    iget-object v2, v0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2431
    iget-object v2, v0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    const/4 v12, 0x0

    invoke-virtual {v2, v12}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/4 v2, 0x0

    .line 2432
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 2433
    invoke-direct {v0, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v3

    neg-int v3, v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTranslationY(F)V

    .line 2434
    invoke-virtual {v1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-virtual {v1, v14}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xdc

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 2435
    invoke-virtual {v4}, Landroid/widget/EditText;->requestFocus()Z

    .line 2436
    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda40;

    invoke-direct {v1, v0, v4}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda40;-><init>(Lru/stalker/soc/ShopPage;Landroid/widget/EditText;)V

    const-wide/16 v2, 0x96

    invoke-virtual {v4, v1, v2, v3}, Landroid/widget/EditText;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private openDetail(Lru/stalker/soc/ShopPage$Item;)V
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    .line 1481
    invoke-virtual {v1}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-direct/range {p0 .. p1}, Lru/stalker/soc/ShopPage;->openArmoryItem(Lru/stalker/soc/ShopPage$Item;)V

    return-void

    .line 1482
    :cond_0
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 1483
    new-instance v6, Landroid/view/View;

    iget-object v0, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v0, -0x50000000

    .line 1484
    invoke-virtual {v6, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1485
    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda47;

    invoke-direct {v0, v1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda47;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v6, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1486
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1488
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v2, 0x43aa0000    # 340.0f

    .line 1489
    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v2

    const/high16 v4, 0x43e60000    # 460.0f

    invoke-direct {v1, v4}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v4

    int-to-float v0, v0

    const v5, 0x3eeb851f    # 0.46f

    mul-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v4, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 1490
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 1491
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1492
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1493
    new-instance v0, Lru/stalker/soc/ShopPage$DetailBg;

    sget-object v2, Lru/stalker/soc/ShopPage;->TIER_COLOR:[I

    iget v4, v3, Lru/stalker/soc/ShopPage$Item;->tier:I

    aget v4, v2, v4

    invoke-direct {v0, v1, v4}, Lru/stalker/soc/ShopPage$DetailBg;-><init>(Lru/stalker/soc/ShopPage;I)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1496
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v4, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1497
    new-instance v4, Lru/stalker/soc/ShopPage$Stage;

    iget-object v5, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v1, v5, v3}, Lru/stalker/soc/ShopPage$Stage;-><init>(Lru/stalker/soc/ShopPage;Landroid/content/Context;Lru/stalker/soc/ShopPage$Item;)V

    iput-object v4, v1, Lru/stalker/soc/ShopPage;->detailStage:Lru/stalker/soc/ShopPage$Stage;

    .line 1498
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1499
    const-string v4, "\u2715"

    const/high16 v5, 0x41880000    # 17.0f

    const v11, -0x131c38

    invoke-direct {v1, v4, v5, v11, v10}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/16 v12, 0x11

    .line 1500
    invoke-virtual {v4, v12}, Landroid/widget/TextView;->setGravity(I)V

    .line 1501
    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda48;

    invoke-direct {v5, v1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda48;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1502
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x42200000    # 40.0f

    invoke-direct {v1, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    invoke-direct {v1, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    const v13, 0x800035

    invoke-direct {v5, v14, v15, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1503
    sget-object v4, Lru/stalker/soc/ShopPage;->TIER_NAME:[Ljava/lang/String;

    iget v5, v3, Lru/stalker/soc/ShopPage$Item;->tier:I

    aget-object v4, v4, v5

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    iget v5, v3, Lru/stalker/soc/ShopPage$Item;->tier:I

    aget v5, v2, v5

    const/high16 v13, 0x41280000    # 10.5f

    invoke-direct {v1, v4, v13, v5, v10}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const v5, 0x3e0f5c29    # 0.14f

    .line 1504
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1505
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v14, 0x41100000    # 9.0f

    .line 1506
    invoke-direct {v1, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    int-to-float v15, v15

    invoke-virtual {v13, v15}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1507
    iget v15, v3, Lru/stalker/soc/ShopPage$Item;->tier:I

    aget v15, v2, v15

    invoke-static {v15, v5}, Lru/stalker/soc/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v13, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v15, 0x3f800000    # 1.0f

    .line 1508
    invoke-direct {v1, v15}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    iget v12, v3, Lru/stalker/soc/ShopPage$Item;->tier:I

    aget v2, v2, v12

    const v12, 0x3f333333    # 0.7f

    invoke-static {v2, v12}, Lru/stalker/soc/SettingsWidgets;->alpha(IF)I

    move-result v2

    invoke-virtual {v13, v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1509
    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1510
    invoke-direct {v1, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v2

    const/high16 v12, 0x40000000    # 2.0f

    invoke-direct {v1, v12}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    invoke-direct {v1, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    const/high16 v14, 0x40400000    # 3.0f

    invoke-direct {v1, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    invoke-virtual {v4, v2, v5, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1511
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const v5, 0x800033

    const/4 v13, -0x2

    invoke-direct {v2, v13, v13, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v5, 0x41600000    # 14.0f

    .line 1512
    invoke-direct {v1, v5}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {v1, v5}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    const/4 v15, 0x0

    invoke-virtual {v2, v14, v5, v15, v15}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1513
    invoke-virtual {v0, v4, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1514
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v4, v3, Lru/stalker/soc/ShopPage$Item;->cat:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_1

    const/high16 v4, 0x432a0000    # 170.0f

    goto :goto_0

    :cond_1
    const/high16 v4, 0x43120000    # 146.0f

    :goto_0
    invoke-direct {v1, v4}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v4

    invoke-direct {v2, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1516
    new-instance v0, Lru/stalker/soc/SocialViews$Scroll;

    iget-object v2, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Lru/stalker/soc/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    .line 1517
    invoke-virtual {v0, v15}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 1518
    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 1519
    invoke-virtual {v0, v10}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    .line 1520
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1521
    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1522
    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    invoke-direct {v1, v12}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v12

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    invoke-virtual {v4, v5, v14, v12, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1523
    iget-object v5, v3, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    const/high16 v12, 0x41a80000    # 21.0f

    invoke-direct {v1, v5, v12, v11, v10}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v12, 0x3cf5c28f    # 0.03f

    .line 1524
    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1525
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1526
    invoke-static {v3}, Lru/stalker/soc/ShopPage;->kind(Lru/stalker/soc/ShopPage$Item;)Ljava/lang/String;

    move-result-object v5

    iget v12, v3, Lru/stalker/soc/ShopPage$Item;->weight:F

    const/4 v14, 0x0

    cmpl-float v12, v12, v14

    if-lez v12, :cond_2

    iget v12, v3, Lru/stalker/soc/ShopPage$Item;->weight:F

    invoke-static {v12}, Lru/stalker/soc/ShopPage;->fmtWeight(F)Ljava/lang/String;

    move-result-object v12

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v11, " \u00b7 "

    invoke-direct {v15, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    goto :goto_1

    :cond_2
    const-string v11, ""

    :goto_1
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v11, -0x861fd0

    const/high16 v12, 0x41480000    # 12.5f

    .line 1527
    invoke-direct {v1, v5, v12, v11, v10}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v11, 0x3d75c28f    # 0.06f

    .line 1528
    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1529
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1530
    invoke-direct/range {p0 .. p1}, Lru/stalker/soc/ShopPage;->rows(Lru/stalker/soc/ShopPage$Item;)Ljava/util/List;

    move-result-object v5

    .line 1531
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_3

    .line 1532
    new-instance v11, Lru/stalker/soc/ShopPage$Stats;

    iget-object v15, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v11, v1, v15, v5}, Lru/stalker/soc/ShopPage$Stats;-><init>(Lru/stalker/soc/ShopPage;Landroid/content/Context;Ljava/util/List;)V

    .line 1533
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1534
    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    iput v15, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1535
    invoke-virtual {v4, v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1537
    :cond_3
    iget-object v5, v3, Lru/stalker/soc/ShopPage$Item;->desc:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_4

    .line 1538
    iget-object v5, v3, Lru/stalker/soc/ShopPage$Item;->desc:Ljava/lang/String;

    const v11, -0x474b5e

    const/4 v15, 0x0

    invoke-direct {v1, v5, v12, v11, v15}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v11, 0x3f8f5c29    # 1.12f

    .line 1539
    invoke-virtual {v5, v14, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1540
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1541
    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1542
    invoke-virtual {v4, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1544
    :cond_4
    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1545
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    invoke-direct {v4, v7, v15, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1548
    new-instance v0, Landroid/view/View;

    iget-object v4, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, -0xdbdde6

    .line 1549
    invoke-virtual {v0, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1550
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v11

    invoke-direct {v4, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1551
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x0

    .line 1552
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    .line 1553
    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x41600000    # 14.0f

    .line 1554
    invoke-direct {v1, v4}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    const/high16 v12, 0x41100000    # 9.0f

    invoke-direct {v1, v12}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v12

    invoke-direct {v1, v4}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v4

    const/high16 v15, 0x40800000    # 4.0f

    invoke-direct {v1, v15}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    invoke-virtual {v11, v5, v12, v4, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move v4, v2

    .line 1555
    filled-new-array {v10}, [I

    move-result-object v2

    .line 1556
    iget-object v5, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-static {v5}, Lru/stalker/soc/ShopHome;->buyButton(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v5

    .line 1557
    const-string v12, "1"

    const v4, -0x131c38

    const/high16 v15, 0x41900000    # 18.0f

    invoke-direct {v1, v12, v15, v4, v10}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    .line 1558
    invoke-virtual {v3}, Lru/stalker/soc/ShopPage$Item;->stackable()Z

    move-result v4

    const/high16 v15, 0x41000000    # 8.0f

    if-eqz v4, :cond_5

    iget v4, v3, Lru/stalker/soc/ShopPage$Item;->maxQty:I

    if-le v4, v10, :cond_5

    .line 1559
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v14, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    .line 1560
    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1561
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1562
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1563
    invoke-direct {v1, v15}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    int-to-float v14, v14

    invoke-virtual {v0, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v14, -0xeaebf1

    .line 1564
    invoke-virtual {v0, v14}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v14, 0x3f800000    # 1.0f

    .line 1565
    invoke-direct {v1, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v7

    const v14, -0xc5c7d4

    invoke-virtual {v0, v7, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1566
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1567
    const-string v0, "\u2212"

    const/high16 v7, 0x41b00000    # 22.0f

    const v14, -0x131c38

    invoke-direct {v1, v0, v7, v14, v10}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v15, 0x11

    .line 1568
    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 1569
    const-string v13, "+"

    invoke-direct {v1, v13, v7, v14, v10}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 1570
    invoke-virtual {v7, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 1571
    invoke-virtual {v12, v15}, Landroid/widget/TextView;->setGravity(I)V

    .line 1572
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42200000    # 40.0f

    invoke-direct {v1, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    const/high16 v14, 0x42300000    # 44.0f

    invoke-direct {v1, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v10

    invoke-direct {v13, v15, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1573
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42080000    # 34.0f

    invoke-direct {v1, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    invoke-direct {v1, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    invoke-direct {v10, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v12, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1574
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42200000    # 40.0f

    invoke-direct {v1, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    invoke-direct {v1, v14}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    invoke-direct {v10, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v10, v0

    .line 1575
    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda49;

    move-object v13, v5

    move-object v5, v3

    move-object v3, v12

    move-object v12, v10

    move-object v10, v4

    move-object v4, v13

    const/high16 v13, 0x41200000    # 10.0f

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda49;-><init>(Lru/stalker/soc/ShopPage;[ILandroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;)V

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1576
    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda50;

    move-object/from16 v1, p0

    move-object v5, v4

    move-object v4, v3

    move-object/from16 v3, p1

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda50;-><init>(Lru/stalker/soc/ShopPage;[ILru/stalker/soc/ShopPage$Item;Landroid/widget/TextView;Landroid/widget/TextView;)V

    move-object v4, v5

    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1577
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v0, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1578
    invoke-direct {v1, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1579
    invoke-virtual {v11, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    goto :goto_2

    :cond_5
    move-object v4, v5

    move v0, v10

    .line 1581
    :goto_2
    invoke-direct {v1, v4, v3, v0}, Lru/stalker/soc/ShopPage;->setBuyText(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;I)V

    .line 1582
    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda51;

    invoke-direct {v0, v1, v3, v2, v4}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda51;-><init>(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopPage$Item;[ILandroid/widget/TextView;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1583
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, 0x0

    invoke-direct {v0, v15, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1584
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1585
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "\u041f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0432 \u0440\u044e\u043a\u0437\u0430\u043a\u0435, \u043a\u043e\u0433\u0434\u0430 \u0432\u0435\u0440\u043d\u0451\u0442\u0435\u0441\u044c \u0432 \u0438\u0433\u0440\u0443 \u00b7 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0435\u0441\u044c \u043f\u043e\u0441\u043b\u0435 \u0434\u043e\u0441\u0442\u0430\u0432\u043a\u0438: \u043a\u0443\u043f\u043b\u0435\u043d\u043d\u043e\u0435 \u0445\u0440\u0430\u043d\u0438\u0442\u0441\u044f \u0432 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0438 \u0438\u0433\u0440\u044b"

    goto :goto_3

    .line 1586
    :cond_6
    const-string v0, "\u041f\u0440\u0438\u0434\u0451\u0442 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a, \u043a\u0430\u043a \u0442\u043e\u043b\u044c\u043a\u043e \u0432\u044b \u0432\u043e\u0439\u0434\u0451\u0442\u0435 \u0432 \u0438\u0433\u0440\u0443 \u00b7 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0435\u0441\u044c \u043f\u043e\u0441\u043b\u0435 \u0434\u043e\u0441\u0442\u0430\u0432\u043a\u0438: \u043a\u0443\u043f\u043b\u0435\u043d\u043d\u043e\u0435 \u0445\u0440\u0430\u043d\u0438\u0442\u0441\u044f \u0432 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0438 \u0438\u0433\u0440\u044b"

    :goto_3
    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x65697c

    const/4 v15, 0x0

    .line 1585
    invoke-direct {v1, v0, v2, v3, v15}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x11

    .line 1587
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 1588
    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v2

    invoke-virtual {v0, v15, v15, v15, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1589
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v5, -0x2

    invoke-direct {v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1591
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const v4, 0x800005

    invoke-direct {v2, v8, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v9, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1592
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v15}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/4 v0, 0x0

    .line 1593
    invoke-virtual {v6, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1594
    invoke-virtual {v6}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-virtual {v2, v14}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0xb4

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    int-to-float v2, v8

    .line 1595
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 1596
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x118

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private openOfferDetail(Lru/stalker/soc/ShopHome$Offer;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v6, p1

    .line 1394
    invoke-virtual {v1}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1395
    :cond_0
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    const/4 v0, 0x0

    .line 1396
    iput-object v0, v1, Lru/stalker/soc/ShopPage;->detailStage:Lru/stalker/soc/ShopPage$Stage;

    .line 1397
    new-instance v7, Landroid/view/View;

    iget-object v0, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v0, -0x50000000

    .line 1398
    invoke-virtual {v7, v0}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1399
    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda28;

    invoke-direct {v0, v1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda28;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v7, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1400
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v2, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v7, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1401
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    const/high16 v2, 0x43b40000    # 360.0f

    .line 1402
    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v2

    const/high16 v3, 0x43f00000    # 480.0f

    invoke-direct {v1, v3}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v3

    int-to-float v0, v0

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v3, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 1403
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 1404
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1405
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1406
    new-instance v0, Lru/stalker/soc/ShopPage$DetailBg;

    const v2, -0x8416d4

    invoke-direct {v0, v1, v2}, Lru/stalker/soc/ShopPage$DetailBg;-><init>(Lru/stalker/soc/ShopPage;I)V

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x40a00000    # 5.0f

    .line 1407
    invoke-direct {v1, v0}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v0

    .line 1408
    invoke-virtual {v10, v0, v0, v0, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1409
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->home:Lru/stalker/soc/ShopHome;

    new-instance v2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda29;

    invoke-direct {v2, v1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda29;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v0, v6, v2}, Lru/stalker/soc/ShopHome;->offerBody(Lru/stalker/soc/ShopHome$Offer;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v0

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, 0x0

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v2, v8, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1410
    invoke-direct/range {p0 .. p1}, Lru/stalker/soc/ShopPage;->offerItem(Lru/stalker/soc/ShopHome$Offer;)Lru/stalker/soc/ShopPage$Item;

    move-result-object v3

    .line 1411
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v14, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1412
    invoke-virtual {v14, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v0, 0x10

    .line 1413
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 1414
    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v4

    const/high16 v15, 0x41000000    # 8.0f

    invoke-direct {v1, v15}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v2

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {v1, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    invoke-virtual {v14, v4, v5, v2, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1415
    filled-new-array {v11}, [I

    move-result-object v2

    .line 1416
    iget-object v4, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-static {v4}, Lru/stalker/soc/ShopHome;->buyButton(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v4

    .line 1417
    iget v5, v6, Lru/stalker/soc/ShopHome$Offer;->maxQty:I

    const/16 v8, 0x11

    if-le v5, v11, :cond_1

    .line 1418
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1419
    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1420
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1421
    new-instance v0, Lru/stalker/soc/ShopHome$FrameBg;

    iget-object v13, v1, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    sget-object v12, Lru/stalker/soc/ShopHome;->TAB:Lru/stalker/soc/ShopHome$Frame;

    invoke-direct {v0, v13, v12, v15}, Lru/stalker/soc/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/soc/ShopHome$Frame;F)V

    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1422
    const-string v0, "1"

    const/high16 v12, 0x41900000    # 18.0f

    const v13, -0x131c38

    invoke-direct {v1, v0, v12, v13, v11}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1423
    const-string v12, "\u2212"

    const/high16 v15, 0x41b00000    # 22.0f

    invoke-direct {v1, v12, v15, v13, v11}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    .line 1424
    invoke-virtual {v12, v8}, Landroid/widget/TextView;->setGravity(I)V

    move-object/from16 v16, v2

    .line 1425
    const-string v2, "+"

    invoke-direct {v1, v2, v15, v13, v11}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    .line 1426
    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1427
    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 1428
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x42200000    # 40.0f

    invoke-direct {v1, v15}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    const/high16 v11, 0x42380000    # 46.0f

    invoke-direct {v1, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    invoke-direct {v2, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v12, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1429
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41f00000    # 30.0f

    invoke-direct {v1, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    invoke-direct {v1, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v15

    invoke-direct {v2, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1430
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42200000    # 40.0f

    invoke-direct {v1, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    invoke-direct {v1, v11}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v11

    invoke-direct {v2, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v2, v5

    move-object v5, v3

    move-object v3, v0

    .line 1431
    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda30;

    move-object v8, v2

    move-object/from16 v2, v16

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda30;-><init>(Lru/stalker/soc/ShopPage;[ILandroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;)V

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1432
    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda31;

    move-object v1, v4

    move-object v4, v3

    move-object v3, v5

    move-object v5, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda31;-><init>(Lru/stalker/soc/ShopPage;[ILru/stalker/soc/ShopPage$Item;Landroid/widget/TextView;Landroid/widget/TextView;)V

    move-object v4, v5

    move-object v5, v3

    invoke-virtual {v13, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1433
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 1434
    invoke-direct {v1, v3}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1435
    invoke-virtual {v14, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    move-object v5, v3

    move v0, v11

    .line 1437
    :goto_0
    invoke-direct {v1, v4, v5, v0}, Lru/stalker/soc/ShopPage;->setBuyText(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;I)V

    .line 1438
    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda32;

    invoke-direct {v0, v1, v5, v2, v4}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda32;-><init>(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopPage$Item;[ILandroid/widget/TextView;)V

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1439
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    const/4 v3, -0x2

    const/4 v5, 0x0

    invoke-direct {v0, v5, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1440
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1441
    iget v0, v6, Lru/stalker/soc/ShopHome$Offer;->kind:I

    if-nez v0, :cond_3

    .line 1442
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "\u041f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0432 \u0440\u044e\u043a\u0437\u0430\u043a\u0435, \u043a\u043e\u0433\u0434\u0430 \u0432\u0435\u0440\u043d\u0451\u0442\u0435\u0441\u044c \u0432 \u0438\u0433\u0440\u0443"

    goto :goto_1

    :cond_2
    const-string v0, "\u041f\u0440\u0438\u0434\u0451\u0442 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a, \u043a\u0430\u043a \u0442\u043e\u043b\u044c\u043a\u043e \u0432\u044b \u0432\u043e\u0439\u0434\u0451\u0442\u0435 \u0432 \u0438\u0433\u0440\u0443"

    goto :goto_1

    .line 1443
    :cond_3
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "\u0421\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442, \u043a\u043e\u0433\u0434\u0430 \u0432\u0435\u0440\u043d\u0451\u0442\u0435\u0441\u044c \u0432 \u0438\u0433\u0440\u0443"

    goto :goto_1

    :cond_4
    const-string v0, "\u0421\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442, \u043a\u0430\u043a \u0442\u043e\u043b\u044c\u043a\u043e \u0432\u044b \u0432\u043e\u0439\u0434\u0451\u0442\u0435 \u0432 \u0438\u0433\u0440\u0443"

    .line 1444
    :goto_1
    const-string v2, " \u00b7 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u0435\u0441\u044c \u043f\u043e\u0441\u043b\u0435 \u0434\u043e\u0441\u0442\u0430\u0432\u043a\u0438: \u043a\u0443\u043f\u043b\u0435\u043d\u043d\u043e\u0435 \u0445\u0440\u0430\u043d\u0438\u0442\u0441\u044f \u0432 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0438 \u0438\u0433\u0440\u044b"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x65697c

    const/4 v5, 0x0

    invoke-direct {v1, v0, v2, v3, v5}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0x11

    .line 1445
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 1446
    invoke-direct {v1, v2}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v2

    invoke-virtual {v0, v5, v5, v5, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1447
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1448
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const v3, 0x800005

    invoke-direct {v2, v9, v4, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v10, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1449
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v5}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/4 v0, 0x0

    .line 1450
    invoke-virtual {v7, v0}, Landroid/view/View;->setAlpha(F)V

    .line 1451
    invoke-virtual {v7}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0xb4

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    int-to-float v2, v9

    .line 1452
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 1453
    invoke-virtual {v10}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0x118

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private openTopup()V
    .locals 17

    move-object/from16 v0, p0

    .line 2252
    invoke-direct {v0}, Lru/stalker/soc/ShopPage;->openTopupWeb()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 2253
    :cond_0
    iget-object v1, v0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 2254
    new-instance v1, Landroid/view/View;

    iget-object v2, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/high16 v2, -0x38000000    # -131072.0f

    .line 2255
    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2256
    new-instance v2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda22;

    invoke-direct {v2, v0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda22;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2257
    iget-object v2, v0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2258
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 2259
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2260
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2261
    new-instance v5, Lru/stalker/soc/ShopPage$DetailBg;

    const v6, -0x861fd0

    invoke-direct {v5, v0, v6}, Lru/stalker/soc/ShopPage$DetailBg;-><init>(Lru/stalker/soc/ShopPage;I)V

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v5, 0x41a00000    # 20.0f

    .line 2262
    invoke-direct {v0, v5}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    invoke-direct {v0, v5}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    invoke-direct {v0, v7}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v10

    invoke-virtual {v2, v6, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2263
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 2264
    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 2265
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2266
    const-string v9, "\u041f\u041e\u041f\u041e\u041b\u041d\u0415\u041d\u0418\u0415"

    const v10, -0x131c38

    invoke-direct {v0, v9, v5, v10, v3}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v9, 0x3e0f5c29    # 0.14f

    .line 2267
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2268
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v8, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2269
    const-string v5, "\u2715"

    const/high16 v9, 0x41880000    # 17.0f

    invoke-direct {v0, v5, v9, v10, v3}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/16 v9, 0x11

    .line 2270
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 2271
    new-instance v10, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda23;

    invoke-direct {v10, v0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda23;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2272
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42100000    # 36.0f

    invoke-direct {v0, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v14

    invoke-direct {v0, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    invoke-direct {v10, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2273
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v5, 0x41480000    # 12.5f

    const v6, -0x65697c

    .line 2274
    const-string v10, "\u0416\u0435\u0442\u043e\u043d\u044b \u0442\u0440\u0430\u0442\u044f\u0442\u0441\u044f \u0432 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0435 \u0438 \u043d\u0435 \u0441\u0433\u043e\u0440\u0430\u044e\u0442. \u0411\u0430\u043b\u0430\u043d\u0441 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u044d\u0442\u043e\u043c\u0443 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0443."

    invoke-direct {v0, v10, v5, v6, v8}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 2275
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2276
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2277
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v6, v8

    .line 2278
    :goto_0
    iget-object v10, v0, Lru/stalker/soc/ShopPage;->packs:[[I

    array-length v13, v10

    const/4 v14, 0x0

    if-gt v6, v13, :cond_5

    .line 2280
    array-length v10, v10

    if-ne v6, v10, :cond_1

    move v10, v3

    goto :goto_1

    :cond_1
    move v10, v8

    .line 2281
    :goto_1
    new-instance v13, Lru/stalker/soc/ShopPage$PackTile;

    iget-object v15, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    if-eqz v10, :cond_2

    const/16 v16, 0x0

    move-object/from16 v3, v16

    goto :goto_2

    :cond_2
    iget-object v3, v0, Lru/stalker/soc/ShopPage;->packs:[[I

    aget-object v3, v3, v6

    :goto_2
    if-eqz v10, :cond_3

    move v9, v4

    goto :goto_3

    :cond_3
    move v9, v6

    :goto_3
    invoke-direct {v13, v0, v15, v3, v9}, Lru/stalker/soc/ShopPage$PackTile;-><init>(Lru/stalker/soc/ShopPage;Landroid/content/Context;[II)V

    .line 2283
    new-instance v3, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda24;

    invoke-direct {v3, v0, v10, v6}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda24;-><init>(Lru/stalker/soc/ShopPage;ZI)V

    invoke-virtual {v13, v3}, Lru/stalker/soc/ShopPage$PackTile;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2287
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x43480000    # 200.0f

    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    invoke-direct {v3, v8, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v6, :cond_4

    const/high16 v9, 0x41200000    # 10.0f

    .line 2288
    invoke-direct {v0, v9}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v9

    iput v9, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2289
    :cond_4
    invoke-virtual {v5, v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2290
    invoke-virtual {v13, v14}, Lru/stalker/soc/ShopPage$PackTile;->setAlpha(F)V

    const/high16 v3, 0x41900000    # 18.0f

    .line 2291
    invoke-direct {v0, v3}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v13, v3}, Lru/stalker/soc/ShopPage$PackTile;->setTranslationY(F)V

    .line 2292
    invoke-virtual {v13}, Lru/stalker/soc/ShopPage$PackTile;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v12}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v14}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    int-to-long v9, v6

    const-wide/16 v13, 0x32

    mul-long/2addr v9, v13

    const-wide/16 v13, 0x3c

    add-long/2addr v9, v13

    invoke-virtual {v3, v9, v10}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const-wide/16 v9, 0x104

    invoke-virtual {v3, v9, v10}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    new-instance v9, Landroid/view/animation/DecelerateInterpolator;

    const v10, 0x3fcccccd    # 1.6f

    invoke-direct {v9, v10}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v3, v9}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->start()V

    add-int/lit8 v6, v6, 0x1

    const/4 v3, 0x1

    const/16 v9, 0x11

    goto/16 :goto_0

    .line 2294
    :cond_5
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2295
    invoke-direct {v0, v7}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2296
    invoke-virtual {v2, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2297
    iget-object v3, v0, Lru/stalker/soc/ShopPage;->payNote:Ljava/lang/String;

    if-eqz v3, :cond_6

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_4

    :cond_6
    const-string v3, ""

    :goto_4
    iget-object v5, v0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v5}, Lru/stalker/soc/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x8

    invoke-virtual {v5, v8, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u043a\u043e\u0448\u0435\u043b\u0451\u043a "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v5, -0x73778b

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v0, v3, v6, v5, v8}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/16 v5, 0x11

    .line 2299
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 2300
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2301
    invoke-direct {v0, v6}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v4

    iput v4, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2302
    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2303
    iget-object v3, v0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 2304
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x44340000    # 720.0f

    invoke-direct {v0, v5}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v5

    int-to-float v3, v3

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v5, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    const/16 v5, 0x11

    invoke-direct {v4, v3, v11, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 2305
    iget-object v3, v0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2306
    iget-object v3, v0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v8}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2307
    invoke-virtual {v1, v14}, Landroid/view/View;->setAlpha(F)V

    .line 2308
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v12}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v3, 0xb4

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    const v1, 0x3f70a3d7    # 0.94f

    .line 2309
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setScaleX(F)V

    .line 2310
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setScaleY(F)V

    .line 2311
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2312
    invoke-virtual {v2}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v12}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v12}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v12}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xf0

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-direct {v2, v3}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private openTopupWeb()Z
    .locals 6

    .line 2173
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->topupUi:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->demo:Z

    if-nez v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, p0, Lru/stalker/soc/ShopPage;->topupWebOffUntil:J

    cmp-long v0, v2, v4

    if-gez v0, :cond_0

    goto :goto_0

    .line 2174
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->dropTopupWeb()V

    .line 2177
    :try_start_0
    new-instance v0, Lru/stalker/soc/TopupWeb;

    iget-object v2, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    iget-object v3, p0, Lru/stalker/soc/ShopPage;->topupUi:Ljava/lang/String;

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->topupBridge()Lru/stalker/soc/TopupWeb$Host;

    move-result-object v4

    invoke-direct {v0, v2, v3, v4}, Lru/stalker/soc/TopupWeb;-><init>(Landroid/content/Context;Ljava/lang/String;Lru/stalker/soc/TopupWeb$Host;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2183
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->hideKeyboard()V

    .line 2184
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 2185
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2186
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 2187
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2188
    iput-object v0, p0, Lru/stalker/soc/ShopPage;->topupWeb:Lru/stalker/soc/TopupWeb;

    const/4 v0, 0x1

    return v0

    :catchall_0
    const-wide v2, 0x7fffffffffffffffL

    .line 2180
    iput-wide v2, p0, Lru/stalker/soc/ShopPage;->topupWebOffUntil:J

    :cond_1
    :goto_0
    return v1
.end method

.method private packCards(Ljava/util/List;Ljava/io/File;)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPacks$Pack;",
            ">;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 1056
    const-string v0, "g"

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1058
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    :catch_0
    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/soc/ShopPacks$Pack;

    .line 1059
    iget-object v4, v3, Lru/stalker/soc/ShopPacks$Pack;->cat:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 1061
    :cond_1
    :try_start_0
    new-instance v4, Lorg/json/JSONArray;

    invoke-direct {v4}, Lorg/json/JSONArray;-><init>()V

    .line 1062
    iget-object v5, v3, Lru/stalker/soc/ShopPacks$Pack;->cat:Ljava/util/Map;

    invoke-interface {v5}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lorg/json/JSONObject;

    .line 1063
    new-instance v7, Lorg/json/JSONObject;

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v7, v6}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1064
    const-string v6, "x"

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 1065
    const-string v6, "e"

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->remove(Ljava/lang/String;)Ljava/lang/Object;

    .line 1066
    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_2

    new-instance v6, Lorg/json/JSONArray;

    const-string v8, "[0,0,1,1]"

    invoke-direct {v6, v8}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1067
    :cond_2
    invoke-virtual {v4, v7}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_1

    .line 1069
    :cond_3
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "items"

    invoke-virtual {v5, v6, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-virtual {v4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lru/stalker/soc/ShopPage;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/soc/ShopPage$Item;

    const/4 v6, 0x1

    .line 1070
    iput-boolean v6, v5, Lru/stalker/soc/ShopPage$Item;->synth:Z

    .line 1071
    iget-object v6, v5, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-static {p2, v3, v6}, Lru/stalker/soc/ShopPacks;->icon(Ljava/io/File;Lru/stalker/soc/ShopPacks$Pack;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    if-eqz v6, :cond_5

    .line 1073
    iput-object v6, v5, Lru/stalker/soc/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    if-nez v2, :cond_4

    .line 1075
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1076
    :try_start_1
    new-instance v2, Landroid/graphics/BlurMaskFilter;

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-direct {p0, v8}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v8

    int-to-float v8, v8

    sget-object v9, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v2, v8, v9}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v2, v7

    goto :goto_3

    :catch_1
    move-object v2, v7

    goto/16 :goto_0

    :cond_4
    :goto_3
    const/4 v7, 0x2

    .line 1078
    :try_start_2
    new-array v7, v7, [I

    iput-object v7, v5, Lru/stalker/soc/ShopPage$Item;->shadowOff:[I

    .line 1079
    iget-object v7, v5, Lru/stalker/soc/ShopPage$Item;->shadowOff:[I

    invoke-virtual {v6, v2, v7}, Landroid/graphics/Bitmap;->extractAlpha(Landroid/graphics/Paint;[I)Landroid/graphics/Bitmap;

    move-result-object v6

    iput-object v6, v5, Lru/stalker/soc/ShopPage$Item;->shadow:Landroid/graphics/Bitmap;

    .line 1081
    :cond_5
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :cond_6
    return-object v1
.end method

.method private packToGet(Ljava/lang/String;)Lru/stalker/soc/ShopPacks$Pack;
    .locals 2

    .line 1090
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->dlPacks:Ljava/util/List;

    invoke-static {v0, p1}, Lru/stalker/soc/ShopPacks;->of(Ljava/util/List;Ljava/lang/String;)Lru/stalker/soc/ShopPacks$Pack;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1092
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v1}, Lru/stalker/soc/ShopPage$Host;->gameDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1093
    invoke-static {v1, p1}, Lru/stalker/soc/ShopPacks;->installed(Ljava/io/File;Lru/stalker/soc/ShopPacks$Pack;)Z

    move-result v1

    if-nez v1, :cond_1

    return-object p1

    :cond_1
    return-object v0
.end method

.method private parse(Ljava/lang/String;)Ljava/util/List;
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 982
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "items"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 983
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 984
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move v3, v2

    .line 985
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_d

    .line 986
    invoke-virtual {p1, v3}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 987
    new-instance v5, Lru/stalker/soc/ShopPage$Item;

    invoke-direct {v5}, Lru/stalker/soc/ShopPage$Item;-><init>()V

    .line 988
    const-string v6, "s"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    .line 989
    const-string v6, "c"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v5, Lru/stalker/soc/ShopPage$Item;->cls:Ljava/lang/String;

    .line 990
    sget-boolean v6, Lru/stalker/soc/ShopPage;->NS:Z

    const-string v7, "n"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v6, :cond_0

    invoke-static {v7}, Lru/stalker/soc/ShopPage;->nsName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_0
    const-string v8, "\""

    const-string v9, ""

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    :goto_1
    iput-object v7, v5, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    .line 991
    const-string v7, "d"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/soc/ShopPage;->cleanText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lru/stalker/soc/ShopPage$Item;->desc:Ljava/lang/String;

    .line 992
    const-string v7, "p"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    iput v7, v5, Lru/stalker/soc/ShopPage$Item;->cost:I

    .line 993
    const-string v7, "w"

    const-wide/16 v8, 0x0

    invoke-virtual {v4, v7, v8, v9}, Lorg/json/JSONObject;->optDouble(Ljava/lang/String;D)D

    move-result-wide v7

    double-to-float v7, v7

    iput v7, v5, Lru/stalker/soc/ShopPage$Item;->weight:F

    const/4 v7, 0x0

    if-eqz v6, :cond_1

    .line 994
    sget-object v8, Lru/stalker/soc/ShopPage;->NS_NAMES:Ljava/util/Map;

    iget-object v9, v5, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    goto :goto_2

    :cond_1
    move-object v8, v7

    .line 995
    :goto_2
    const-string v9, "st_"

    const/4 v10, 0x1

    if-eqz v8, :cond_4

    iget-object v11, v5, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_2

    iget-object v11, v5, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-virtual {v11, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 996
    :cond_2
    aget-object v11, v8, v2

    iput-object v11, v5, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    .line 997
    iget-object v11, v5, Lru/stalker/soc/ShopPage$Item;->desc:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_3

    iget-object v11, v5, Lru/stalker/soc/ShopPage$Item;->desc:Ljava/lang/String;

    invoke-virtual {v11, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    :cond_3
    aget-object v8, v8, v10

    iput-object v8, v5, Lru/stalker/soc/ShopPage$Item;->desc:Ljava/lang/String;

    .line 999
    :cond_4
    const-string v8, "g"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    if-eqz v8, :cond_c

    .line 1000
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v11

    const/4 v12, 0x4

    if-ge v11, v12, :cond_5

    goto/16 :goto_3

    .line 1001
    :cond_5
    invoke-virtual {v8, v2}, Lorg/json/JSONArray;->getInt(I)I

    move-result v11

    iput v11, v5, Lru/stalker/soc/ShopPage$Item;->gx:I

    .line 1002
    invoke-virtual {v8, v10}, Lorg/json/JSONArray;->getInt(I)I

    move-result v11

    iput v11, v5, Lru/stalker/soc/ShopPage$Item;->gy:I

    const/4 v11, 0x2

    .line 1003
    invoke-virtual {v8, v11}, Lorg/json/JSONArray;->getInt(I)I

    move-result v11

    iput v11, v5, Lru/stalker/soc/ShopPage$Item;->gw:I

    const/4 v11, 0x3

    .line 1004
    invoke-virtual {v8, v11}, Lorg/json/JSONArray;->getInt(I)I

    move-result v8

    iput v8, v5, Lru/stalker/soc/ShopPage$Item;->gh:I

    .line 1005
    const-string v8, "t"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    iput-object v8, v5, Lru/stalker/soc/ShopPage$Item;->t:Lorg/json/JSONObject;

    .line 1006
    const-string v8, "v"

    invoke-virtual {v4, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v5, Lru/stalker/soc/ShopPage$Item;->visual:Ljava/lang/String;

    .line 1007
    const-string v8, "av"

    invoke-virtual {v4, v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v5, Lru/stalker/soc/ShopPage$Item;->actorVisual:Ljava/lang/String;

    .line 1008
    iget-object v4, v5, Lru/stalker/soc/ShopPage$Item;->cls:Ljava/lang/String;

    iget-object v7, v5, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-static {v4, v7}, Lru/stalker/soc/ShopPage;->classify(Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-eqz v6, :cond_6

    .line 1011
    sget-object v7, Lru/stalker/soc/ShopPage;->NS_MAG:Ljava/util/regex/Pattern;

    iget-object v8, v5, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    .line 1012
    invoke-virtual {v7}, Ljava/util/regex/Matcher;->lookingAt()Z

    move-result v8

    if-eqz v8, :cond_6

    div-int/lit8 v8, v4, 0x64

    if-ne v8, v10, :cond_6

    iget-object v8, v5, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    sget-object v10, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " ("

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ")"

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    :cond_6
    if-ltz v4, :cond_c

    .line 1015
    iget v7, v5, Lru/stalker/soc/ShopPage$Item;->cost:I

    if-lez v7, :cond_c

    if-eqz v6, :cond_7

    iget-object v6, v5, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_c

    iget-object v6, v5, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-virtual {v6, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_8

    goto/16 :goto_3

    :cond_7
    iget-object v6, v5, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    invoke-static {v6}, Lru/stalker/soc/ShopPage;->hasCyrillic(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_8

    goto :goto_3

    .line 1017
    :cond_8
    iget-object v6, v5, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v7, "_arena"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    iget-object v6, v5, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v7, "_heli"

    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_c

    iget-object v6, v5, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string v7, "hunters_toz"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_9

    goto :goto_3

    .line 1018
    :cond_9
    div-int/lit8 v6, v4, 0x64

    iput v6, v5, Lru/stalker/soc/ShopPage$Item;->cat:I

    .line 1019
    rem-int/lit8 v4, v4, 0x64

    iput v4, v5, Lru/stalker/soc/ShopPage$Item;->sub:I

    .line 1020
    iget v4, v5, Lru/stalker/soc/ShopPage$Item;->cost:I

    invoke-static {v4}, Lru/stalker/soc/ShopPage;->tokens(I)I

    move-result v4

    iput v4, v5, Lru/stalker/soc/ShopPage$Item;->price:I

    .line 1021
    iget v4, v5, Lru/stalker/soc/ShopPage$Item;->cost:I

    invoke-static {v4}, Lru/stalker/soc/ShopPage;->tier(I)I

    move-result v4

    iput v4, v5, Lru/stalker/soc/ShopPage$Item;->tier:I

    .line 1023
    iget v4, v5, Lru/stalker/soc/ShopPage$Item;->cat:I

    iget-object v6, v5, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "|"

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1024
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/soc/ShopPage$Item;

    if-eqz v6, :cond_b

    .line 1026
    iget-object v7, v6, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    iget-object v8, v5, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    if-gt v7, v8, :cond_a

    goto :goto_3

    .line 1027
    :cond_a
    invoke-interface {v1, v6}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1029
    :cond_b
    invoke-interface {v0, v4, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1030
    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_c
    :goto_3
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    :cond_d
    return-object v1
.end method

.method private parseArmory(Lorg/json/JSONObject;)V
    .locals 12

    .line 1868
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 1869
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    .line 1870
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 1871
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1872
    const-string v0, "pop"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1874
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 1875
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1876
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v2, v4, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 1878
    :cond_0
    const-string v0, "together"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    .line 1880
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 1881
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 1882
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    if-nez v8, :cond_1

    goto :goto_1

    .line 1884
    :cond_1
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    move v10, v1

    .line 1885
    :goto_2
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v10, v11, :cond_2

    invoke-virtual {v8, v10}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v11

    invoke-interface {v9, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_2

    .line 1886
    :cond_2
    invoke-interface {v3, v7, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 1888
    :cond_3
    const-string v0, "bags"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_6

    move v4, v1

    .line 1890
    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v4, v7, :cond_6

    .line 1891
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    if-eqz v7, :cond_5

    .line 1892
    const-string v8, "id"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    if-gtz v9, :cond_4

    goto :goto_4

    .line 1893
    :cond_4
    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    const-string v9, "kg"

    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    const-string v10, "p"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    filled-new-array {v8, v9, v10}, [I

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1894
    const-string v8, "n"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 1896
    :cond_6
    const-string v0, "bundleOff"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    .line 1897
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda68;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda68;-><init>(Lru/stalker/soc/ShopPage;Ljava/util/Map;Ljava/util/Map;ILjava/util/List;Ljava/util/List;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static parseRub(Ljava/lang/String;)I
    .locals 1

    .line 2445
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, -0x1

    return p0
.end method

.method static plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 3654
    invoke-static {p0, p1}, Ljava/lang/Math;->abs(J)J

    move-result-wide p0

    const-wide/16 v0, 0x64

    rem-long/2addr p0, v0

    const-wide/16 v0, 0xa

    rem-long v0, p0, v0

    const-wide/16 v2, 0xb

    cmp-long v2, p0, v2

    if-ltz v2, :cond_0

    const-wide/16 v2, 0xe

    cmp-long p0, p0, v2

    if-gtz p0, :cond_0

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x1

    cmp-long p0, v0, p0

    if-nez p0, :cond_1

    return-object p2

    :cond_1
    const-wide/16 p0, 0x2

    cmp-long p0, v0, p0

    if-ltz p0, :cond_2

    const-wide/16 p0, 0x4

    cmp-long p0, v0, p0

    if-gtz p0, :cond_2

    return-object p3

    :cond_2
    :goto_0
    return-object p4
.end method

.method private px(F)I
    .locals 2

    .line 3699
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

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

.method static readAll(Ljava/io/File;)[B
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3609
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 3610
    :try_start_0
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {p0}, Ljava/io/File;->length()J

    move-result-wide v2

    const-wide/16 v4, 0x400

    invoke-static {v4, v5, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    long-to-int p0, v2

    invoke-direct {v1, p0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    const/high16 p0, 0x10000

    .line 3611
    new-array p0, p0, [B

    .line 3613
    :goto_0
    invoke-virtual {v0, p0}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v1, p0, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 3614
    :cond_0
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3615
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    return-object p0

    :catchall_0
    move-exception p0

    .line 3609
    :try_start_1
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v0

    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p0
.end method

.method static readDds([B)Landroid/graphics/Bitmap;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/32 v0, 0x1000000

    .line 3489
    invoke-static {p0, v0, v1}, Lru/stalker/soc/ShopPage;->readDds([BJ)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static readDds([BJ)Landroid/graphics/Bitmap;
    .locals 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    .line 3494
    array-length v1, v0

    const/16 v2, 0x80

    if-lt v1, v2, :cond_18

    const/4 v1, 0x0

    aget-byte v3, v0, v1

    const/16 v4, 0x44

    if-ne v3, v4, :cond_18

    const/4 v3, 0x1

    aget-byte v5, v0, v3

    if-ne v5, v4, :cond_18

    const/4 v4, 0x2

    aget-byte v4, v0, v4

    const/16 v5, 0x53

    if-ne v4, v5, :cond_18

    const/16 v4, 0xc

    .line 3495
    invoke-static {v0, v4}, Lru/stalker/soc/ShopPage;->le32([BI)I

    move-result v4

    const/16 v5, 0x10

    invoke-static {v0, v5}, Lru/stalker/soc/ShopPage;->le32([BI)I

    move-result v6

    const/16 v7, 0x50

    invoke-static {v0, v7}, Lru/stalker/soc/ShopPage;->le32([BI)I

    move-result v7

    .line 3496
    new-instance v8, Ljava/lang/String;

    const/16 v9, 0x54

    const-string v10, "US-ASCII"

    const/4 v11, 0x4

    invoke-direct {v8, v0, v9, v11, v10}, Ljava/lang/String;-><init>([BIILjava/lang/String;)V

    .line 3498
    const-string v9, "DX10"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    const-string v10, "DXT5"

    const-string v12, "DXT3"

    const-string v13, "DXT1"

    if-eqz v9, :cond_6

    .line 3499
    invoke-static {v0, v2}, Lru/stalker/soc/ShopPage;->le32([BI)I

    move-result v2

    const/16 v8, 0x47

    if-eq v2, v8, :cond_5

    const/16 v8, 0x48

    if-ne v2, v8, :cond_0

    goto :goto_2

    :cond_0
    const/16 v8, 0x4a

    if-eq v2, v8, :cond_4

    const/16 v8, 0x4b

    if-ne v2, v8, :cond_1

    goto :goto_1

    :cond_1
    const/16 v8, 0x4d

    if-eq v2, v8, :cond_3

    const/16 v8, 0x4e

    if-ne v2, v8, :cond_2

    goto :goto_0

    .line 3500
    :cond_2
    const-string v2, "?"

    move-object v8, v2

    goto :goto_3

    :cond_3
    :goto_0
    move-object v8, v10

    goto :goto_3

    :cond_4
    :goto_1
    move-object v8, v12

    goto :goto_3

    :cond_5
    :goto_2
    move-object v8, v13

    :goto_3
    const/16 v2, 0x94

    :cond_6
    if-lez v6, :cond_17

    if-lez v4, :cond_17

    const/16 v9, 0x2000

    if-gt v6, v9, :cond_17

    if-gt v4, v9, :cond_17

    move v9, v6

    move v6, v3

    .line 3508
    :goto_4
    div-int v14, v9, v6

    move v15, v5

    move/from16 v16, v6

    int-to-long v5, v14

    move/from16 v17, v15

    div-int v15, v4, v16

    move/from16 v18, v2

    int-to-long v1, v15

    mul-long/2addr v5, v1

    cmp-long v1, v5, p1

    if-lez v1, :cond_7

    mul-int/lit8 v6, v16, 0x2

    move/from16 v5, v17

    move/from16 v2, v18

    const/4 v1, 0x0

    goto :goto_4

    :cond_7
    mul-int v1, v14, v15

    .line 3510
    new-array v1, v1, [I

    and-int/lit8 v2, v7, 0x4

    .line 3511
    const-string v5, "\u043e\u0431\u0440\u0435\u0437\u0430\u043d"

    const/16 p1, 0x8

    const/4 v6, 0x3

    if-eqz v2, :cond_e

    .line 3512
    invoke-virtual {v8, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    move-object v2, v5

    move v5, v3

    goto :goto_5

    :cond_8
    invoke-virtual {v8, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    move-object v2, v5

    move v5, v6

    goto :goto_5

    :cond_9
    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    const/4 v2, 0x5

    move-object/from16 v24, v5

    move v5, v2

    move-object/from16 v2, v24

    goto :goto_5

    :cond_a
    move-object v2, v5

    const/4 v5, 0x0

    :goto_5
    if-eqz v5, :cond_d

    add-int/lit8 v6, v9, 0x3

    .line 3514
    div-int/2addr v6, v11

    int-to-long v6, v6

    add-int/lit8 v8, v4, 0x3

    div-int/2addr v8, v11

    int-to-long v10, v8

    mul-long/2addr v6, v10

    if-ne v5, v3, :cond_b

    move/from16 v3, p1

    goto :goto_6

    :cond_b
    move/from16 v3, v17

    :goto_6
    int-to-long v10, v3

    mul-long/2addr v6, v10

    move/from16 v3, v18

    int-to-long v10, v3

    add-long/2addr v10, v6

    .line 3515
    array-length v6, v0

    int-to-long v6, v6

    cmp-long v6, v10, v6

    if-gtz v6, :cond_c

    move v2, v4

    move-object v4, v1

    move v1, v3

    move v3, v2

    move v2, v9

    move/from16 v6, v16

    .line 3516
    invoke-static/range {v0 .. v6}, Lru/stalker/soc/ShopPage;->dxt([BIII[III)V

    move-object/from16 p2, v4

    goto/16 :goto_b

    :cond_c
    move-object v8, v2

    .line 3515
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3513
    :cond_d
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0444\u043e\u0440\u043c\u0430\u0442 "

    invoke-virtual {v1, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_e
    move v2, v4

    move-object v8, v5

    move/from16 v5, v16

    move-object v4, v1

    move/from16 v1, v18

    const/16 v10, 0x58

    .line 3518
    invoke-static {v0, v10}, Lru/stalker/soc/ShopPage;->le32([BI)I

    move-result v10

    const/16 v12, 0x5c

    invoke-static {v0, v12}, Lru/stalker/soc/ShopPage;->le32([BI)I

    move-result v12

    const/16 v13, 0x60

    invoke-static {v0, v13}, Lru/stalker/soc/ShopPage;->le32([BI)I

    move-result v13

    const/16 v3, 0x64

    invoke-static {v0, v3}, Lru/stalker/soc/ShopPage;->le32([BI)I

    move-result v3

    const/16 v11, 0x68

    invoke-static {v0, v11}, Lru/stalker/soc/ShopPage;->le32([BI)I

    move-result v11

    move/from16 v19, v7

    .line 3519
    div-int/lit8 v7, v10, 0x8

    if-eq v7, v6, :cond_10

    const/4 v6, 0x4

    if-ne v7, v6, :cond_f

    goto :goto_7

    .line 3520
    :cond_f
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0431\u0438\u0442 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_10
    :goto_7
    move v6, v3

    move-object/from16 p2, v4

    int-to-long v3, v1

    move-wide/from16 v20, v3

    int-to-long v3, v9

    move-wide/from16 v22, v3

    int-to-long v3, v2

    mul-long v3, v3, v22

    move-wide/from16 v22, v3

    int-to-long v3, v7

    mul-long v3, v3, v22

    add-long v3, v20, v3

    .line 3521
    array-length v10, v0

    move/from16 v20, v1

    int-to-long v0, v10

    cmp-long v0, v3, v0

    if-gtz v0, :cond_16

    const/4 v0, 0x0

    :goto_8
    mul-int v1, v9, v2

    if-ge v0, v1, :cond_15

    .line 3523
    rem-int v1, v0, v9

    div-int v3, v0, v9

    const/4 v4, 0x1

    if-le v5, v4, :cond_12

    .line 3524
    rem-int v4, v1, v5

    if-nez v4, :cond_11

    rem-int v4, v3, v5

    if-nez v4, :cond_11

    div-int v4, v1, v5

    if-ge v4, v14, :cond_11

    div-int v4, v3, v5

    if-lt v4, v15, :cond_12

    :cond_11
    const/16 v16, 0x1

    goto :goto_a

    .line 3525
    :cond_12
    aget-byte v4, p0, v20

    const/16 v8, 0xff

    and-int/2addr v4, v8

    add-int/lit8 v10, v20, 0x1

    aget-byte v10, p0, v10

    and-int/2addr v10, v8

    shl-int/lit8 v10, v10, 0x8

    or-int/2addr v4, v10

    add-int/lit8 v10, v20, 0x2

    aget-byte v10, p0, v10

    and-int/2addr v10, v8

    shl-int/lit8 v10, v10, 0x10

    or-int/2addr v4, v10

    const/4 v10, 0x4

    if-ne v7, v10, :cond_13

    add-int/lit8 v18, v20, 0x3

    aget-byte v10, p0, v18

    and-int/2addr v10, v8

    shl-int/lit8 v10, v10, 0x18

    goto :goto_9

    :cond_13
    const/4 v10, 0x0

    :goto_9
    or-int/2addr v4, v10

    const/16 v16, 0x1

    if-eqz v11, :cond_14

    and-int/lit8 v10, v19, 0x1

    if-eqz v10, :cond_14

    .line 3526
    invoke-static {v4, v11}, Lru/stalker/soc/ShopPage;->chan(II)I

    move-result v8

    .line 3527
    :cond_14
    div-int/2addr v3, v5

    mul-int/2addr v3, v14

    div-int/2addr v1, v5

    add-int/2addr v3, v1

    shl-int/lit8 v1, v8, 0x18

    invoke-static {v4, v12}, Lru/stalker/soc/ShopPage;->chan(II)I

    move-result v8

    shl-int/lit8 v8, v8, 0x10

    or-int/2addr v1, v8

    invoke-static {v4, v13}, Lru/stalker/soc/ShopPage;->chan(II)I

    move-result v8

    shl-int/lit8 v8, v8, 0x8

    or-int/2addr v1, v8

    invoke-static {v4, v6}, Lru/stalker/soc/ShopPage;->chan(II)I

    move-result v4

    or-int/2addr v1, v4

    aput v1, p2, v3

    :goto_a
    add-int/lit8 v0, v0, 0x1

    add-int v20, v20, v7

    goto :goto_8

    .line 3530
    :cond_15
    :goto_b
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    move-object/from16 v4, p2

    invoke-static {v4, v14, v15, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 3521
    :cond_16
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v8}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_17
    move v2, v4

    move v9, v6

    .line 3503
    new-instance v0, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u0440\u0430\u0437\u043c\u0435\u0440 "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "x"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 3494
    :cond_18
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u043d\u0435 DDS"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private static readText(Ljava/io/File;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 3620
    :try_start_0
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/String;

    invoke-static {p0}, Lru/stalker/soc/ShopPage;->readAll(Ljava/io/File;)[B

    move-result-object p0

    const-string v2, "UTF-8"

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    :cond_0
    return-object v0
.end method

.method private refreshWallet(Z)V
    .locals 7

    .line 940
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v3

    .line 941
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v4

    const/4 v0, -0x1

    .line 942
    filled-new-array {v0}, [I

    move-result-object v5

    .line 943
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda70;

    move-object v2, p0

    move v6, p1

    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda70;-><init>(Lru/stalker/soc/ShopPage;Ljava/io/File;Ljava/lang/String;[IZ)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private reload()V
    .locals 3

    .line 697
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    .line 698
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda20;

    invoke-direct {v2, p0, v0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda20;-><init>(Lru/stalker/soc/ShopPage;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static rgb565(I)I
    .locals 3

    shr-int/lit8 v0, p0, 0xb

    and-int/lit8 v0, v0, 0x1f

    shr-int/lit8 v1, p0, 0x5

    and-int/lit8 v1, v1, 0x3f

    and-int/lit8 p0, p0, 0x1f

    shl-int/lit8 v2, v0, 0x3

    shr-int/lit8 v0, v0, 0x2

    or-int/2addr v0, v2

    shl-int/lit8 v0, v0, 0x10

    shl-int/lit8 v2, v1, 0x2

    shr-int/lit8 v1, v1, 0x4

    or-int/2addr v1, v2

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    shl-int/lit8 v1, p0, 0x3

    shr-int/lit8 p0, p0, 0x2

    or-int/2addr p0, v1

    or-int/2addr p0, v0

    return p0
.end method

.method private rows(Lru/stalker/soc/ShopPage$Item;)Ljava/util/List;
    .locals 34
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/soc/ShopPage$Item;",
            ")",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Row;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    .line 2587
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 2588
    iget v3, v2, Lru/stalker/soc/ShopPage$Item;->cat:I

    const-string v4, "\u0423\u0440\u043e\u043d"

    const/4 v5, 0x7

    const/high16 v6, -0x40800000    # -1.0f

    const v9, -0x861fd0

    if-eqz v3, :cond_14

    const/4 v13, 0x1

    if-eq v3, v13, :cond_10

    const-string v4, "\u0420\u0430\u0437\u0440\u044b\u0432"

    const-string v9, "\u041f\u0443\u043b\u0438"

    const/4 v15, 0x2

    const/high16 v16, 0x42c80000    # 100.0f

    const/16 v17, 0x0

    const-string v8, "\u0420\u0430\u0434\u0438\u0430\u0446\u0438\u044f"

    const/high16 v18, 0x40000000    # 2.0f

    const-string v12, "+"

    if-eq v3, v15, :cond_d

    const/4 v6, 0x3

    if-eq v3, v6, :cond_c

    move/from16 v19, v6

    const/4 v6, 0x4

    if-eq v3, v6, :cond_c

    if-eq v3, v5, :cond_0

    goto/16 :goto_e

    .line 2650
    :cond_0
    const-string v3, "\u043b\u0435\u0447\u0438\u0442"

    move/from16 v20, v6

    const-string v6, "\u0440\u0430\u043d\u0438\u0442"

    move/from16 v21, v15

    const-string v15, "health_restore_speed"

    const/16 v22, 0x0

    const-string v11, "\u0417\u0434\u043e\u0440\u043e\u0432\u044c\u0435"

    filled-new-array {v15, v11, v12, v3, v6}, [Ljava/lang/String;

    move-result-object v3

    const-string v6, "\u0432\u044b\u0432\u043e\u0434\u0438\u0442"

    const-string v11, "\u043e\u0431\u043b\u0443\u0447\u0430\u0435\u0442"

    const-string v15, "radiation_restore_speed"

    const-string v7, "-"

    filled-new-array {v15, v8, v7, v6, v11}, [Ljava/lang/String;

    move-result-object v6

    const-string v7, "\u043d\u0430\u0441\u044b\u0449\u0430\u0435\u0442"

    const-string v11, "\u0432\u044b\u0437\u044b\u0432\u0430\u0435\u0442 \u0433\u043e\u043b\u043e\u0434"

    const-string v15, "satiety_restore_speed"

    const-string v14, "\u0421\u044b\u0442\u043e\u0441\u0442\u044c"

    filled-new-array {v15, v14, v12, v7, v11}, [Ljava/lang/String;

    move-result-object v7

    const-string v11, "\u0431\u043e\u0434\u0440\u0438\u0442"

    const-string v14, "\u0443\u0442\u043e\u043c\u043b\u044f\u0435\u0442"

    const-string v15, "power_restore_speed"

    const-string v10, "\u0412\u044b\u043d\u043e\u0441\u043b\u0438\u0432\u043e\u0441\u0442\u044c"

    filled-new-array {v15, v10, v12, v11, v14}, [Ljava/lang/String;

    move-result-object v10

    const-string v11, "\u043e\u0441\u0442\u0430\u043d\u0430\u0432\u043b\u0438\u0432\u0430\u0435\u0442"

    const-string v14, "\u0443\u0441\u0438\u043b\u0438\u0432\u0430\u0435\u0442"

    const-string v15, "bleeding_restore_speed"

    const-string v5, "\u041a\u0440\u043e\u0432\u043e\u0442\u0435\u0447\u0435\u043d\u0438\u0435"

    filled-new-array {v15, v5, v12, v11, v14}, [Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3, v6, v7, v10, v5}, [[Ljava/lang/String;

    move-result-object v3

    move/from16 v5, v22

    :goto_0
    const/4 v6, 0x5

    if-ge v5, v6, :cond_7

    .line 2655
    aget-object v6, v3, v5

    .line 2656
    aget-object v7, v6, v22

    invoke-virtual {v2, v7}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v7

    .line 2657
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v10

    const v11, 0x33d6bf95    # 1.0E-7f

    cmpg-float v10, v10, v11

    if-gez v10, :cond_1

    move/from16 v24, v13

    goto/16 :goto_6

    .line 2658
    :cond_1
    aget-object v10, v6, v21

    invoke-virtual {v10, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_2

    cmpl-float v10, v7, v17

    if-lez v10, :cond_3

    goto :goto_1

    :cond_2
    cmpg-float v10, v7, v17

    if-gez v10, :cond_3

    :goto_1
    move v10, v13

    goto :goto_2

    :cond_3
    move/from16 v10, v22

    .line 2659
    :goto_2
    aget-object v11, v6, v22

    const/4 v14, 0x7

    invoke-direct {v0, v14, v11, v13}, Lru/stalker/soc/ShopPage;->maxOf(ILjava/lang/String;Z)F

    move-result v11

    cmpg-float v14, v11, v17

    if-gtz v14, :cond_4

    move/from16 v7, v17

    goto :goto_3

    .line 2660
    :cond_4
    invoke-static {v7}, Ljava/lang/Math;->abs(F)F

    move-result v7

    div-float/2addr v7, v11

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v7}, Ljava/lang/Math;->min(FF)F

    move-result v7

    .line 2661
    :goto_3
    new-instance v11, Lru/stalker/soc/ShopPage$Row;

    aget-object v14, v6, v13

    if-eqz v10, :cond_5

    aget-object v6, v6, v19

    goto :goto_4

    :cond_5
    aget-object v6, v6, v20

    :goto_4
    invoke-static {v7}, Lru/stalker/soc/ShopPage;->level(F)Ljava/lang/String;

    move-result-object v15

    move/from16 v24, v13

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const v13, 0x3df5c28f    # 0.12f

    invoke-static {v13, v7}, Ljava/lang/Math;->max(FF)F

    move-result v7

    if-eqz v10, :cond_6

    const v10, -0x7936a6

    goto :goto_5

    :cond_6
    const v10, -0x1a9fb6

    :goto_5
    invoke-direct {v11, v14, v6, v7, v10}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_6
    add-int/lit8 v5, v5, 0x1

    move/from16 v13, v24

    goto/16 :goto_0

    :cond_7
    move/from16 v24, v13

    .line 2663
    const-string v3, "i_fire_wound_immunity"

    filled-new-array {v3, v9}, [Ljava/lang/String;

    move-result-object v25

    const-string v3, "i_wound_immunity"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v26

    const-string v3, "i_strike_immunity"

    const-string v4, "\u0423\u0434\u0430\u0440"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v27

    const-string v3, "i_explosion_immunity"

    const-string v4, "\u0412\u0437\u0440\u044b\u0432"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v28

    const-string v3, "i_burn_immunity"

    const-string v4, "\u041e\u0433\u043e\u043d\u044c"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v29

    const-string v3, "i_shock_immunity"

    const-string v4, "\u042d\u043b\u0435\u043a\u0442\u0440\u0438\u0447\u0435\u0441\u0442\u0432\u043e"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v30

    const-string v3, "i_chemical_burn_immunity"

    const-string v4, "\u0425\u0438\u043c\u0438\u044f"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v31

    const-string v3, "i_radiation_immunity"

    filled-new-array {v3, v8}, [Ljava/lang/String;

    move-result-object v32

    const-string v3, "i_telepatic_immunity"

    const-string v4, "\u041f\u0441\u0438"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v33

    filled-new-array/range {v25 .. v33}, [[Ljava/lang/String;

    move-result-object v3

    move/from16 v4, v22

    :goto_7
    const/16 v5, 0x9

    if-ge v4, v5, :cond_1b

    .line 2666
    aget-object v5, v3, v4

    .line 2667
    aget-object v6, v5, v22

    invoke-virtual {v2, v6}, Lru/stalker/soc/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_8

    goto :goto_a

    .line 2668
    :cond_8
    aget-object v6, v5, v22

    invoke-virtual {v2, v6}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v6

    const/high16 v23, 0x3f800000    # 1.0f

    sub-float v10, v23, v6

    mul-float v7, v10, v16

    .line 2669
    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v6

    if-nez v6, :cond_9

    goto :goto_a

    .line 2671
    :cond_9
    new-instance v7, Lru/stalker/soc/ShopPage$Row;

    aget-object v5, v5, v24

    if-lez v6, :cond_a

    move-object v8, v12

    goto :goto_8

    :cond_a
    const-string v8, ""

    :goto_8
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "%"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v10}, Ljava/lang/Math;->abs(F)F

    move-result v9

    mul-float v9, v9, v18

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    const v10, 0x3df5c28f    # 0.12f

    invoke-static {v10, v9}, Ljava/lang/Math;->max(FF)F

    move-result v9

    if-lez v6, :cond_b

    const v6, -0x7936a6

    goto :goto_9

    :cond_b
    const v6, -0x1a9fb6

    :goto_9
    invoke-direct {v7, v5, v8, v9, v6}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_a
    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    .line 2640
    :cond_c
    const-string v4, "\u0417\u0434\u043e\u0440\u043e\u0432\u044c\u0435"

    const/4 v5, 0x0

    const-string v3, "eat_health"

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addEffect(Ljava/util/List;Lru/stalker/soc/ShopPage$Item;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2641
    const-string v4, "\u041a\u0440\u043e\u0432\u043e\u0442\u0435\u0447\u0435\u043d\u0438\u0435"

    const-string v3, "wounds_heal_perc"

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addEffect(Ljava/util/List;Lru/stalker/soc/ShopPage$Item;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2642
    const-string v4, "\u0420\u0430\u0434\u0438\u0430\u0446\u0438\u044f"

    const/4 v5, 0x1

    const-string v3, "eat_radiation"

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addEffect(Ljava/util/List;Lru/stalker/soc/ShopPage$Item;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2643
    const-string v4, "\u0421\u044b\u0442\u043e\u0441\u0442\u044c"

    const/4 v5, 0x0

    const-string v3, "eat_satiety"

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addEffect(Ljava/util/List;Lru/stalker/soc/ShopPage$Item;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2644
    const-string v4, "\u0412\u044b\u043d\u043e\u0441\u043b\u0438\u0432\u043e\u0441\u0442\u044c"

    const-string v3, "eat_power"

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addEffect(Ljava/util/List;Lru/stalker/soc/ShopPage$Item;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 2645
    const-string v4, "\u041e\u043f\u044c\u044f\u043d\u0435\u043d\u0438\u0435"

    const/4 v5, 0x1

    const-string v3, "eat_alcohol"

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addEffect(Ljava/util/List;Lru/stalker/soc/ShopPage$Item;Ljava/lang/String;Ljava/lang/String;Z)V

    return-object v1

    :cond_d
    move/from16 v24, v13

    const/16 v22, 0x0

    .line 2627
    const-string v3, "fire_wound_protection"

    filled-new-array {v3, v9}, [Ljava/lang/String;

    move-result-object v25

    const-string v3, "wound_protection"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v26

    const-string v3, "strike_protection"

    const-string v4, "\u0423\u0434\u0430\u0440"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v27

    const-string v3, "explosion_protection"

    const-string v4, "\u0412\u0437\u0440\u044b\u0432"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v28

    const-string v3, "burn_protection"

    const-string v4, "\u041e\u0433\u043e\u043d\u044c"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v29

    const-string v3, "shock_protection"

    const-string v4, "\u042d\u043b\u0435\u043a\u0442\u0440\u0438\u0447\u0435\u0441\u0442\u0432\u043e"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v30

    const-string v3, "chemical_burn_protection"

    const-string v4, "\u0425\u0438\u043c\u0438\u044f"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v31

    const-string v3, "radiation_protection"

    filled-new-array {v3, v8}, [Ljava/lang/String;

    move-result-object v32

    const-string v3, "telepatic_protection"

    const-string v4, "\u041f\u0441\u0438"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v33

    filled-new-array/range {v25 .. v33}, [[Ljava/lang/String;

    move-result-object v3

    move/from16 v4, v22

    const/16 v5, 0x9

    :goto_b
    if-ge v4, v5, :cond_f

    .line 2630
    aget-object v7, v3, v4

    .line 2631
    aget-object v8, v7, v22

    invoke-virtual {v2, v8}, Lru/stalker/soc/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_e

    const v11, -0x7936a6

    goto :goto_c

    .line 2632
    :cond_e
    aget-object v8, v7, v22

    invoke-virtual {v2, v8}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v8

    .line 2633
    new-instance v9, Lru/stalker/soc/ShopPage$Row;

    aget-object v7, v7, v24

    mul-float v10, v8, v16

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, "%"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v8}, Ljava/lang/Math;->min(FF)F

    move-result v8

    const v11, -0x7936a6

    invoke-direct {v9, v7, v10, v8, v11}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_c
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 2635
    :cond_f
    const-string v3, "additional_inventory_weight"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v2

    cmpl-float v3, v2, v17

    if-lez v3, :cond_1b

    const/high16 v3, 0x43fa0000    # 500.0f

    cmpg-float v3, v2, v3

    if-gez v3, :cond_1b

    .line 2636
    new-instance v3, Lru/stalker/soc/ShopPage$Row;

    invoke-static {v2}, Lru/stalker/soc/ShopPage;->fmt1(F)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u043a\u0433"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "\u041f\u0435\u0440\u0435\u043d\u043e\u0441\u0438\u043c\u044b\u0439 \u0432\u0435\u0441"

    move/from16 v5, v22

    invoke-direct {v3, v4, v2, v6, v5}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1

    :cond_10
    const/high16 v18, 0x40000000    # 2.0f

    .line 2618
    const-string v3, "box_size"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    if-lez v3, :cond_11

    .line 2619
    new-instance v5, Lru/stalker/soc/ShopPage$Row;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u0448\u0442."

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v7, "\u0412 \u043f\u0430\u0447\u043a\u0435"

    const/4 v8, 0x0

    invoke-direct {v5, v7, v3, v6, v8}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2620
    :cond_11
    const-string v3, "k_hit"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_12

    new-instance v5, Lru/stalker/soc/ShopPage$Row;

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v7

    invoke-static {v7}, Lru/stalker/soc/ShopPage;->fmt2(F)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "\u00d7"

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v3

    div-float v3, v3, v18

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    invoke-direct {v5, v4, v7, v3, v9}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2621
    :cond_12
    const-string v3, "k_pierce"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_13

    new-instance v4, Lru/stalker/soc/ShopPage$Row;

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v5

    invoke-static {v5}, Lru/stalker/soc/ShopPage;->fmt2(F)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u00d7"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v3

    div-float v3, v3, v18

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v3}, Ljava/lang/Math;->min(FF)F

    move-result v3

    const-string v7, "\u0411\u0440\u043e\u043d\u0435\u0431\u043e\u0439\u043d\u043e\u0441\u0442\u044c"

    invoke-direct {v4, v7, v5, v3, v9}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2622
    :cond_13
    iget-object v2, v2, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-direct {v0, v2}, Lru/stalker/soc/ShopPage;->gunsFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1b

    .line 2623
    new-instance v3, Lru/stalker/soc/ShopPage$Row;

    const-string v4, "\u041f\u043e\u0434\u0445\u043e\u0434\u0438\u0442"

    const/4 v5, 0x0

    invoke-direct {v3, v4, v2, v6, v5}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1

    :cond_14
    const/high16 v16, 0x42c80000    # 100.0f

    const/16 v17, 0x0

    .line 2590
    const-string v3, "hit_power"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v5

    .line 2591
    iget v7, v2, Lru/stalker/soc/ShopPage$Item;->sub:I

    const/4 v14, 0x7

    if-ne v7, v14, :cond_15

    .line 2592
    new-instance v2, Lru/stalker/soc/ShopPage$Row;

    mul-float v7, v5, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const/high16 v6, 0x40200000    # 2.5f

    div-float/2addr v5, v6

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-static {v11, v5}, Ljava/lang/Math;->min(FF)F

    move-result v5

    invoke-direct {v2, v4, v3, v5, v9}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v1

    .line 2596
    :cond_15
    new-instance v7, Lru/stalker/soc/ShopPage$Row;

    mul-float v8, v5, v16

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    iget v10, v2, Lru/stalker/soc/ShopPage$Item;->sub:I

    const/4 v11, 0x0

    invoke-direct {v0, v11, v10, v3, v11}, Lru/stalker/soc/ShopPage;->maxOf(IILjava/lang/String;Z)F

    move-result v3

    invoke-static {v5, v3}, Lru/stalker/soc/ShopPage;->frac(FF)F

    move-result v3

    invoke-direct {v7, v4, v8, v3, v9}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2597
    const-string v3, "rpm"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v3

    cmpl-float v4, v3, v17

    if-lez v4, :cond_16

    .line 2598
    new-instance v4, Lru/stalker/soc/ShopPage$Row;

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u0432 \u043c\u0438\u043d"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "rpm"

    const/4 v8, 0x0

    invoke-direct {v0, v8, v7, v8}, Lru/stalker/soc/ShopPage;->maxOf(ILjava/lang/String;Z)F

    move-result v7

    invoke-static {v3, v7}, Lru/stalker/soc/ShopPage;->frac(FF)F

    move-result v3

    const-string v7, "\u0421\u043a\u043e\u0440\u043e\u0441\u0442\u0440\u0435\u043b\u044c\u043d\u043e\u0441\u0442\u044c"

    invoke-direct {v4, v7, v5, v3, v9}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2599
    :cond_16
    const-string v3, "fire_dispersion_base"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v3

    .line 2600
    const-string v4, "fire_dispersion_base"

    invoke-virtual {v2, v4}, Lru/stalker/soc/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_17

    const/high16 v4, 0x40600000    # 3.5f

    mul-float/2addr v3, v4

    const/high16 v23, 0x3f800000    # 1.0f

    add-float v3, v3, v23

    div-float v10, v23, v3

    .line 2602
    new-instance v3, Lru/stalker/soc/ShopPage$Row;

    mul-float v7, v10, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u0422\u043e\u0447\u043d\u043e\u0441\u0442\u044c"

    invoke-direct {v3, v5, v4, v10, v9}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2604
    :cond_17
    const-string v3, "cam_dispersion"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v3

    .line 2605
    const-string v4, "cam_dispersion"

    invoke-virtual {v2, v4}, Lru/stalker/soc/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_18

    const/high16 v4, 0x40200000    # 2.5f

    mul-float/2addr v3, v4

    const/high16 v23, 0x3f800000    # 1.0f

    add-float v3, v3, v23

    div-float v10, v23, v3

    .line 2607
    new-instance v3, Lru/stalker/soc/ShopPage$Row;

    mul-float v7, v10, v16

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u0423\u0441\u0442\u043e\u0439\u0447\u0438\u0432\u043e\u0441\u0442\u044c"

    invoke-direct {v3, v5, v4, v10, v9}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2609
    :cond_18
    const-string v3, "fire_distance"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v3

    cmpl-float v4, v3, v17

    if-lez v4, :cond_19

    .line 2610
    new-instance v4, Lru/stalker/soc/ShopPage$Row;

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u043c"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "fire_distance"

    const/4 v8, 0x0

    invoke-direct {v0, v8, v7, v8}, Lru/stalker/soc/ShopPage;->maxOf(ILjava/lang/String;Z)F

    move-result v7

    invoke-static {v3, v7}, Lru/stalker/soc/ShopPage;->frac(FF)F

    move-result v3

    const-string v7, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c"

    invoke-direct {v4, v7, v5, v3, v9}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2611
    :cond_19
    const-string v3, "ammo_mag_size"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    if-lez v3, :cond_1a

    .line 2612
    new-instance v4, Lru/stalker/soc/ShopPage$Row;

    int-to-long v7, v3

    const-string v5, "\u043f\u0430\u0442\u0440\u043e\u043d\u0430"

    const-string v9, "\u043f\u0430\u0442\u0440\u043e\u043d\u043e\u0432"

    const-string v10, "\u043f\u0430\u0442\u0440\u043e\u043d"

    invoke-static {v7, v8, v10, v5, v9}, Lru/stalker/soc/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v5, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d"

    const/4 v8, 0x0

    invoke-direct {v4, v5, v3, v6, v8}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_d

    :cond_1a
    const/4 v8, 0x0

    .line 2613
    :goto_d
    const-string v3, "ammo_class"

    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/soc/ShopPage;->ammoNames(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_1b

    .line 2614
    new-instance v3, Lru/stalker/soc/ShopPage$Row;

    const-string v4, "\u041f\u0430\u0442\u0440\u043e\u043d\u044b"

    invoke-direct {v3, v4, v2, v6, v8}, Lru/stalker/soc/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1b
    :goto_e
    return-object v1
.end method

.method private rubFor(J)I
    .locals 7

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    const/4 v1, 0x0

    if-gtz v0, :cond_0

    return v1

    .line 2072
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->packs:[[I

    array-length v2, v0

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_2

    aget-object v4, v0, v3

    array-length v5, v4

    const/4 v6, 0x1

    if-le v5, v6, :cond_1

    aget v5, v4, v6

    int-to-long v5, v5

    cmp-long v5, v5, p1

    if-ltz v5, :cond_1

    aget p1, v4, v1

    return p1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2073
    :cond_2
    iget v0, p0, Lru/stalker/soc/ShopPage;->customMin:I

    :goto_1
    iget v2, p0, Lru/stalker/soc/ShopPage;->customMax:I

    if-gt v0, v2, :cond_5

    .line 2074
    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->tokensFor(I)I

    move-result v2

    int-to-long v2, v2

    cmp-long v2, v2, p1

    if-ltz v2, :cond_3

    return v0

    :cond_3
    const/16 v2, 0x3e8

    if-ge v0, v2, :cond_4

    const/16 v2, 0xa

    goto :goto_2

    :cond_4
    const/16 v2, 0x32

    :goto_2
    add-int/2addr v0, v2

    goto :goto_1

    :cond_5
    return v1
.end method

.method private scheduleDogon(Ljava/lang/String;)V
    .locals 6

    .line 2522
    :try_start_0
    const-string v0, "ru.stalker.hub.DogonJob"

    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const-string v1, "schedule"

    const-class v2, Landroid/content/Context;

    const-class v3, Ljava/lang/String;

    const-class v4, Ljava/lang/String;

    const-class v5, Ljava/lang/String;

    filled-new-array {v2, v3, v4, v5}, [Ljava/lang/Class;

    move-result-object v2

    .line 2523
    invoke-virtual {v0, v1, v2}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    .line 2524
    invoke-virtual {v1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {}, Lru/stalker/soc/ShopApi;->key()Ljava/lang/String;

    move-result-object v2

    const-class v3, Lru/stalker/soc/ShopPage;

    invoke-virtual {v3}, Ljava/lang/Class;->getPackage()Ljava/lang/Package;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Package;->getName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".LauncherActivity"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v1, p1, v2, v3}, [Ljava/lang/Object;

    move-result-object p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private setBagKg(I)V
    .locals 4

    if-ltz p1, :cond_4

    .line 1919
    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->demo:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 1920
    :cond_0
    iget v0, p0, Lru/stalker/soc/ShopPage;->bagKg:I

    if-ge p1, v0, :cond_1

    goto :goto_1

    :cond_1
    if-eq p1, v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 1922
    :goto_0
    iput p1, p0, Lru/stalker/soc/ShopPage;->bagKg:I

    .line 1923
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v1}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 1925
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda71;

    invoke-direct {v3, v1, p1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda71;-><init>(Ljava/io/File;I)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_3
    if-eqz v0, :cond_4

    .line 1939
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {p1}, Lru/stalker/soc/Armory;->dataChanged()V

    :cond_4
    :goto_1
    return-void
.end method

.method private setBalance(J)V
    .locals 4

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-ltz v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 1742
    :goto_0
    iput-boolean v2, p0, Lru/stalker/soc/ShopPage;->demo:Z

    if-nez v2, :cond_2

    .line 1743
    iget-wide v2, p0, Lru/stalker/soc/ShopPage;->balance:J

    cmp-long v0, v2, v0

    if-gez v0, :cond_1

    goto :goto_1

    :cond_1
    return-void

    .line 1744
    :cond_2
    :goto_1
    iput-wide p1, p0, Lru/stalker/soc/ShopPage;->balance:J

    .line 1745
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

    invoke-virtual {v0, p1, p2}, Lru/stalker/soc/ShopPage$BalanceChip;->set(J)V

    return-void
.end method

.method private setBuyText(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;I)V
    .locals 6

    .line 1614
    iget p2, p2, Lru/stalker/soc/ShopPage$Item;->price:I

    int-to-long v0, p2

    int-to-long p2, p3

    mul-long/2addr v0, p2

    .line 1615
    new-instance p2, Landroid/text/SpannableStringBuilder;

    invoke-direct {p2}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 1616
    iget-wide v2, p0, Lru/stalker/soc/ShopPage;->balance:J

    const-wide/16 v4, 0x0

    cmp-long p3, v2, v4

    if-ltz p3, :cond_0

    cmp-long p3, v0, v2

    if-lez p3, :cond_0

    .line 1617
    const-string p3, "\u041f\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u044c \u00b7 "

    invoke-virtual {p2, p3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    goto :goto_0

    .line 1619
    :cond_0
    const-string p3, "\u041a\u0443\u043f\u0438\u0442\u044c \u0437\u0430 "

    invoke-virtual {p2, p3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1621
    :goto_0
    invoke-virtual {p2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result p3

    .line 1622
    const-string v2, "\u25cf"

    invoke-virtual {p2, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1623
    new-instance v2, Lru/stalker/soc/ShopPage$TokenDrawable;

    invoke-direct {v2}, Lru/stalker/soc/ShopPage$TokenDrawable;-><init>()V

    .line 1624
    invoke-virtual {p1}, Landroid/widget/TextView;->getTextSize()F

    move-result v3

    const v4, 0x3f733333    # 0.95f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/4 v4, 0x0

    .line 1625
    invoke-virtual {v2, v4, v4, v3, v3}, Lru/stalker/soc/ShopPage$TokenDrawable;->setBounds(IIII)V

    .line 1626
    new-instance v3, Lru/stalker/soc/ShopPage$CenteredImageSpan;

    invoke-direct {v3, v2}, Lru/stalker/soc/ShopPage$CenteredImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v2, p3, 0x1

    const/16 v4, 0x21

    invoke-virtual {p2, v3, p3, v2, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1627
    const-string p3, "\u2009"

    invoke-virtual {p2, p3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p3

    invoke-static {v0, v1}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1628
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setItems(Ljava/util/List;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/soc/ShopPage$Item;",
            ">;)V"
        }
    .end annotation

    .line 1142
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->packCards:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-static {p1}, Lru/stalker/soc/ShopPage;->hasSynth(Ljava/util/List;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move-object v2, p1

    goto :goto_3

    .line 1143
    :cond_1
    :goto_0
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    .line 1144
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 1145
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/soc/ShopPage$Item;

    iget-boolean v5, v4, Lru/stalker/soc/ShopPage$Item;->synth:Z

    if-nez v5, :cond_2

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v4, v4, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v1, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1146
    :cond_3
    iget-object v3, p0, Lru/stalker/soc/ShopPage;->packCards:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_4
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/soc/ShopPage$Item;

    iget-object v5, v4, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v1, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 1150
    :cond_5
    :goto_3
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->serverPrices:Ljava/util/Map;

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz v1, :cond_9

    .line 1152
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1153
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/soc/ShopPage$Item;

    .line 1154
    iget-object v5, p0, Lru/stalker/soc/ShopPage;->serverPrices:Ljava/util/Map;

    iget-object v8, v4, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [I

    if-nez v5, :cond_6

    goto :goto_4

    .line 1156
    :cond_6
    aget v8, v5, v7

    iput v8, v4, Lru/stalker/soc/ShopPage$Item;->price:I

    .line 1157
    array-length v8, v5

    const/4 v9, 0x2

    if-le v8, v9, :cond_7

    aget v8, v5, v9

    aget v9, v5, v7

    if-le v8, v9, :cond_7

    goto :goto_5

    :cond_7
    move v8, v7

    :goto_5
    iput v8, v4, Lru/stalker/soc/ShopPage$Item;->old:I

    .line 1158
    aget v5, v5, v6

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    iput v5, v4, Lru/stalker/soc/ShopPage$Item;->maxQty:I

    .line 1159
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    :cond_8
    move-object v8, v1

    goto :goto_6

    :cond_9
    move-object v8, v2

    .line 1162
    :goto_6
    iput-object v2, p0, Lru/stalker/soc/ShopPage;->items:Ljava/util/List;

    .line 1163
    iput-object v8, p0, Lru/stalker/soc/ShopPage;->shown:Ljava/util/List;

    .line 1164
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->bySection:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 1165
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->maxCache:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    .line 1166
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/ShopPage$Item;

    iget-object v3, p0, Lru/stalker/soc/ShopPage;->bySection:Ljava/util/Map;

    iget-object v4, v2, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_7

    .line 1167
    :cond_a
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v1}, Lru/stalker/soc/MercPanel;->itemsChanged()V

    .line 1168
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    if-eqz v1, :cond_b

    invoke-virtual {v1}, Lru/stalker/soc/Armory;->dataChanged()V

    .line 1169
    :cond_b
    iget-boolean v1, p0, Lru/stalker/soc/ShopPage;->armoryAuto:Z

    if-eqz v1, :cond_c

    invoke-virtual {p0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v1

    if-nez v1, :cond_c

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->shown:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_c

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    if-eqz v1, :cond_c

    .line 1170
    iput-boolean v7, p0, Lru/stalker/soc/ShopPage;->armoryAuto:Z

    .line 1171
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda56;

    invoke-direct {v2, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda56;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1173
    :cond_c
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->tabList:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1174
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    const/4 v1, 0x0

    .line 1175
    iput-object v1, p0, Lru/stalker/soc/ShopPage;->mercTab:Lru/stalker/soc/ShopPage$MercTab;

    .line 1176
    invoke-virtual {p0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v9

    if-nez v9, :cond_12

    .line 1178
    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda57;

    invoke-direct {v5, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda57;-><init>(Lru/stalker/soc/ShopPage;)V

    const/4 v1, -0x1

    const-string v2, "\u0412\u0438\u0442\u0440\u0438\u043d\u0430"

    const-string v3, "sh_i_home"

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addTab(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1179
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->kits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->kits:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda58;

    invoke-direct {v5, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda58;-><init>(Lru/stalker/soc/ShopPage;)V

    const/4 v1, -0x2

    const-string v2, "\u041d\u0430\u0431\u043e\u0440\u044b"

    const-string v3, "sh_i_kits"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addTab(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1180
    :cond_d
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->services:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_e

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->peace:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_f

    .line 1181
    :cond_e
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->services:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget-object v2, p0, Lru/stalker/soc/ShopPage;->peace:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    add-int v4, v1, v2

    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda59;

    invoke-direct {v5, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda59;-><init>(Lru/stalker/soc/ShopPage;)V

    const/4 v1, -0x3

    const-string v2, "\u0423\u0441\u043b\u0443\u0433\u0438"

    const-string v3, "sh_i_services"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addTab(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1182
    :cond_f
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v1}, Lru/stalker/soc/MercPanel;->ready()Z

    move-result v1

    if-eqz v1, :cond_10

    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda60;

    invoke-direct {v5, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda60;-><init>(Lru/stalker/soc/ShopPage;)V

    const/4 v1, -0x4

    const-string v2, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438"

    const-string v3, "sh_i_mercs"

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addTab(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    .line 1183
    :cond_10
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->bagDefs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_11

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->bagDefs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda61;

    invoke-direct {v5, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda61;-><init>(Lru/stalker/soc/ShopPage;)V

    const/4 v1, -0x5

    const-string v2, "\u0420\u044e\u043a\u0437\u0430\u043a\u0438"

    const-string v3, "sh_bp3"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addTab(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    goto :goto_8

    .line 1184
    :cond_11
    sget-boolean v1, Lru/stalker/soc/ShopPage;->NS:Z

    if-eqz v1, :cond_12

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->nsBags()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_12

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->nsBags()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda62;

    invoke-direct {v5, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda62;-><init>(Lru/stalker/soc/ShopPage;)V

    const/4 v1, -0x5

    const-string v2, "\u0420\u044e\u043a\u0437\u0430\u043a\u0438"

    const-string v3, "sh_bp3"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addTab(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    :cond_12
    :goto_8
    move v1, v7

    .line 1186
    :goto_9
    sget-object v2, Lru/stalker/soc/ShopPage;->CATS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_16

    .line 1188
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v4, v7

    :cond_13
    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_14

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/soc/ShopPage$Item;

    iget v3, v3, Lru/stalker/soc/ShopPage$Item;->cat:I

    if-ne v3, v1, :cond_13

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_14
    if-nez v4, :cond_15

    goto :goto_b

    .line 1191
    :cond_15
    sget-object v2, Lru/stalker/soc/ShopPage;->CATS:[Ljava/lang/String;

    aget-object v2, v2, v1

    sget-object v3, Lru/stalker/soc/ShopHome;->CAT_ICON:[Ljava/lang/String;

    aget-object v3, v3, v1

    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda63;

    invoke-direct {v5, p0, v1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda63;-><init>(Lru/stalker/soc/ShopPage;I)V

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage;->addTab(ILjava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;)V

    :goto_b
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    .line 1193
    :cond_16
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_17

    .line 1194
    const-string v1, "\u0412 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0448\u043b\u043e\u0441\u044c \u043f\u0440\u0435\u0434\u043c\u0435\u0442\u043e\u0432 \u0434\u043b\u044f \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430."

    invoke-direct {p0, v1}, Lru/stalker/soc/ShopPage;->showEmpty(Ljava/lang/String;)V

    return-void

    :cond_17
    if-nez v9, :cond_18

    .line 1197
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->pendingSection:Ljava/lang/String;

    if-eqz v1, :cond_18

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->applySection()Z

    move-result v1

    if-eqz v1, :cond_18

    return-void

    :cond_18
    if-nez v9, :cond_19

    .line 1198
    iget-boolean v1, p0, Lru/stalker/soc/ShopPage;->mercShown:Z

    if-eqz v1, :cond_19

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v1}, Lru/stalker/soc/MercPanel;->ready()Z

    move-result v1

    if-eqz v1, :cond_19

    .line 1199
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->showMercs()V

    return-void

    :cond_19
    if-nez v9, :cond_1a

    .line 1202
    iget v1, p0, Lru/stalker/soc/ShopPage;->page:I

    if-eqz v1, :cond_1a

    .line 1203
    invoke-direct {p0, v1}, Lru/stalker/soc/ShopPage;->showPage(I)V

    return-void

    .line 1207
    :cond_1a
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v7

    :goto_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/soc/ShopPage$CatTab;

    iget v3, v3, Lru/stalker/soc/ShopPage$CatTab;->idx:I

    iget v4, p0, Lru/stalker/soc/ShopPage;->cat:I

    if-ne v3, v4, :cond_1b

    move v3, v6

    goto :goto_d

    :cond_1b
    move v3, v7

    :goto_d
    or-int/2addr v2, v3

    goto :goto_c

    .line 1209
    :cond_1c
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v3, -0x1

    :cond_1d
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/soc/ShopPage$CatTab;

    iget v5, v4, Lru/stalker/soc/ShopPage$CatTab;->idx:I

    if-ltz v5, :cond_1d

    if-gez v3, :cond_1d

    iget v3, v4, Lru/stalker/soc/ShopPage$CatTab;->idx:I

    goto :goto_e

    :cond_1e
    if-gez v3, :cond_1f

    .line 1211
    invoke-direct {p0, v6}, Lru/stalker/soc/ShopPage;->showPage(I)V

    return-void

    :cond_1f
    if-eqz v2, :cond_20

    .line 1214
    iget v3, p0, Lru/stalker/soc/ShopPage;->cat:I

    :cond_20
    iget v1, p0, Lru/stalker/soc/ShopPage;->sub:I

    invoke-direct {p0, v3, v1, v6}, Lru/stalker/soc/ShopPage;->showCat(IIZ)V

    return-void
.end method

.method private static shortAmmo(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 2708
    const-string v0, "\u041f\u0430\u0442\u0440\u043e\u043d\u044b "

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0417\u0430\u0440\u044f\u0434 "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private showCat(IIZ)V
    .locals 10

    .line 1228
    iget v0, p0, Lru/stalker/soc/ShopPage;->page:I

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->hidePage()V

    .line 1229
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->getVisibility()I

    move-result v0

    const/16 v1, 0x8

    if-nez v0, :cond_1

    .line 1230
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->onHide()V

    .line 1231
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0, v1}, Lru/stalker/soc/MercPanel;->setVisibility(I)V

    .line 1233
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->filtersRow:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1234
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->gridArea:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1235
    iget v0, p0, Lru/stalker/soc/ShopPage;->cat:I

    const/4 v3, 0x1

    if-eq p1, v0, :cond_2

    move v0, v3

    goto :goto_0

    :cond_2
    move v0, v2

    .line 1236
    :goto_0
    iput p1, p0, Lru/stalker/soc/ShopPage;->cat:I

    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    move p2, v2

    .line 1237
    :goto_1
    iput p2, p0, Lru/stalker/soc/ShopPage;->sub:I

    .line 1238
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->emptyText:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1239
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->gridScroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 1240
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/soc/ShopPage$CatTab;

    iget v1, p2, Lru/stalker/soc/ShopPage$CatTab;->idx:I

    iget v4, p0, Lru/stalker/soc/ShopPage;->cat:I

    if-ne v1, v4, :cond_4

    move v1, v3

    goto :goto_3

    :cond_4
    move v1, v2

    :goto_3
    invoke-virtual {p2, v1}, Lru/stalker/soc/ShopPage$CatTab;->setSel(Z)V

    goto :goto_2

    .line 1241
    :cond_5
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->title:Landroid/widget/TextView;

    sget-object p2, Lru/stalker/soc/ShopPage;->CATS:[Ljava/lang/String;

    iget v1, p0, Lru/stalker/soc/ShopPage;->cat:I

    aget-object p2, p2, v1

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1242
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1243
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->shown:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_6
    :goto_4
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/soc/ShopPage$Item;

    iget v4, v1, Lru/stalker/soc/ShopPage$Item;->cat:I

    iget v5, p0, Lru/stalker/soc/ShopPage;->cat:I

    if-ne v4, v5, :cond_6

    iget v4, p0, Lru/stalker/soc/ShopPage;->sub:I

    if-eqz v4, :cond_7

    iget v4, v1, Lru/stalker/soc/ShopPage$Item;->sub:I

    iget v5, p0, Lru/stalker/soc/ShopPage;->sub:I

    if-ne v4, v5, :cond_6

    :cond_7
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1244
    :cond_8
    new-instance p2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda42;

    invoke-direct {p2, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda42;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1245
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->subtitle:Landroid/widget/TextView;

    sget-object v1, Lru/stalker/soc/ShopPage;->CAT_SUB:[Ljava/lang/String;

    iget v4, p0, Lru/stalker/soc/ShopPage;->cat:I

    aget-object v1, v1, v4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v5

    int-to-long v5, v5

    const-string v7, "\u043f\u0440\u0435\u0434\u043c\u0435\u0442\u0430"

    const-string v8, "\u043f\u0440\u0435\u0434\u043c\u0435\u0442\u043e\u0432"

    const-string v9, "\u043f\u0440\u0435\u0434\u043c\u0435\u0442"

    invoke-static {v5, v6, v9, v7, v8}, Lru/stalker/soc/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1247
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->chipRow:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1248
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->chips:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 1249
    iget p2, p0, Lru/stalker/soc/ShopPage;->cat:I

    const/4 v1, -0x2

    if-nez p2, :cond_e

    move p2, v2

    .line 1250
    :goto_5
    sget-object v4, Lru/stalker/soc/ShopPage;->WEAPON_SUBS:[Ljava/lang/String;

    array-length v4, v4

    if-ge p2, v4, :cond_11

    if-nez p2, :cond_9

    move v4, v3

    goto :goto_6

    :cond_9
    move v4, v2

    .line 1252
    :goto_6
    iget-object v5, p0, Lru/stalker/soc/ShopPage;->shown:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/soc/ShopPage$Item;

    iget v7, v6, Lru/stalker/soc/ShopPage$Item;->cat:I

    if-nez v7, :cond_a

    iget v6, v6, Lru/stalker/soc/ShopPage$Item;->sub:I

    if-ne v6, p2, :cond_a

    move v6, v3

    goto :goto_8

    :cond_a
    move v6, v2

    :goto_8
    or-int/2addr v4, v6

    goto :goto_7

    :cond_b
    if-nez v4, :cond_c

    goto :goto_a

    .line 1254
    :cond_c
    sget-object v4, Lru/stalker/soc/ShopPage;->WEAPON_SUBS:[Ljava/lang/String;

    aget-object v4, v4, p2

    iget v5, p0, Lru/stalker/soc/ShopPage;->sub:I

    if-ne p2, v5, :cond_d

    move v5, v3

    goto :goto_9

    :cond_d
    move v5, v2

    :goto_9
    invoke-direct {p0, v4, v5}, Lru/stalker/soc/ShopPage;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 1256
    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda43;

    invoke-direct {v5, p0, p2}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda43;-><init>(Lru/stalker/soc/ShopPage;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1257
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40c00000    # 6.0f

    .line 1258
    invoke-direct {p0, v6}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1259
    iget-object v6, p0, Lru/stalker/soc/ShopPage;->chipRow:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1260
    iget-object v5, p0, Lru/stalker/soc/ShopPage;->chips:Ljava/util/List;

    invoke-interface {v5, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_a
    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    .line 1263
    :cond_e
    invoke-virtual {p0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result p2

    if-eqz p2, :cond_f

    iget-object p2, p0, Lru/stalker/soc/ShopPage;->giftNick:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043f\u043e\u0434\u0430\u0440\u043e\u043a \u0434\u043b\u044f \u00ab"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb \u2014 \u043e\u043d \u043f\u0440\u0438\u0434\u0451\u0442 \u0435\u043c\u0443 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a"

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_b

    .line 1264
    :cond_f
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {p2}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result p2

    if-eqz p2, :cond_10

    const-string p2, "\u041f\u043e\u043a\u0443\u043f\u043a\u0430 \u0441\u0440\u0430\u0437\u0443 \u043f\u043e\u043f\u0430\u0434\u0430\u0435\u0442 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a"

    goto :goto_b

    :cond_10
    const-string p2, "\u041f\u043e\u043a\u0443\u043f\u043a\u0438 \u043f\u0440\u0438\u0434\u0443\u0442 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a \u043f\u0440\u0438 \u0432\u0445\u043e\u0434\u0435 \u0432 \u0438\u0433\u0440\u0443"

    :goto_b
    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0x65697c

    .line 1263
    invoke-direct {p0, p2, v3, v4, v2}, Lru/stalker/soc/ShopPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    const/16 v3, 0x10

    .line 1265
    invoke-virtual {p2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1266
    iget-object v3, p0, Lru/stalker/soc/ShopPage;->chipRow:Landroid/widget/LinearLayout;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1268
    :cond_11
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->updateSort()V

    .line 1270
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->grid:Lru/stalker/soc/ShopPage$Grid;

    invoke-virtual {p2}, Lru/stalker/soc/ShopPage$Grid;->removeAllViews()V

    .line 1271
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->animated:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 1272
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->grid:Lru/stalker/soc/ShopPage$Grid;

    iget v1, p0, Lru/stalker/soc/ShopPage;->cat:I

    if-nez v1, :cond_12

    const/high16 v1, 0x43440000    # 196.0f

    goto :goto_c

    :cond_12
    const/4 v3, 0x2

    if-ne v1, v3, :cond_13

    const/high16 v1, 0x43160000    # 150.0f

    goto :goto_c

    :cond_13
    const/high16 v1, 0x43080000    # 136.0f

    :goto_c
    invoke-direct {p0, v1}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v1

    iput v1, p2, Lru/stalker/soc/ShopPage$Grid;->minCell:I

    move p2, v2

    .line 1273
    :goto_d
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    if-ge p2, v1, :cond_16

    .line 1274
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/soc/ShopPage$Item;

    .line 1275
    new-instance v3, Lru/stalker/soc/ShopPage$Card;

    iget-object v4, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, p0, v4, v1}, Lru/stalker/soc/ShopPage$Card;-><init>(Lru/stalker/soc/ShopPage;Landroid/content/Context;Lru/stalker/soc/ShopPage$Item;)V

    .line 1276
    new-instance v4, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda44;

    invoke-direct {v4, p0, v1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda44;-><init>(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopPage$Item;)V

    invoke-virtual {v3, v4}, Lru/stalker/soc/ShopPage$Card;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1277
    iget-object v4, p0, Lru/stalker/soc/ShopPage;->grid:Lru/stalker/soc/ShopPage$Grid;

    invoke-virtual {v4, v3}, Lru/stalker/soc/ShopPage$Grid;->addView(Landroid/view/View;)V

    .line 1278
    invoke-virtual {v1}, Lru/stalker/soc/ShopPage$Item;->special()Z

    move-result v1

    if-eqz v1, :cond_14

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->animated:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_14
    if-eqz p3, :cond_15

    const/4 v1, 0x0

    .line 1280
    invoke-virtual {v3, v1}, Lru/stalker/soc/ShopPage$Card;->setAlpha(F)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 1281
    invoke-direct {p0, v4}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Lru/stalker/soc/ShopPage$Card;->setTranslationY(F)V

    .line 1282
    invoke-virtual {v3}, Lru/stalker/soc/ShopPage$Card;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/16 v3, 0xe

    invoke-static {p2, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    int-to-long v3, v3

    const-wide/16 v5, 0x18

    mul-long/2addr v3, v5

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v3, 0x104

    invoke-virtual {v1, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    const v4, 0x3fcccccd    # 1.6f

    invoke-direct {v3, v4}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 1283
    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_15
    add-int/lit8 p2, p2, 0x1

    goto :goto_d

    :cond_16
    if-eqz v0, :cond_17

    .line 1286
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->gridScroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v2, v2}, Landroid/widget/ScrollView;->scrollTo(II)V

    :cond_17
    return-void
.end method

.method private showEmpty(Ljava/lang/String;)V
    .locals 1

    .line 1218
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->emptyText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1219
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->emptyText:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1220
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->gridScroll:Landroid/widget/ScrollView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 1221
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->title:Landroid/widget/TextView;

    const-string v0, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1222
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->subtitle:Landroid/widget/TextView;

    const-string v0, ""

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private showHistory()V
    .locals 4

    .line 865
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    .line 866
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v1}, Lru/stalker/soc/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v1

    .line 867
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda53;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda53;-><init>(Lru/stalker/soc/ShopPage;Ljava/io/File;Ljava/lang/String;)V

    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private showMercs()V
    .locals 6

    .line 1290
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->ready()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1291
    :cond_0
    iget v0, p0, Lru/stalker/soc/ShopPage;->page:I

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->hidePage()V

    :cond_1
    const/4 v0, 0x1

    .line 1292
    iput-boolean v0, p0, Lru/stalker/soc/ShopPage;->mercShown:Z

    .line 1293
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/ShopPage$CatTab;

    iget v4, v2, Lru/stalker/soc/ShopPage$CatTab;->idx:I

    const/4 v5, -0x4

    if-ne v4, v5, :cond_2

    move v3, v0

    :cond_2
    invoke-virtual {v2, v3}, Lru/stalker/soc/ShopPage$CatTab;->setSel(Z)V

    goto :goto_0

    .line 1294
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->title:Landroid/widget/TextView;

    const-string v1, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1295
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->subtitle:Landroid/widget/TextView;

    const-string v1, "\u041e\u0442\u0440\u044f\u0434 \u0437\u0430 \u0436\u0435\u0442\u043e\u043d\u044b: \u0438\u0434\u0443\u0442 \u0437\u0430 \u0432\u0430\u043c\u0438 \u0438 \u0431\u044c\u044e\u0442 \u0432\u0430\u0448\u0438\u0445 \u0432\u0440\u0430\u0433\u043e\u0432"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1296
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->emptyText:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1297
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->filtersRow:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1298
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->gridArea:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 1299
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_4

    .line 1300
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0, v3}, Lru/stalker/soc/MercPanel;->setVisibility(I)V

    .line 1301
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/soc/MercPanel;->setAlpha(F)V

    .line 1302
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1304
    :cond_4
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->onShow()V

    return-void
.end method

.method private showPage(I)V
    .locals 8

    const/4 v0, 0x0

    .line 1321
    iput-boolean v0, p0, Lru/stalker/soc/ShopPage;->mercShown:Z

    .line 1322
    iput p1, p0, Lru/stalker/soc/ShopPage;->page:I

    .line 1323
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v1}, Lru/stalker/soc/MercPanel;->getVisibility()I

    move-result v1

    const/16 v2, 0x8

    if-nez v1, :cond_0

    .line 1324
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v1}, Lru/stalker/soc/MercPanel;->onHide()V

    .line 1325
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v1, v2}, Lru/stalker/soc/MercPanel;->setVisibility(I)V

    .line 1327
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->filtersRow:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1328
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->gridArea:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1329
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->emptyText:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    const/4 v1, -0x1

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-ne p1, v3, :cond_1

    move v4, v1

    goto :goto_0

    :cond_1
    if-ne p1, v2, :cond_2

    const/4 v4, -0x2

    goto :goto_0

    :cond_2
    const/4 v4, -0x3

    .line 1331
    :goto_0
    iget-object v5, p0, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/soc/ShopPage$CatTab;

    iget v7, v6, Lru/stalker/soc/ShopPage$CatTab;->idx:I

    if-ne v7, v4, :cond_3

    move v7, v3

    goto :goto_2

    :cond_3
    move v7, v0

    :goto_2
    invoke-virtual {v6, v7}, Lru/stalker/soc/ShopPage$CatTab;->setSel(Z)V

    goto :goto_1

    .line 1332
    :cond_4
    iget-object v4, p0, Lru/stalker/soc/ShopPage;->title:Landroid/widget/TextView;

    if-ne p1, v3, :cond_5

    const-string v5, "\u0412\u0438\u0442\u0440\u0438\u043d\u0430"

    goto :goto_3

    :cond_5
    if-ne p1, v2, :cond_6

    const-string v5, "\u041d\u0430\u0431\u043e\u0440\u044b"

    goto :goto_3

    :cond_6
    const-string v5, "\u0423\u0441\u043b\u0443\u0433\u0438"

    :goto_3
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1333
    iget-object v4, p0, Lru/stalker/soc/ShopPage;->subtitle:Landroid/widget/TextView;

    if-ne p1, v3, :cond_7

    const-string v5, "\u041b\u0443\u0447\u0448\u0435\u0435 \u0438\u0437 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430 \u043d\u0430 \u043e\u0434\u043d\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435"

    goto :goto_4

    :cond_7
    if-ne p1, v2, :cond_8

    .line 1334
    const-string v5, "\u0413\u043e\u0442\u043e\u0432\u044b\u0435 \u043a\u043e\u043c\u043f\u043b\u0435\u043a\u0442\u044b \u0441\u043e \u0441\u043a\u0438\u0434\u043a\u043e\u0439 \u2014 \u0441\u0440\u0430\u0437\u0443 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a"

    goto :goto_4

    :cond_8
    const-string v5, "\u0420\u0435\u043c\u043e\u043d\u0442, \u043b\u0435\u0447\u0435\u043d\u0438\u0435, \u0442\u0430\u0439\u043d\u0438\u043a\u0438 \u0438 \u043c\u0438\u0440 \u0441 \u0433\u0440\u0443\u043f\u043f\u0438\u0440\u043e\u0432\u043a\u0430\u043c\u0438"

    .line 1333
    :goto_4
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1335
    iget-object v4, p0, Lru/stalker/soc/ShopPage;->home:Lru/stalker/soc/ShopHome;

    invoke-virtual {v4}, Lru/stalker/soc/ShopHome;->onHide()V

    .line 1336
    iget-object v4, p0, Lru/stalker/soc/ShopPage;->pageArea:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    if-ne p1, v3, :cond_9

    .line 1337
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->home:Lru/stalker/soc/ShopHome;

    invoke-virtual {p1}, Lru/stalker/soc/ShopHome;->home()Landroid/view/View;

    move-result-object p1

    goto :goto_5

    :cond_9
    if-ne p1, v2, :cond_a

    iget-object p1, p0, Lru/stalker/soc/ShopPage;->home:Lru/stalker/soc/ShopHome;

    invoke-virtual {p1}, Lru/stalker/soc/ShopHome;->kitsPage()Landroid/view/View;

    move-result-object p1

    goto :goto_5

    :cond_a
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->home:Lru/stalker/soc/ShopHome;

    invoke-virtual {p1}, Lru/stalker/soc/ShopHome;->servicesPage()Landroid/view/View;

    move-result-object p1

    .line 1338
    :goto_5
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->pageArea:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, p1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1339
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->pageArea:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/4 v0, 0x0

    .line 1340
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1341
    invoke-direct {p0, v1}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 1342
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xf0

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    const v1, 0x3fcccccd    # 1.6f

    invoke-direct {v0, v1}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1343
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->home:Lru/stalker/soc/ShopHome;

    invoke-virtual {p1}, Lru/stalker/soc/ShopHome;->onShow()V

    return-void
.end method

.method private showToast(Ljava/lang/String;Z)V
    .locals 5

    .line 1723
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1724
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v0, 0x41a00000    # 20.0f

    .line 1725
    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_0

    const v1, -0xfebe5f0

    goto :goto_0

    :cond_0
    const v1, -0xfe1edf2

    .line 1726
    :goto_0
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1727
    invoke-direct {p0, v1}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v2

    if-eqz p2, :cond_1

    const v3, -0x9040b6

    goto :goto_1

    :cond_1
    const v3, -0x1a9fb6

    :goto_1
    invoke-virtual {p1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1728
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p1, 0x0

    if-eqz p2, :cond_2

    .line 1729
    new-instance p2, Lru/stalker/soc/ShopPage$CheckDrawable;

    invoke-direct {p2, p1}, Lru/stalker/soc/ShopPage$CheckDrawable;-><init>(Lru/stalker/soc/ShopPage-IA;)V

    goto :goto_2

    :cond_2
    move-object p2, p1

    :goto_2
    const/4 v2, 0x0

    if-eqz p2, :cond_3

    .line 1730
    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v3

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v4

    invoke-virtual {p2, v2, v2, v3, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1731
    :cond_3
    iget-object v3, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    invoke-virtual {v3, p2, p1, p1, p1}, Landroid/widget/TextView;->setCompoundDrawablesRelative(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1732
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1733
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1734
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1735
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 1736
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x104

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Landroid/view/animation/OvershootInterpolator;

    const v0, 0x3fb33333    # 1.4f

    invoke-direct {p2, v0}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance p2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda55;

    invoke-direct {p2, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda55;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 1737
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private sp(F)F
    .locals 2

    .line 3703
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method private text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 3662
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 3663
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 3664
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 3665
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 3666
    sget-object p1, Lru/stalker/soc/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/soc/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private static tier(I)I
    .locals 1

    const/16 v0, 0x12c

    if-ge p0, v0, :cond_0

    const/4 p0, 0x0

    return p0

    :cond_0
    const/16 v0, 0x5dc

    if-ge p0, v0, :cond_1

    const/4 p0, 0x1

    return p0

    :cond_1
    const/16 v0, 0x1770

    if-ge p0, v0, :cond_2

    const/4 p0, 0x2

    return p0

    :cond_2
    const/16 v0, 0x3a98

    if-ge p0, v0, :cond_3

    const/4 p0, 0x3

    return p0

    :cond_3
    const/4 p0, 0x4

    return p0
.end method

.method static tokens(I)I
    .locals 4

    int-to-double v0, p0

    const-wide v2, 0x3fe6666666666666L    # 0.7

    .line 257
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    div-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(DD)D

    move-result-wide v0

    double-to-int p0, v0

    const/16 v0, 0xc8

    if-lt p0, v0, :cond_0

    int-to-float p0, p0

    const/high16 v0, 0x41200000    # 10.0f

    div-float/2addr p0, v0

    .line 258
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    mul-int/lit8 p0, p0, 0xa

    return p0

    :cond_0
    const/16 v0, 0x14

    if-lt p0, v0, :cond_1

    int-to-float p0, p0

    const/high16 v0, 0x40a00000    # 5.0f

    div-float/2addr p0, v0

    .line 259
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    mul-int/lit8 p0, p0, 0x5

    :cond_1
    return p0
.end method

.method private tokensFor(I)I
    .locals 4

    int-to-long v0, p1

    .line 2092
    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->bonusFor(I)I

    move-result p1

    add-int/lit8 p1, p1, 0x64

    int-to-long v2, p1

    mul-long/2addr v0, v2

    const-wide/16 v2, 0x64

    div-long/2addr v0, v2

    long-to-int p1, v0

    return p1
.end method

.method private topup(Ljava/lang/String;I)V
    .locals 8

    .line 2459
    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 2460
    :cond_0
    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->demo:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 2461
    const-string p1, "\u041f\u0440\u043e\u0431\u043d\u0430\u044f \u0432\u0438\u0442\u0440\u0438\u043d\u0430 \u2014 \u043e\u043f\u043b\u0430\u0442\u0430 \u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    invoke-direct {p0, p1, v1}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 2464
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->serverPrices:Ljava/util/Map;

    if-eqz v0, :cond_2

    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->payReady:Z

    if-nez v0, :cond_2

    .line 2465
    const-string p1, "\u041e\u043f\u043b\u0430\u0442\u0430 \u0441\u043a\u043e\u0440\u043e \u0437\u0430\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442"

    invoke-direct {p0, p1, v1}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    :cond_2
    const/4 v0, 0x1

    .line 2468
    iput-boolean v0, p0, Lru/stalker/soc/ShopPage;->busy:Z

    .line 2469
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v1}, Lru/stalker/soc/ShopPage$Host;->shopDir()Ljava/io/File;

    move-result-object v7

    .line 2470
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v1}, Lru/stalker/soc/ShopPage$Host;->wallet()Ljava/lang/String;

    move-result-object v4

    .line 2471
    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u043c \u043e\u043f\u043b\u0430\u0442\u0443\u2026"

    invoke-direct {p0, v1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    .line 2472
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda33;

    move-object v3, p0

    move-object v5, p1

    move v6, p2

    invoke-direct/range {v2 .. v7}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda33;-><init>(Lru/stalker/soc/ShopPage;Ljava/lang/String;Ljava/lang/String;ILjava/io/File;)V

    invoke-interface {v0, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private topupBridge()Lru/stalker/soc/TopupWeb$Host;
    .locals 1

    .line 2201
    new-instance v0, Lru/stalker/soc/ShopPage$7;

    invoke-direct {v0, p0}, Lru/stalker/soc/ShopPage$7;-><init>(Lru/stalker/soc/ShopPage;)V

    return-object v0
.end method

.method private updateSort()V
    .locals 2

    .line 1475
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->sortChip:Landroid/widget/TextView;

    iget-boolean v1, p0, Lru/stalker/soc/ShopPage;->cheapFirst:Z

    if-eqz v1, :cond_0

    const-string v1, "\u0426\u0435\u043d\u0430 \u2191"

    goto :goto_0

    :cond_0
    const-string v1, "\u0426\u0435\u043d\u0430 \u2193"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private static when(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const/16 v0, 0x20

    const/16 v1, 0x54

    .line 928
    :try_start_0
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    .line 929
    const-string v1, ".*[+-]\\d\\d$"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":00"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 930
    :cond_0
    invoke-static {v0}, Ljava/time/OffsetDateTime;->parse(Ljava/lang/CharSequence;)Ljava/time/OffsetDateTime;

    move-result-object v0

    .line 931
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/OffsetDateTime;->atZoneSameInstant(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v0

    const-string v1, "dd.MM.yyyy HH:mm"

    .line 932
    invoke-static {v1}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;)Ljava/time/format/DateTimeFormatter;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/time/ZonedDateTime;->format(Ljava/time/format/DateTimeFormatter;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 934
    :catch_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x10

    if-lt v0, v1, :cond_1

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method


# virtual methods
.method back()Z
    .locals 4

    .line 684
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeTopup()V

    return v1

    .line 685
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0}, Lru/stalker/soc/Armory;->getVisibility()I

    move-result v0

    const/16 v2, 0x66

    const/4 v3, 0x0

    if-nez v0, :cond_2

    .line 686
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0}, Lru/stalker/soc/Armory;->isHome()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0, v2}, Lru/stalker/soc/Armory;->openCat(I)V

    return v1

    :cond_1
    return v3

    .line 689
    :cond_2
    invoke-virtual {p0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    invoke-direct {p0, v2}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return v1

    .line 690
    :cond_3
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeDetail()V

    return v1

    :cond_4
    return v3
.end method

.method giftMode()Z
    .locals 1

    .line 680
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->gifter:Lru/stalker/soc/ShopPage$GiftSender;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$buy$42$ru-stalker-soc-ShopPage(Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V
    .locals 0

    .line 1638
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/soc/ShopPage;->buy(Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$buy$43$ru-stalker-soc-ShopPage(Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V
    .locals 0

    .line 1657
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/soc/ShopPage;->buy(Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$buy$44$ru-stalker-soc-ShopPage(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;ILru/stalker/soc/ShopApi$Reply;J)V
    .locals 5

    .line 0
    const/4 v0, 0x0

    .line 1677
    iput-boolean v0, p0, Lru/stalker/soc/ShopPage;->busy:Z

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1678
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1679
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/soc/ShopPage;->setBuyText(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;I)V

    if-nez p4, :cond_0

    .line 1681
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c \u2014 \u0436\u0435\u0442\u043e\u043d\u044b \u043d\u0435 \u0441\u043f\u0438\u0441\u0430\u043d\u044b"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 1684
    :cond_0
    invoke-virtual {p4}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v1

    const-string v2, "balance"

    if-eqz v1, :cond_3

    .line 1685
    iget-object p1, p4, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "order"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1686
    iget-wide v0, p0, Lru/stalker/soc/ShopPage;->balance:J

    .line 1687
    iget-object p4, p4, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iget-wide v3, p0, Lru/stalker/soc/ShopPage;->balance:J

    sub-long/2addr v3, p5

    invoke-virtual {p4, v2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p4

    iput-wide p4, p0, Lru/stalker/soc/ShopPage;->balance:J

    .line 1688
    iget-object p6, p0, Lru/stalker/soc/ShopPage;->balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

    invoke-virtual {p6, v0, v1, p4, p5}, Lru/stalker/soc/ShopPage$BalanceChip;->animateTo(JJ)V

    .line 1689
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeDetail()V

    .line 1690
    invoke-direct {p0, p2, p3}, Lru/stalker/soc/ShopPage;->boughtText(Lru/stalker/soc/ShopPage$Item;I)Ljava/lang/String;

    move-result-object p4

    const/4 p5, 0x1

    invoke-direct {p0, p4, p5}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    if-eqz p1, :cond_1

    .line 1691
    iget-object p4, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    const-string p5, "id"

    invoke-virtual {p1, p5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p5

    const-string p6, "s"

    iget-object v0, p2, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {p1, p6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p6

    const-string v0, "n"

    invoke-virtual {p1, v0, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    invoke-interface {p4, p5, p6, p1}, Lru/stalker/soc/ShopPage$Host;->bought(Ljava/lang/String;Ljava/lang/String;I)V

    .line 1692
    :cond_1
    iget-object p1, p2, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    const-string p3, "pack:"

    invoke-virtual {p1, p3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p2, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/soc/ShopPage;->bagKgOf(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->setBagKg(I)V

    .line 1693
    :cond_2
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {p1}, Lru/stalker/soc/Armory;->balanceChanged()V

    return-void

    .line 1694
    :cond_3
    iget p5, p4, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 p6, 0x192

    if-ne p5, p6, :cond_4

    .line 1695
    iget-object p1, p4, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iget-wide p2, p0, Lru/stalker/soc/ShopPage;->balance:J

    invoke-virtual {p1, v2, p2, p3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    .line 1696
    iput-wide p1, p0, Lru/stalker/soc/ShopPage;->balance:J

    .line 1697
    iget-object p3, p0, Lru/stalker/soc/ShopPage;->balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

    invoke-virtual {p3, p1, p2}, Lru/stalker/soc/ShopPage$BalanceChip;->set(J)V

    .line 1698
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void

    .line 1699
    :cond_4
    iget p5, p4, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 p6, 0x193

    if-ne p5, p6, :cond_5

    .line 1700
    const-string p1, "\u041a\u043e\u0448\u0435\u043b\u0451\u043a \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0443 \u2014 \u043d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 1701
    :cond_5
    iget p5, p4, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 p6, 0x1ad

    if-ne p5, p6, :cond_6

    .line 1702
    const-string p1, "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u0447\u0430\u0441\u0442\u043e \u2014 \u043f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u043c\u0438\u043d\u0443\u0442\u0443"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 1703
    :cond_6
    iget p5, p4, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 p6, 0x199

    if-ne p5, p6, :cond_8

    .line 1704
    iget-object p4, p4, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p5, "price"

    iget p6, p2, Lru/stalker/soc/ShopPage$Item;->price:I

    invoke-virtual {p4, p5, p6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p4

    iput p4, p2, Lru/stalker/soc/ShopPage$Item;->price:I

    .line 1705
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/soc/ShopPage;->setBuyText(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;I)V

    .line 1706
    iget p1, p2, Lru/stalker/soc/ShopPage$Item;->cat:I

    if-ltz p1, :cond_7

    iget p1, p0, Lru/stalker/soc/ShopPage;->cat:I

    iget p2, p0, Lru/stalker/soc/ShopPage;->sub:I

    invoke-direct {p0, p1, p2, v0}, Lru/stalker/soc/ShopPage;->showCat(IIZ)V

    .line 1707
    :cond_7
    const-string p1, "\u0426\u0435\u043d\u0430 \u043e\u0431\u043d\u043e\u0432\u0438\u043b\u0430\u0441\u044c \u2014 \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 1709
    :cond_8
    const-string p1, "\u042d\u0442\u043e\u0442 \u0442\u043e\u0432\u0430\u0440 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$buy$45$ru-stalker-soc-ShopPage(Ljava/lang/String;Lru/stalker/soc/ShopPage$Item;ILjava/io/File;Landroid/widget/TextView;J)V
    .locals 8

    .line 1668
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1669
    const-string v1, "w"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1670
    const-string p1, "s"

    iget-object v1, p2, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1671
    const-string p1, "n"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1672
    const-string p1, "p"

    iget v1, p2, Lru/stalker/soc/ShopPage$Item;->price:I

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1673
    const-string p1, "buy"

    invoke-static {p4, p1, v0}, Lru/stalker/soc/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    move-object v5, p1

    .line 1676
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;

    move-object v1, p0

    move-object v3, p2

    move v4, p3

    move-object v2, p5

    move-wide v6, p6

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda69;-><init>(Lru/stalker/soc/ShopPage;Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;ILru/stalker/soc/ShopApi$Reply;J)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$buyBundle$51$ru-stalker-soc-ShopPage(Ljava/util/List;[IILandroid/widget/TextView;)V
    .locals 0

    .line 2002
    invoke-direct {p0, p1, p2, p3, p4}, Lru/stalker/soc/ShopPage;->buyBundle(Ljava/util/List;[IILandroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$buyBundle$52$ru-stalker-soc-ShopPage(Landroid/widget/TextView;Ljava/lang/CharSequence;Lru/stalker/soc/ShopApi$Reply;ILjava/util/List;)V
    .locals 7

    .line 0
    const/4 v0, 0x0

    .line 2031
    iput-boolean v0, p0, Lru/stalker/soc/ShopPage;->busy:Z

    const/high16 v1, 0x3f800000    # 1.0f

    .line 2032
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 2033
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-nez p3, :cond_0

    .line 2035
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c \u2014 \u0436\u0435\u0442\u043e\u043d\u044b \u043d\u0435 \u0441\u043f\u0438\u0441\u0430\u043d\u044b"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 2038
    :cond_0
    invoke-virtual {p3}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p1

    const-string p2, "balance"

    if-eqz p1, :cond_4

    .line 2039
    iget-wide v1, p0, Lru/stalker/soc/ShopPage;->balance:J

    .line 2040
    iget-object p1, p3, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iget-wide v3, p0, Lru/stalker/soc/ShopPage;->balance:J

    int-to-long v5, p4

    sub-long/2addr v3, v5

    invoke-virtual {p1, p2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/soc/ShopPage;->balance:J

    .line 2041
    iget-object p4, p0, Lru/stalker/soc/ShopPage;->balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

    invoke-virtual {p4, v1, v2, p1, p2}, Lru/stalker/soc/ShopPage$BalanceChip;->animateTo(JJ)V

    .line 2042
    iget-object p1, p3, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "orders"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 p2, 0x1

    if-eqz p1, :cond_2

    move p3, v0

    .line 2044
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p4

    if-ge p3, p4, :cond_2

    .line 2045
    invoke-virtual {p1, p3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p4

    if-eqz p4, :cond_1

    .line 2046
    iget-object v1, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    const-string v2, "id"

    invoke-virtual {p4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "s"

    invoke-virtual {p4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "n"

    invoke-virtual {p4, v4, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p4

    invoke-interface {v1, v2, v3, p4}, Lru/stalker/soc/ShopPage$Host;->bought(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 2048
    :cond_2
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {p1}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "\u041a\u043e\u043c\u043f\u043b\u0435\u043a\u0442 \u043a\u0443\u043f\u043b\u0435\u043d: "

    goto :goto_1

    :cond_3
    const-string p1, "\u041a\u043e\u043c\u043f\u043b\u0435\u043a\u0442 \u0436\u0434\u0451\u0442 \u0432\u0430\u0441 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a\u0435: "

    :goto_1
    invoke-interface {p5, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lru/stalker/soc/ShopPage$Item;

    iget-object p3, p3, Lru/stalker/soc/ShopPage$Item;->name:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    .line 2049
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {p1}, Lru/stalker/soc/Armory;->balanceChanged()V

    return-void

    .line 2050
    :cond_4
    iget p1, p3, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 p4, 0x192

    if-ne p1, p4, :cond_5

    .line 2051
    iget-object p1, p3, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iget-wide p3, p0, Lru/stalker/soc/ShopPage;->balance:J

    invoke-virtual {p1, p2, p3, p4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/soc/ShopPage;->balance:J

    .line 2052
    iget-object p3, p0, Lru/stalker/soc/ShopPage;->balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

    invoke-virtual {p3, p1, p2}, Lru/stalker/soc/ShopPage$BalanceChip;->set(J)V

    .line 2053
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {p1}, Lru/stalker/soc/Armory;->balanceChanged()V

    .line 2054
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void

    .line 2055
    :cond_5
    iget p1, p3, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 p2, 0x199

    if-ne p1, p2, :cond_6

    .line 2056
    const-string p1, "\u0426\u0435\u043d\u044b \u043e\u0431\u043d\u043e\u0432\u0438\u043b\u0438\u0441\u044c \u2014 \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u043a\u043e\u043c\u043f\u043b\u0435\u043a\u0442 \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    .line 2057
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->loadServer()V

    return-void

    .line 2058
    :cond_6
    iget p1, p3, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 p2, 0x1ad

    if-ne p1, p2, :cond_7

    .line 2059
    const-string p1, "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u0447\u0430\u0441\u0442\u043e \u2014 \u043f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u043c\u0438\u043d\u0443\u0442\u0443"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 2060
    :cond_7
    iget p1, p3, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 p2, 0x193

    if-ne p1, p2, :cond_8

    .line 2061
    const-string p1, "\u041a\u043e\u0448\u0435\u043b\u0451\u043a \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0443 \u2014 \u043d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 2063
    :cond_8
    const-string p1, "\u041a\u043e\u043c\u043f\u043b\u0435\u043a\u0442 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u2014 \u0432\u0435\u0449\u0438 \u043c\u043e\u0436\u043d\u043e \u043a\u0443\u043f\u0438\u0442\u044c \u043f\u043e \u043e\u0434\u043d\u043e\u0439"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$buyBundle$53$ru-stalker-soc-ShopPage(Ljava/lang/String;Ljava/util/List;[IILjava/io/File;Landroid/widget/TextView;Ljava/lang/CharSequence;)V
    .locals 7

    .line 2015
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 2016
    const-string v1, "w"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2017
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    const/4 v1, 0x0

    .line 2018
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 2019
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 2020
    const-string v3, "s"

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/soc/ShopPage$Item;

    iget-object v4, v4, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2021
    const-string v3, "n"

    aget v4, p3, v1

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2022
    const-string v3, "p"

    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/soc/ShopPage$Item;

    iget v4, v4, Lru/stalker/soc/ShopPage$Item;->price:I

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2023
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 2025
    :cond_0
    const-string p3, "lines"

    invoke-virtual {v0, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2026
    const-string p1, "t"

    invoke-virtual {v0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2027
    const-string p1, "buy"

    invoke-static {p5, p1, v0}, Lru/stalker/soc/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const/4 p1, 0x0

    :goto_1
    move-object v4, p1

    .line 2030
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda52;

    move-object v1, p0

    move-object v6, p2

    move v5, p4

    move-object v2, p6

    move-object v3, p7

    invoke-direct/range {v0 .. v6}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda52;-><init>(Lru/stalker/soc/ShopPage;Landroid/widget/TextView;Ljava/lang/CharSequence;Lru/stalker/soc/ShopApi$Reply;ILjava/util/List;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$checkDogon$54$ru-stalker-soc-ShopPage(ILjava/lang/String;)V
    .locals 2

    .line 2117
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0412\u0430\u0448 \u0431\u043e\u043d\u0443\u0441 +"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "% \u043a \u043b\u044e\u0431\u043e\u043c\u0443 \u043f\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u044e \u2014 \u0434\u043e "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0437\u0430\u0432\u0442\u0440\u0430"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$checkDogon$55$ru-stalker-soc-ShopPage(Ljava/io/File;Ljava/lang/String;)V
    .locals 5

    .line 0
    const-string v0, "dogon?w="

    .line 2111
    :try_start_0
    const-string v1, "UTF-8"

    invoke-static {p2, v1}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/soc/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_1

    .line 2113
    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p2, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "offer"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_1

    .line 2114
    :cond_0
    iget-object p2, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "bonus"

    const/16 v1, 0x1e

    invoke-virtual {p2, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    .line 2115
    new-instance v0, Ljava/text/SimpleDateFormat;

    new-instance v1, Ljava/util/Locale;

    const-string v2, "ru"

    invoke-direct {v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    const-string v2, "HH:mm"

    invoke-direct {v0, v2, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "until"

    .line 2116
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-virtual {p1, v2, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    .line 2117
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda26;-><init>(Lru/stalker/soc/ShopPage;ILjava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_1
    return-void
.end method

.method synthetic lambda$closeDetail$41$ru-stalker-soc-ShopPage()V
    .locals 2

    .line 1607
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 1608
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    const/4 v0, 0x0

    .line 1609
    iput-object v0, p0, Lru/stalker/soc/ShopPage;->detailStage:Lru/stalker/soc/ShopPage$Stage;

    return-void
.end method

.method synthetic lambda$closeTopup$68$ru-stalker-soc-ShopPage()V
    .locals 2

    .line 2543
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2544
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 2545
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 2546
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->dropTopupWeb()V

    return-void
.end method

.method synthetic lambda$downloadThen$19$ru-stalker-soc-ShopPage(Landroid/widget/TextView;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/io/File;Lru/stalker/soc/ShopPacks$Pack;Ljava/lang/Runnable;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1122
    iput-boolean v0, p0, Lru/stalker/soc/ShopPage;->packBusy:Z

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1123
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1124
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p3, :cond_0

    .line 1126
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u043c\u043e\u0434\u0435\u043b\u044c: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ". \u0416\u0435\u0442\u043e\u043d\u044b \u043d\u0435 \u0441\u043f\u0438\u0441\u0430\u043d\u044b"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 1129
    :cond_0
    invoke-static {p4, p5}, Lru/stalker/soc/ShopPacks;->installed(Ljava/io/File;Lru/stalker/soc/ShopPacks$Pack;)Z

    move-result p1

    if-nez p1, :cond_1

    .line 1130
    const-string p1, "\u041c\u043e\u0434\u0435\u043b\u044c \u0441\u043a\u0430\u0447\u0430\u043d\u0430, \u043d\u043e \u043d\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u043b\u0430\u0441\u044c \u2014 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043c\u0430\u0433\u0430\u0437\u0438\u043d \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 1133
    :cond_1
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lru/stalker/soc/Armory;->dataChanged()V

    .line 1134
    :cond_2
    invoke-interface {p6}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$downloadThen$20$ru-stalker-soc-ShopPage(Ljava/io/File;Lru/stalker/soc/ShopPacks$Pack;Landroid/widget/TextView;Ljava/lang/CharSequence;Ljava/lang/Runnable;)V
    .locals 9

    .line 1110
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    new-instance v1, Lru/stalker/soc/ShopPage$3;

    invoke-direct {v1, p0, p3}, Lru/stalker/soc/ShopPage$3;-><init>(Lru/stalker/soc/ShopPage;Landroid/widget/TextView;)V

    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    invoke-static {v0, p1, p2, v1, v2}, Lru/stalker/soc/ShopPacks;->ensure(Landroid/content/Context;Ljava/io/File;Lru/stalker/soc/ShopPacks$Pack;Lru/stalker/soc/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1118
    invoke-virtual {v0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_0
    move-object v5, v0

    .line 1121
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda9;

    move-object v2, p0

    move-object v6, p1

    move-object v7, p2

    move-object v3, p3

    move-object v4, p4

    move-object v8, p5

    invoke-direct/range {v1 .. v8}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda9;-><init>(Lru/stalker/soc/ShopPage;Landroid/widget/TextView;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/io/File;Lru/stalker/soc/ShopPacks$Pack;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$loadServer$10$ru-stalker-soc-ShopPage(Ljava/lang/String;)V
    .locals 1

    .line 820
    const-string v0, "https://stalker-mobile.ru/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-object p1, p0, Lru/stalker/soc/ShopPage;->topupUi:Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$loadServer$11$ru-stalker-soc-ShopPage(Ljava/lang/String;)V
    .locals 1

    .line 822
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x0

    :cond_0
    iput-object p1, p0, Lru/stalker/soc/ShopPage;->payNote:Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$loadServer$12$ru-stalker-soc-ShopPage(II[[I)V
    .locals 0

    .line 837
    iput p1, p0, Lru/stalker/soc/ShopPage;->customMin:I

    .line 838
    iput p2, p0, Lru/stalker/soc/ShopPage;->customMax:I

    if-eqz p3, :cond_0

    .line 839
    iput-object p3, p0, Lru/stalker/soc/ShopPage;->customBonus:[[I

    :cond_0
    return-void
.end method

.method synthetic lambda$loadServer$13$ru-stalker-soc-ShopPage(Lorg/json/JSONObject;Ljava/util/Map;[[IZ)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    .line 849
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0, p1}, Lru/stalker/soc/MercPanel;->setCatalog(Lorg/json/JSONObject;)Z

    :cond_0
    if-nez p2, :cond_1

    goto :goto_0

    .line 851
    :cond_1
    iput-object p2, p0, Lru/stalker/soc/ShopPage;->serverPrices:Ljava/util/Map;

    .line 852
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/soc/ShopPage;->serverLoadedAt:J

    if-eqz p3, :cond_2

    .line 853
    iput-object p3, p0, Lru/stalker/soc/ShopPage;->packs:[[I

    .line 854
    :cond_2
    iput-boolean p4, p0, Lru/stalker/soc/ShopPage;->payReady:Z

    .line 855
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->items:Ljava/util/List;

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->setItems(Ljava/util/List;)V

    if-eqz p3, :cond_3

    .line 857
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result p1

    if-lez p1, :cond_3

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    :cond_3
    :goto_0
    return-void
.end method

.method synthetic lambda$loadServer$14$ru-stalker-soc-ShopPage(Ljava/io/File;)V
    .locals 17

    .line 0
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 763
    const-string v9, "payNote"

    const/4 v11, 0x0

    .line 768
    :try_start_0
    const-string v2, "prices?pv=2"

    invoke-static {v0, v2}, Lru/stalker/soc/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object v12

    .line 769
    invoke-virtual {v12}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "mercs"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_4

    move-object v13, v2

    goto :goto_0

    :cond_0
    const/4 v13, 0x0

    .line 770
    :goto_0
    :try_start_1
    invoke-virtual {v12}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "promos"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 771
    :goto_1
    iget-object v3, v1, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v4, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda10;

    invoke-direct {v4, v1, v2}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda10;-><init>(Lru/stalker/soc/ShopPage;Lorg/json/JSONArray;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 772
    invoke-virtual {v12}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_3

    const-string v14, ""

    if-eqz v2, :cond_3

    :try_start_2
    const-string v2, "soc"

    iget-object v3, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "game"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 773
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 774
    iget-object v5, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-static {v5, v2, v3, v4}, Lru/stalker/soc/ShopHome;->parse(Lorg/json/JSONObject;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V

    .line 775
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 776
    iget-object v6, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-direct {v1, v6}, Lru/stalker/soc/ShopPage;->parseArmory(Lorg/json/JSONObject;)V

    .line 777
    iget-object v6, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v7, "top"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_2

    move v7, v11

    .line 778
    :goto_2
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_2

    invoke-virtual {v6, v7}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_2

    .line 780
    :cond_2
    iget-object v6, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v7, "dl"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    .line 781
    invoke-static {v6}, Lru/stalker/soc/ShopPacks;->parse(Lorg/json/JSONArray;)Ljava/util/List;

    move-result-object v7

    .line 782
    invoke-static {v0, v6}, Lru/stalker/soc/ShopPacks;->saveCache(Ljava/io/File;Lorg/json/JSONArray;)V

    .line 783
    invoke-direct {v1, v7, v0}, Lru/stalker/soc/ShopPage;->packCards(Ljava/util/List;Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 784
    iget-object v6, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v8, "hit"

    invoke-virtual {v6, v8, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 785
    iget-object v15, v1, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    move-object v6, v7

    move-object v7, v0

    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda11;

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda11;-><init>(Lru/stalker/soc/ShopPage;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v15, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 799
    :cond_3
    invoke-virtual {v12}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 800
    iget-object v0, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "items"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 802
    iget-object v2, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "old"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 803
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    .line 804
    :try_start_3
    invoke-virtual {v0}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v4

    :goto_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x1

    if-eqz v5, :cond_5

    .line 805
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 806
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    .line 807
    invoke-virtual {v7, v11}, Lorg/json/JSONArray;->getInt(I)I

    move-result v8

    invoke-virtual {v7, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v6

    if-nez v2, :cond_4

    move v7, v11

    goto :goto_4

    :cond_4
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    :goto_4
    filled-new-array {v8, v6, v7}, [I

    move-result-object v6

    invoke-interface {v3, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3

    .line 809
    :cond_5
    iget-object v0, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "packs"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_6

    .line 810
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_6

    .line 811
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-array v2, v2, [[I
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2

    move v4, v11

    .line 812
    :goto_5
    :try_start_4
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v4, v5, :cond_7

    .line 813
    invoke-virtual {v0, v4}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v5

    .line 814
    invoke-virtual {v5, v11}, Lorg/json/JSONArray;->getInt(I)I

    move-result v7

    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v8

    const/4 v15, 0x2

    invoke-virtual {v5, v15}, Lorg/json/JSONArray;->optInt(I)I

    move-result v15

    const/4 v10, 0x3

    invoke-virtual {v5, v10}, Lorg/json/JSONArray;->optInt(I)I

    move-result v5

    filled-new-array {v7, v8, v15, v5}, [I

    move-result-object v5

    aput-object v5, v2, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    :cond_6
    const/4 v2, 0x0

    .line 817
    :cond_7
    iget-object v0, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "pay"

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 819
    :try_start_5
    iget-object v4, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v5, "topupUi"

    invoke-virtual {v4, v5, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 820
    iget-object v5, v1, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v7, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda12;

    invoke-direct {v7, v1, v4}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda12;-><init>(Lru/stalker/soc/ShopPage;Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 821
    iget-object v4, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_8

    goto :goto_6

    :cond_8
    iget-object v4, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v4, v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    .line 822
    :goto_6
    iget-object v4, v1, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v5, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda13;

    invoke-direct {v5, v1, v14}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda13;-><init>(Lru/stalker/soc/ShopPage;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 823
    iget-object v4, v12, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v5, "custom"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_b

    .line 825
    const-string v5, "min"

    const/16 v7, 0x32

    invoke-virtual {v4, v5, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v7, "max"

    const/16 v8, 0x3a98

    invoke-virtual {v4, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    .line 826
    const-string v8, "bonus"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-eqz v4, :cond_9

    .line 829
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    new-array v10, v8, [[I

    move v8, v11

    .line 830
    :goto_7
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_a

    .line 831
    invoke-virtual {v4, v8}, Lorg/json/JSONArray;->getJSONArray(I)Lorg/json/JSONArray;

    move-result-object v9

    .line 832
    invoke-virtual {v9, v11}, Lorg/json/JSONArray;->getInt(I)I

    move-result v12

    invoke-virtual {v9, v6}, Lorg/json/JSONArray;->getInt(I)I

    move-result v9

    filled-new-array {v12, v9}, [I

    move-result-object v9

    aput-object v9, v10, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_9
    const/4 v10, 0x0

    .line 836
    :cond_a
    iget-object v4, v1, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v6, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda14;

    invoke-direct {v6, v1, v5, v7, v10}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda14;-><init>(Lru/stalker/soc/ShopPage;II[[I)V

    invoke-virtual {v4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    :cond_b
    move-object/from16 v16, v2

    move-object v10, v3

    goto :goto_8

    :catch_0
    move-object v10, v3

    goto :goto_9

    :catch_1
    move-object v10, v3

    move v0, v11

    goto :goto_9

    :catch_2
    move-object v10, v3

    move v0, v11

    const/4 v2, 0x0

    goto :goto_9

    :cond_c
    move v0, v11

    const/4 v10, 0x0

    const/16 v16, 0x0

    :goto_8
    move-object/from16 v4, v16

    goto :goto_a

    :catch_3
    move v0, v11

    const/4 v2, 0x0

    const/4 v10, 0x0

    goto :goto_9

    :catch_4
    move v0, v11

    const/4 v2, 0x0

    const/4 v10, 0x0

    const/4 v13, 0x0

    :goto_9
    move-object v4, v2

    :goto_a
    move v5, v0

    move-object v3, v10

    move-object v2, v13

    .line 848
    iget-object v6, v1, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda15;-><init>(Lru/stalker/soc/ShopPage;Lorg/json/JSONObject;Ljava/util/Map;[[IZ)V

    invoke-virtual {v6, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    if-eqz v3, :cond_d

    .line 859
    invoke-direct {v1, v11}, Lru/stalker/soc/ShopPage;->refreshWallet(Z)V

    :cond_d
    return-void
.end method

.method synthetic lambda$loadServer$8$ru-stalker-soc-ShopPage(Lorg/json/JSONArray;)V
    .locals 0

    .line 771
    iput-object p1, p0, Lru/stalker/soc/ShopPage;->promos:Lorg/json/JSONArray;

    return-void
.end method

.method synthetic lambda$loadServer$9$ru-stalker-soc-ShopPage(Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/util/List;Ljava/lang/String;)V
    .locals 1

    .line 786
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->kits:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 787
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->kits:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 788
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->services:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 789
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->services:Ljava/util/List;

    invoke-interface {p1, p2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 790
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->peace:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 791
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->peace:Ljava/util/List;

    invoke-interface {p1, p3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 792
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->popular:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 793
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->popular:Ljava/util/List;

    invoke-interface {p1, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 794
    iput-object p5, p0, Lru/stalker/soc/ShopPage;->dlPacks:Ljava/util/List;

    .line 795
    iput-object p6, p0, Lru/stalker/soc/ShopPage;->packCards:Ljava/util/List;

    .line 796
    invoke-virtual {p7}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "null"

    invoke-virtual {p1, p7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    :cond_0
    const/4 p7, 0x0

    :cond_1
    iput-object p7, p0, Lru/stalker/soc/ShopPage;->hitSection:Ljava/lang/String;

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-soc-ShopPage(Landroid/view/View;)V
    .locals 0

    .line 483
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void
.end method

.method synthetic lambda$new$2$ru-stalker-soc-ShopPage(Landroid/view/View;)V
    .locals 1

    .line 487
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->gifter:Lru/stalker/soc/ShopPage$GiftSender;

    if-eqz p1, :cond_0

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Lru/stalker/soc/ShopPage$GiftSender;->finished(Z)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$3$ru-stalker-soc-ShopPage(Landroid/view/View;)V
    .locals 2

    .line 505
    iget-boolean p1, p0, Lru/stalker/soc/ShopPage;->cheapFirst:Z

    const/4 v0, 0x1

    xor-int/2addr p1, v0

    iput-boolean p1, p0, Lru/stalker/soc/ShopPage;->cheapFirst:Z

    .line 506
    iget p1, p0, Lru/stalker/soc/ShopPage;->cat:I

    iget v1, p0, Lru/stalker/soc/ShopPage;->sub:I

    invoke-direct {p0, p1, v1, v0}, Lru/stalker/soc/ShopPage;->showCat(IIZ)V

    return-void
.end method

.method synthetic lambda$new$4$ru-stalker-soc-ShopPage(Landroid/animation/ValueAnimator;)V
    .locals 2

    .line 567
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/soc/ShopPage;->phase:F

    .line 568
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->animated:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/soc/ShopPage$Card;

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage$Card;->isShown()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lru/stalker/soc/ShopPage$Card;->invalidate()V

    goto :goto_0

    .line 569
    :cond_1
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->mercTab:Lru/stalker/soc/ShopPage$MercTab;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lru/stalker/soc/ShopPage$MercTab;->isShown()Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lru/stalker/soc/ShopPage;->mercTab:Lru/stalker/soc/ShopPage$MercTab;

    invoke-virtual {p1}, Lru/stalker/soc/ShopPage$MercTab;->invalidate()V

    .line 570
    :cond_2
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->detailStage:Lru/stalker/soc/ShopPage$Stage;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lru/stalker/soc/ShopPage$Stage;->isShown()Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lru/stalker/soc/ShopPage;->detailStage:Lru/stalker/soc/ShopPage$Stage;

    invoke-virtual {p1}, Lru/stalker/soc/ShopPage$Stage;->invalidate()V

    :cond_3
    return-void
.end method

.method synthetic lambda$openCustom$59$ru-stalker-soc-ShopPage(Landroid/view/View;)V
    .locals 0

    .line 2320
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->hideKeyboard()V

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void
.end method

.method synthetic lambda$openCustom$60$ru-stalker-soc-ShopPage(Landroid/view/View;)V
    .locals 0

    .line 2335
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->hideKeyboard()V

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void
.end method

.method synthetic lambda$openCustom$61$ru-stalker-soc-ShopPage(Landroid/widget/EditText;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 5

    .line 2392
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/soc/ShopPage;->parseRub(Ljava/lang/String;)I

    move-result p1

    .line 2393
    iget v0, p0, Lru/stalker/soc/ShopPage;->customMin:I

    if-lt p1, v0, :cond_0

    iget v0, p0, Lru/stalker/soc/ShopPage;->customMax:I

    if-gt p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_1

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_1
    const v1, 0x3ecccccd    # 0.4f

    .line 2394
    :goto_1
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 2395
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    if-gtz p1, :cond_2

    const p1, -0x65697c

    .line 2397
    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2398
    const-string p1, "\u0412\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0443\u043c\u043c\u0443"

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    if-nez v0, :cond_4

    const p2, -0x1a9fb6

    .line 2400
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2401
    iget p2, p0, Lru/stalker/soc/ShopPage;->customMin:I

    const-string v0, " \u20bd"

    if-ge p1, p2, :cond_3

    int-to-long p1, p2

    invoke-static {p1, p2}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "\u041d\u0435 \u043c\u0435\u043d\u044c\u0448\u0435 "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    iget p1, p0, Lru/stalker/soc/ShopPage;->customMax:I

    int-to-long p1, p1

    invoke-static {p1, p2}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "\u041d\u0435 \u0431\u043e\u043b\u044c\u0448\u0435 "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_2
    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 2403
    :cond_4
    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->tokensFor(I)I

    move-result p2

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->bonusFor(I)I

    move-result p1

    const v0, -0x670da8

    .line 2404
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTextColor(I)V

    int-to-long v0, p2

    .line 2405
    invoke-static {v0, v1}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p2

    const-string v2, "\u0436\u0435\u0442\u043e\u043d\u0430"

    const-string v3, "\u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    const-string v4, "\u0436\u0435\u0442\u043e\u043d"

    invoke-static {v0, v1, v4, v2, v3}, Lru/stalker/soc/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-lez p1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 \u0431\u043e\u043d\u0443\u0441 +"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_5
    const-string p1, ""

    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "= "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$openCustom$62$ru-stalker-soc-ShopPage(Landroid/widget/EditText;)V
    .locals 1

    .line 2414
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/soc/ShopPage;->parseRub(Ljava/lang/String;)I

    move-result p1

    .line 2415
    iget v0, p0, Lru/stalker/soc/ShopPage;->customMin:I

    if-lt p1, v0, :cond_1

    iget v0, p0, Lru/stalker/soc/ShopPage;->customMax:I

    if-le p1, v0, :cond_0

    goto :goto_0

    .line 2416
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->hideKeyboard()V

    .line 2417
    const-string v0, "rub"

    invoke-direct {p0, v0, p1}, Lru/stalker/soc/ShopPage;->topup(Ljava/lang/String;I)V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$openCustom$65$ru-stalker-soc-ShopPage(Landroid/widget/EditText;)V
    .locals 2

    .line 2437
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    const-string v1, "input_method"

    .line 2438
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    .line 2439
    invoke-virtual {v0, p1, v1}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_0
    return-void
.end method

.method synthetic lambda$openDetail$36$ru-stalker-soc-ShopPage(Landroid/view/View;)V
    .locals 0

    .line 1485
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeDetail()V

    return-void
.end method

.method synthetic lambda$openDetail$37$ru-stalker-soc-ShopPage(Landroid/view/View;)V
    .locals 0

    .line 1501
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeDetail()V

    return-void
.end method

.method synthetic lambda$openDetail$38$ru-stalker-soc-ShopPage([ILandroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;Landroid/view/View;)V
    .locals 2

    .line 0
    const/4 p5, 0x0

    .line 1575
    aget v0, p1, p5

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    aput v0, p1, p5

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    aget p1, p1, p5

    invoke-direct {p0, p3, p4, p1}, Lru/stalker/soc/ShopPage;->setBuyText(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$openDetail$39$ru-stalker-soc-ShopPage([ILru/stalker/soc/ShopPage$Item;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 3

    .line 0
    const/4 p5, 0x0

    .line 1576
    aget v0, p1, p5

    const/16 v1, 0xa

    iget v2, p2, Lru/stalker/soc/ShopPage$Item;->maxQty:I

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v0, v1, :cond_0

    aget v0, p1, p5

    add-int/lit8 v0, v0, 0x1

    aput v0, p1, p5

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    aget p1, p1, p5

    invoke-direct {p0, p4, p2, p1}, Lru/stalker/soc/ShopPage;->setBuyText(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$openDetail$40$ru-stalker-soc-ShopPage(Lru/stalker/soc/ShopPage$Item;[ILandroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p4, 0x0

    .line 1582
    aget p2, p2, p4

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/soc/ShopPage;->buy(Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$openOfferDetail$32$ru-stalker-soc-ShopPage(Landroid/view/View;)V
    .locals 0

    .line 1399
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeDetail()V

    return-void
.end method

.method synthetic lambda$openOfferDetail$33$ru-stalker-soc-ShopPage([ILandroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;Landroid/view/View;)V
    .locals 2

    .line 0
    const/4 p5, 0x0

    .line 1431
    aget v0, p1, p5

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    sub-int/2addr v0, v1

    aput v0, p1, p5

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    aget p1, p1, p5

    invoke-direct {p0, p3, p4, p1}, Lru/stalker/soc/ShopPage;->setBuyText(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$openOfferDetail$34$ru-stalker-soc-ShopPage([ILru/stalker/soc/ShopPage$Item;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 0
    const/4 p5, 0x0

    .line 1432
    aget v0, p1, p5

    iget v1, p2, Lru/stalker/soc/ShopPage$Item;->maxQty:I

    if-ge v0, v1, :cond_0

    aget v0, p1, p5

    add-int/lit8 v0, v0, 0x1

    aput v0, p1, p5

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    aget p1, p1, p5

    invoke-direct {p0, p4, p2, p1}, Lru/stalker/soc/ShopPage;->setBuyText(Landroid/widget/TextView;Lru/stalker/soc/ShopPage$Item;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$openOfferDetail$35$ru-stalker-soc-ShopPage(Lru/stalker/soc/ShopPage$Item;[ILandroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p4, 0x0

    .line 1438
    aget p2, p2, p4

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/soc/ShopPage;->buy(Lru/stalker/soc/ShopPage$Item;ILandroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$openTopup$56$ru-stalker-soc-ShopPage(Landroid/view/View;)V
    .locals 0

    .line 2256
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeTopup()V

    return-void
.end method

.method synthetic lambda$openTopup$57$ru-stalker-soc-ShopPage(Landroid/view/View;)V
    .locals 0

    .line 2271
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeTopup()V

    return-void
.end method

.method synthetic lambda$openTopup$58$ru-stalker-soc-ShopPage(ZILandroid/view/View;)V
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    .line 2284
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openCustom()V

    return-void

    .line 2285
    :cond_0
    const-string p1, "pack"

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ShopPage;->topup(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$parseArmory$48$ru-stalker-soc-ShopPage(Ljava/util/Map;Ljava/util/Map;ILjava/util/List;Ljava/util/List;)V
    .locals 1

    .line 1898
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->popMap:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 1899
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->popMap:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1900
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->togetherMap:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 1901
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->togetherMap:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 1902
    iput p3, p0, Lru/stalker/soc/ShopPage;->bundleOff:I

    .line 1903
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->bagDefs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 1904
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->bagDefs:Ljava/util/List;

    invoke-interface {p1, p4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1905
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->bagNames:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 1906
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->bagNames:Ljava/util/List;

    invoke-interface {p1, p5}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1907
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {p1}, Lru/stalker/soc/Armory;->dataChanged()V

    return-void
.end method

.method synthetic lambda$refreshWallet$17$ru-stalker-soc-ShopPage(IJZ)V
    .locals 5

    .line 954
    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->setBagKg(I)V

    const-wide/16 v0, -0x2

    cmp-long p1, p2, v0

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 956
    const-string p1, "\u041a\u043e\u0448\u0435\u043b\u0451\u043a \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0443 \u2014 \u043d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    :cond_0
    const-wide/16 v1, 0x0

    cmp-long p1, p2, v1

    if-gez p1, :cond_2

    if-nez p4, :cond_1

    .line 960
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c \u2014 \u0431\u0430\u043b\u0430\u043d\u0441 \u043d\u0435 \u043e\u0431\u043d\u043e\u0432\u0438\u043b\u0441\u044f"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    :cond_1
    return-void

    .line 963
    :cond_2
    iget-wide v3, p0, Lru/stalker/soc/ShopPage;->balance:J

    cmp-long p1, v3, v1

    if-ltz p1, :cond_4

    cmp-long p1, p2, v3

    if-lez p1, :cond_4

    .line 965
    iput-wide p2, p0, Lru/stalker/soc/ShopPage;->balance:J

    .line 966
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

    invoke-virtual {p1, v3, v4, p2, p3}, Lru/stalker/soc/ShopPage$BalanceChip;->animateTo(JJ)V

    sub-long/2addr p2, v3

    .line 967
    invoke-static {p2, p3}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p1

    const-string p4, "\u0436\u0435\u0442\u043e\u043d\u0430"

    const-string v0, "\u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    const-string v3, "\u0436\u0435\u0442\u043e\u043d"

    invoke-static {p2, p3, v3, p4, v0}, Lru/stalker/soc/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "\u0417\u0430\u0447\u0438\u0441\u043b\u0435\u043d\u043e: +"

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    .line 968
    iput-wide v1, p0, Lru/stalker/soc/ShopPage;->awaitTopupUntil:J

    .line 969
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->topupLayer:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->closeTopup()V

    .line 970
    :cond_3
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->buyPending()V

    goto :goto_0

    .line 972
    :cond_4
    iput-wide p2, p0, Lru/stalker/soc/ShopPage;->balance:J

    .line 973
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->balanceChip:Lru/stalker/soc/ShopPage$BalanceChip;

    invoke-virtual {p1, p2, p3}, Lru/stalker/soc/ShopPage$BalanceChip;->set(J)V

    .line 975
    :goto_0
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->topupWeb:Lru/stalker/soc/TopupWeb;

    if-eqz p1, :cond_5

    iget-wide p2, p0, Lru/stalker/soc/ShopPage;->balance:J

    invoke-virtual {p1, p2, p3}, Lru/stalker/soc/TopupWeb;->balance(J)V

    .line 976
    :cond_5
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {p1}, Lru/stalker/soc/Armory;->balanceChanged()V

    return-void
.end method

.method synthetic lambda$refreshWallet$18$ru-stalker-soc-ShopPage(Ljava/io/File;Ljava/lang/String;[IZ)V
    .locals 10

    .line 0
    const-string v0, "wallet?w="

    const/4 v1, 0x0

    const-wide/16 v2, -0x1

    .line 946
    :try_start_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/soc/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p1

    .line 947
    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "balance"

    invoke-virtual {p2, v0, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    .line 948
    :cond_0
    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p2

    if-eqz p2, :cond_1

    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "bag"

    const/4 v0, -0x1

    invoke-virtual {p1, p2, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    aput p1, p3, v1

    goto :goto_0

    .line 949
    :cond_1
    iget p1, p1, Lru/stalker/soc/ShopApi$Reply;->code:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const/16 p2, 0x193

    if-ne p1, p2, :cond_2

    const-wide/16 v2, -0x2

    :catch_0
    :cond_2
    :goto_0
    move-wide v7, v2

    .line 952
    aget v6, p3, v1

    .line 953
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v4, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;

    move-object v5, p0

    move v9, p4

    invoke-direct/range {v4 .. v9}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/ShopPage;IJZ)V

    invoke-virtual {p1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$reload$5$ru-stalker-soc-ShopPage(J)V
    .locals 0

    .line 707
    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ShopPage;->setBalance(J)V

    return-void
.end method

.method synthetic lambda$reload$6$ru-stalker-soc-ShopPage(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 746
    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ShopPage;->setBalance(J)V

    if-eqz p3, :cond_0

    .line 748
    invoke-direct {p0, p3}, Lru/stalker/soc/ShopPage;->showEmpty(Ljava/lang/String;)V

    return-void

    .line 751
    :cond_0
    iput-object p4, p0, Lru/stalker/soc/ShopPage;->loadedStamp:Ljava/lang/String;

    const/4 p1, 0x1

    .line 752
    iput-boolean p1, p0, Lru/stalker/soc/ShopPage;->atlasLoaded:Z

    .line 753
    invoke-direct {p0, p5}, Lru/stalker/soc/ShopPage;->setItems(Ljava/util/List;)V

    return-void
.end method

.method synthetic lambda$reload$7$ru-stalker-soc-ShopPage(Ljava/io/File;)V
    .locals 20

    .line 0
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    if-nez v2, :cond_0

    const/4 v5, 0x0

    goto :goto_0

    .line 699
    :cond_0
    new-instance v0, Ljava/io/File;

    const-string v4, "stamp.txt"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    move-object v5, v0

    :goto_0
    if-eqz v2, :cond_2

    .line 701
    invoke-static {}, Lru/stalker/soc/ShopApi;->devDevice()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v4, "demo_balance"

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_3

    .line 703
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    :cond_3
    const-wide/16 v6, -0x1

    :goto_3
    const-wide/16 v8, 0x0

    if-eqz v5, :cond_5

    .line 706
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->loadedStamp:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    iget-boolean v0, v1, Lru/stalker/soc/ShopPage;->atlasLoaded:Z

    if-eqz v0, :cond_5

    .line 707
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda7;

    invoke-direct {v2, v1, v6, v7}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda7;-><init>(Lru/stalker/soc/ShopPage;J)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    cmp-long v0, v6, v8

    if-gez v0, :cond_f

    .line 710
    iget-object v0, v1, Lru/stalker/soc/ShopPage;->serverPrices:Ljava/util/Map;

    if-eqz v0, :cond_4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-wide v4, v1, Lru/stalker/soc/ShopPage;->serverLoadedAt:J

    sub-long/2addr v2, v4

    const-wide/32 v4, 0xea60

    cmp-long v0, v2, v4

    if-lez v0, :cond_f

    :cond_4
    invoke-direct {v1}, Lru/stalker/soc/ShopPage;->loadServer()V

    goto/16 :goto_e

    .line 717
    :cond_5
    const-string v4, "catalog.json"

    if-eqz v2, :cond_c

    :try_start_1
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_c

    .line 718
    new-instance v0, Ljava/lang/String;

    new-instance v10, Ljava/io/File;

    invoke-direct {v10, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v10}, Lru/stalker/soc/ShopPage;->readAll(Ljava/io/File;)[B

    move-result-object v10

    const-string v11, "UTF-8"

    invoke-direct {v0, v10, v11}, Ljava/lang/String;-><init>([BLjava/lang/String;)V

    invoke-direct {v1, v0}, Lru/stalker/soc/ShopPage;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v10
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    .line 721
    :try_start_2
    new-instance v0, Ljava/io/File;

    const-string v11, "ui_icon_equipment.dds"

    invoke-direct {v0, v2, v11}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0}, Lru/stalker/soc/ShopPage;->readAll(Ljava/io/File;)[B

    move-result-object v0

    iget-object v11, v1, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    invoke-interface {v11}, Lru/stalker/soc/ShopPage$Host;->inGame()Z

    move-result v11

    if-eqz v11, :cond_6

    const-wide/32 v11, 0x400000

    goto :goto_4

    :cond_6
    const-wide/32 v11, 0x1000000

    :goto_4
    invoke-static {v0, v11, v12}, Lru/stalker/soc/ShopPage;->readDds([BJ)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 723
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v12, 0x0

    move v13, v12

    :goto_5
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lru/stalker/soc/ShopPage$Item;

    iget v15, v14, Lru/stalker/soc/ShopPage$Item;->gx:I

    iget v3, v14, Lru/stalker/soc/ShopPage$Item;->gw:I

    add-int/2addr v15, v3

    invoke-static {v12, v15}, Ljava/lang/Math;->max(II)I

    move-result v12

    iget v3, v14, Lru/stalker/soc/ShopPage$Item;->gy:I

    iget v14, v14, Lru/stalker/soc/ShopPage$Item;->gh:I

    add-int/2addr v3, v14

    invoke-static {v13, v3}, Ljava/lang/Math;->max(II)I

    move-result v13

    goto :goto_5

    .line 724
    :cond_7
    invoke-static {v0, v12, v13}, Lru/stalker/soc/ShopPage;->iconCell(Landroid/graphics/Bitmap;II)I

    move-result v3

    .line 725
    new-instance v11, Landroid/graphics/Paint;

    invoke-direct {v11}, Landroid/graphics/Paint;-><init>()V

    .line 726
    new-instance v12, Landroid/graphics/BlurMaskFilter;

    const/high16 v13, 0x40a00000    # 5.0f

    invoke-direct {v1, v13}, Lru/stalker/soc/ShopPage;->px(F)I

    move-result v13

    int-to-float v13, v13

    sget-object v14, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v12, v13, v14}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v11, v12}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 727
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :goto_6
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_b

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lru/stalker/soc/ShopPage$Item;

    .line 728
    iget v14, v13, Lru/stalker/soc/ShopPage$Item;->gx:I

    mul-int/2addr v14, v3

    iget v15, v13, Lru/stalker/soc/ShopPage$Item;->gy:I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    mul-int/2addr v15, v3

    move-wide/from16 v16, v8

    :try_start_3
    iget v8, v13, Lru/stalker/soc/ShopPage$Item;->gw:I

    mul-int/2addr v8, v3

    iget v9, v13, Lru/stalker/soc/ShopPage$Item;->gh:I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    mul-int/2addr v9, v3

    if-ltz v14, :cond_a

    if-ltz v15, :cond_a

    if-lez v8, :cond_a

    if-lez v9, :cond_a

    move/from16 v18, v3

    add-int v3, v14, v8

    move-object/from16 v19, v5

    .line 729
    :try_start_4
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    if-gt v3, v5, :cond_9

    add-int v3, v15, v9

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    if-le v3, v5, :cond_8

    goto :goto_7

    .line 730
    :cond_8
    invoke-static {v0, v14, v15, v8, v9}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v13, Lru/stalker/soc/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    const/4 v3, 0x2

    .line 731
    new-array v3, v3, [I

    iput-object v3, v13, Lru/stalker/soc/ShopPage$Item;->shadowOff:[I

    .line 732
    iget-object v3, v13, Lru/stalker/soc/ShopPage$Item;->icon:Landroid/graphics/Bitmap;

    iget-object v5, v13, Lru/stalker/soc/ShopPage$Item;->shadowOff:[I

    invoke-virtual {v3, v11, v5}, Landroid/graphics/Bitmap;->extractAlpha(Landroid/graphics/Paint;[I)Landroid/graphics/Bitmap;

    move-result-object v3

    iput-object v3, v13, Lru/stalker/soc/ShopPage$Item;->shadow:Landroid/graphics/Bitmap;

    :cond_9
    :goto_7
    move-wide/from16 v8, v16

    move/from16 v3, v18

    move-object/from16 v5, v19

    goto :goto_6

    :cond_a
    move-wide/from16 v8, v16

    goto :goto_6

    :catchall_0
    move-exception v0

    move-object/from16 v19, v5

    goto :goto_8

    :cond_b
    move-object/from16 v19, v5

    move-wide/from16 v16, v8

    .line 734
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 v4, 0x0

    goto :goto_d

    :catchall_1
    move-exception v0

    goto :goto_8

    :catchall_2
    move-exception v0

    move-object/from16 v19, v5

    move-wide/from16 v16, v8

    :goto_8
    move-object v3, v10

    goto :goto_a

    :catchall_3
    move-exception v0

    move-object/from16 v19, v5

    move-wide/from16 v16, v8

    goto :goto_9

    :cond_c
    move-object/from16 v19, v5

    move-wide/from16 v16, v8

    .line 717
    :try_start_5
    new-instance v0, Ljava/io/IOException;

    const-string v3, "no catalog"

    invoke-direct {v0, v3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    :catchall_4
    move-exception v0

    :goto_9
    const/4 v3, 0x0

    .line 737
    :goto_a
    const-string v5, "StalkerShop"

    const-string v8, "\u0432\u0438\u0442\u0440\u0438\u043d\u0430 \u043d\u0435 \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u043b\u0430\u0441\u044c"

    invoke-static {v5, v8, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz v2, :cond_e

    .line 738
    new-instance v5, Ljava/io/File;

    invoke-direct {v5, v2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_d

    goto :goto_b

    .line 740
    :cond_d
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0447\u0438\u0442\u0430\u0442\u044c \u0432\u0438\u0442\u0440\u0438\u043d\u0443 ("

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ").\n\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0438\u0433\u0440\u0443 \u0435\u0449\u0451 \u0440\u0430\u0437 \u2014 \u043e\u043d\u0430 \u043f\u0435\u0440\u0435\u0441\u043e\u0431\u0435\u0440\u0451\u0442 \u0435\u0451."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_c

    .line 739
    :cond_e
    :goto_b
    const-string v0, "\u0412\u0438\u0442\u0440\u0438\u043d\u0430 \u0441\u043e\u0431\u0438\u0440\u0430\u0435\u0442\u0441\u044f \u0438\u0437 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043f\u0438\u0438 \u0438\u0433\u0440\u044b.\n\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u0438\u0433\u0440\u0443 \u043e\u0434\u0438\u043d \u0440\u0430\u0437 \u2014 \u0438 \u043c\u0430\u0433\u0430\u0437\u0438\u043d \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f."

    :goto_c
    move-object v4, v0

    move-object v10, v3

    .line 745
    :goto_d
    iget-object v8, v1, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda8;

    move-wide v2, v6

    move-object v6, v10

    move-object/from16 v5, v19

    invoke-direct/range {v0 .. v6}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda8;-><init>(Lru/stalker/soc/ShopPage;JLjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    invoke-virtual {v8, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    if-nez v4, :cond_f

    cmp-long v0, v2, v16

    if-gez v0, :cond_f

    .line 755
    invoke-direct/range {p0 .. p0}, Lru/stalker/soc/ShopPage;->loadServer()V

    :cond_f
    :goto_e
    return-void
.end method

.method synthetic lambda$setItems$21$ru-stalker-soc-ShopPage()V
    .locals 1

    .line 0
    const/16 v0, 0x66

    .line 1171
    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return-void
.end method

.method synthetic lambda$setItems$22$ru-stalker-soc-ShopPage()V
    .locals 1

    .line 1178
    invoke-virtual {p0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->showPage(I)V

    return-void

    :cond_0
    const/16 v0, 0x66

    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return-void
.end method

.method synthetic lambda$setItems$23$ru-stalker-soc-ShopPage()V
    .locals 1

    .line 0
    const/4 v0, 0x2

    .line 1179
    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->showPage(I)V

    return-void
.end method

.method synthetic lambda$setItems$24$ru-stalker-soc-ShopPage()V
    .locals 1

    .line 0
    const/4 v0, 0x3

    .line 1181
    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->showPage(I)V

    return-void
.end method

.method synthetic lambda$setItems$25$ru-stalker-soc-ShopPage()V
    .locals 1

    .line 0
    const/16 v0, 0x64

    .line 1183
    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return-void
.end method

.method synthetic lambda$setItems$26$ru-stalker-soc-ShopPage()V
    .locals 1

    .line 0
    const/16 v0, 0x64

    .line 1184
    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return-void
.end method

.method synthetic lambda$setItems$27$ru-stalker-soc-ShopPage(I)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1191
    iput-boolean v0, p0, Lru/stalker/soc/ShopPage;->mercShown:Z

    invoke-virtual {p0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-direct {p0, p1, v0, v1}, Lru/stalker/soc/ShopPage;->showCat(IIZ)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    return-void
.end method

.method synthetic lambda$showCat$28$ru-stalker-soc-ShopPage(Lru/stalker/soc/ShopPage$Item;Lru/stalker/soc/ShopPage$Item;)I
    .locals 1

    .line 1244
    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->cheapFirst:Z

    if-eqz v0, :cond_0

    iget p1, p1, Lru/stalker/soc/ShopPage$Item;->price:I

    iget p2, p2, Lru/stalker/soc/ShopPage$Item;->price:I

    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1

    :cond_0
    iget p2, p2, Lru/stalker/soc/ShopPage$Item;->price:I

    iget p1, p1, Lru/stalker/soc/ShopPage$Item;->price:I

    invoke-static {p2, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

.method synthetic lambda$showCat$29$ru-stalker-soc-ShopPage(ILandroid/view/View;)V
    .locals 1

    .line 0
    const/4 p2, 0x0

    const/4 v0, 0x1

    .line 1256
    invoke-direct {p0, p2, p1, v0}, Lru/stalker/soc/ShopPage;->showCat(IIZ)V

    return-void
.end method

.method synthetic lambda$showCat$30$ru-stalker-soc-ShopPage(Lru/stalker/soc/ShopPage$Item;Landroid/view/View;)V
    .locals 0

    .line 1276
    invoke-virtual {p0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lru/stalker/soc/ShopPage;->gifter:Lru/stalker/soc/ShopPage$GiftSender;

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->giftItem(Lru/stalker/soc/ShopPage$Item;)Lru/stalker/soc/ShopPage$GiftItem;

    move-result-object p1

    invoke-interface {p2, p1}, Lru/stalker/soc/ShopPage$GiftSender;->pick(Lru/stalker/soc/ShopPage$GiftItem;)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->openDetail(Lru/stalker/soc/ShopPage$Item;)V

    return-void
.end method

.method synthetic lambda$showHistory$15$ru-stalker-soc-ShopPage(Ljava/lang/String;)V
    .locals 3

    .line 878
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 879
    new-instance v1, Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 880
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 881
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, -0x171b28

    .line 882
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 883
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    const/high16 v2, 0x41800000    # 16.0f

    mul-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    .line 884
    div-int/lit8 v2, p1, 0x2

    invoke-virtual {v1, p1, v2, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 885
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 886
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    const v2, 0x10302d1

    invoke-direct {p1, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const-string v1, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u043f\u043e\u043a\u0443\u043f\u043e\u043a"

    .line 887
    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u0417\u0430\u043a\u0440\u044b\u0442\u044c"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$showHistory$16$ru-stalker-soc-ShopPage(Ljava/io/File;Ljava/lang/String;)V
    .locals 3

    .line 0
    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c \u0438\u0441\u0442\u043e\u0440\u0438\u044e ("

    const-string v1, "history?w="

    .line 870
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lru/stalker/soc/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p1

    .line 871
    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result p2

    if-nez p2, :cond_1

    iget p2, p1, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 v1, 0x194

    if-ne p2, v1, :cond_0

    const-string p1, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u043f\u043e\u0441\u043b\u0435 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0441\u0435\u0440\u0432\u0435\u0440\u0430."

    goto :goto_0

    :cond_0
    iget p1, p1, Lru/stalker/soc/ShopApi$Reply;->code:I

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 872
    :cond_1
    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-static {p1}, Lru/stalker/soc/ShopPage;->historyText(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 874
    :catch_0
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430."

    .line 877
    :goto_0
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda41;

    invoke-direct {v0, p0, p1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda41;-><init>(Lru/stalker/soc/ShopPage;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$showToast$46$ru-stalker-soc-ShopPage()V
    .locals 2

    .line 1737
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$showToast$47$ru-stalker-soc-ShopPage()V
    .locals 3

    .line 1737
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->toast:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x898

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda21;-><init>(Lru/stalker/soc/ShopPage;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method synthetic lambda$topup$66$ru-stalker-soc-ShopPage(Lru/stalker/soc/ShopApi$Reply;Ljava/lang/String;)V
    .locals 6

    .line 0
    const/4 v0, 0x0

    .line 2483
    iput-boolean v0, p0, Lru/stalker/soc/ShopPage;->busy:Z

    .line 2484
    const-string v1, ""

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lru/stalker/soc/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "url"

    invoke-virtual {v2, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2485
    :cond_0
    const-string v2, "https://"

    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_2

    .line 2486
    iget-object v2, p0, Lru/stalker/soc/ShopPage;->host:Lru/stalker/soc/ShopPage$Host;

    iget-object v3, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "title"

    const-string v5, "\u041e\u043f\u043b\u0430\u0442\u0430 \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v1, v3}, Lru/stalker/soc/ShopPage$Host;->openPay(Ljava/lang/String;Ljava/lang/String;)V

    .line 2488
    invoke-direct {p0, p2}, Lru/stalker/soc/ShopPage;->scheduleDogon(Ljava/lang/String;)V

    .line 2489
    iget-object p2, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "bonus"

    invoke-virtual {p2, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    if-lez p2, :cond_1

    .line 2490
    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "\u0411\u043e\u043d\u0443\u0441 +"

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "% \u2014 \u0436\u0435\u0442\u043e\u043d\u043e\u0432 \u043f\u0440\u0438\u0434\u0451\u0442 \u0431\u043e\u043b\u044c\u0448\u0435"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    .line 2492
    :cond_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    const-wide/32 v0, 0x1b7740

    add-long/2addr p1, v0

    iput-wide p1, p0, Lru/stalker/soc/ShopPage;->awaitTopupUntil:J

    .line 2493
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lru/stalker/soc/ShopPage;->topupPoll:Ljava/lang/Runnable;

    invoke-virtual {p1, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2494
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    iget-object p2, p0, Lru/stalker/soc/ShopPage;->topupPoll:Ljava/lang/Runnable;

    const-wide/16 v0, 0xfa0

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_2
    if-eqz p1, :cond_3

    .line 2495
    iget p2, p1, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 v1, 0x1f7

    if-ne p2, v1, :cond_3

    .line 2496
    const-string p1, "\u041e\u043f\u043b\u0430\u0442\u0430 \u0441\u043a\u043e\u0440\u043e \u0437\u0430\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    :cond_3
    const/16 p2, 0x190

    if-eqz p1, :cond_4

    .line 2497
    iget v1, p1, Lru/stalker/soc/ShopApi$Reply;->code:I

    if-ne v1, p2, :cond_4

    iget-object v1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "error"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "amount"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    .line 2498
    iget p1, p0, Lru/stalker/soc/ShopPage;->customMin:I

    int-to-long p1, p1

    invoke-static {p1, p2}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p1

    iget p2, p0, Lru/stalker/soc/ShopPage;->customMax:I

    int-to-long v1, p2

    invoke-static {v1, v2}, Lru/stalker/soc/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u0443\u043c\u043c\u0430 \u2014 \u043e\u0442 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0434\u043e "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u20bd"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    :cond_4
    if-eqz p1, :cond_5

    .line 2499
    iget v1, p1, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 v2, 0x1ad

    if-ne v1, v2, :cond_5

    .line 2500
    const-string p1, "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u043f\u043e\u043f\u044b\u0442\u043e\u043a \u043e\u043f\u043b\u0430\u0442\u044b \u2014 \u043f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u043c\u0438\u043d\u0443\u0442"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    :cond_5
    if-eqz p1, :cond_6

    .line 2501
    iget v1, p1, Lru/stalker/soc/ShopApi$Reply;->code:I

    const/16 v2, 0x193

    if-ne v1, v2, :cond_6

    .line 2502
    const-string p1, "\u041a\u043e\u0448\u0435\u043b\u0451\u043a \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0443 \u2014 \u043d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    :cond_6
    if-nez p1, :cond_8

    .line 2504
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->ctx:Landroid/content/Context;

    invoke-static {p1}, Lru/stalker/soc/PayActivity;->vpnActive(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c. \u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0412\u041f\u041d \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    goto :goto_0

    .line 2505
    :cond_7
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    .line 2504
    :goto_0
    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 2506
    :cond_8
    iget v1, p1, Lru/stalker/soc/ShopApi$Reply;->code:I

    if-ne v1, p2, :cond_9

    iget-object p2, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-eqz p2, :cond_9

    iget-object p1, p1, Lru/stalker/soc/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "starter"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "used"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 2507
    const-string p1, "\u0421\u0442\u0430\u0440\u0442\u043e\u0432\u044b\u0439 \u043d\u0430\u0431\u043e\u0440 \u2014 \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u043f\u0435\u0440\u0432\u043e\u0433\u043e \u043f\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u044f"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void

    .line 2510
    :cond_9
    const-string p1, "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u043e\u043f\u043b\u0430\u0442\u0443 \u2014 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {p0, p1, v0}, Lru/stalker/soc/ShopPage;->showToast(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$topup$67$ru-stalker-soc-ShopPage(Ljava/lang/String;Ljava/lang/String;ILjava/io/File;)V
    .locals 2

    .line 2475
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 2476
    const-string v1, "w"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 2477
    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2478
    const-string p2, "pv"

    const/4 p3, 0x2

    invoke-virtual {v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 2479
    const-string p2, "topup"

    invoke-static {p4, p2, v0}, Lru/stalker/soc/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/soc/ShopApi$Reply;

    move-result-object p2
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p2, 0x0

    .line 2482
    :goto_0
    iget-object p3, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    new-instance p4, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda46;

    invoke-direct {p4, p0, p2, p1}, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda46;-><init>(Lru/stalker/soc/ShopPage;Lru/stalker/soc/ShopApi$Reply;Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method miniHost()Lru/stalker/soc/ShopMini$Host;
    .locals 1

    .line 580
    new-instance v0, Lru/stalker/soc/ShopPage$2;

    invoke-direct {v0, p0}, Lru/stalker/soc/ShopPage$2;-><init>(Lru/stalker/soc/ShopPage;)V

    return-object v0
.end method

.method onHide()V
    .locals 2

    .line 625
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 626
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->onHide()V

    .line 627
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->home:Lru/stalker/soc/ShopHome;

    invoke-virtual {v0}, Lru/stalker/soc/ShopHome;->onHide()V

    .line 628
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0}, Lru/stalker/soc/Armory;->onHide()V

    .line 629
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lru/stalker/soc/Armory;->setVisibility(I)V

    .line 630
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->topupPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method onResume()V
    .locals 4

    .line 2534
    iget-wide v0, p0, Lru/stalker/soc/ShopPage;->awaitTopupUntil:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gtz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 2535
    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->refreshWallet(Z)V

    .line 2536
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->topupPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2537
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/ShopPage;->topupPoll:Ljava/lang/Runnable;

    const-wide/16 v2, 0xfa0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method onShow()V
    .locals 6

    .line 611
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->reload()V

    .line 612
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->serverPrices:Ljava/util/Map;

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->demo:Z

    if-nez v0, :cond_0

    invoke-direct {p0, v1}, Lru/stalker/soc/ShopPage;->refreshWallet(Z)V

    .line 613
    :cond_0
    iget-wide v2, p0, Lru/stalker/soc/ShopPage;->awaitTopupUntil:J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-lez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->ui:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/soc/ShopPage;->topupPoll:Ljava/lang/Runnable;

    const-wide/16 v3, 0x3e8

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 614
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 615
    :cond_2
    invoke-virtual {p0}, Lru/stalker/soc/ShopPage;->giftMode()Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->armory:Lru/stalker/soc/Armory;

    invoke-virtual {v0}, Lru/stalker/soc/Armory;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->pendingSection:Ljava/lang/String;

    if-nez v0, :cond_3

    const/16 v0, 0x66

    .line 617
    invoke-direct {p0, v0}, Lru/stalker/soc/ShopPage;->openArmoryCat(I)V

    .line 618
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->shown:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    iput-boolean v1, p0, Lru/stalker/soc/ShopPage;->armoryAuto:Z

    .line 620
    :cond_3
    iget v0, p0, Lru/stalker/soc/ShopPage;->page:I

    if-eqz v0, :cond_4

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->home:Lru/stalker/soc/ShopHome;

    invoke-virtual {v0}, Lru/stalker/soc/ShopHome;->onShow()V

    .line 621
    :cond_4
    iget-boolean v0, p0, Lru/stalker/soc/ShopPage;->mercShown:Z

    if-eqz v0, :cond_5

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->getVisibility()I

    move-result v0

    if-nez v0, :cond_5

    iget-object v0, p0, Lru/stalker/soc/ShopPage;->mercPanel:Lru/stalker/soc/MercPanel;

    invoke-virtual {v0}, Lru/stalker/soc/MercPanel;->onShow()V

    :cond_5
    return-void
.end method

.method openPick(Lru/stalker/soc/ShopMini$Pick;)V
    .locals 1

    if-nez p1, :cond_0

    goto :goto_0

    .line 602
    :cond_0
    iget-object v0, p1, Lru/stalker/soc/ShopMini$Pick;->offer:Lru/stalker/soc/ShopHome$Offer;

    if-eqz v0, :cond_1

    const-string p1, "kits"

    invoke-virtual {p0, p1}, Lru/stalker/soc/ShopPage;->openSection(Ljava/lang/String;)V

    return-void

    .line 603
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->bySection:Ljava/util/Map;

    iget-object p1, p1, Lru/stalker/soc/ShopMini$Pick;->it:Lru/stalker/soc/ShopPage$Item;

    iget-object p1, p1, Lru/stalker/soc/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/soc/ShopPage$Item;

    if-eqz p1, :cond_2

    .line 604
    iget v0, p1, Lru/stalker/soc/ShopPage$Item;->cat:I

    if-ltz v0, :cond_2

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->openArmoryItem(Lru/stalker/soc/ShopPage$Item;)V

    :cond_2
    :goto_0
    return-void
.end method

.method openSection(Ljava/lang/String;)V
    .locals 0

    .line 2129
    iput-object p1, p0, Lru/stalker/soc/ShopPage;->pendingSection:Ljava/lang/String;

    .line 2130
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->tabs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->applySection()Z

    :cond_0
    return-void
.end method

.method prefetch()V
    .locals 0

    .line 596
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->reload()V

    return-void
.end method

.method setGift(Ljava/lang/String;Lru/stalker/soc/ShopPage$GiftSender;)V
    .locals 4

    .line 665
    iput-object p1, p0, Lru/stalker/soc/ShopPage;->giftNick:Ljava/lang/String;

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p2, v0

    .line 666
    :cond_0
    iput-object p2, p0, Lru/stalker/soc/ShopPage;->gifter:Lru/stalker/soc/ShopPage$GiftSender;

    .line 667
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->giftBanner:Lru/stalker/soc/ShopPage$GiftBanner;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-nez p1, :cond_1

    move v3, v1

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    invoke-virtual {p2, v3}, Lru/stalker/soc/ShopPage$GiftBanner;->setVisibility(I)V

    .line 668
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->giftBanner:Lru/stalker/soc/ShopPage$GiftBanner;

    invoke-virtual {p2}, Lru/stalker/soc/ShopPage$GiftBanner;->invalidate()V

    .line 669
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p2

    if-nez p2, :cond_2

    .line 670
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {p2, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 671
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->detailLayer:Landroid/widget/FrameLayout;

    invoke-virtual {p2}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 672
    iput-object v0, p0, Lru/stalker/soc/ShopPage;->detailStage:Lru/stalker/soc/ShopPage$Stage;

    .line 674
    :cond_2
    iget-object p2, p0, Lru/stalker/soc/ShopPage;->items:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_5

    if-eqz p1, :cond_3

    goto :goto_1

    .line 675
    :cond_3
    iget v2, p0, Lru/stalker/soc/ShopPage;->page:I

    if-nez v2, :cond_4

    const/4 v2, 0x1

    :cond_4
    :goto_1
    iput v2, p0, Lru/stalker/soc/ShopPage;->page:I

    .line 676
    iget-object p1, p0, Lru/stalker/soc/ShopPage;->items:Ljava/util/List;

    invoke-direct {p0, p1}, Lru/stalker/soc/ShopPage;->setItems(Ljava/util/List;)V

    :cond_5
    return-void
.end method

.method showDogonTopup()V
    .locals 0

    .line 2100
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    .line 2101
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->checkDogon()V

    return-void
.end method

.method showTopup()V
    .locals 0

    .line 2096
    invoke-direct {p0}, Lru/stalker/soc/ShopPage;->openTopup()V

    return-void
.end method

.method view()Landroid/view/View;
    .locals 1

    .line 607
    iget-object v0, p0, Lru/stalker/soc/ShopPage;->root:Landroid/widget/FrameLayout;

    return-object v0
.end method
