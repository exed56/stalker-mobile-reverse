.class final Lru/stalker/cs/MpLobby;
.super Ljava/lang/Object;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cs/MpLobby$Plate;,
        Lru/stalker/cs/MpLobby$Host;,
        Lru/stalker/cs/MpLobby$TopBar;,
        Lru/stalker/cs/MpLobby$MapCard;,
        Lru/stalker/cs/MpLobby$ModeCard;,
        Lru/stalker/cs/MpLobby$Panel;,
        Lru/stalker/cs/MpLobby$IconDrawable;,
        Lru/stalker/cs/MpLobby$Icons;,
        Lru/stalker/cs/MpLobby$SkinCard;,
        Lru/stalker/cs/MpLobby$Portrait;,
        Lru/stalker/cs/MpLobby$ShowcaseBg;,
        Lru/stalker/cs/MpLobby$Radar;,
        Lru/stalker/cs/MpLobby$CheckRow;,
        Lru/stalker/cs/MpLobby$Done;,
        Lru/stalker/cs/MpLobby$Bar;,
        Lru/stalker/cs/MpLobby$Dot;,
        Lru/stalker/cs/MpLobby$XpBar;
    }
.end annotation


# static fields
.field static final ACC:I = -0xb04712

.field static final ACC_DARK:I = -0xe5925a

.field static final ACC_HI:I = -0x752901

.field static final ACC_ICON:I = -0x271107

.field static final ACC_TEXT:I = -0x401b09

.field private static final BITMAPS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private static final BOTS_AFTER_MS:J = 0x3a98L

.field static final COND:Landroid/graphics/Typeface;

.field static final COND_REG:Landroid/graphics/Typeface;

.field static final DIM:I = -0x655852

.field private static final FIND_MS:J = 0x1b58L

.field static final GOLD:I = -0xd4dcd

.field static final GREEN:I = -0xb3269c

.field static final ICE:I = -0x17110e

.field private static final LAUNCH_GUARD_MS:J = 0x7530L

.field static final PANEL_BOTTOM:I = -0xff9f9fa

.field static final PANEL_TOP:I = -0x19f2f3f4

.field private static final PREF_CHECKED:Ljava/lang/String; = "mp_checked"

.field private static final PREF_MAP:Ljava/lang/String; = "mp_map_"

.field private static final PREF_RESULT:Ljava/lang/String; = "mp_result_seen"

.field static final PREF_SKIN:Ljava/lang/String; = "mp_skin"

.field private static final PREF_TYPE:Ljava/lang/String; = "mp_type"

.field private static final QUEUE_ANY_MS:J = 0x2710L

.field static final RED:I = -0xb04712

.field static final RED_HI:I = -0x752901

.field private static final RELAY_HOST:Ljava/lang/String; = "5.181.108.174"

.field private static final RELAY_PORT:I = 0x154a

.field private static final TAB_CUSTOM:I = 0x1

.field private static final TAB_FIGHT:I = 0x0

.field private static final TAB_FRIENDS:I = 0x4

.field private static final TAB_GEAR:I = 0x3

.field private static final TAB_ICONS:[I

.field private static final TAB_NAMES:[Ljava/lang/String;

.field private static final TAB_TOP:I = 0x2

.field private static final WAIT_HOST_MS:J = 0x249f0L


# instance fields
.field private balance:J

.field private final bg:Landroid/widget/ImageView;

.field private builtKey:Ljava/lang/String;

.field private builtTab:I

.field private cardLayer:Landroid/widget/FrameLayout;

.field private final cards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/cs/MpLobby$ModeCard;",
            ">;"
        }
    .end annotation
.end field

.field private change:Lru/stalker/cs/MpLobby$Plate;

.field private final checks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/cs/MpLobby$CheckRow;",
            ">;"
        }
    .end annotation
.end field

.field private final clock:Ljava/lang/Runnable;

.field private coop:Lorg/json/JSONObject;

.field private final ctx:Landroid/content/Context;

.field private fightRight:Landroid/view/View;

.field private fighter:Lru/stalker/cs/MpHq$FighterPlate;

.field private go:Lru/stalker/cs/MpLobby$Plate;

.field private hero:Lru/stalker/cs/ModelView;

.field private heroBox:Landroid/view/View;

.field private heroFailed:Z

.field private heroName:Landroid/widget/TextView;

.field private heroNoGame:Z

.field private heroSkin:Ljava/lang/String;

.field private final hideToast:Ljava/lang/Runnable;

.field private final host:Lru/stalker/cs/MpLobby$Host;

.field private hq:Lorg/json/JSONObject;

.field private final hub:Landroid/widget/FrameLayout;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private launchedAt:J

.field private liveTicker:Lru/stalker/cs/MpHq$LiveTicker;

.field private final log:Ljava/lang/StringBuilder;

.field private logSeq:I

.field private mapCard:Lru/stalker/cs/MpLobby$MapCard;

.field private me:Lorg/json/JSONObject;

.field private final menu:[Lru/stalker/cs/MpLobby$Plate;

.field private modeHead:Lru/stalker/cs/MpLobby$Plate;

.field private final modes:Landroid/widget/FrameLayout;

.field private online:I

.field private onlineText:Landroid/widget/TextView;

.field private final ownedSkins:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private partyList:Landroid/widget/LinearLayout;

.field private ping:I

.field private final poll:Ljava/lang/Runnable;

.field private final prefs:Landroid/content/SharedPreferences;

.field private queueOwn:Z

.field private queueSince:J

.field private queued:Z

.field private radar:Lru/stalker/cs/MpLobby$Radar;

.field private final root:Landroid/widget/FrameLayout;

.field private final search:Landroid/widget/FrameLayout;

.field private searchRoom:Ljava/lang/String;

.field private searchSeq:I

.field private searchStart:J

.field private searchTime:Landroid/widget/TextView;

.field private searchTitle:Landroid/widget/TextView;

.field private searching:Z

.field private serverText:Landroid/widget/TextView;

.field private final session:Ljava/lang/String;

.field private skin3d:Lru/stalker/cs/SkinView3D;

.field private skinCatalog:Lorg/json/JSONArray;

.field private final stage:Landroid/widget/FrameLayout;

.field private tab:I

.field private final tabBody:Landroid/widget/FrameLayout;

.field private tabScroll:Landroid/widget/ScrollView;

.field private final toast:Landroid/widget/TextView;

.field private final top:Lru/stalker/cs/MpLobby$TopBar;

.field private topAll:Z

.field private topStrip:Lru/stalker/cs/MpHq$TopStrip;

.field private type:Ljava/lang/String;

.field private final ui:Landroid/os/Handler;

.field private visible:Z

.field private vitrina:Lru/stalker/cs/ModelView;

.field private waitHostSince:J


# direct methods
.method static bridge synthetic -$$Nest$fgetbalance(Lru/stalker/cs/MpLobby;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/cs/MpLobby;->balance:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetctx(Lru/stalker/cs/MpLobby;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfighter(Lru/stalker/cs/MpLobby;)Lru/stalker/cs/MpHq$FighterPlate;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->fighter:Lru/stalker/cs/MpHq$FighterPlate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lru/stalker/cs/MpLobby;)Lru/stalker/cs/MpLobby$Host;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethq(Lru/stalker/cs/MpLobby;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethub(Lru/stalker/cs/MpLobby;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetme(Lru/stalker/cs/MpLobby;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetownedSkins(Lru/stalker/cs/MpLobby;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->ownedSkins:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetprefs(Lru/stalker/cs/MpLobby;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearchStart(Lru/stalker/cs/MpLobby;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/cs/MpLobby;->searchStart:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetsearchTime(Lru/stalker/cs/MpLobby;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->searchTime:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearching(Lru/stalker/cs/MpLobby;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cs/MpLobby;->searching:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettoast(Lru/stalker/cs/MpLobby;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->toast:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/cs/MpLobby;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvisible(Lru/stalker/cs/MpLobby;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cs/MpLobby;->visible:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mbuySkin(Lru/stalker/cs/MpLobby;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lru/stalker/cs/MpLobby;->buySkin(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclose3D(Lru/stalker/cs/MpLobby;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->close3D()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mflushLog(Lru/stalker/cs/MpLobby;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->flushLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhave(Lru/stalker/cs/MpLobby;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->have(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mlog(Lru/stalker/cs/MpLobby;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpx(Lru/stalker/cs/MpLobby;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lru/stalker/cs/MpLobby;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->refresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msay(Lru/stalker/cs/MpLobby;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mselectTab(Lru/stalker/cs/MpLobby;I)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->selectTab(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshow(Lru/stalker/cs/MpLobby;Landroid/widget/FrameLayout;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowCard(Lru/stalker/cs/MpLobby;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cs/MpLobby;->showCard(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopSearchUi(Lru/stalker/cs/MpLobby;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->stopSearchUi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwearSkin(Lru/stalker/cs/MpLobby;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cs/MpLobby;->wearSkin(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrankColor(Ljava/lang/String;)I
    .locals 0

    invoke-static {p0}, Lru/stalker/cs/MpLobby;->rankColor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 77
    sget-object v0, Lru/stalker/cs/CsHome;->COND:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    sget-object v0, Lru/stalker/cs/CsHome;->COND_REG:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/cs/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    .line 83
    const-string v0, "\u0421\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u0435"

    const-string v1, "\u0414\u0440\u0443\u0437\u044c\u044f"

    const-string v2, "\u0411\u043e\u0439"

    const-string v3, "\u0421\u0432\u043e\u0438 \u0431\u043e\u0438"

    const-string v4, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cs/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    const/4 v0, 0x3

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    .line 84
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/cs/MpLobby;->TAB_ICONS:[I

    .line 2307
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/cs/MpLobby;->BITMAPS:Ljava/util/Map;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/cs/MpLobby$Host;Landroid/content/SharedPreferences;)V
    .locals 10

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    .line 97
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->log:Ljava/lang/StringBuilder;

    .line 104
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    new-instance v1, Ljava/security/SecureRandom;

    invoke-direct {v1}, Ljava/security/SecureRandom;-><init>()V

    invoke-virtual {v1}, Ljava/security/SecureRandom;->nextLong()J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v2, "%016x"

    invoke-static {v0, v2, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->session:Ljava/lang/String;

    const-wide/16 v0, -0x1

    .line 109
    iput-wide v0, p0, Lru/stalker/cs/MpLobby;->balance:J

    .line 112
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->ownedSkins:Ljava/util/Set;

    const/4 v0, -0x1

    .line 127
    iput v0, p0, Lru/stalker/cs/MpLobby;->builtTab:I

    .line 128
    const-string v1, ""

    iput-object v1, p0, Lru/stalker/cs/MpLobby;->builtKey:Ljava/lang/String;

    .line 129
    iput v0, p0, Lru/stalker/cs/MpLobby;->online:I

    iput v0, p0, Lru/stalker/cs/MpLobby;->ping:I

    const/4 v0, 0x0

    .line 132
    iput v0, p0, Lru/stalker/cs/MpLobby;->tab:I

    .line 137
    sget-object v1, Lru/stalker/cs/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    array-length v1, v1

    new-array v1, v1, [Lru/stalker/cs/MpLobby$Plate;

    iput-object v1, p0, Lru/stalker/cs/MpLobby;->menu:[Lru/stalker/cs/MpLobby$Plate;

    .line 146
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/cs/MpLobby;->cards:Ljava/util/List;

    .line 151
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/cs/MpLobby;->checks:Ljava/util/List;

    .line 248
    new-instance v1, Lru/stalker/cs/MpLobby$1;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$1;-><init>(Lru/stalker/cs/MpLobby;)V

    iput-object v1, p0, Lru/stalker/cs/MpLobby;->poll:Ljava/lang/Runnable;

    .line 1396
    new-instance v1, Lru/stalker/cs/MpLobby$3;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$3;-><init>(Lru/stalker/cs/MpLobby;)V

    iput-object v1, p0, Lru/stalker/cs/MpLobby;->clock:Ljava/lang/Runnable;

    .line 1733
    new-instance v1, Lru/stalker/cs/MpLobby$5;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$5;-><init>(Lru/stalker/cs/MpLobby;)V

    iput-object v1, p0, Lru/stalker/cs/MpLobby;->hideToast:Ljava/lang/Runnable;

    .line 162
    iput-object p1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    .line 163
    iput-object p2, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    .line 164
    iput-object p3, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    .line 165
    sget-object p2, Lru/stalker/cs/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    aget-object p2, p2, v0

    aget-object p2, p2, v0

    const-string v1, "mp_type"

    invoke-interface {p3, v1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    .line 166
    invoke-static {p2}, Lru/stalker/cs/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    sget-object p2, Lru/stalker/cs/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    aget-object p2, p2, v0

    aget-object p2, p2, v0

    iput-object p2, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    .line 168
    :cond_0
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/cs/MpLobby;->root:Landroid/widget/FrameLayout;

    const p3, -0xfafbfc

    .line 169
    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 p3, 0x1

    .line 170
    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 171
    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lru/stalker/cs/MpLobby;->bg:Landroid/widget/ImageView;

    .line 172
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 173
    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p2, p3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    new-instance p3, Landroid/view/View;

    invoke-direct {p3, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 175
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, 0x10050303

    const v4, -0x7ffafcfd

    const v5, -0x4ffafcfd

    const v6, 0x30050303

    filled-new-array {v5, v6, v3, v4}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {p3, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 177
    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p2, p3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lru/stalker/cs/MpLobby;->stage:Landroid/widget/FrameLayout;

    .line 179
    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 180
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x44480000    # 800.0f

    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v1

    const/high16 v2, 0x43c80000    # 400.0f

    invoke-direct {p0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    const/16 v3, 0x11

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->screen()Landroid/widget/FrameLayout;

    move-result-object p3

    iput-object p3, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    .line 183
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->screen()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->modes:Landroid/widget/FrameLayout;

    .line 184
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->screen()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    .line 185
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    .line 186
    new-instance v0, Lru/stalker/cs/MpLobby$TopBar;

    invoke-direct {v0, p0, p1}, Lru/stalker/cs/MpLobby$TopBar;-><init>(Lru/stalker/cs/MpLobby;Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->top:Lru/stalker/cs/MpLobby$TopBar;

    .line 188
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->buildHub()V

    .line 189
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->buildModes()V

    .line 190
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->buildSearch()V

    .line 192
    sget-object v8, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v9, 0x3d23d70a    # 0.04f

    const-string v5, ""

    const/high16 v6, 0x41400000    # 12.0f

    const v7, -0x17110e

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cs/MpLobby;->toast:Landroid/widget/TextView;

    .line 193
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41800000    # 16.0f

    .line 194
    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

    invoke-direct {p0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v0

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 195
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0xfeff1f2

    .line 196
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 197
    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v1

    const v2, -0xb04712

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 198
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x8

    .line 199
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v0, 0x440c0000    # 560.0f

    .line 200
    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 201
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x51

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 203
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p2, 0x41900000    # 18.0f

    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 205
    invoke-direct {p0, p3}, Lru/stalker/cs/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private action(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 3

    .line 1746
    new-instance v0, Lru/stalker/cs/MpLobby$Plate;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f010817

    invoke-direct {v0, v1, v2, p1}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 1747
    iput p1, v0, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 1748
    invoke-virtual {v0, p2}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1749
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42380000    # 46.0f

    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result p2

    const/4 v1, -0x1

    invoke-direct {p1, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Lru/stalker/cs/MpLobby$Plate;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private addSkinRows(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lru/stalker/cs/MpLobby$SkinCard;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    .line 839
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x40c00000    # 6.0f

    const/4 v6, -0x1

    if-ge v2, v3, :cond_3

    .line 840
    rem-int/lit8 v3, v2, 0x4

    if-nez v3, :cond_0

    .line 841
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 842
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 843
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x43160000    # 150.0f

    invoke-direct {p0, v7}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v7

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 844
    invoke-direct {p0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 845
    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 847
    :cond_0
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cs/MpLobby$SkinCard;

    .line 848
    iget v7, v3, Lru/stalker/cs/MpLobby$SkinCard;->price:I

    if-eqz v7, :cond_2

    iget-object v7, p0, Lru/stalker/cs/MpLobby;->ownedSkins:Ljava/util/Set;

    iget-object v8, v3, Lru/stalker/cs/MpLobby$SkinCard;->id:Ljava/lang/String;

    invoke-interface {v7, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_1

    goto :goto_1

    :cond_1
    move v7, v1

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v7, 0x1

    :goto_2
    iput-boolean v7, v3, Lru/stalker/cs/MpLobby$SkinCard;->owned:Z

    .line 849
    iget-object v7, v3, Lru/stalker/cs/MpLobby$SkinCard;->id:Ljava/lang/String;

    invoke-virtual {v7, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    iput-boolean v7, v3, Lru/stalker/cs/MpLobby$SkinCard;->worn:Z

    .line 850
    new-instance v7, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda18;

    invoke-direct {v7, p0, p2, v3}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda18;-><init>(Lru/stalker/cs/MpLobby;Ljava/util/List;Lru/stalker/cs/MpLobby$SkinCard;)V

    invoke-virtual {v3, v7}, Lru/stalker/cs/MpLobby$SkinCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 851
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 852
    invoke-direct {p0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 853
    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 855
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x4

    rem-int/2addr p1, p2

    :goto_3
    if-eqz p1, :cond_4

    if-ge p1, p2, :cond_4

    .line 856
    new-instance p3, Landroid/view/View;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {p3, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 857
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 858
    invoke-direct {p0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 859
    invoke-virtual {v0, p3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method

.method private beginSearchUi(Ljava/lang/String;)I
    .locals 3

    .line 1371
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->show(Landroid/widget/FrameLayout;)V

    const/4 v0, 0x1

    .line 1372
    iput-boolean v0, p0, Lru/stalker/cs/MpLobby;->searching:Z

    .line 1373
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lru/stalker/cs/MpLobby;->searchStart:J

    const/4 v1, 0x0

    .line 1374
    iput-object v1, p0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    const/4 v1, 0x0

    .line 1375
    iput-boolean v1, p0, Lru/stalker/cs/MpLobby;->queued:Z

    .line 1376
    iput-boolean v1, p0, Lru/stalker/cs/MpLobby;->queueOwn:Z

    const-wide/16 v1, 0x0

    .line 1377
    iput-wide v1, p0, Lru/stalker/cs/MpLobby;->waitHostSince:J

    .line 1378
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1379
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->radar:Lru/stalker/cs/MpLobby$Radar;

    iput-boolean v0, p1, Lru/stalker/cs/MpLobby$Radar;->spin:Z

    .line 1380
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->clock:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1381
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->clock:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1382
    iget p1, p0, Lru/stalker/cs/MpLobby;->searchSeq:I

    add-int/2addr p1, v0

    iput p1, p0, Lru/stalker/cs/MpLobby;->searchSeq:I

    return p1
.end method

.method private bindData()V
    .locals 5

    .line 332
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->top:Lru/stalker/cs/MpLobby$TopBar;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    iget-wide v2, p0, Lru/stalker/cs/MpLobby;->balance:J

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cs/MpLobby$TopBar;->bind(Lorg/json/JSONObject;J)V

    .line 333
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->refreshHero()V

    .line 334
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->bindHq()V

    .line 335
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 336
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->modeHead:Lru/stalker/cs/MpLobby$Plate;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/cs/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lru/stalker/cs/MpLobby$Plate;->title:Ljava/lang/String;

    .line 337
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->modeHead:Lru/stalker/cs/MpLobby$Plate;

    invoke-virtual {v1}, Lru/stalker/cs/MpLobby$Plate;->invalidate()V

    .line 338
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->mapCard:Lru/stalker/cs/MpLobby$MapCard;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v2}, Lru/stalker/cs/MpLobby;->modeArt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v0}, Lru/stalker/cs/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->have(Ljava/lang/String;)Z

    move-result v0

    const/4 v4, 0x1

    xor-int/2addr v0, v4

    invoke-virtual {v1, v2, v3, v0}, Lru/stalker/cs/MpLobby$MapCard;->set(ILjava/lang/String;Z)V

    .line 339
    iget v0, p0, Lru/stalker/cs/MpLobby;->online:I

    if-ltz v0, :cond_0

    .line 340
    new-instance v0, Landroid/text/SpannableString;

    iget v1, p0, Lru/stalker/cs/MpLobby;->online:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u25cf  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0412 \u0421\u0415\u0422\u0418"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 341
    new-instance v1, Landroid/text/style/ForegroundColorSpan;

    const v2, -0xb3269c

    invoke-direct {v1, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v4, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 342
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->onlineText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 343
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->onlineText:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    :goto_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cs/MpLobby$ModeCard;

    .line 345
    iget-object v2, v1, Lru/stalker/cs/MpLobby$ModeCard;->type:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lru/stalker/cs/MpLobby$ModeCard;->selected:Z

    .line 346
    iget-object v2, v1, Lru/stalker/cs/MpLobby$ModeCard;->type:Ljava/lang/String;

    invoke-direct {p0, v2}, Lru/stalker/cs/MpLobby;->playersIn(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lru/stalker/cs/MpLobby$ModeCard;->count:I

    .line 347
    invoke-virtual {v1}, Lru/stalker/cs/MpLobby$ModeCard;->invalidate()V

    goto :goto_1

    .line 349
    :cond_1
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->bindParty()V

    .line 352
    iget v0, p0, Lru/stalker/cs/MpLobby;->tab:I

    if-eqz v0, :cond_2

    .line 353
    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->tabKey(I)Ljava/lang/String;

    move-result-object v0

    .line 354
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->builtKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lru/stalker/cs/MpLobby;->tab:I

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->buildTab(I)V

    :cond_2
    return-void
.end method

.method private bindHq()V
    .locals 7

    .line 360
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    const-string v1, "me"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    .line 361
    :goto_0
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->fighter:Lru/stalker/cs/MpHq$FighterPlate;

    iput-object v0, v1, Lru/stalker/cs/MpHq$FighterPlate;->me:Lorg/json/JSONObject;

    .line 362
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->fighter:Lru/stalker/cs/MpHq$FighterPlate;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    const/4 v3, 0x0

    if-nez v2, :cond_1

    move-object v2, v3

    goto :goto_1

    :cond_1
    const-string v4, "myWeek"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    :goto_1
    iput-object v2, v1, Lru/stalker/cs/MpHq$FighterPlate;->week:Lorg/json/JSONObject;

    .line 363
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->fighter:Lru/stalker/cs/MpHq$FighterPlate;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-nez v2, :cond_3

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    move v2, v4

    goto :goto_3

    :cond_3
    :goto_2
    move v2, v5

    :goto_3
    invoke-virtual {v1, v2}, Lru/stalker/cs/MpHq$FighterPlate;->setVisibility(I)V

    .line 364
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->fighter:Lru/stalker/cs/MpHq$FighterPlate;

    invoke-virtual {v1}, Lru/stalker/cs/MpHq$FighterPlate;->invalidate()V

    .line 365
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->topStrip:Lru/stalker/cs/MpHq$TopStrip;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    if-nez v2, :cond_4

    move-object v2, v3

    goto :goto_4

    :cond_4
    const-string v6, "top"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    :goto_4
    iput-object v2, v1, Lru/stalker/cs/MpHq$TopStrip;->top:Lorg/json/JSONArray;

    .line 366
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->topStrip:Lru/stalker/cs/MpHq$TopStrip;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    if-eqz v2, :cond_5

    move v2, v5

    goto :goto_5

    :cond_5
    move v2, v4

    :goto_5
    invoke-virtual {v1, v2}, Lru/stalker/cs/MpHq$TopStrip;->setVisibility(I)V

    .line 367
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->topStrip:Lru/stalker/cs/MpHq$TopStrip;

    invoke-virtual {v1}, Lru/stalker/cs/MpHq$TopStrip;->invalidate()V

    .line 368
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->liveTicker:Lru/stalker/cs/MpHq$LiveTicker;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    if-nez v2, :cond_6

    goto :goto_6

    :cond_6
    const-string v3, "live"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    :goto_6
    iput-object v3, v1, Lru/stalker/cs/MpHq$LiveTicker;->live:Lorg/json/JSONArray;

    .line 369
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->liveTicker:Lru/stalker/cs/MpHq$LiveTicker;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    if-nez v2, :cond_7

    move v2, v5

    goto :goto_7

    :cond_7
    const-string v3, "fighting"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    :goto_7
    iput v2, v1, Lru/stalker/cs/MpHq$LiveTicker;->fighting:I

    .line 370
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->liveTicker:Lru/stalker/cs/MpHq$LiveTicker;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    if-eqz v2, :cond_8

    move v4, v5

    :cond_8
    invoke-virtual {v1, v4}, Lru/stalker/cs/MpHq$LiveTicker;->setVisibility(I)V

    .line 371
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->liveTicker:Lru/stalker/cs/MpHq$LiveTicker;

    invoke-virtual {v1}, Lru/stalker/cs/MpHq$LiveTicker;->invalidate()V

    .line 372
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->top:Lru/stalker/cs/MpLobby$TopBar;

    invoke-virtual {v1, v0}, Lru/stalker/cs/MpLobby$TopBar;->bindRank(Lorg/json/JSONObject;)V

    .line 373
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->showResultOnce()V

    return-void
.end method

.method private bindParty()V
    .locals 7

    .line 1338
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->partyList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 1339
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1340
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->partyList:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lru/stalker/cs/MpLobby;->memberRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1341
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->coop:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-nez v0, :cond_2

    move-object v0, v1

    goto :goto_0

    :cond_2
    const-string v2, "mine"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_4

    .line 1342
    const-string v2, "mode"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cs/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_3

    goto :goto_1

    :cond_3
    const-string v1, "members"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    :cond_4
    :goto_1
    const/4 v0, 0x0

    move v2, v0

    :goto_2
    if-eqz v1, :cond_6

    .line 1343
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_6

    const/4 v3, 0x2

    if-ge v2, v3, :cond_6

    .line 1344
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 1345
    iget-object v4, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v4, :cond_5

    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, p0, Lru/stalker/cs/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3, v0}, Lru/stalker/cs/MpLobby;->memberRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1347
    :cond_6
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_7

    .line 1348
    new-instance v0, Lru/stalker/cs/MpLobby$Plate;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f01081c

    const-string v3, "+  \u041f\u041e\u0417\u0412\u0410\u0422\u042c"

    invoke-direct {v0, v1, v2, v3}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 1349
    iput v1, v0, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    const v1, 0x800003

    .line 1350
    iput v1, v0, Lru/stalker/cs/MpLobby$Plate;->align:I

    const v1, 0x3df5c28f    # 0.12f

    .line 1351
    iput v1, v0, Lru/stalker/cs/MpLobby$Plate;->textLeft:F

    .line 1352
    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda63;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda63;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1353
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42200000    # 40.0f

    invoke-direct {p0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 1354
    invoke-direct {p0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1355
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    :goto_3
    return-void
.end method

.method private bindServer()V
    .locals 4

    .line 415
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->serverText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget v1, p0, Lru/stalker/cs/MpLobby;->ping:I

    if-lez v1, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u041c\u0421"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0415\u0420\u0412\u0415\u0420: \u041f\u0415\u0422\u0415\u0420\u0411\u0423\u0420\u0413"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_1
    return-void
.end method

.method static bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 2

    .line 2311
    sget-object v0, Lru/stalker/cs/MpLobby;->BITMAPS:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    .line 2313
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2314
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object p0

    :cond_1
    return-object v1
.end method

.method private buildCustom(Landroid/widget/LinearLayout;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    .line 635
    iget-object v1, v0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    const/4 v7, 0x0

    if-nez v1, :cond_0

    move-object v1, v7

    goto :goto_0

    :cond_0
    const-string v2, "live"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    :goto_0
    const/4 v8, 0x0

    if-eqz v1, :cond_2

    .line 636
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_2

    .line 637
    const-string v2, "\u0421\u0415\u0419\u0427\u0410\u0421 \u0412 \u0411\u041e\u042e"

    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v2, v8

    .line 638
    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->liveRow(Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 639
    :cond_1
    const-string v1, "\u041e\u0422\u041a\u0420\u042b\u0422\u042b\u0415 \u0411\u041e\u0418"

    invoke-direct {v0, v1}, Lru/stalker/cs/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 641
    :cond_2
    iget-object v1, v0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/cs/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    .line 642
    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cs/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0421\u041e\u0411\u0420\u0410\u0422\u042c \u0411\u041e\u0419 \u00b7 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda56;

    invoke-direct {v2, v0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda56;-><init>(Lru/stalker/cs/MpLobby;)V

    .line 641
    invoke-direct {v0, v1, v2}, Lru/stalker/cs/MpLobby;->action(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 643
    iget-object v1, v0, Lru/stalker/cs/MpLobby;->coop:Lorg/json/JSONObject;

    if-nez v1, :cond_3

    move-object v9, v7

    goto :goto_2

    :cond_3
    const-string v2, "open"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    move-object v9, v1

    :goto_2
    move v1, v8

    move v10, v1

    :goto_3
    if-eqz v9, :cond_8

    .line 645
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v10, v2, :cond_8

    .line 646
    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 647
    const-string v2, "mode"

    if-nez v11, :cond_4

    move-object v3, v7

    goto :goto_4

    :cond_4
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cs/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_4
    if-nez v3, :cond_5

    goto/16 :goto_6

    :cond_5
    add-int/lit8 v12, v1, 0x1

    .line 650
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x1

    add-int/2addr v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 651
    invoke-static {v3}, Lru/stalker/cs/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lru/stalker/cs/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v13, "host"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_6

    const-string v3, ""

    goto :goto_5

    .line 652
    :cond_6
    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v5, "nick"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_5
    const-string v5, "size"

    invoke-virtual {v11, v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "max"

    const/16 v14, 0x8

    invoke-virtual {v11, v5, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda57;

    invoke-direct {v5, v0, v11}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda57;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONObject;)V

    move-object v15, v2

    move-object v2, v1

    move-object v1, v15

    .line 651
    invoke-direct/range {v0 .. v5}, Lru/stalker/cs/MpLobby;->roomRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 653
    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cs/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v2

    if-ltz v2, :cond_7

    .line 654
    instance-of v3, v1, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_7

    .line 655
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 656
    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 657
    move-object v4, v1

    check-cast v4, Landroid/widget/LinearLayout;

    new-instance v5, Lru/stalker/cs/MpHq$RankBadge;

    iget-object v11, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v11, v2}, Lru/stalker/cs/MpHq$RankBadge;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v4, v5, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 659
    :cond_7
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v1, v12

    :goto_6
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_3

    :cond_8
    if-nez v1, :cond_9

    .line 661
    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0442\u044b\u0445 \u0431\u043e\u0451\u0432 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0442 \u2014 \u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u0432\u043e\u0439: \u043e\u043d \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c \u0443 \u0432\u0441\u0435\u0445, \u0438 \u043a \u043d\u0435\u043c\u0443 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0442\u0441\u044f."

    invoke-direct {v0, v1}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_9
    return-void
.end method

.method private buildFriends(Landroid/widget/LinearLayout;)V
    .locals 2

    .line 1144
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda59;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda59;-><init>(Lru/stalker/cs/MpLobby;Landroid/widget/LinearLayout;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private buildGear(Landroid/widget/LinearLayout;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v8, p1

    .line 735
    invoke-direct {v1}, Lru/stalker/cs/MpLobby;->paidItems()Ljava/util/List;

    move-result-object v0

    .line 736
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v9, -0x1

    if-nez v2, :cond_0

    .line 737
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43380000    # 184.0f

    invoke-direct {v1, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v2, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 738
    invoke-direct {v1, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 739
    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby;->showcase(Ljava/util/List;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    :cond_0
    const-string v0, "\u0424\u043e\u0440\u043c\u0443 \u0432\u0438\u0434\u044f\u0442 \u0432\u0441\u0435 \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0438 \u0432 \u0431\u043e\u044e \u043d\u0430\u0441\u043c\u0435\u0440\u0442\u044c \u2014 \u0438 \u0432 \u044d\u043a\u0437\u043e\u0441\u043a\u0435\u043b\u0435\u0442\u0435 \u0442\u043e\u0436\u0435. \u0412 \u043a\u043e\u043c\u0430\u043d\u0434\u043d\u044b\u0445 \u0431\u043e\u044f\u0445 \u043d\u0430 \u0432\u0430\u0441 \u0444\u043e\u0440\u043c\u0430 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043c\u0430\u043d\u0434\u044b."

    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 742
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    .line 743
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 744
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 745
    iget-object v11, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    iget-wide v2, v1, Lru/stalker/cs/MpLobby;->balance:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v3, v1, Lru/stalker/cs/MpLobby;->balance:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    const-string v4, "%,d"

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x2c

    const/16 v4, 0x20

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    goto :goto_0

    :cond_1
    const-string v2, "\u2014"

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0416\u0415\u0422\u041e\u041d\u042b: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    sget-object v15, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v16, 0x3d75c28f    # 0.06f

    const/high16 v13, 0x41500000    # 13.0f

    const v14, -0xd4dcd

    invoke-static/range {v11 .. v16}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    .line 747
    new-instance v3, Lru/stalker/cs/MpLobby$IconDrawable;

    iget-object v4, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v5, -0xd4dcd

    const/high16 v6, 0x41800000    # 16.0f

    const/4 v7, 0x5

    invoke-direct {v3, v4, v7, v5, v6}, Lru/stalker/cs/MpLobby$IconDrawable;-><init>(Landroid/content/Context;IIF)V

    const/4 v11, 0x0

    invoke-virtual {v2, v3, v11, v11, v11}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 748
    invoke-direct {v1, v12}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 749
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v3, v10, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 750
    new-instance v2, Lru/stalker/cs/MpLobby$Plate;

    iget-object v3, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v4, 0x7f01081c

    const-string v5, "\u041f\u041e\u041f\u041e\u041b\u041d\u0418\u0422\u042c"

    invoke-direct {v2, v3, v4, v5}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v3, 0x41300000    # 11.0f

    .line 751
    iput v3, v2, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 752
    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda65;

    invoke-direct {v3, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda65;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v2, v3}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 753
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42f00000    # 120.0f

    invoke-direct {v1, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    const/high16 v5, 0x42080000    # 34.0f

    invoke-direct {v1, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 754
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 755
    invoke-direct {v1, v12}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 756
    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 758
    iget-object v0, v1, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "mp_skin"

    const-string v3, "free_1"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 759
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v2, v10

    .line 760
    :goto_1
    iget-object v3, v1, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 761
    iget-object v3, v1, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_2

    move-object v9, v0

    move v11, v2

    goto :goto_2

    :cond_2
    move-object v4, v0

    .line 763
    new-instance v0, Lru/stalker/cs/MpLobby$SkinCard;

    move v5, v2

    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v6, "id"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "n"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v11, "d"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v14, "p"

    invoke-virtual {v3, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    const-string v12, "t"

    const-string v9, "base"

    invoke-virtual {v3, v12, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    move-object v9, v11

    move v11, v5

    move-object v5, v9

    move-object v9, v4

    move-object v4, v7

    move-object v7, v3

    move-object v3, v6

    move v6, v14

    invoke-direct/range {v0 .. v7}, Lru/stalker/cs/MpLobby$SkinCard;-><init>(Lru/stalker/cs/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 764
    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v2, v11, 0x1

    move-object v0, v9

    const/4 v9, -0x1

    const/4 v11, 0x0

    const/high16 v12, 0x40c00000    # 6.0f

    const/high16 v14, 0x3f800000    # 1.0f

    goto :goto_1

    :cond_3
    move-object v9, v0

    .line 766
    new-instance v0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda66;

    invoke-direct {v0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda66;-><init>()V

    invoke-static {v9, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 768
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/high16 v11, 0x41200000    # 10.0f

    if-nez v0, :cond_4

    .line 769
    const-string v0, "\u0424\u041e\u0420\u041c\u042b \u0417\u0410 \u0416\u0415\u0422\u041e\u041d\u042b"

    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 770
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 771
    invoke-direct {v1, v11}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 772
    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 773
    invoke-direct {v1, v8, v9, v15}, Lru/stalker/cs/MpLobby;->addSkinRows(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_3

    .line 774
    :cond_4
    iget-object v0, v1, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-nez v0, :cond_5

    .line 775
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u043c \u0444\u043e\u0440\u043c\u044b \u0438\u0437 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430\u2026"

    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 777
    :cond_5
    :goto_3
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v12, 0x1

    move v14, v12

    :goto_4
    const/4 v0, 0x6

    if-gt v14, v0, :cond_6

    .line 779
    new-instance v0, Lru/stalker/cs/MpLobby$SkinCard;

    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "free_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0424\u043e\u0440\u043c\u0430 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const-string v7, "free"

    const-string v5, "\u041e\u0431\u044b\u0447\u043d\u0430\u044f \u0444\u043e\u0440\u043c\u0430 \u0431\u043e\u0439\u0446\u0430."

    invoke-direct/range {v0 .. v7}, Lru/stalker/cs/MpLobby$SkinCard;-><init>(Lru/stalker/cs/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    .line 780
    :cond_6
    const-string v0, "\u041e\u0411\u042b\u0427\u041d\u042b\u0415"

    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 781
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 782
    invoke-direct {v1, v11}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 783
    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 784
    invoke-direct {v1, v8, v9, v15}, Lru/stalker/cs/MpLobby;->addSkinRows(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;)V

    .line 786
    const-string v0, "\u041f\u041e\u0420\u0422\u0420\u0415\u0422 \u0412 \u041b\u041e\u0411\u0411\u0418"

    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 787
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 788
    invoke-direct {v1, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 789
    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 791
    iget-object v0, v1, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    const-string v2, "portrait"

    invoke-virtual {v0, v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    move v2, v12

    const/4 v11, 0x0

    :goto_5
    const/16 v3, 0xe6

    if-gt v2, v3, :cond_9

    add-int/lit8 v3, v2, -0x1

    .line 793
    rem-int/lit8 v3, v3, 0xa

    if-nez v3, :cond_7

    .line 794
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 795
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 796
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42580000    # 54.0f

    invoke-direct {v1, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40c00000    # 6.0f

    .line 797
    invoke-direct {v1, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 798
    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v11, v3

    .line 800
    :cond_7
    new-instance v3, Lru/stalker/cs/MpLobby$Portrait;

    iget-object v4, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Lru/stalker/cs/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    .line 801
    iget-object v4, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v4, v2}, Lru/stalker/cs/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v4

    if-ne v2, v0, :cond_8

    move v5, v12

    goto :goto_6

    :cond_8
    move v5, v10

    :goto_6
    invoke-virtual {v3, v4, v5}, Lru/stalker/cs/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 803
    new-instance v4, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda67;

    invoke-direct {v4, v1, v2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda67;-><init>(Lru/stalker/cs/MpLobby;I)V

    invoke-virtual {v3, v4}, Lru/stalker/cs/MpLobby$Portrait;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 804
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    invoke-direct {v4, v10, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v7, 0x40c00000    # 6.0f

    .line 805
    invoke-direct {v1, v7}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 806
    invoke-virtual {v11, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_9
    return-void
.end method

.method private buildHub()V
    .locals 15

    .line 470
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->stage:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    move v1, v0

    .line 472
    :goto_0
    sget-object v2, Lru/stalker/cs/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    array-length v3, v2

    const v4, 0x800003

    if-ge v1, v3, :cond_1

    .line 473
    new-instance v6, Lru/stalker/cs/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    if-nez v1, :cond_0

    const v5, 0x7f010819

    goto :goto_1

    :cond_0
    const v5, 0x7f010818

    :goto_1
    aget-object v2, v2, v1

    sget-object v7, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v2, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v3, v5, v2}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 474
    sget-object v2, Lru/stalker/cs/MpLobby;->TAB_ICONS:[I

    aget v2, v2, v1

    iput v2, v6, Lru/stalker/cs/MpLobby$Plate;->icon:I

    const/high16 v2, 0x41580000    # 13.5f

    .line 475
    iput v2, v6, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 476
    iput v4, v6, Lru/stalker/cs/MpLobby$Plate;->align:I

    const v2, 0x3e99999a    # 0.3f

    .line 477
    iput v2, v6, Lru/stalker/cs/MpLobby$Plate;->textLeft:F

    .line 479
    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda31;

    invoke-direct {v2, p0, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda31;-><init>(Lru/stalker/cs/MpLobby;I)V

    invoke-virtual {v6, v2}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 480
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->menu:[Lru/stalker/cs/MpLobby$Plate;

    aput-object v6, v2, v1

    .line 481
    iget-object v5, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    mul-int/lit8 v2, v1, 0x2c

    add-int/lit8 v2, v2, 0x34

    int-to-float v8, v2

    const/high16 v9, 0x43320000    # 178.0f

    const/high16 v10, 0x42200000    # 40.0f

    const/high16 v7, -0x3f400000    # -6.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 484
    :cond_1
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 485
    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 486
    iput-object v2, p0, Lru/stalker/cs/MpLobby;->fightRight:Landroid/view/View;

    .line 488
    new-instance v0, Lru/stalker/cs/ModelView;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda34;

    invoke-direct {v5, v3}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda34;-><init>(Lru/stalker/cs/MpLobby$Host;)V

    invoke-direct {v0, v1, v5}, Lru/stalker/cs/ModelView;-><init>(Landroid/content/Context;Ljava/util/function/Supplier;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    const/4 v1, 0x1

    .line 489
    iput-boolean v1, v0, Lru/stalker/cs/ModelView;->transparent:Z

    .line 490
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    const/16 v3, 0x1e

    iput v3, v0, Lru/stalker/cs/ModelView;->fps:I

    .line 491
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    const/4 v3, 0x3

    iput v3, v0, Lru/stalker/cs/ModelView;->weapon:I

    .line 492
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    const/high16 v3, 0x41e00000    # 28.0f

    iput v3, v0, Lru/stalker/cs/ModelView;->yaw:F

    iput v3, v0, Lru/stalker/cs/ModelView;->baseYaw:F

    .line 493
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda35;

    invoke-direct {v3, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda35;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cs/ModelView;->setListener(Lru/stalker/cs/ModelView$Listener;)V

    .line 502
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda36;

    invoke-direct {v3, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda36;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cs/ModelView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 503
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    invoke-virtual {v0}, Lru/stalker/cs/ModelView;->supported()Z

    move-result v0

    if-nez v0, :cond_2

    iput-boolean v1, p0, Lru/stalker/cs/MpLobby;->heroFailed:Z

    .line 504
    :cond_2
    iget-object v6, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    const/high16 v9, 0x43a80000    # 336.0f

    const/high16 v10, 0x438f0000    # 286.0f

    const/high16 v7, 0x432c0000    # 172.0f

    const/high16 v8, 0x42200000    # 40.0f

    move-object v5, v2

    invoke-static/range {v5 .. v10}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 505
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 506
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 507
    iget-object v7, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v12, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    move-object v11, v12

    const v12, 0x3e851eb8    # 0.26f

    const-string v8, "\u0422\u0412\u041e\u0419 \u0411\u041e\u0415\u0426"

    const/high16 v9, 0x41180000    # 9.5f

    const v10, -0x655852

    invoke-static/range {v7 .. v12}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 508
    iget-object v8, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    move-object v12, v11

    const v11, -0x17110e

    const v13, 0x3d75c28f    # 0.06f

    const-string v9, ""

    const/high16 v10, 0x41880000    # 17.0f

    invoke-static/range {v8 .. v13}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    move-object v11, v12

    invoke-static {v0}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->heroName:Landroid/widget/TextView;

    const/high16 v3, 0x40800000    # 4.0f

    .line 509
    invoke-direct {p0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, -0x1000000

    const/4 v7, 0x0

    invoke-virtual {v0, v3, v7, v7, v5}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 510
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->heroName:Landroid/widget/TextView;

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 511
    new-instance v0, Lru/stalker/cs/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v5, "\u0421\u041c\u0415\u041d\u0418\u0422\u042c \u0424\u041e\u0420\u041c\u0423  \u203a"

    const v12, 0x7f01081c

    invoke-direct {v0, v3, v12, v5}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v3, 0x41180000    # 9.5f

    .line 512
    iput v3, v0, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 513
    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda37;

    invoke-direct {v3, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda37;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 514
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42ec0000    # 118.0f

    invoke-direct {p0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-direct {p0, v7}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v7

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40400000    # 3.0f

    .line 515
    invoke-direct {p0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 516
    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 517
    iput-object v6, p0, Lru/stalker/cs/MpLobby;->heroBox:Landroid/view/View;

    .line 518
    iget-boolean v0, p0, Lru/stalker/cs/MpLobby;->heroFailed:Z

    const/16 v14, 0x8

    if-eqz v0, :cond_3

    .line 519
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    invoke-virtual {v0, v14}, Lru/stalker/cs/ModelView;->setVisibility(I)V

    .line 520
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_3
    const/high16 v9, 0x43160000    # 150.0f

    const/high16 v10, 0x428c0000    # 70.0f

    const/high16 v7, 0x43400000    # 192.0f

    const/high16 v8, 0x42580000    # 54.0f

    move-object v5, v2

    .line 522
    invoke-static/range {v5 .. v10}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 523
    new-instance v0, Lru/stalker/cs/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v5, 0x7f01081b

    const-string v6, ""

    invoke-direct {v0, v3, v5, v6}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->modeHead:Lru/stalker/cs/MpLobby$Plate;

    const/high16 v3, 0x41880000    # 17.0f

    .line 524
    iput v3, v0, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 525
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->modeHead:Lru/stalker/cs/MpLobby$Plate;

    iput v4, v0, Lru/stalker/cs/MpLobby$Plate;->align:I

    .line 526
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->modeHead:Lru/stalker/cs/MpLobby$Plate;

    const v3, 0x3da3d70a    # 0.08f

    iput v3, v0, Lru/stalker/cs/MpLobby$Plate;->textLeft:F

    .line 527
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->modeHead:Lru/stalker/cs/MpLobby$Plate;

    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda38;

    invoke-direct {v3, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda38;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 528
    iget-object v3, p0, Lru/stalker/cs/MpLobby;->modeHead:Lru/stalker/cs/MpLobby$Plate;

    const/high16 v6, 0x438b0000    # 278.0f

    const/high16 v7, 0x42380000    # 46.0f

    const/high16 v4, 0x44010000    # 516.0f

    const/high16 v5, 0x42680000    # 58.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 529
    new-instance v0, Lru/stalker/cs/MpLobby$MapCard;

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, p0, v3}, Lru/stalker/cs/MpLobby$MapCard;-><init>(Lru/stalker/cs/MpLobby;Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->mapCard:Lru/stalker/cs/MpLobby$MapCard;

    .line 530
    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda39;

    invoke-direct {v3, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda39;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cs/MpLobby$MapCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 531
    iget-object v3, p0, Lru/stalker/cs/MpLobby;->mapCard:Lru/stalker/cs/MpLobby$MapCard;

    const/high16 v6, 0x43930000    # 294.0f

    const/high16 v7, 0x42c00000    # 96.0f

    const/high16 v4, 0x43fa0000    # 500.0f

    const/high16 v5, 0x42dc0000    # 110.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 532
    new-instance v0, Lru/stalker/cs/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v4, "\u0421\u041c\u0415\u041d\u0418\u0422\u042c  \u203a"

    invoke-direct {v0, v3, v12, v4}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->change:Lru/stalker/cs/MpLobby$Plate;

    const/high16 v3, 0x41200000    # 10.0f

    .line 533
    iput v3, v0, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 534
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->change:Lru/stalker/cs/MpLobby$Plate;

    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda40;

    invoke-direct {v3, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda40;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 535
    iget-object v3, p0, Lru/stalker/cs/MpLobby;->change:Lru/stalker/cs/MpLobby$Plate;

    const/high16 v6, 0x42b80000    # 92.0f

    const/high16 v7, 0x41c00000    # 24.0f

    const v4, 0x442d8000    # 694.0f

    const/high16 v5, 0x43300000    # 176.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 536
    new-instance v0, Lru/stalker/cs/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v4, 0x7f010817

    const-string v5, "\u0412 \u0411\u041e\u0419  \u203a"

    invoke-direct {v0, v3, v4, v5}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->go:Lru/stalker/cs/MpLobby$Plate;

    const/high16 v3, 0x42080000    # 34.0f

    .line 537
    iput v3, v0, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 538
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->go:Lru/stalker/cs/MpLobby$Plate;

    const-string v3, "\u0411\u042b\u0421\u0422\u0420\u042b\u0419 \u041f\u041e\u0418\u0421\u041a"

    iput-object v3, v0, Lru/stalker/cs/MpLobby$Plate;->sub:Ljava/lang/String;

    .line 539
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->go:Lru/stalker/cs/MpLobby$Plate;

    iput-boolean v1, v0, Lru/stalker/cs/MpLobby$Plate;->italic:Z

    .line 540
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->go:Lru/stalker/cs/MpLobby$Plate;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda41;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 541
    iget-object v3, p0, Lru/stalker/cs/MpLobby;->go:Lru/stalker/cs/MpLobby$Plate;

    const/high16 v6, 0x43900000    # 288.0f

    const/high16 v7, 0x42a40000    # 82.0f

    const/high16 v4, 0x43fe0000    # 508.0f

    const/high16 v5, 0x435e0000    # 222.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 542
    iget-object v8, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    move-object v12, v11

    const v11, -0x17110e

    const v13, 0x3dcccccd    # 0.1f

    const-string v9, ""

    const/high16 v10, 0x41280000    # 10.5f

    invoke-static/range {v8 .. v13}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->onlineText:Landroid/widget/TextView;

    const v1, 0x800015

    .line 543
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 544
    iget-object v3, p0, Lru/stalker/cs/MpLobby;->onlineText:Landroid/widget/TextView;

    const/high16 v6, 0x43480000    # 200.0f

    const/high16 v7, 0x41900000    # 18.0f

    const v4, 0x44138000    # 590.0f

    const/high16 v5, 0x439b0000    # 310.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 546
    new-instance v0, Lru/stalker/cs/MpHq$TopStrip;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/cs/MpHq$TopStrip;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->topStrip:Lru/stalker/cs/MpHq$TopStrip;

    .line 547
    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda42;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda42;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/cs/MpHq$TopStrip;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 548
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->topStrip:Lru/stalker/cs/MpHq$TopStrip;

    invoke-virtual {v0, v14}, Lru/stalker/cs/MpHq$TopStrip;->setVisibility(I)V

    .line 549
    iget-object v3, p0, Lru/stalker/cs/MpLobby;->topStrip:Lru/stalker/cs/MpHq$TopStrip;

    const/high16 v6, 0x43940000    # 296.0f

    const/high16 v7, 0x42880000    # 68.0f

    const/high16 v4, 0x43440000    # 196.0f

    const/high16 v5, 0x43a30000    # 326.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 550
    new-instance v0, Lru/stalker/cs/MpHq$LiveTicker;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/cs/MpHq$LiveTicker;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->liveTicker:Lru/stalker/cs/MpHq$LiveTicker;

    .line 551
    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda32;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/cs/MpHq$LiveTicker;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 552
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->liveTicker:Lru/stalker/cs/MpHq$LiveTicker;

    invoke-virtual {v0, v14}, Lru/stalker/cs/MpHq$LiveTicker;->setVisibility(I)V

    .line 553
    iget-object v3, p0, Lru/stalker/cs/MpLobby;->liveTicker:Lru/stalker/cs/MpHq$LiveTicker;

    const/high16 v6, 0x43930000    # 294.0f

    const/high16 v7, 0x42500000    # 52.0f

    const/high16 v4, 0x43fa0000    # 500.0f

    const/high16 v5, 0x43a70000    # 334.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 554
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 556
    new-instance v0, Lru/stalker/cs/MpHq$FighterPlate;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/cs/MpHq$FighterPlate;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cs/MpLobby;->fighter:Lru/stalker/cs/MpHq$FighterPlate;

    .line 557
    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda33;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/cs/MpHq$FighterPlate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 558
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->fighter:Lru/stalker/cs/MpHq$FighterPlate;

    invoke-virtual {v0, v14}, Lru/stalker/cs/MpHq$FighterPlate;->setVisibility(I)V

    .line 559
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->fighter:Lru/stalker/cs/MpHq$FighterPlate;

    const/high16 v5, 0x432a0000    # 170.0f

    const/high16 v6, 0x42e80000    # 116.0f

    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v4, 0x438b0000    # 278.0f

    invoke-static/range {v1 .. v6}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 560
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v14}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method private buildModes()V
    .locals 16

    move-object/from16 v1, p0

    .line 1171
    iget-object v0, v1, Lru/stalker/cs/MpLobby;->stage:Landroid/widget/FrameLayout;

    iget-object v2, v1, Lru/stalker/cs/MpLobby;->modes:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1172
    sget-object v0, Lru/stalker/cs/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    array-length v6, v0

    int-to-float v0, v6

    const/high16 v11, 0x43180000    # 152.0f

    mul-float/2addr v0, v11

    add-int/lit8 v2, v6, -0x1

    int-to-float v2, v2

    const/high16 v3, 0x41200000    # 10.0f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    const/high16 v2, 0x44480000    # 800.0f

    sub-float/2addr v2, v0

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v2, v0

    const/high16 v0, 0x40c00000    # 6.0f

    add-float v13, v2, v0

    const/4 v14, 0x0

    move v15, v14

    :goto_0
    const/4 v0, 0x1

    if-ge v15, v6, :cond_0

    .line 1175
    sget-object v2, Lru/stalker/cs/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    aget-object v2, v2, v15

    .line 1176
    new-instance v8, Lru/stalker/cs/MpLobby$ModeCard;

    move-object v3, v2

    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    move-object v4, v3

    aget-object v3, v4, v14

    aget-object v0, v4, v0

    sget-object v5, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    aget-object v4, v4, v14

    invoke-direct {v1, v4}, Lru/stalker/cs/MpLobby;->modeArt(Ljava/lang/String;)I

    move-result v5

    move-object v4, v0

    move-object v0, v8

    invoke-direct/range {v0 .. v5}, Lru/stalker/cs/MpLobby$ModeCard;-><init>(Lru/stalker/cs/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1177
    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda51;

    invoke-direct {v2, v1, v0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda51;-><init>(Lru/stalker/cs/MpLobby;Lru/stalker/cs/MpLobby$ModeCard;)V

    invoke-virtual {v0, v2}, Lru/stalker/cs/MpLobby$ModeCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1182
    iget-object v2, v1, Lru/stalker/cs/MpLobby;->cards:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1183
    iget-object v7, v1, Lru/stalker/cs/MpLobby;->modes:Landroid/widget/FrameLayout;

    int-to-float v2, v15

    const/high16 v3, 0x43220000    # 162.0f

    mul-float/2addr v2, v3

    add-float v9, v13, v2

    const/high16 v10, 0x42580000    # 54.0f

    const/high16 v12, 0x437a0000    # 250.0f

    invoke-static/range {v7 .. v12}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 1185
    :cond_0
    const-string v2, "\u0421\u0412\u041e\u0419 \u0411\u041e\u0419"

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const/16 v3, 0x9

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u041e\u0422\u041a\u0420\u042b\u0422\u042b\u0415 \u0411\u041e\u0418"

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x4

    .line 1186
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u041e\u0422\u0420\u042f\u0414"

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v2, v3, v4}, [[Ljava/lang/String;

    move-result-object v2

    move v3, v14

    :goto_1
    const/4 v4, 0x3

    if-ge v3, v4, :cond_1

    .line 1188
    new-instance v6, Lru/stalker/cs/MpLobby$Plate;

    iget-object v4, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    aget-object v5, v2, v3

    aget-object v5, v5, v14

    const v7, 0x7f01081c

    invoke-direct {v6, v4, v7, v5}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 1189
    aget-object v4, v2, v3

    aget-object v4, v4, v0

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v6, Lru/stalker/cs/MpLobby$Plate;->icon:I

    const/high16 v4, 0x41380000    # 11.5f

    .line 1190
    iput v4, v6, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 1192
    new-instance v4, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda52;

    invoke-direct {v4, v1, v3}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda52;-><init>(Lru/stalker/cs/MpLobby;I)V

    invoke-virtual {v6, v4}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1197
    iget-object v5, v1, Lru/stalker/cs/MpLobby;->modes:Landroid/widget/FrameLayout;

    mul-int/lit16 v4, v3, 0x9e

    add-int/lit8 v4, v4, 0x12

    int-to-float v7, v4

    const/high16 v9, 0x43160000    # 150.0f

    const/high16 v10, 0x42300000    # 44.0f

    const/high16 v8, 0x43a20000    # 324.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1199
    :cond_1
    new-instance v5, Lru/stalker/cs/MpLobby$Plate;

    iget-object v0, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f010816

    const-string v3, "\u041d\u0410\u0419\u0422\u0418 \u0411\u041e\u0419  \u00bb"

    invoke-direct {v5, v0, v2, v3}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v0, 0x41c00000    # 24.0f

    .line 1200
    iput v0, v5, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 1201
    new-instance v0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda53;

    invoke-direct {v0, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda53;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v5, v0}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1202
    iget-object v4, v1, Lru/stalker/cs/MpLobby;->modes:Landroid/widget/FrameLayout;

    const/high16 v8, 0x438d0000    # 282.0f

    const/high16 v9, 0x42800000    # 64.0f

    const/high16 v6, 0x43fd0000    # 506.0f

    const/high16 v7, 0x439c0000    # 312.0f

    invoke-static/range {v4 .. v9}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    return-void
.end method

.method private buildSearch()V
    .locals 21

    move-object/from16 v0, p0

    .line 1262
    iget-object v1, v0, Lru/stalker/cs/MpLobby;->stage:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1263
    iget-object v4, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v9, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    move-object v8, v9

    const v9, 0x3d75c28f    # 0.06f

    const-string v5, "\u0421\u0415\u0422\u0415\u0412\u0410\u042f \u0418\u0413\u0420\u0410"

    const/high16 v6, 0x41b00000    # 22.0f

    const v7, -0x17110e

    invoke-static/range {v4 .. v9}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    move-object v9, v8

    invoke-static {v1}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    .line 1264
    new-instance v1, Lru/stalker/cs/MpLobby$IconDrawable;

    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v4, -0xb04712

    const/high16 v5, 0x41d00000    # 26.0f

    const/16 v6, 0xa

    invoke-direct {v1, v2, v6, v4, v5}, Lru/stalker/cs/MpLobby$IconDrawable;-><init>(Landroid/content/Context;IIF)V

    const/4 v11, 0x0

    invoke-virtual {v3, v1, v11, v11, v11}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1265
    invoke-direct {v0, v1}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 1266
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v6, 0x43960000    # 300.0f

    const/high16 v7, 0x42000000    # 32.0f

    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1267
    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v8, -0xb04712

    const v10, 0x3e4ccccd    # 0.2f

    const-string v6, "\u0411\u041e\u041b\u041e\u0422\u0410 \u0416\u0414\u0423\u0422"

    const/high16 v7, 0x41100000    # 9.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v13

    .line 1268
    iget-object v12, v0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v16, 0x43480000    # 200.0f

    const/high16 v17, 0x41600000    # 14.0f

    const/high16 v14, 0x42580000    # 54.0f

    const/high16 v15, 0x42180000    # 38.0f

    invoke-static/range {v12 .. v17}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1270
    new-instance v2, Lru/stalker/cs/MpLobby$Panel;

    iget-object v1, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v1}, Lru/stalker/cs/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 1271
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 1272
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x41400000    # 12.0f

    .line 1273
    invoke-direct {v0, v13}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v0, v14}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v0, v13}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v0, v14}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1274
    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lru/stalker/cs/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1275
    const-string v3, "\u041e\u0422\u0420\u042f\u0414"

    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1276
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/cs/MpLobby;->partyList:Landroid/widget/LinearLayout;

    .line 1277
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1278
    iget-object v3, v0, Lru/stalker/cs/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1279
    iget-object v1, v0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v5, 0x43560000    # 214.0f

    const/high16 v6, 0x43500000    # 208.0f

    const/high16 v3, 0x41d00000    # 26.0f

    const/high16 v4, 0x42840000    # 66.0f

    invoke-static/range {v1 .. v6}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1281
    new-instance v1, Lru/stalker/cs/MpLobby$Radar;

    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/cs/MpLobby$Radar;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lru/stalker/cs/MpLobby;->radar:Lru/stalker/cs/MpLobby$Radar;

    .line 1282
    iget-object v15, v0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v19, 0x436c0000    # 236.0f

    const/high16 v20, 0x436c0000    # 236.0f

    const/high16 v17, 0x438d0000    # 282.0f

    const/high16 v18, 0x42280000    # 42.0f

    move-object/from16 v16, v1

    invoke-static/range {v15 .. v20}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1283
    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v8, -0x17110e

    const v10, 0x3d23d70a    # 0.04f

    const-string v6, "\u041f\u041e\u0418\u0421\u041a \u0411\u041e\u042f"

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    const/16 v2, 0x11

    .line 1284
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1285
    iget-object v3, v0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    const/high16 v7, 0x433c0000    # 188.0f

    const/high16 v8, 0x41d00000    # 26.0f

    const/high16 v5, 0x43990000    # 306.0f

    const/high16 v6, 0x430c0000    # 140.0f

    invoke-static/range {v3 .. v8}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1286
    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v8, -0x752901

    const-string v6, "00:00"

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cs/MpLobby;->searchTime:Landroid/widget/TextView;

    .line 1287
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1288
    iget-object v3, v0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lru/stalker/cs/MpLobby;->searchTime:Landroid/widget/TextView;

    const/high16 v7, 0x430c0000    # 140.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/high16 v5, 0x43a50000    # 330.0f

    const/high16 v6, 0x43280000    # 168.0f

    invoke-static/range {v3 .. v8}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1290
    new-instance v1, Lru/stalker/cs/MpLobby$Panel;

    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/cs/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 1291
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1292
    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1293
    invoke-direct {v0, v13}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v0, v14}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v0, v13}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v0, v14}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1294
    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lru/stalker/cs/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1295
    const-string v3, "\u0420\u0415\u0416\u0418\u041c\u042b"

    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1296
    iget-object v3, v0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "mp_checked"

    invoke-interface {v3, v4, v11}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 1297
    sget-object v4, Lru/stalker/cs/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/4 v8, -0x1

    if-ge v7, v5, :cond_1

    aget-object v9, v4, v7

    .line 1298
    new-instance v10, Lru/stalker/cs/MpLobby$CheckRow;

    iget-object v12, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    aget-object v13, v9, v6

    invoke-static {v13}, Lru/stalker/cs/MpLobby;->shortName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v10, v12, v13, v15}, Lru/stalker/cs/MpLobby$CheckRow;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    if-nez v3, :cond_0

    .line 1299
    aget-object v9, v9, v6

    iget-object v12, v0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    goto :goto_1

    :cond_0
    aget-object v9, v9, v6

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    :goto_1
    iput-boolean v9, v10, Lru/stalker/cs/MpLobby$CheckRow;->on:Z

    .line 1300
    new-instance v9, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda8;

    invoke-direct {v9, v0, v10}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda8;-><init>(Lru/stalker/cs/MpLobby;Lru/stalker/cs/MpLobby$CheckRow;)V

    invoke-virtual {v10, v9}, Lru/stalker/cs/MpLobby$CheckRow;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1306
    iget-object v9, v0, Lru/stalker/cs/MpLobby;->checks:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1307
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x41f00000    # 30.0f

    invoke-direct {v0, v12}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v12

    invoke-direct {v9, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 1309
    :cond_1
    iget-object v15, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v19, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v20, 0x3d75c28f    # 0.06f

    const-string v16, "\u0421\u0415\u0420\u0412\u0415\u0420: \u041f\u0415\u0422\u0415\u0420\u0411\u0423\u0420\u0413"

    const/high16 v17, 0x41200000    # 10.0f

    const v18, -0xb3269c

    invoke-static/range {v15 .. v20}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/cs/MpLobby;->serverText:Landroid/widget/TextView;

    .line 1310
    new-instance v4, Lru/stalker/cs/MpLobby$IconDrawable;

    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v6, -0xb3269c

    const/high16 v7, 0x41600000    # 14.0f

    const/16 v9, 0xb

    invoke-direct {v4, v5, v9, v6, v7}, Lru/stalker/cs/MpLobby$IconDrawable;-><init>(Landroid/content/Context;IIF)V

    invoke-virtual {v3, v4, v11, v11, v11}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1311
    iget-object v3, v0, Lru/stalker/cs/MpLobby;->serverText:Landroid/widget/TextView;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 1312
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1313
    invoke-direct {v0, v14}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1314
    iget-object v4, v0, Lru/stalker/cs/MpLobby;->serverText:Landroid/widget/TextView;

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1315
    iget-object v15, v0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v19, 0x43560000    # 214.0f

    const/high16 v20, 0x43440000    # 196.0f

    const/high16 v17, 0x440c0000    # 560.0f

    const/high16 v18, 0x42980000    # 76.0f

    move-object/from16 v16, v1

    invoke-static/range {v15 .. v20}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1317
    new-instance v3, Lru/stalker/cs/MpLobby$Plate;

    iget-object v1, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f010815

    const-string v4, "\u041e\u0422\u041c\u0415\u041d\u0410"

    invoke-direct {v3, v1, v2, v4}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 1318
    iput v1, v3, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 1319
    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda9;

    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda9;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v3, v1}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1320
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v6, 0x43500000    # 208.0f

    const/high16 v7, 0x42580000    # 54.0f

    const/high16 v4, 0x43940000    # 296.0f

    const/high16 v5, 0x43960000    # 300.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    return-void
.end method

.method private buildTab(I)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 595
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->tabScroll:Landroid/widget/ScrollView;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget v4, v0, Lru/stalker/cs/MpLobby;->builtTab:I

    if-ne v4, v1, :cond_0

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v3

    .line 596
    :goto_0
    iput v1, v0, Lru/stalker/cs/MpLobby;->builtTab:I

    .line 597
    invoke-direct/range {p0 .. p1}, Lru/stalker/cs/MpLobby;->tabKey(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/cs/MpLobby;->builtKey:Ljava/lang/String;

    .line 598
    iget-object v4, v0, Lru/stalker/cs/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 599
    new-instance v6, Lru/stalker/cs/MpLobby$Panel;

    iget-object v4, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v6, v4}, Lru/stalker/cs/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 600
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 601
    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41900000    # 18.0f

    .line 602
    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v9

    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v0, v8}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v8

    invoke-virtual {v4, v7, v9, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 603
    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v6, v4, v5}, Lru/stalker/cs/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 604
    iget-object v5, v0, Lru/stalker/cs/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    const v9, 0x44138000    # 590.0f

    const/high16 v10, 0x43960000    # 300.0f

    const/high16 v7, 0x43440000    # 196.0f

    const/high16 v8, 0x42500000    # 52.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 605
    iget-object v12, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v5, Lru/stalker/cs/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    aget-object v5, v5, v1

    sget-object v6, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    sget-object v16, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v17, 0x3df5c28f    # 0.12f

    const/high16 v14, 0x41900000    # 18.0f

    const v15, -0x17110e

    invoke-static/range {v12 .. v17}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v5

    .line 606
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 607
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 608
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 609
    new-instance v6, Landroid/widget/ScrollView;

    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 610
    invoke-virtual {v6, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 612
    invoke-virtual {v6, v11}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v7, 0x42080000    # 34.0f

    .line 613
    invoke-direct {v0, v7}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 614
    invoke-virtual {v6, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 615
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 616
    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 617
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 618
    iput-object v6, v0, Lru/stalker/cs/MpLobby;->tabScroll:Landroid/widget/ScrollView;

    if-lez v2, :cond_1

    .line 619
    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda4;

    invoke-direct {v3, v6, v2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda4;-><init>(Landroid/widget/ScrollView;I)V

    invoke-virtual {v6, v3}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 620
    :cond_1
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v2, :cond_2

    .line 621
    const-string v1, "\u0427\u0442\u043e\u0431\u044b \u0441\u0440\u0430\u0436\u0430\u0442\u044c\u0441\u044f \u0432 \u0441\u0435\u0442\u0438, \u0437\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u2014 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043e\u0431\u0449\u0438\u0439 \u0441 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u043c\u0438\u00bb: \u043d\u0438\u043a, \u043f\u043e\u0440\u0442\u0440\u0435\u0442 \u0438 \u0443\u0440\u043e\u0432\u0435\u043d\u044c."

    invoke-direct {v0, v1}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 622
    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda5;-><init>(Lru/stalker/cs/MpLobby;)V

    const-string v2, "\u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    invoke-direct {v0, v2, v1}, Lru/stalker/cs/MpLobby;->action(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_2
    if-eq v1, v11, :cond_6

    const/4 v2, 0x2

    if-eq v1, v2, :cond_5

    const/4 v2, 0x3

    if-eq v1, v2, :cond_4

    const/4 v2, 0x4

    if-eq v1, v2, :cond_3

    return-void

    .line 629
    :cond_3
    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->buildFriends(Landroid/widget/LinearLayout;)V

    return-void

    .line 628
    :cond_4
    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->buildGear(Landroid/widget/LinearLayout;)V

    return-void

    .line 627
    :cond_5
    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->buildTop(Landroid/widget/LinearLayout;)V

    return-void

    .line 626
    :cond_6
    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->buildCustom(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private buildTop(Landroid/widget/LinearLayout;)V
    .locals 11

    .line 670
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 671
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v2, v1

    :goto_0
    const/4 v3, 0x2

    const/high16 v4, 0x41f00000    # 30.0f

    if-ge v2, v3, :cond_3

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    goto :goto_1

    :cond_0
    move v3, v1

    .line 674
    :goto_1
    new-instance v5, Lru/stalker/cs/MpLobby$Plate;

    iget-object v6, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    iget-boolean v7, p0, Lru/stalker/cs/MpLobby;->topAll:Z

    if-ne v3, v7, :cond_1

    const v7, 0x7f010819

    goto :goto_2

    :cond_1
    const v7, 0x7f01081c

    :goto_2
    if-eqz v3, :cond_2

    const-string v8, "\u0412\u0421\u0401 \u0412\u0420\u0415\u041c\u042f"

    goto :goto_3

    :cond_2
    const-string v8, "\u042d\u0422\u0410 \u041d\u0415\u0414\u0415\u041b\u042f"

    :goto_3
    invoke-direct {v5, v6, v7, v8}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v6, 0x41380000    # 11.5f

    .line 675
    iput v6, v5, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 676
    new-instance v6, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda21;

    invoke-direct {v6, p0, v3}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda21;-><init>(Lru/stalker/cs/MpLobby;Z)V

    invoke-virtual {v5, v6}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 677
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42f80000    # 124.0f

    invoke-direct {p0, v6}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    invoke-direct {p0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 678
    invoke-direct {p0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 679
    invoke-virtual {v0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 681
    :cond_3
    iget-object v5, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v9, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v10, 0x3d75c28f    # 0.06f

    const-string v6, "\u0423\u0411\u0418\u0419\u0421\u0422\u0412\u041e +10 \u00b7 \u041f\u041e\u0411\u0415\u0414\u0410 +50 \u00b7 \u041f\u0415\u0420\u0412\u0410\u042f \u041f\u041e\u0411\u0415\u0414\u0410 \u0414\u041d\u042f +100 \u041e\u041f\u042b\u0422\u0410"

    const/high16 v7, 0x41100000    # 9.0f

    const v8, -0x655852

    invoke-static/range {v5 .. v10}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    const v3, 0x800015

    .line 682
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 683
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 684
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 685
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda22;-><init>(Lru/stalker/cs/MpLobby;Landroid/widget/LinearLayout;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private buySkin(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 10

    .line 1081
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cs/MpLobby$Host;->shopDir()Ljava/io/File;

    move-result-object v6

    .line 1082
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/cs/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 1083
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043f\u043e\u043a\u0443\u043f\u043a\u0430 \u0444\u043e\u0440\u043c\u044b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0437\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1084
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda0;

    move-object v2, p0

    move-object v4, p1

    move-object v8, p2

    move v5, p3

    move-object v7, p4

    move-object v9, p5

    invoke-direct/range {v1 .. v9}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cs/MpLobby;Ljava/lang/String;Ljava/lang/String;ILjava/io/File;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private cancelSearch(Z)V
    .locals 4

    .line 1645
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1646
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ", \u0440\u0430\u0441\u043f\u0443\u0441\u043a\u0430\u044e \u0441\u0432\u043e\u0439 \u0431\u043e\u0439 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u043f\u043e\u0438\u0441\u043a \u043e\u0442\u043c\u0435\u043d\u0451\u043d"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1647
    const-string v1, "\u043e\u0442\u043c\u0435\u043d\u0430 \u043f\u043e\u0438\u0441\u043a\u0430"

    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->flushLog(Ljava/lang/String;)V

    .line 1648
    iget v1, p0, Lru/stalker/cs/MpLobby;->searchSeq:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lru/stalker/cs/MpLobby;->searchSeq:I

    .line 1649
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->stopSearchUi()V

    if-eqz v0, :cond_1

    .line 1650
    const-string v1, "leave"

    const-string v2, "room"

    const-string v3, "action"

    filled-new-array {v3, v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda54;

    invoke-direct {v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda54;-><init>()V

    invoke-direct {p0, v0, v1}, Lru/stalker/cs/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/cs/MpLobby$Done;)V

    :cond_1
    const/4 v0, 0x0

    .line 1651
    iput-object v0, p0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1652
    iput-boolean v0, p0, Lru/stalker/cs/MpLobby;->queued:Z

    if-eqz p1, :cond_2

    .line 1653
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->show(Landroid/widget/FrameLayout;)V

    :cond_2
    return-void
.end method

.method private checked()Ljava/util/Set;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1332
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1333
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->checks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cs/MpLobby$CheckRow;

    iget-boolean v3, v2, Lru/stalker/cs/MpLobby$CheckRow;->on:Z

    if-eqz v3, :cond_0

    iget-object v2, v2, Lru/stalker/cs/MpLobby$CheckRow;->type:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private close3D()V
    .locals 2

    .line 1058
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->skin3d:Lru/stalker/cs/SkinView3D;

    if-nez v0, :cond_0

    return-void

    .line 1059
    :cond_0
    invoke-virtual {v0}, Lru/stalker/cs/SkinView3D;->release()V

    .line 1060
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->skin3d:Lru/stalker/cs/SkinView3D;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 1061
    iput-object v0, p0, Lru/stalker/cs/MpLobby;->skin3d:Lru/stalker/cs/SkinView3D;

    .line 1062
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Lru/stalker/cs/ModelView;->setPaused(Z)V

    .line 1063
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Lru/stalker/cs/ModelView;->setPaused(Z)V

    .line 1064
    :cond_2
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->refreshHero()V

    return-void
.end method

.method private closeCard()V
    .locals 2

    .line 1856
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 1857
    :cond_0
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 1858
    iput-object v0, p0, Lru/stalker/cs/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    return-void
.end method

.method private createAndQueue(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 11

    .line 1534
    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->have(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    const-string v0, " (\u043a\u0430\u0440\u0442\u0443 \u043d\u0443\u0436\u043d\u043e \u0441\u043a\u0430\u0447\u0430\u0442\u044c)"

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0441\u0431\u043e\u0440 \u0431\u043e\u044f \u0432 \u043e\u0447\u0435\u0440\u0435\u0434\u044c "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 1535
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v3, "action"

    const-string v4, "create"

    const-string v5, "open"

    const-string v7, "mode"

    const-string v9, "proto"

    filled-new-array/range {v3 .. v10}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0, p3, p1, p2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda13;-><init>(Lru/stalker/cs/MpLobby;ILjava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lru/stalker/cs/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/cs/MpLobby$Done;)V

    return-void
.end method

.method private downloadThen(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 1625
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    .line 1626
    iget-boolean v1, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    const-string v2, "\u043a\u0430\u0440\u0442\u0430 "

    if-eqz v1, :cond_0

    const-string v1, "mp"

    iget-object v3, v0, Lru/stalker/cs/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ": \u0437\u0430\u043d\u044f\u0442\u0430 \u0434\u0440\u0443\u0433\u043e\u0439 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u043e\u0439"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    const-string p1, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0438\u0434\u0451\u0442 \u0434\u0440\u0443\u0433\u0430\u044f \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u2014 \u0434\u043e\u0436\u0434\u0438\u0442\u0435\u0441\u044c \u0435\u0451 \u043e\u043a\u043e\u043d\u0447\u0430\u043d\u0438\u044f"

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->stopSearchUi()V

    return-void

    .line 1627
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u044e"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1628
    iget-boolean v0, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lru/stalker/cs/MpLobby$Host;->startMpDownload(Ljava/util/List;)V

    .line 1629
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    invoke-static {p1}, Lru/stalker/cs/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041a\u0410\u0420\u0422\u0410 \u00ab"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u00bb"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1630
    new-instance v0, Lru/stalker/cs/MpLobby$4;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/cs/MpLobby$4;-><init>(Lru/stalker/cs/MpLobby;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1641
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private fillCard(Lru/stalker/cs/MpLobby$Panel;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 32

    move-object/from16 v1, p0

    move-object/from16 v5, p2

    move-object/from16 v7, p3

    .line 1862
    invoke-virtual/range {p1 .. p1}, Lru/stalker/cs/MpLobby$Panel;->removeAllViews()V

    if-nez v5, :cond_0

    goto/16 :goto_17

    .line 1864
    :cond_0
    const-string v0, "mp"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 1865
    const-string v11, "points"

    if-nez v8, :cond_1

    const-wide/16 v12, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    move-wide v12, v2

    .line 1866
    :goto_0
    invoke-static {v12, v13}, Lru/stalker/cs/MpHq;->rankOf(J)I

    move-result v3

    invoke-static {v3}, Lru/stalker/cs/MpHq;->rankColor(I)I

    move-result v4

    .line 1868
    const-string v0, "skin"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    const/4 v14, 0x0

    if-eqz v2, :cond_2

    move-object v0, v14

    goto :goto_1

    :cond_2
    invoke-virtual {v5, v0, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    if-nez v0, :cond_3

    const/4 v0, 0x0

    goto :goto_2

    .line 1869
    :cond_3
    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "cs__skin_"

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v6, "drawable"

    const-string v9, "ru.stalker.soc"

    invoke-virtual {v2, v0, v6, v9}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    :goto_2
    if-eqz v0, :cond_4

    .line 1872
    :try_start_0
    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-static {v2, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :catchall_0
    :cond_4
    move-object v0, v14

    .line 1875
    :goto_3
    new-instance v17, Lru/stalker/cs/MpLobby$6;

    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    move v6, v3

    move v3, v4

    move-object v4, v0

    move-object/from16 v0, v17

    invoke-direct/range {v0 .. v6}, Lru/stalker/cs/MpLobby$6;-><init>(Lru/stalker/cs/MpLobby;Landroid/content/Context;ILandroid/graphics/Bitmap;Lorg/json/JSONObject;I)V

    move v4, v3

    move v3, v6

    const/high16 v20, 0x43280000    # 168.0f

    const/high16 v21, 0x43980000    # 304.0f

    const/high16 v18, 0x41400000    # 12.0f

    const/high16 v19, 0x41600000    # 14.0f

    move-object/from16 v16, p1

    .line 1890
    invoke-static/range {v16 .. v21}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1891
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 1892
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v26, 0x43ba0000    # 372.0f

    const/high16 v27, 0x439c0000    # 312.0f

    const/high16 v24, 0x43420000    # 194.0f

    const/high16 v25, 0x41400000    # 12.0f

    move-object/from16 v22, p1

    move-object/from16 v23, v0

    .line 1893
    invoke-static/range {v22 .. v27}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    move-object/from16 v10, v23

    .line 1894
    const-string v0, "clan"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1895
    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v22, ""

    if-eqz v0, :cond_5

    const-string v6, "tag"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v14, "["

    invoke-direct {v6, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "] "

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_5
    move-object/from16 v0, v22

    :goto_4
    const-string v6, "nick"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v14, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    const v14, -0x17110e

    .line 1896
    invoke-static {v5, v14}, Lru/stalker/cs/HubViews;->nickColor(Lorg/json/JSONObject;I)I

    move-result v19

    sget-object v28, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v21, 0x3d4ccccd    # 0.05f

    const/high16 v18, 0x41b00000    # 22.0f

    move-object/from16 v16, v2

    move-object/from16 v20, v28

    .line 1895
    invoke-static/range {v16 .. v21}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    .line 1897
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1898
    invoke-static {v5}, Lru/stalker/cs/HubViews;->titleOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    .line 1899
    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v6, "  \u00b7  "

    if-eqz v0, :cond_6

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_5

    :cond_6
    move-object/from16 v0, v22

    :goto_5
    const-string v14, "online"

    invoke-virtual {v5, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v16

    if-eqz v16, :cond_7

    const-string v16, "\u0412 \u0421\u0415\u0422\u0418"

    goto :goto_6

    :cond_7
    const-string v16, "\u041d\u0415 \u0412 \u0421\u0415\u0422\u0418"

    :goto_6
    move-object/from16 v9, v16

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v25

    .line 1900
    invoke-virtual {v5, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_8

    const v0, -0xb3269c

    goto :goto_7

    :cond_8
    const v0, -0x655852

    :goto_7
    move/from16 v27, v0

    const v29, 0x3da3d70a    # 0.08f

    const/high16 v26, 0x41200000    # 10.0f

    move-object/from16 v24, v2

    .line 1899
    invoke-static/range {v24 .. v29}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1902
    new-instance v0, Lru/stalker/cs/MpLobby$7;

    iget-object v2, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    move-object v9, v6

    move-wide v5, v12

    invoke-direct/range {v0 .. v6}, Lru/stalker/cs/MpLobby$7;-><init>(Lru/stalker/cs/MpLobby;Landroid/content/Context;IIJ)V

    .line 1925
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42680000    # 58.0f

    invoke-direct {v1, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 1926
    invoke-direct {v1, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1927
    invoke-virtual {v10, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v7, :cond_9

    const/4 v0, 0x0

    goto :goto_8

    .line 1929
    :cond_9
    const-string v0, "week"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_8
    if-nez v8, :cond_a

    const/4 v2, 0x0

    goto :goto_9

    .line 1931
    :cond_a
    const-string v2, "matches"

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    :goto_9
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v5, "\u0411\u041e\u0401\u0412"

    filled-new-array {v5, v2}, [Ljava/lang/String;

    move-result-object v24

    if-nez v8, :cond_b

    const/4 v2, 0x0

    goto :goto_a

    :cond_b
    const-string v2, "wins"

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    :goto_a
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v5, "\u041f\u041e\u0411\u0415\u0414"

    filled-new-array {v5, v2}, [Ljava/lang/String;

    move-result-object v25

    .line 1932
    const-string v2, "kills"

    if-nez v8, :cond_c

    const-wide/16 v5, 0x0

    goto :goto_b

    :cond_c
    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    :goto_b
    invoke-static {v5, v6}, Lru/stalker/cs/MpHq;->num(J)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u0423\u0411\u0418\u0419\u0421\u0422\u0412"

    filled-new-array {v6, v5}, [Ljava/lang/String;

    move-result-object v26

    if-nez v8, :cond_d

    const-wide/16 v5, 0x0

    goto :goto_c

    :cond_d
    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    :goto_c
    const-string v12, "deaths"

    if-nez v8, :cond_e

    const-wide/16 v13, 0x0

    goto :goto_d

    :cond_e
    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v13

    :goto_d
    invoke-static {v5, v6, v13, v14}, Lru/stalker/cs/MpHq;->kd(JJ)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u0423/\u0421"

    filled-new-array {v6, v5}, [Ljava/lang/String;

    move-result-object v27

    if-nez v7, :cond_f

    .line 1933
    const-string v5, "\u2014"

    goto :goto_e

    :cond_f
    const-string v5, "bestStreak"

    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    :goto_e
    const-string v6, "\u0421\u0415\u0420\u0418\u042f"

    filled-new-array {v6, v5}, [Ljava/lang/String;

    move-result-object v28

    if-nez v0, :cond_10

    const-string v0, "0"

    goto :goto_f

    :cond_10
    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Lru/stalker/cs/MpHq;->num(J)Ljava/lang/String;

    move-result-object v0

    :goto_f
    const-string v5, "\u041d\u0415\u0414\u0415\u041b\u042f"

    filled-new-array {v5, v0}, [Ljava/lang/String;

    move-result-object v29

    filled-new-array/range {v24 .. v29}, [[Ljava/lang/String;

    move-result-object v0

    .line 1934
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 1935
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v6, 0x0

    :goto_10
    const/4 v8, -0x2

    const/4 v13, 0x6

    if-ge v6, v13, :cond_11

    .line 1936
    aget-object v13, v0, v6

    .line 1937
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v15, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v14, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x1

    .line 1938
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1939
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    move/from16 v17, v15

    .line 1940
    invoke-direct {v1}, Lru/stalker/cs/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v15, 0x40800000    # 4.0f

    .line 1941
    invoke-direct {v1, v15}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v1, v15}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    const/4 v15, 0x0

    invoke-virtual {v14, v15, v3, v15, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1942
    iget-object v3, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    aget-object v25, v13, v17

    sget-object v28, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v29, 0x3ca3d70a    # 0.02f

    const/high16 v26, 0x41700000    # 15.0f

    const v27, -0x17110e

    move-object/from16 v24, v3

    invoke-static/range {v24 .. v29}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x11

    .line 1943
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1944
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1945
    iget-object v3, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const/4 v15, 0x0

    aget-object v27, v13, v15

    const v29, -0x655852

    const v31, 0x3dcccccd    # 0.1f

    move-object/from16 v30, v28

    const/high16 v28, 0x41080000    # 8.5f

    move-object/from16 v26, v3

    invoke-static/range {v26 .. v31}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    .line 1946
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1947
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1948
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v15, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40800000    # 4.0f

    .line 1949
    invoke-direct {v1, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1950
    invoke-virtual {v5, v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v6, 0x1

    const/high16 v3, 0x41000000    # 8.0f

    const/4 v4, -0x1

    goto/16 :goto_10

    .line 1952
    :cond_11
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v0, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 1953
    invoke-direct {v1, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1954
    invoke-virtual {v10, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v7, :cond_12

    const/4 v14, 0x0

    goto :goto_11

    .line 1956
    :cond_12
    const-string v0, "last"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    .line 1957
    :goto_11
    iget-object v0, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v27, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v28, 0x3e0f5c29    # 0.14f

    const-string v24, "\u041f\u041e\u0421\u041b\u0415\u0414\u041d\u0418\u0415 \u0411\u041e\u0418"

    const/high16 v25, 0x41200000    # 10.0f

    const v26, -0x401b09

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v28}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v3, 0x41000000    # 8.0f

    .line 1958
    invoke-direct {v1, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v1, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    const/4 v15, 0x0

    invoke-virtual {v0, v15, v3, v15, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1959
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v7, :cond_13

    .line 1960
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e\u2026"

    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_12

    :cond_13
    if-eqz v14, :cond_14

    .line 1961
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_15

    :cond_14
    const-string v0, "\u0411\u043e\u0451\u0432 \u043f\u043e\u043a\u0430 \u043d\u0435 \u0431\u044b\u043b\u043e."

    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_15
    :goto_12
    const/4 v6, 0x0

    :goto_13
    if-eqz v14, :cond_1a

    .line 1962
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v6, v0, :cond_1a

    const/4 v0, 0x4

    if-ge v6, v0, :cond_1a

    .line 1963
    invoke-virtual {v14, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 1964
    const-string v3, "won"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_16

    const-string v5, "\u041f\u041e\u0411\u0415\u0414\u0410"

    goto :goto_14

    :cond_16
    const-string v5, "ended"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_17

    const-string v5, "place"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u041c\u0415\u0421\u0422\u041e"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_14

    :cond_17
    const-string v5, "\u0412\u042b\u0428\u0415\u041b"

    .line 1965
    :goto_14
    new-instance v7, Landroid/text/SpannableStringBuilder;

    invoke-direct {v7}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 1966
    invoke-virtual {v7, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1967
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_18

    sget-object v3, Lru/stalker/cs/MpHq;->MEDALS:[I

    const/4 v15, 0x0

    aget v3, v3, v15

    goto :goto_15

    :cond_18
    const/4 v15, 0x0

    const v3, -0x17110e

    :goto_15
    invoke-direct {v5, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v7}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    invoke-virtual {v7, v5, v15, v3, v15}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1968
    invoke-virtual {v7, v9}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    const-string v5, "mapName"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v8, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    const-string v5, " \u00b7 "

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    const-string v5, "modeName"

    .line 1969
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v8, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    const-string v5, "/"

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    .line 1970
    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_19

    invoke-virtual {v0, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "  \u00b7  +"

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_16

    :cond_19
    move-object/from16 v0, v22

    :goto_16
    invoke-virtual {v3, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1971
    iget-object v0, v1, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v27, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v28, 0x3cf5c28f    # 0.03f

    const-string v24, ""

    const/high16 v25, 0x41280000    # 10.5f

    const v26, -0x655852

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v28}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    .line 1972
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1973
    invoke-direct {v1, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v1, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    const/4 v15, 0x0

    invoke-virtual {v0, v15, v3, v15, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1974
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_13

    :cond_1a
    :goto_17
    return-void
.end method

.method private findStep(ILjava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1411
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda29;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda29;-><init>(Lru/stalker/cs/MpLobby;ILjava/util/Set;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static fit(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 4

    const/4 v0, 0x1

    .line 2074
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2075
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2076
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v1

    invoke-virtual {p0}, Landroid/widget/TextView;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->scaledDensity:F

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    const/16 v2, 0x8

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const/4 v2, 0x7

    const/4 v3, 0x2

    .line 2077
    invoke-virtual {p0, v2, v1, v0, v3}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    return-object p0
.end method

.method private flushLog(Ljava/lang/String;)V
    .locals 14

    .line 1672
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    return-void

    .line 1674
    :cond_0
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->log:Ljava/lang/StringBuilder;

    monitor-enter v1

    .line 1675
    :try_start_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_1

    monitor-exit v1

    return-void

    .line 1676
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1677
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->log:Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1678
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1679
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 1681
    :try_start_1
    const-string v0, "model"

    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v3, Landroid/os/Build;->MODEL:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1682
    const-string v0, "android"

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1683
    const-string v0, "soc"

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1f

    if-lt v1, v3, :cond_2

    sget-object v1, Landroid/os/Build;->SOC_MODEL:Ljava/lang/String;

    goto :goto_0

    :cond_2
    sget-object v1, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    :goto_0
    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1685
    :catch_0
    const-string v0, ""

    .line 1686
    :try_start_2
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v0, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-object v9, v0

    .line 1687
    const-string v2, "session"

    iget-object v3, p0, Lru/stalker/cs/MpLobby;->session:Ljava/lang/String;

    const-string v4, "seq"

    iget v0, p0, Lru/stalker/cs/MpLobby;->logSeq:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lru/stalker/cs/MpLobby;->logSeq:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "reason"

    const-string v8, "launcher"

    const-string v10, "device"

    const-string v12, "events"

    move-object v7, p1

    filled-new-array/range {v2 .. v13}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1688
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda19;

    invoke-direct {v1, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda19;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 1678
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private freeItems()Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/cs/SkinView3D$Item;",
            ">;"
        }
    .end annotation

    .line 893
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x6

    if-gt v1, v2, :cond_0

    .line 894
    new-instance v3, Lru/stalker/cs/SkinView3D$Item;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "free_"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "\u0424\u043e\u0440\u043c\u0430 "

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const-string v8, "free"

    const-string v6, "\u041e\u0431\u044b\u0447\u043d\u0430\u044f \u0444\u043e\u0440\u043c\u0430 \u0431\u043e\u0439\u0446\u0430."

    invoke-direct/range {v3 .. v8}, Lru/stalker/cs/SkinView3D$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private have(Ljava/lang/String;)Z
    .locals 1

    .line 447
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cs/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/cs/GameFiles;->dmMapExists(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private header(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 6

    .line 1754
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v4, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3dcccccd    # 0.1f

    const/high16 v2, 0x41800000    # 16.0f

    const v3, -0x17110e

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p1

    .line 1755
    new-instance v0, Lru/stalker/cs/MpLobby$Bar;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/cs/MpLobby$Bar;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x40c00000    # 6.0f

    .line 1756
    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const/high16 v0, 0x40800000    # 4.0f

    .line 1757
    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private hubBg()I
    .locals 1

    .line 1716
    iget-boolean v0, p0, Lru/stalker/cs/MpLobby;->heroFailed:Z

    if-eqz v0, :cond_0

    const v0, 0x7f010813

    return v0

    :cond_0
    const v0, 0x7f010814

    return v0
.end method

.method private joinAndStart(Lorg/json/JSONObject;I)V
    .locals 5

    .line 1519
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "mode"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0432\u0445\u043e\u0434 \u0432 \u0431\u043e\u0439 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1520
    const-string v1, "room"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "action"

    const-string v2, "join"

    filled-new-array {v0, v2, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    new-instance v0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0, p2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda28;-><init>(Lru/stalker/cs/MpLobby;I)V

    invoke-direct {p0, p1, v0}, Lru/stalker/cs/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/cs/MpLobby$Done;)V

    return-void
.end method

.method static synthetic lambda$buildGear$30(Lru/stalker/cs/MpLobby$SkinCard;Lru/stalker/cs/MpLobby$SkinCard;)I
    .locals 2

    .line 766
    iget-object v0, p1, Lru/stalker/cs/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/cs/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lru/stalker/cs/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/cs/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    .line 767
    iget-object p1, p1, Lru/stalker/cs/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/cs/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result p1

    iget-object p0, p0, Lru/stalker/cs/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-static {p0}, Lru/stalker/cs/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result p0

    :goto_0
    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_0
    iget p1, p1, Lru/stalker/cs/MpLobby$SkinCard;->price:I

    iget p0, p0, Lru/stalker/cs/MpLobby$SkinCard;->price:I

    goto :goto_0
.end method

.method static synthetic lambda$buildTab$21(Landroid/widget/ScrollView;I)V
    .locals 1

    const/4 v0, 0x0

    .line 619
    invoke-virtual {p0, v0, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$cancelSearch$68(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$flushLog$69(Lorg/json/JSONObject;)V
    .locals 1

    .line 1689
    :try_start_0
    const-string v0, "mp-log"

    invoke-static {v0, p0}, Lru/stalker/cs/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cs/ShopApi$Reply;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic lambda$launchMine$62(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$launchMine$65(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$paidItems$33(Lru/stalker/cs/SkinView3D$Item;Lru/stalker/cs/SkinView3D$Item;)I
    .locals 2

    .line 887
    iget-object v0, p1, Lru/stalker/cs/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/cs/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lru/stalker/cs/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/cs/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    .line 888
    iget-object p1, p1, Lru/stalker/cs/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/cs/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result p1

    iget-object p0, p0, Lru/stalker/cs/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {p0}, Lru/stalker/cs/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result p0

    :goto_0
    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_0
    iget p1, p1, Lru/stalker/cs/SkinView3D$Item;->price:I

    iget p0, p0, Lru/stalker/cs/SkinView3D$Item;->price:I

    goto :goto_0
.end method

.method static synthetic lambda$post$70(Lru/stalker/cs/MpLobby$Done;Lru/stalker/cs/ShopApi$Reply;)V
    .locals 0

    .line 1700
    invoke-interface {p0, p1}, Lru/stalker/cs/MpLobby$Done;->done(Lru/stalker/cs/ShopApi$Reply;)V

    return-void
.end method

.method private launchMine(I)V
    .locals 2

    .line 1563
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda15;-><init>(Lru/stalker/cs/MpLobby;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static level(Lorg/json/JSONObject;)I
    .locals 2

    .line 2049
    const-string v0, "level"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_0

    return v0

    .line 2050
    :cond_0
    const-string v0, "xp"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lru/stalker/cs/MpLobby;->levelOf(J)I

    move-result p0

    return p0
.end method

.method static levelOf(J)I
    .locals 4

    const/4 v0, 0x1

    :goto_0
    const/16 v1, 0x64

    if-ge v0, v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 2058
    invoke-static {v1}, Lru/stalker/cs/MpLobby;->levelStart(I)J

    move-result-wide v2

    cmp-long v2, v2, p0

    if-gtz v2, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    return v0
.end method

.method static levelStart(I)J
    .locals 4

    add-int/lit8 p0, p0, -0x1

    const/4 v0, 0x0

    .line 2054
    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    int-to-double v0, p0

    const-wide/high16 v2, 0x3ffc000000000000L    # 1.75

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x4059000000000000L    # 100.0

    mul-double/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->round(D)J

    move-result-wide v0

    return-wide v0
.end method

.method private liveRow(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 10

    .line 1787
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1788
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1789
    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v1

    invoke-direct {p0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1790
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1791
    const-string v1, "dur"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    .line 1792
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v3, "modeName"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "mapName"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    div-int/lit8 v5, v1, 0x3c

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    rem-int/lit8 v1, v1, 0x3c

    .line 1793
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const-string v7, "%02d"

    invoke-static {v6, v7, v1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u25cf  "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ":"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v6, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v7, 0x3d23d70a    # 0.04f

    const/high16 v4, 0x41400000    # 12.0f

    const v5, -0x401b09

    .line 1792
    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1794
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 1795
    const-string v2, "board"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x4

    if-eqz p1, :cond_3

    .line 1797
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_3

    if-ge v4, v5, :cond_3

    .line 1798
    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 1799
    const-string v6, "profile"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v2, :cond_0

    if-eqz v6, :cond_0

    move-object v2, v6

    .line 1801
    :cond_0
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_1

    const-string v7, "   "

    invoke-virtual {v1, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1802
    :cond_1
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    .line 1803
    invoke-static {v5}, Lru/stalker/cs/MpHq$LiveTicker;->leaderName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1804
    invoke-static {v6}, Lru/stalker/cs/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v6

    .line 1805
    new-instance v8, Landroid/text/style/ForegroundColorSpan;

    if-ltz v6, :cond_2

    invoke-static {v6}, Lru/stalker/cs/MpHq;->rankColor(I)I

    move-result v6

    goto :goto_1

    :cond_2
    const v6, -0x17110e

    :goto_1
    invoke-direct {v8, v6}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    invoke-virtual {v1, v8, v7, v6, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1806
    const-string v6, " "

    invoke-virtual {v1, v6}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    const-string v7, "k"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    const-string v7, "/"

    invoke-virtual {v6, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v6

    const-string v7, "d"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-eqz p1, :cond_4

    .line 1808
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-le v3, v5, :cond_4

    const-string v3, "   +"

    invoke-virtual {v1, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    sub-int/2addr p1, v5

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1809
    :cond_4
    iget-object v4, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v8, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v9, 0x3cf5c28f    # 0.03f

    const-string v5, ""

    const/high16 v6, 0x41280000    # 10.5f

    const v7, -0x655852

    invoke-static/range {v4 .. v9}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p1

    .line 1810
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1811
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v2, :cond_5

    .line 1813
    new-instance p1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda47;

    invoke-direct {p1, p0, v2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda47;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONObject;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1814
    :cond_5
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 1815
    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1816
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private log(Ljava/lang/String;)V
    .locals 5

    .line 1664
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->log:Ljava/lang/StringBuilder;

    monitor-enter v0

    .line 1665
    :try_start_0
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const v2, 0xea60

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->log:Ljava/lang/StringBuilder;

    new-instance v2, Ljava/text/SimpleDateFormat;

    const-string v3, "HH:mm:ss.SSS"

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v2, v3, v4}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v3, Ljava/util/Date;

    invoke-direct {v3}, Ljava/util/Date;-><init>()V

    invoke-virtual {v2, v3}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x20

    .line 1666
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1667
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method private map(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 450
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->maps(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 451
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mp_map_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 452
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p1

    .line 453
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->have(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v1}, Lru/stalker/cs/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 454
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/cs/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_3

    return-object v1

    .line 455
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    const-string p1, "mp_pool"

    return-object p1

    :cond_5
    const/4 p1, 0x0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method private static mapOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 434
    invoke-static {p0}, Lru/stalker/cs/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 435
    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private maps(Ljava/lang/String;)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 444
    invoke-static {p1}, Lru/stalker/cs/GameFiles;->mpMapsAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private static match()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 2088
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private measurePing()V
    .locals 2

    .line 311
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda55;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda55;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private memberRow(Lorg/json/JSONObject;Z)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2013
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 2014
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 2015
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x40c00000    # 6.0f

    .line 2016
    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v7

    invoke-virtual {v2, v5, v3, v7, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2017
    invoke-direct {v0}, Lru/stalker/cs/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2018
    new-instance v5, Lru/stalker/cs/MpLobby$Portrait;

    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Lru/stalker/cs/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    .line 2019
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v8, "portrait"

    const/4 v9, 0x1

    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v7, v8}, Lru/stalker/cs/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v5, v7, v3}, Lru/stalker/cs/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 2020
    iput-boolean v9, v5, Lru/stalker/cs/MpLobby$Portrait;->online:Z

    .line 2021
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42100000    # 36.0f

    invoke-direct {v0, v8}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v10

    invoke-direct {v0, v8}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v8

    invoke-direct {v7, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2022
    invoke-direct {v0, v6}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2023
    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2024
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2025
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2026
    iget-object v10, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v6, "nick"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    sget-object v14, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v15, 0x3d23d70a    # 0.04f

    const/high16 v12, 0x41500000    # 13.0f

    const v13, -0x17110e

    invoke-static/range {v10 .. v15}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2027
    invoke-static {v1}, Lru/stalker/cs/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v6

    .line 2028
    iget-object v12, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    if-ltz v6, :cond_0

    invoke-static {v6}, Lru/stalker/cs/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    :cond_0
    const-string v7, ""

    :goto_0
    invoke-static {v1}, Lru/stalker/cs/MpLobby;->level(Lorg/json/JSONObject;)I

    move-result v1

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u0423\u0420. "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    if-ltz v6, :cond_1

    .line 2029
    invoke-static {v6}, Lru/stalker/cs/MpHq;->rankColor(I)I

    move-result v1

    goto :goto_1

    :cond_1
    const v1, -0x655852

    :goto_1
    move v15, v1

    const v17, 0x3d75c28f    # 0.06f

    move-object/from16 v16, v14

    const/high16 v14, 0x41180000    # 9.5f

    .line 2028
    invoke-static/range {v12 .. v17}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2030
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_2

    .line 2031
    new-instance v1, Lru/stalker/cs/MpLobby$8;

    iget-object v3, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v0, v3}, Lru/stalker/cs/MpLobby$8;-><init>(Lru/stalker/cs/MpLobby;Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41b00000    # 22.0f

    .line 2034
    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2031
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2035
    :cond_2
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    const/4 v5, -0x1

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2036
    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2037
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private modeArt(Ljava/lang/String;)I
    .locals 2

    .line 459
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "tdm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_1
    const-string v0, "cta"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_2
    const-string v0, "ah"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    const p1, 0x7f0107f2

    return p1

    :pswitch_0
    const p1, 0x7f0107f4

    return p1

    :pswitch_1
    const p1, 0x7f0107f3

    return p1

    :pswitch_2
    const p1, 0x7f01081a

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        0xc27 -> :sswitch_2
        0x18210 -> :sswitch_1
        0x1bffd -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private note(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 6

    .line 1740
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v4, Lru/stalker/cs/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v5, 0x3ca3d70a    # 0.02f

    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x655852

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40800000    # 4.0f

    .line 1741
    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private open3D(Ljava/util/List;Lru/stalker/cs/MpLobby$SkinCard;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cs/MpLobby$SkinCard;",
            ">;",
            "Lru/stalker/cs/MpLobby$SkinCard;",
            ")V"
        }
    .end annotation

    .line 865
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 866
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cs/MpLobby$SkinCard;

    new-instance v3, Lru/stalker/cs/SkinView3D$Item;

    iget-object v4, v2, Lru/stalker/cs/MpLobby$SkinCard;->id:Ljava/lang/String;

    iget-object v5, v2, Lru/stalker/cs/MpLobby$SkinCard;->name:Ljava/lang/String;

    iget-object v6, v2, Lru/stalker/cs/MpLobby$SkinCard;->desc:Ljava/lang/String;

    iget v7, v2, Lru/stalker/cs/MpLobby$SkinCard;->price:I

    iget-object v8, v2, Lru/stalker/cs/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-direct/range {v3 .. v8}, Lru/stalker/cs/SkinView3D$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 867
    :cond_0
    invoke-interface {p1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-direct {p0, v0, p1}, Lru/stalker/cs/MpLobby;->openSkins(Ljava/util/List;I)V

    return-void
.end method

.method private openSkins(Ljava/util/List;I)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cs/SkinView3D$Item;",
            ">;I)V"
        }
    .end annotation

    .line 899
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->skin3d:Lru/stalker/cs/SkinView3D;

    if-nez v0, :cond_3

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 900
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cs/SkinView3D$Item;

    iget-object v0, v0, Lru/stalker/cs/SkinView3D$Item;->id:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "3D-\u0432\u0438\u0442\u0440\u0438\u043d\u0430: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 901
    new-instance v1, Lru/stalker/cs/SkinView3D;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cs/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v3

    new-instance v6, Lru/stalker/cs/MpLobby$2;

    invoke-direct {v6, p0}, Lru/stalker/cs/MpLobby$2;-><init>(Lru/stalker/cs/MpLobby;)V

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lru/stalker/cs/SkinView3D;-><init>(Landroid/content/Context;Ljava/io/File;Ljava/util/List;ILru/stalker/cs/SkinView3D$Actions;)V

    iput-object v1, p0, Lru/stalker/cs/MpLobby;->skin3d:Lru/stalker/cs/SkinView3D;

    .line 910
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    const/4 p2, 0x1

    if-eqz p1, :cond_1

    invoke-virtual {p1, p2}, Lru/stalker/cs/ModelView;->setPaused(Z)V

    .line 911
    :cond_1
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p2}, Lru/stalker/cs/ModelView;->setPaused(Z)V

    .line 912
    :cond_2
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->root:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lru/stalker/cs/MpLobby;->skin3d:Lru/stalker/cs/SkinView3D;

    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 913
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->toast:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    :cond_3
    :goto_0
    return-void
.end method

.method private openWorn3D()V
    .locals 6

    .line 872
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "mp_skin"

    const-string v2, "free_1"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 873
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->paidItems()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->freeItems()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    .line 874
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cs/SkinView3D$Item;

    iget-object v5, v5, Lru/stalker/cs/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-direct {p0, v1, v4}, Lru/stalker/cs/MpLobby;->openSkins(Ljava/util/List;I)V

    return-void

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    move v1, v3

    .line 876
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cs/SkinView3D$Item;

    iget-object v4, v4, Lru/stalker/cs/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v1, v3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 877
    :cond_3
    invoke-direct {p0, v2, v1}, Lru/stalker/cs/MpLobby;->openSkins(Ljava/util/List;I)V

    return-void
.end method

.method private paidItems()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/cs/SkinView3D$Item;",
            ">;"
        }
    .end annotation

    .line 882
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 883
    :goto_0
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 884
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 885
    new-instance v3, Lru/stalker/cs/SkinView3D$Item;

    const-string v4, "id"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "n"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "d"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "p"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "t"

    const-string v9, "base"

    invoke-virtual {v2, v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-direct/range {v3 .. v8}, Lru/stalker/cs/SkinView3D$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 887
    :cond_1
    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda50;

    invoke-direct {v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda50;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private personRow(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    .line 1979
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v8, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 1980
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1981
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 1982
    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v0, v10}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    invoke-virtual {v8, v2, v9, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1983
    invoke-direct {v0}, Lru/stalker/cs/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v3, :cond_1

    .line 1984
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1985
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v4, "\u25cf"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const v4, -0xb3269c

    goto :goto_0

    :cond_0
    const v4, -0x752901

    :goto_0
    move v5, v4

    sget-object v6, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v7, 0x3d23d70a    # 0.04f

    const/high16 v4, 0x41300000    # 11.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x42380000    # 46.0f

    .line 1986
    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1987
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1989
    :cond_1
    new-instance v2, Lru/stalker/cs/MpLobby$Portrait;

    iget-object v3, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/cs/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    .line 1990
    iget-object v3, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v4, "portrait"

    const/4 v5, 0x1

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v3, v4}, Lru/stalker/cs/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v2, v3, v9}, Lru/stalker/cs/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 1991
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42000000    # 32.0f

    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1992
    invoke-direct {v0, v10}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1993
    invoke-virtual {v8, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1994
    invoke-static {v1}, Lru/stalker/cs/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v2

    if-ltz v2, :cond_2

    .line 1996
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40c00000    # 6.0f

    .line 1997
    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1998
    new-instance v4, Lru/stalker/cs/MpHq$RankBadge;

    iget-object v6, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6, v2}, Lru/stalker/cs/MpHq$RankBadge;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v8, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2000
    :cond_2
    iget-object v10, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const-string v3, "nick"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const v3, -0x17110e

    invoke-static {v1, v3}, Lru/stalker/cs/HubViews;->nickColor(Lorg/json/JSONObject;I)I

    move-result v13

    sget-object v14, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v15, 0x3d23d70a    # 0.04f

    const/high16 v12, 0x41500000    # 13.0f

    invoke-static/range {v10 .. v15}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v18, v14

    .line 2001
    iget-object v14, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v17, -0x655852

    const v19, 0x3d75c28f    # 0.06f

    const/high16 v16, 0x41300000    # 11.0f

    move-object/from16 v15, p3

    invoke-static/range {v14 .. v19}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-ltz v2, :cond_3

    .line 2003
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2004
    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda58;

    invoke-direct {v2, v0, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda58;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONObject;)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2006
    :cond_3
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42280000    # 42.0f

    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40a00000    # 5.0f

    .line 2007
    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2008
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v8
.end method

.method private pickMap()V
    .locals 17

    move-object/from16 v0, p0

    .line 1213
    iget-object v1, v0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-direct {v0, v1}, Lru/stalker/cs/MpLobby;->maps(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1214
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, -0x50000000

    .line 1215
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v3, 0x1

    .line 1216
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1217
    new-instance v4, Lru/stalker/cs/MpLobby$Panel;

    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Lru/stalker/cs/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 1218
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1219
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41800000    # 16.0f

    .line 1220
    invoke-direct {v0, v6}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v9

    invoke-direct {v0, v6}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    invoke-direct {v0, v8}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v8

    invoke-virtual {v5, v7, v9, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1221
    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lru/stalker/cs/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1222
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    iget-object v6, v0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-static {v6}, Lru/stalker/cs/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u041a\u0410\u0420\u0422\u0410 \u00b7 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v11, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v12, 0x3df5c28f    # 0.12f

    const/high16 v9, 0x41800000    # 16.0f

    const v10, -0x17110e

    invoke-static/range {v7 .. v12}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1223
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1224
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1225
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1226
    invoke-virtual {v3, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1227
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 1228
    invoke-direct {v0, v11}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1229
    invoke-virtual {v5, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1230
    iget-object v3, v0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    move v7, v9

    .line 1232
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v11

    if-ge v7, v11, :cond_3

    .line 1233
    rem-int/lit8 v11, v7, 0x3

    const/high16 v12, 0x40c00000    # 6.0f

    if-nez v11, :cond_0

    .line 1234
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1235
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1236
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42180000    # 38.0f

    invoke-direct {v0, v13}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v13

    invoke-direct {v11, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1237
    invoke-direct {v0, v12}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v13

    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1238
    invoke-virtual {v6, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1240
    :cond_0
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 1241
    invoke-direct {v0, v11}, Lru/stalker/cs/MpLobby;->have(Ljava/lang/String;)Z

    move-result v13

    .line 1242
    new-instance v14, Lru/stalker/cs/MpLobby$Plate;

    iget-object v15, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_1

    const v16, 0x7f010819

    goto :goto_1

    :cond_1
    const v16, 0x7f01081c

    :goto_1
    move/from16 v12, v16

    if-eqz v13, :cond_2

    .line 1243
    const-string v13, ""

    goto :goto_2

    :cond_2
    const-string v13, "\u2193 "

    :goto_2
    invoke-static {v11}, Lru/stalker/cs/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v14, v15, v12, v8}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v8, 0x41300000    # 11.0f

    .line 1244
    iput v8, v14, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 1245
    new-instance v8, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda48;

    invoke-direct {v8, v0, v11, v2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda48;-><init>(Lru/stalker/cs/MpLobby;Ljava/lang/String;Landroid/widget/FrameLayout;)V

    invoke-virtual {v14, v8}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1250
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v11, 0x0

    invoke-direct {v8, v11, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 1251
    invoke-direct {v0, v12}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1252
    invoke-virtual {v5, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    move v8, v9

    move v9, v11

    goto/16 :goto_0

    .line 1254
    :cond_3
    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda49;

    invoke-direct {v1, v0, v2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda49;-><init>(Lru/stalker/cs/MpLobby;Landroid/widget/FrameLayout;)V

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1255
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x440c0000    # 560.0f

    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    const/high16 v5, 0x43a00000    # 320.0f

    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v5

    const/16 v6, 0x11

    invoke-direct {v1, v3, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1256
    iget-object v1, v0, Lru/stalker/cs/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static players(I)Ljava/lang/String;
    .locals 3

    .line 2320
    rem-int/lit8 v0, p0, 0x64

    rem-int/lit8 p0, p0, 0xa

    const/16 v1, 0xb

    .line 2321
    const-string v2, "\u0418\u0413\u0420\u041e\u041a\u041e\u0412"

    if-lt v0, v1, :cond_0

    const/16 v1, 0xe

    if-gt v0, v1, :cond_0

    return-object v2

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 2322
    const-string p0, "\u0418\u0413\u0420\u041e\u041a"

    return-object p0

    :cond_1
    const/4 v0, 0x2

    if-lt p0, v0, :cond_2

    const/4 v0, 0x4

    if-gt p0, v0, :cond_2

    .line 2323
    const-string p0, "\u0418\u0413\u0420\u041e\u041a\u0410"

    return-object p0

    :cond_2
    return-object v2
.end method

.method private playersIn(Ljava/lang/String;)I
    .locals 7

    .line 421
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->coop:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 422
    :cond_0
    const-string v2, "open"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move v2, v1

    .line 423
    :goto_0
    const-string v3, "size"

    const-string v4, "mode"

    const/4 v5, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v1, v6, :cond_2

    .line 424
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 425
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cs/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-virtual {v6, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    add-int/2addr v2, v3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 427
    :cond_2
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->coop:Lorg/json/JSONObject;

    const-string v1, "mine"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 428
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cs/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    invoke-virtual {v0, v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    add-int/2addr v2, p1

    :cond_3
    return v2
.end method

.method private post(Lorg/json/JSONObject;Lru/stalker/cs/MpLobby$Done;)V
    .locals 2

    .line 1696
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda12;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONObject;Lru/stalker/cs/MpLobby$Done;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private px(F)I
    .locals 1

    .line 2062
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/cs/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private randomMap(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 1511
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1512
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->maps(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-direct {p0, v2}, Lru/stalker/cs/MpLobby;->have(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Lru/stalker/cs/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1513
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1514
    :cond_2
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result p1

    int-to-double v3, p1

    mul-double/2addr v1, v3

    double-to-int p1, v1

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
.end method

.method private static rankColor(Ljava/lang/String;)I
    .locals 2

    .line 829
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "elite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_1
    const-string v0, "base"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_2
    const-string v0, "legend"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    const p0, -0x655852

    return p0

    :pswitch_0
    const p0, -0x752901

    return p0

    :pswitch_1
    const p0, -0x804728

    return p0

    :pswitch_2
    const p0, -0xd4dcd

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x41f4fbf3 -> :sswitch_2
        0x2e06d1 -> :sswitch_1
        0x5c1f693 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static rankName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 820
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "elite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_1
    const-string v0, "base"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_2
    const-string v0, "legend"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 824
    const-string p0, "\u041e\u0411\u042b\u0427\u041d\u0410\u042f"

    return-object p0

    .line 822
    :pswitch_0
    const-string p0, "\u042d\u041b\u0418\u0422\u041d\u0410\u042f"

    return-object p0

    .line 823
    :pswitch_1
    const-string p0, "\u041e\u0421\u041e\u0411\u0410\u042f"

    return-object p0

    .line 821
    :pswitch_2
    const-string p0, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410\u0420\u041d\u0410\u042f"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x41f4fbf3 -> :sswitch_2
        0x2e06d1 -> :sswitch_1
        0x5c1f693 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static rankOrder(Ljava/lang/String;)I
    .locals 5

    .line 811
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "elite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    move v4, v1

    goto :goto_0

    :sswitch_1
    const-string v0, "base"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    move v4, v2

    goto :goto_0

    :sswitch_2
    const-string v0, "legend"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    move v4, v3

    :goto_0
    packed-switch v4, :pswitch_data_0

    return v3

    :pswitch_0
    return v1

    :pswitch_1
    return v2

    :pswitch_2
    const/4 p0, 0x3

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x41f4fbf3 -> :sswitch_2
        0x2e06d1 -> :sswitch_1
        0x5c1f693 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private rankRow(Lorg/json/JSONObject;Z)Landroid/view/View;
    .locals 4

    .line 721
    const-string v0, "profile"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 722
    new-instance v1, Lru/stalker/cs/MpHq$RankRow;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v3, -0xb04712

    invoke-direct {v1, v2, p1, p2, v3}, Lru/stalker/cs/MpHq$RankRow;-><init>(Landroid/content/Context;Lorg/json/JSONObject;ZI)V

    if-eqz v0, :cond_0

    .line 723
    new-instance p1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda11;

    invoke-direct {p1, p0, v0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda11;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONObject;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 724
    :cond_0
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42380000    # 46.0f

    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result p2

    const/4 v0, -0x1

    invoke-direct {p1, v0, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x40a00000    # 5.0f

    .line 725
    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 726
    invoke-virtual {v1, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private ready()Z
    .locals 6

    .line 1386
    iget-wide v0, p0, Lru/stalker/cs/MpLobby;->launchedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lru/stalker/cs/MpLobby;->launchedAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x7530

    cmp-long v0, v2, v4

    if-gez v0, :cond_0

    .line 1387
    const-string v0, "\u043f\u043e\u0438\u0441\u043a \u043d\u0435 \u043d\u0430\u0447\u0430\u0442: \u0438\u0433\u0440\u0430 \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u0442\u0441\u044f"

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1388
    const-string v0, "\u0418\u0433\u0440\u0430 \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u0442\u0441\u044f"

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    return v1

    .line 1391
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v0, :cond_1

    const-string v0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0437\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb"

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cs/MpLobby$Host;->openSocial()V

    return v1

    .line 1392
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cs/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u0438\u0433\u0440\u0443"

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    return v1

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method private refresh()V
    .locals 2

    .line 257
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda69;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda69;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private refreshHero()V
    .locals 8

    .line 1023
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1024
    :cond_0
    iget-boolean v1, p0, Lru/stalker/cs/MpLobby;->heroFailed:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lru/stalker/cs/MpLobby;->heroNoGame:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lru/stalker/cs/ModelView;->supported()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cs/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1026
    iput-boolean v2, p0, Lru/stalker/cs/MpLobby;->heroNoGame:Z

    iput-boolean v2, p0, Lru/stalker/cs/MpLobby;->heroFailed:Z

    const/4 v0, 0x0

    .line 1027
    iput-object v0, p0, Lru/stalker/cs/MpLobby;->heroSkin:Ljava/lang/String;

    .line 1028
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    invoke-virtual {v0, v2}, Lru/stalker/cs/ModelView;->setVisibility(I)V

    .line 1029
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->heroBox:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1030
    iget v0, p0, Lru/stalker/cs/MpLobby;->tab:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->bg:Landroid/widget/ImageView;

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->hubBg()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1032
    :cond_1
    iget-boolean v0, p0, Lru/stalker/cs/MpLobby;->heroFailed:Z

    if-eqz v0, :cond_2

    goto/16 :goto_4

    .line 1033
    :cond_2
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "mp_skin"

    const-string v3, "free_1"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1034
    const-string v1, "free_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0424\u043e\u0440\u043c\u0430 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_3
    move-object v1, v0

    .line 1036
    :goto_0
    const-string v3, "free"

    move-object v4, v3

    move v3, v2

    :goto_1
    iget-object v5, p0, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_5

    .line 1037
    iget-object v5, p0, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 1038
    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 1039
    const-string v3, "n"

    invoke-virtual {v5, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1040
    const-string v3, "t"

    const-string v4, "base"

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1041
    const-string v4, "p"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    move v7, v4

    move-object v4, v3

    move v3, v7

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1044
    :cond_5
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->heroName:Landroid/widget/TextView;

    sget-object v5, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v1, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1045
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->heroName:Landroid/widget/TextView;

    if-lez v3, :cond_6

    invoke-static {v4}, Lru/stalker/cs/SkinView3D;->rankColor(Ljava/lang/String;)I

    move-result v2

    goto :goto_2

    :cond_6
    const v2, -0x17110e

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1047
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    if-lez v3, :cond_7

    invoke-static {v0, v4, v3}, Lru/stalker/cs/SkinView3D;->accentOf(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    goto :goto_3

    :cond_7
    const v2, -0xb04712

    :goto_3
    invoke-virtual {v1, v2}, Lru/stalker/cs/ModelView;->setAccent(I)V

    .line 1048
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->heroSkin:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 1049
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v1, v0}, Lru/stalker/cs/SkinView3D;->visualOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 1051
    iput-object v0, p0, Lru/stalker/cs/MpLobby;->heroSkin:Ljava/lang/String;

    .line 1052
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    invoke-virtual {v0, v1}, Lru/stalker/cs/ModelView;->show(Ljava/lang/String;)V

    :cond_8
    :goto_4
    return-void
.end method

.method private roomRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    .line 1762
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1763
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 1764
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 1765
    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    invoke-virtual {v1, v4, v2, v6, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1766
    invoke-direct {v0}, Lru/stalker/cs/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1767
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 1768
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1769
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v6, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    move-object/from16 v8, p1

    invoke-virtual {v8, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    move-object/from16 v9, p2

    invoke-virtual {v9, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v11, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v12, 0x3d23d70a    # 0.04f

    const/high16 v9, 0x41480000    # 12.5f

    const v10, -0x17110e

    invoke-static/range {v7 .. v12}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1770
    iget-object v12, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v7, p3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    sget-object v16, Lru/stalker/cs/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v17, 0x3ca3d70a    # 0.02f

    const/high16 v14, 0x41200000    # 10.0f

    const v15, -0x655852

    invoke-static/range {v12 .. v17}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1771
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1772
    iget-object v9, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v12, -0x17110e

    const v14, 0x3d23d70a    # 0.04f

    move-object v13, v11

    const/high16 v11, 0x41400000    # 12.0f

    move-object/from16 v10, p4

    invoke-static/range {v9 .. v14}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1773
    new-instance v2, Lru/stalker/cs/MpLobby$Plate;

    iget-object v4, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v6, 0x7f01081c

    const-string v7, "\u0412\u041e\u0419\u0422\u0418"

    invoke-direct {v2, v4, v6, v7}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v4, 0x41300000    # 11.0f

    .line 1774
    iput v4, v2, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    move-object/from16 v4, p5

    .line 1775
    invoke-virtual {v2, v4}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1776
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42b00000    # 88.0f

    invoke-direct {v0, v6}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    const/high16 v7, 0x41f00000    # 30.0f

    invoke-direct {v0, v7}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1777
    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1778
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1779
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42380000    # 46.0f

    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1780
    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1781
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private rowBg()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 2042
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x33e9ebec

    const v3, -0x66f1f2f3

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 2044
    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v1

    const v2, 0x33ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private savePortrait(I)V
    .locals 10

    .line 1126
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    return-void

    .line 1127
    :cond_0
    const-string v1, "nick"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    const-string v1, "bio"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    const-string v1, "faction"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "portrait"

    .line 1128
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v2, "nick"

    const-string v4, "bio"

    const-string v6, "faction"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/Object;

    move-result-object p1

    .line 1127
    invoke-static {p1}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1129
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONObject;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private say(Ljava/lang/String;)V
    .locals 3

    .line 1726
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->toast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1727
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->toast:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1728
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->toast:Landroid/widget/TextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1729
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hideToast:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1730
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hideToast:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private screen()Landroid/widget/FrameLayout;
    .locals 2

    .line 1719
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1720
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    const/16 v1, 0x8

    .line 1721
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-object v0
.end method

.method private selectTab(I)V
    .locals 4

    .line 565
    iput p1, p0, Lru/stalker/cs/MpLobby;->tab:I

    const/4 v0, 0x0

    move v1, v0

    .line 566
    :goto_0
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->menu:[Lru/stalker/cs/MpLobby$Plate;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 567
    aget-object v2, v2, v1

    if-ne v1, p1, :cond_0

    const v3, 0x7f010819

    goto :goto_1

    :cond_0
    const v3, 0x7f010818

    :goto_1
    invoke-virtual {v2, v3}, Lru/stalker/cs/MpLobby$Plate;->setImage(I)V

    .line 568
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->menu:[Lru/stalker/cs/MpLobby$Plate;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lru/stalker/cs/MpLobby$Plate;->invalidate()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    if-nez p1, :cond_2

    .line 571
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 572
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->fightRight:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 573
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->bg:Landroid/widget/ImageView;

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->hubBg()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    .line 576
    :cond_2
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->fightRight:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 577
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 578
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->buildTab(I)V

    return-void
.end method

.method private setType(Ljava/lang/String;)V
    .locals 2

    .line 1206
    iput-object p1, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    .line 1207
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mp_type"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1208
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->bindData()V

    return-void
.end method

.method static shade(IFI)I
    .locals 1

    shl-int/lit8 p2, p2, 0x18

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, p1

    .line 2069
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x10

    or-int/2addr p2, v0

    shr-int/lit8 v0, p0, 0x8

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr p2, v0

    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    or-int/2addr p0, p2

    return p0
.end method

.method private static shortName(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1324
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    const-string v0, "ah"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "cta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1327
    invoke-static {p0}, Lru/stalker/cs/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1326
    :cond_0
    const-string p0, "\u0417\u0410\u0425\u0412\u0410\u0422"

    return-object p0

    .line 1325
    :cond_1
    const-string p0, "\u041e\u0425\u041e\u0422\u0410"

    return-object p0
.end method

.method private show(Landroid/widget/FrameLayout;)V
    .locals 7

    .line 1707
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->modes:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    filled-new-array {v0, v1, v2}, [Landroid/widget/FrameLayout;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    aget-object v3, v0, v2

    if-ne v3, p1, :cond_0

    move v4, v1

    goto :goto_1

    :cond_0
    const/16 v4, 0x8

    :goto_1
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setVisibility(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 1708
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->top:Lru/stalker/cs/MpLobby$TopBar;

    invoke-virtual {v0}, Lru/stalker/cs/MpLobby$TopBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->top:Lru/stalker/cs/MpLobby$TopBar;

    invoke-virtual {v0}, Lru/stalker/cs/MpLobby$TopBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->top:Lru/stalker/cs/MpLobby$TopBar;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1709
    :cond_2
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    if-eq p1, v0, :cond_3

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->top:Lru/stalker/cs/MpLobby$TopBar;

    const/high16 v5, 0x44480000    # 800.0f

    const/high16 v6, 0x42300000    # 44.0f

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    goto :goto_2

    :cond_3
    move-object v1, p1

    .line 1710
    :goto_2
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->bg:Landroid/widget/ImageView;

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    if-ne v1, v0, :cond_4

    iget v0, p0, Lru/stalker/cs/MpLobby;->tab:I

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->hubBg()I

    move-result v0

    goto :goto_3

    :cond_4
    const v0, 0x7f0107f2

    :goto_3
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 p1, 0x0

    .line 1711
    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 1712
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xb4

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private showCard(Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 9

    if-eqz p1, :cond_1

    .line 1828
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 1829
    :cond_0
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->closeCard()V

    .line 1830
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v1, -0xffafbfc

    .line 1831
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v1, 0x1

    .line 1832
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1833
    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda70;

    invoke-direct {v1, p0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda70;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1834
    iput-object v0, p0, Lru/stalker/cs/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    .line 1835
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1836
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1837
    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1838
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x44480000    # 800.0f

    invoke-direct {p0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    const/high16 v4, 0x43c80000    # 400.0f

    invoke-direct {p0, v4}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v4

    const/16 v5, 0x11

    invoke-direct {v1, v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1839
    new-instance v4, Lru/stalker/cs/MpLobby$Panel;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v1}, Lru/stalker/cs/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x44110000    # 580.0f

    const/high16 v8, 0x43a60000    # 332.0f

    const/high16 v5, 0x42dc0000    # 110.0f

    const/high16 v6, 0x42080000    # 34.0f

    .line 1840
    invoke-static/range {v3 .. v8}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    const/4 v1, 0x0

    .line 1841
    invoke-direct {p0, v4, p2, v1}, Lru/stalker/cs/MpLobby;->fillCard(Lru/stalker/cs/MpLobby$Panel;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    const/4 p2, 0x0

    .line 1842
    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 1843
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p2, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v1, 0xa0

    invoke-virtual {p2, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1844
    iget-object p2, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda71;

    invoke-direct {v1, p0, p1, v0, v4}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda71;-><init>(Lru/stalker/cs/MpLobby;Ljava/lang/String;Landroid/widget/FrameLayout;Lru/stalker/cs/MpLobby$Panel;)V

    invoke-interface {p2, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private showResultOnce()V
    .locals 20

    move-object/from16 v0, p0

    .line 381
    iget-object v1, v0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    const-string v3, "last"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 382
    :goto_0
    iget-object v3, v0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    const-string v2, "me"

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    :goto_1
    if-eqz v1, :cond_5

    if-eqz v2, :cond_5

    .line 383
    const-string v3, "mp"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_5

    iget-object v4, v0, Lru/stalker/cs/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    if-nez v4, :cond_5

    iget-boolean v4, v0, Lru/stalker/cs/MpLobby;->searching:Z

    if-eqz v4, :cond_2

    goto/16 :goto_3

    .line 384
    :cond_2
    const-string v4, "at"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 385
    iget-object v6, v0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v7, 0x0

    const-string v9, "mp_result_seen"

    invoke-interface {v6, v9, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    cmp-long v6, v4, v6

    if-lez v6, :cond_5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v4

    const-wide/32 v10, 0x1b7740

    cmp-long v6, v6, v10

    if-lez v6, :cond_3

    goto/16 :goto_3

    .line 386
    :cond_3
    iget-object v6, v0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v9, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 387
    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v5, -0xffafbfc

    .line 388
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v5, 0x1

    .line 389
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 390
    iput-object v4, v0, Lru/stalker/cs/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    .line 391
    iget-object v5, v0, Lru/stalker/cs/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    new-instance v7, Landroid/widget/FrameLayout;

    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v7, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 393
    invoke-virtual {v7, v5}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 394
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x44480000    # 800.0f

    invoke-direct {v0, v6}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    const/high16 v8, 0x43c80000    # 400.0f

    invoke-direct {v0, v8}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v8

    const/16 v13, 0x11

    invoke-direct {v5, v6, v8, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v7, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    new-instance v14, Lru/stalker/cs/MpLobby$Panel;

    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v14, v5}, Lru/stalker/cs/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    const/high16 v11, 0x440c0000    # 560.0f

    const/high16 v12, 0x43aa0000    # 340.0f

    const/high16 v9, 0x42f00000    # 120.0f

    const/high16 v10, 0x41f00000    # 30.0f

    move-object v8, v14

    .line 396
    invoke-static/range {v7 .. v12}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 397
    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    sget-object v9, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v10, 0x3e99999a    # 0.3f

    const-string v6, "\u0418\u0422\u041e\u0413\u0418 \u0411\u041e\u042f"

    const/high16 v7, 0x41200000    # 10.0f

    const v8, -0x401b09

    invoke-static/range {v5 .. v10}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v15

    .line 398
    invoke-virtual {v15, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v18, 0x440c0000    # 560.0f

    const/high16 v19, 0x41800000    # 16.0f

    const/16 v16, 0x0

    const/high16 v17, 0x41000000    # 8.0f

    .line 399
    invoke-static/range {v14 .. v19}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 400
    new-instance v15, Lru/stalker/cs/MpHq$ResultView;

    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "points"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-direct {v15, v5, v1, v2, v3}, Lru/stalker/cs/MpHq$ResultView;-><init>(Landroid/content/Context;Lorg/json/JSONObject;J)V

    const/high16 v19, 0x43830000    # 262.0f

    const/high16 v17, 0x41900000    # 18.0f

    invoke-static/range {v14 .. v19}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 401
    new-instance v15, Lru/stalker/cs/MpLobby$Plate;

    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v3, 0x7f010817

    const-string v5, "\u0415\u0429\u0401 \u0411\u041e\u0419  \u203a"

    invoke-direct {v15, v2, v3, v5}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 402
    iput v2, v15, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 403
    const-string v2, "mode"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cs/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    iget-object v1, v0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    .line 404
    :goto_2
    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda6;

    invoke-direct {v2, v0, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda6;-><init>(Lru/stalker/cs/MpLobby;Ljava/lang/String;)V

    invoke-virtual {v15, v2}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v18, 0x43660000    # 230.0f

    const/high16 v19, 0x42400000    # 48.0f

    const/high16 v16, 0x43960000    # 300.0f

    const/high16 v17, 0x438d0000    # 282.0f

    .line 405
    invoke-static/range {v14 .. v19}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 406
    new-instance v15, Lru/stalker/cs/MpLobby$Plate;

    iget-object v1, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f01081c

    const-string v3, "\u0417\u0410\u041a\u0420\u042b\u0422\u042c"

    invoke-direct {v15, v1, v2, v3}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 407
    iput v1, v15, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    .line 408
    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda7;

    invoke-direct {v1, v0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda7;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v15, v1}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v18, 0x43200000    # 160.0f

    const/high16 v19, 0x42080000    # 34.0f

    const/high16 v16, 0x42200000    # 40.0f

    const/high16 v17, 0x43910000    # 290.0f

    .line 409
    invoke-static/range {v14 .. v19}, Lru/stalker/cs/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    const/4 v1, 0x0

    .line 410
    invoke-virtual {v4, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 411
    invoke-virtual {v4}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xdc

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_5
    :goto_3
    return-void
.end method

.method private showcase(Ljava/util/List;)Landroid/view/View;
    .locals 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cs/SkinView3D$Item;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 921
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 922
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cs/SkinView3D$Item;

    const-string v5, "legend"

    iget-object v6, v4, Lru/stalker/cs/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ownedSkins:Ljava/util/Set;

    iget-object v6, v4, Lru/stalker/cs/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 923
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cs/SkinView3D$Item;

    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ownedSkins:Ljava/util/Set;

    iget-object v6, v4, Lru/stalker/cs/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 924
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cs/SkinView3D$Item;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 925
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v5

    int-to-long v5, v5

    add-long/2addr v3, v5

    const-wide/32 v5, 0x5265c00

    div-long/2addr v3, v5

    .line 926
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    int-to-long v7, v7

    rem-long/2addr v3, v7

    long-to-int v3, v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cs/SkinView3D$Item;

    .line 927
    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 928
    iget-object v4, v2, Lru/stalker/cs/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {v4}, Lru/stalker/cs/SkinView3D;->rankColor(Ljava/lang/String;)I

    move-result v10

    iget-object v4, v2, Lru/stalker/cs/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object v7, v2, Lru/stalker/cs/SkinView3D$Item;->rank:Ljava/lang/String;

    iget v8, v2, Lru/stalker/cs/SkinView3D$Item;->price:I

    invoke-static {v4, v7, v8}, Lru/stalker/cs/SkinView3D;->accentOf(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    .line 930
    new-instance v13, Landroid/widget/FrameLayout;

    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v13, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 931
    new-instance v7, Lru/stalker/cs/MpLobby$ShowcaseBg;

    iget-object v8, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8, v4, v10}, Lru/stalker/cs/MpLobby$ShowcaseBg;-><init>(Landroid/content/Context;II)V

    invoke-static {}, Lru/stalker/cs/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v13, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 932
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    const/4 v8, 0x1

    if-nez v7, :cond_5

    .line 933
    new-instance v7, Lru/stalker/cs/ModelView;

    iget-object v9, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    iget-object v11, v0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v12, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda34;

    invoke-direct {v12, v11}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda34;-><init>(Lru/stalker/cs/MpLobby$Host;)V

    invoke-direct {v7, v9, v12}, Lru/stalker/cs/ModelView;-><init>(Landroid/content/Context;Ljava/util/function/Supplier;)V

    iput-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    .line 934
    iput-boolean v8, v7, Lru/stalker/cs/ModelView;->transparent:Z

    .line 935
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    const/16 v9, 0x1e

    iput v9, v7, Lru/stalker/cs/ModelView;->fps:I

    .line 936
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    const/4 v9, 0x3

    iput v9, v7, Lru/stalker/cs/ModelView;->weapon:I

    .line 937
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    const/high16 v9, 0x42000000    # 32.0f

    iput v9, v7, Lru/stalker/cs/ModelView;->yaw:F

    iput v9, v7, Lru/stalker/cs/ModelView;->baseYaw:F

    .line 938
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    new-instance v9, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda60;

    invoke-direct {v9, v0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda60;-><init>(Lru/stalker/cs/MpLobby;)V

    invoke-virtual {v7, v9}, Lru/stalker/cs/ModelView;->setListener(Lru/stalker/cs/ModelView$Listener;)V

    .line 940
    :cond_5
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    invoke-virtual {v7}, Lru/stalker/cs/ModelView;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    if-eqz v7, :cond_6

    iget-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    invoke-virtual {v7}, Lru/stalker/cs/ModelView;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Landroid/view/ViewGroup;

    iget-object v9, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    invoke-virtual {v7, v9}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 941
    :cond_6
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    invoke-virtual {v7, v4}, Lru/stalker/cs/ModelView;->setAccent(I)V

    .line 942
    iget-object v4, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    new-instance v7, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda61;

    invoke-direct {v7, v0, v1, v3}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda61;-><init>(Lru/stalker/cs/MpLobby;Ljava/util/List;I)V

    invoke-virtual {v4, v7}, Lru/stalker/cs/ModelView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 943
    iget-object v4, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    iget-object v7, v2, Lru/stalker/cs/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-static {v4, v7}, Lru/stalker/cs/SkinView3D;->visualOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 944
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    invoke-virtual {v7, v4}, Lru/stalker/cs/ModelView;->show(Ljava/lang/String;)V

    .line 946
    :cond_7
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    invoke-virtual {v7}, Lru/stalker/cs/ModelView;->supported()Z

    move-result v7

    const v9, 0x800003

    const/4 v14, -0x1

    if-eqz v7, :cond_9

    if-nez v4, :cond_8

    goto :goto_2

    .line 952
    :cond_8
    iget-object v4, v0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x437a0000    # 250.0f

    invoke-direct {v0, v11}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v11

    invoke-direct {v7, v11, v14, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v13, v4, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 947
    :cond_9
    :goto_2
    new-instance v4, Landroid/widget/ImageView;

    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 948
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 949
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    iget-object v11, v2, Lru/stalker/cs/SkinView3D$Item;->id:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v15, "cs__skin_"

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "drawable"

    const-string v15, "ru.stalker.soc"

    invoke-virtual {v7, v11, v12, v15}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-eqz v7, :cond_a

    .line 950
    iget-object v11, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v11, v7}, Lru/stalker/cs/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 951
    :cond_a
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x43520000    # 210.0f

    invoke-direct {v0, v11}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v11

    invoke-direct {v7, v11, v14, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v13, v4, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 954
    :goto_3
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 955
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 956
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 957
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-static {}, Ljava/util/TimeZone;->getDefault()Ljava/util/TimeZone;

    move-result-object v9

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v11

    invoke-virtual {v9, v11, v12}, Ljava/util/TimeZone;->getOffset(J)I

    move-result v9

    int-to-long v11, v9

    add-long/2addr v7, v11

    rem-long/2addr v7, v5

    sub-long/2addr v5, v7

    const-wide/32 v7, 0x36ee80

    .line 958
    div-long v7, v5, v7

    const-wide/32 v11, 0xea60

    div-long/2addr v5, v11

    const-wide/16 v11, 0x3c

    rem-long/2addr v5, v11

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "\u041d\u041e\u0412\u0410\u042f \u0427\u0415\u0420\u0415\u0417 "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v7, " \u0427 "

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " \u041c\u0418\u041d"

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 959
    iget-object v15, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u2605  \u0412\u0418\u0422\u0420\u0418\u041d\u0410 \u0414\u041d\u042f  \u00b7  "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    sget-object v19, Lru/stalker/cs/MpLobby;->COND:Landroid/graphics/Typeface;

    const v20, 0x3e3851ec    # 0.18f

    const/high16 v17, 0x41200000    # 10.0f

    const v18, -0xd4dcd

    invoke-static/range {v15 .. v20}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v5

    .line 960
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 961
    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    iget-object v6, v2, Lru/stalker/cs/SkinView3D$Item;->name:Ljava/lang/String;

    sget-object v7, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v18

    const v20, -0x17110e

    const v22, 0x3d4ccccd    # 0.05f

    move-object/from16 v21, v19

    const/high16 v19, 0x41e00000    # 28.0f

    move-object/from16 v17, v5

    invoke-static/range {v17 .. v22}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    move-object/from16 v19, v21

    invoke-static {v5}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v6, 0x40c00000    # 6.0f

    .line 962
    invoke-direct {v0, v6}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    invoke-virtual {v5, v6, v8, v8, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 963
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 964
    iget-object v7, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    iget-object v5, v2, Lru/stalker/cs/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {v5}, Lru/stalker/cs/SkinView3D;->rankName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u0424\u041e\u0420\u041c\u0410  \u00b7  \u0412\u0418\u0414\u041d\u0410 \u0412\u0421\u0415\u041c \u0412 \u0411\u041e\u042e \u041d\u0410\u0421\u041c\u0415\u0420\u0422\u042c"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/high16 v9, 0x41280000    # 10.5f

    const v12, 0x3df5c28f    # 0.12f

    move-object/from16 v11, v19

    invoke-static/range {v7 .. v12}, Lru/stalker/cs/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cs/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 965
    iget-object v5, v0, Lru/stalker/cs/MpLobby;->ownedSkins:Ljava/util/Set;

    iget-object v6, v2, Lru/stalker/cs/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    iget-object v6, v2, Lru/stalker/cs/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object v7, v0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "mp_skin"

    const-string v9, "free_1"

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 966
    new-instance v7, Lru/stalker/cs/MpLobby$Plate;

    iget-object v8, v0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    if-eqz v6, :cond_b

    const-string v2, "\u041d\u0410\u0414\u0415\u0422\u0410"

    goto :goto_4

    :cond_b
    if-eqz v5, :cond_c

    const-string v2, "\u041d\u0410\u0414\u0415\u0422\u042c"

    goto :goto_4

    :cond_c
    iget v2, v2, Lru/stalker/cs/SkinView3D$Item;->price:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "\u041a\u0423\u041f\u0418\u0422\u042c \u0417\u0410 "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  \u203a"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_4
    const v6, 0x7f010817

    invoke-direct {v7, v8, v6, v2}, Lru/stalker/cs/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 967
    iput v2, v7, Lru/stalker/cs/MpLobby$Plate;->textSp:F

    if-eqz v5, :cond_d

    const/4 v2, 0x0

    goto :goto_5

    .line 968
    :cond_d
    const-string v2, "\u0421\u041c\u041e\u0422\u0420\u0415\u0422\u042c \u0412 3D"

    :goto_5
    iput-object v2, v7, Lru/stalker/cs/MpLobby$Plate;->sub:Ljava/lang/String;

    .line 969
    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda62;

    invoke-direct {v2, v0, v1, v3}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda62;-><init>(Lru/stalker/cs/MpLobby;Ljava/util/List;I)V

    invoke-virtual {v7, v2}, Lru/stalker/cs/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 970
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x43660000    # 230.0f

    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    const/high16 v3, 0x42600000    # 56.0f

    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 971
    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 972
    invoke-virtual {v4, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 973
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x43700000    # 240.0f

    .line 974
    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v2, 0x41400000    # 12.0f

    .line 975
    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 976
    invoke-virtual {v13, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v13
.end method

.method static shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V
    .locals 1

    .line 2083
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    cmpl-float v0, p1, p2

    if-lez v0, :cond_0

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_0

    .line 2084
    invoke-virtual {p0}, Landroid/graphics/Paint;->getTextSize()F

    move-result v0

    mul-float/2addr v0, p2

    div-float/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    :cond_0
    return-void
.end method

.method private startSearch(Ljava/util/Set;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1362
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->ready()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1363
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->checks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cs/MpLobby$CheckRow;

    iget-object v2, v1, Lru/stalker/cs/MpLobby$CheckRow;->type:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lru/stalker/cs/MpLobby$CheckRow;->on:Z

    invoke-virtual {v1}, Lru/stalker/cs/MpLobby$CheckRow;->invalidate()V

    goto :goto_0

    .line 1364
    :cond_1
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "mp_checked"

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->checked()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1365
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->checked()Ljava/util/Set;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0431\u044b\u0441\u0442\u0440\u044b\u0439 \u043f\u043e\u0438\u0441\u043a: \u0440\u0435\u0436\u0438\u043c\u044b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1366
    const-string p1, "\u041f\u041e\u0418\u0421\u041a \u0411\u041e\u042f"

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->beginSearchUi(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/cs/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method private stopSearchUi()V
    .locals 2

    const/4 v0, 0x0

    .line 1657
    iput-boolean v0, p0, Lru/stalker/cs/MpLobby;->searching:Z

    .line 1658
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->radar:Lru/stalker/cs/MpLobby$Radar;

    iput-boolean v0, v1, Lru/stalker/cs/MpLobby$Radar;->spin:Z

    .line 1659
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->clock:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private tabKey(I)Ljava/lang/String;
    .locals 9

    .line 585
    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "|"

    if-eq p1, v2, :cond_4

    const/4 v4, 0x3

    if-eq p1, v4, :cond_1

    .line 590
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    move v1, v2

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 588
    :cond_1
    iget-object v4, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v4, :cond_2

    move v4, v2

    goto :goto_0

    :cond_2
    move v4, v1

    :goto_0
    iget-wide v5, p0, Lru/stalker/cs/MpLobby;->balance:J

    new-instance v7, Ljava/util/TreeSet;

    iget-object v8, p0, Lru/stalker/cs/MpLobby;->ownedSkins:Ljava/util/Set;

    invoke-direct {v7, v8}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-eqz v8, :cond_3

    move v1, v2

    :cond_3
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "mp_skin"

    .line 589
    invoke-interface {v2, v8, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 586
    :cond_4
    iget-object v4, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v4, :cond_5

    move v1, v2

    :cond_5
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->coop:Lorg/json/JSONObject;

    if-nez v2, :cond_6

    move-object v2, v0

    goto :goto_1

    :cond_6
    const-string v4, "open"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 587
    :goto_1
    iget-object v4, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    if-nez v4, :cond_7

    goto :goto_2

    :cond_7
    const-string v0, "live"

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method static tint(II)I
    .locals 1

    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method

.method private static typeOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    :cond_0
    const/16 v0, 0x3a

    .line 439
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    :goto_0
    if-lez v0, :cond_2

    add-int/lit8 v1, v0, 0x1

    .line 440
    const-string v2, "mp_"

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cs/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 p0, 0x0

    return-object p0
.end method

.method private wearSkin(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1068
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mp_skin"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1069
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0444\u043e\u0440\u043c\u0430 \u0431\u043e\u0439\u0446\u0430: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1071
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cs/MpLobby;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1074
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u0424\u043e\u0440\u043c\u0430 \u00ab"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb \u043d\u0430\u0434\u0435\u0442\u0430 \u2014 \u0435\u0451 \u0443\u0432\u0438\u0434\u044f\u0442 \u0432 \u0431\u043e\u044e \u043d\u0430\u0441\u043c\u0435\u0440\u0442\u044c"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    .line 1075
    iget p1, p0, Lru/stalker/cs/MpLobby;->tab:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_1

    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->buildTab(I)V

    .line 1076
    :cond_1
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->refreshHero()V

    return-void
.end method


# virtual methods
.method back()Z
    .locals 3

    .line 240
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->skin3d:Lru/stalker/cs/SkinView3D;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/cs/SkinView3D;->back()Z

    move-result v0

    return v0

    .line 241
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->closeCard()V

    return v1

    .line 242
    :cond_1
    iget-boolean v0, p0, Lru/stalker/cs/MpLobby;->searching:Z

    if-eqz v0, :cond_2

    invoke-direct {p0, v1}, Lru/stalker/cs/MpLobby;->cancelSearch(Z)V

    return v1

    .line 243
    :cond_2
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->modes:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->search:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 244
    :cond_3
    iget v0, p0, Lru/stalker/cs/MpLobby;->tab:I

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    invoke-direct {p0, v2}, Lru/stalker/cs/MpLobby;->selectTab(I)V

    return v1

    :cond_4
    return v2

    .line 243
    :cond_5
    :goto_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return v1
.end method

.method synthetic lambda$addSkinRows$32$ru-stalker-cs-MpLobby(Ljava/util/List;Lru/stalker/cs/MpLobby$SkinCard;Landroid/view/View;)V
    .locals 0

    .line 850
    invoke-direct {p0, p1, p2}, Lru/stalker/cs/MpLobby;->open3D(Ljava/util/List;Lru/stalker/cs/MpLobby$SkinCard;)V

    return-void
.end method

.method synthetic lambda$bindParty$51$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 1352
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cs/MpLobby$Host;->openSocial()V

    return-void
.end method

.method synthetic lambda$buildCustom$23$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 2

    .line 642
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->ready()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u0421\u041e\u0411\u0418\u0420\u0410\u042e \u0411\u041e\u0419"

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->beginSearchUi(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lru/stalker/cs/MpLobby;->queueOwn:Z

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1}, Lru/stalker/cs/MpLobby;->createAndQueue(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildCustom$24$ru-stalker-cs-MpLobby(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 652
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->ready()Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "\u0412\u0425\u041e\u0416\u0423 \u0412 \u0411\u041e\u0419"

    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->beginSearchUi(Ljava/lang/String;)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lru/stalker/cs/MpLobby;->joinAndStart(Lorg/json/JSONObject;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildFriends$42$ru-stalker-cs-MpLobby(Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V
    .locals 8

    .line 1152
    iget v0, p0, Lru/stalker/cs/MpLobby;->tab:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-eqz p1, :cond_4

    .line 1154
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 1155
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 1158
    invoke-static {v2}, Lru/stalker/cs/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v3

    .line 1159
    const-string v4, "online"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, "\u25cf \u0412 \u0421\u0415\u0422\u0418"

    goto :goto_1

    :cond_2
    const-string v4, ""

    :goto_1
    const-string v5, "level"

    const/4 v6, 0x1

    if-ltz v3, :cond_3

    .line 1160
    invoke-static {v3}, Lru/stalker/cs/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v3

    sget-object v7, Lru/stalker/cs/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u0423\u0420. "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_3
    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0423\u0420. "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1159
    :goto_2
    invoke-direct {p0, v2, v4, v3}, Lru/stalker/cs/MpLobby;->personRow(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    if-nez p1, :cond_5

    .line 1162
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c."

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_5
    if-nez v1, :cond_6

    .line 1163
    const-string p1, "\u0414\u0440\u0443\u0437\u0435\u0439 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u2014 \u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0438\u0445 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb: \u043f\u043e\u0442\u043e\u043c \u0437\u043e\u0432\u0438\u0442\u0435 \u0432 \u0431\u043e\u0439 \u0438\u0437 \u00ab\u041f\u043e\u0438\u0441\u043a\u0430 \u0431\u043e\u044f\u00bb."

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_6
    :goto_4
    return-void
.end method

.method synthetic lambda$buildFriends$43$ru-stalker-cs-MpLobby(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 0
    const-string v0, "friends?id="

    const/4 v1, 0x0

    .line 1147
    :try_start_0
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v0

    .line 1148
    invoke-virtual {v0}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "friends"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 1151
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v1, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$buildGear$29$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 752
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cs/MpLobby$Host;->openTopup()V

    return-void
.end method

.method synthetic lambda$buildGear$31$ru-stalker-cs-MpLobby(ILandroid/view/View;)V
    .locals 0

    .line 803
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->savePortrait(I)V

    return-void
.end method

.method synthetic lambda$buildHub$10$ru-stalker-cs-MpLobby(ILandroid/view/View;)V
    .locals 0

    .line 479
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildHub$11$ru-stalker-cs-MpLobby(Ljava/lang/String;)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, 0x1

    .line 496
    iput-boolean p1, p0, Lru/stalker/cs/MpLobby;->heroFailed:Z

    .line 497
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cs/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lru/stalker/cs/MpLobby;->heroNoGame:Z

    .line 498
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->hero:Lru/stalker/cs/ModelView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lru/stalker/cs/ModelView;->setVisibility(I)V

    .line 499
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->heroBox:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 500
    iget p1, p0, Lru/stalker/cs/MpLobby;->tab:I

    if-nez p1, :cond_2

    iget-object p1, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lru/stalker/cs/MpLobby;->bg:Landroid/widget/ImageView;

    const v0, 0x7f010813

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$buildHub$12$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 502
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->openWorn3D()V

    return-void
.end method

.method synthetic lambda$buildHub$13$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x3

    .line 513
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildHub$14$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 527
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->modes:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method synthetic lambda$buildHub$15$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 530
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->pickMap()V

    return-void
.end method

.method synthetic lambda$buildHub$16$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 534
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->pickMap()V

    return-void
.end method

.method synthetic lambda$buildHub$17$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 540
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->startSearch(Ljava/util/Set;)V

    return-void
.end method

.method synthetic lambda$buildHub$18$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x2

    .line 547
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildHub$19$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 551
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildHub$20$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 1

    .line 557
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->fighter:Lru/stalker/cs/MpHq$FighterPlate;

    iget-object v0, v0, Lru/stalker/cs/MpHq$FighterPlate;->me:Lorg/json/JSONObject;

    invoke-direct {p0, p1, v0}, Lru/stalker/cs/MpLobby;->showCard(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :cond_0
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cs/MpLobby$Host;->openSocial()V

    return-void
.end method

.method synthetic lambda$buildModes$44$ru-stalker-cs-MpLobby(Lru/stalker/cs/MpLobby$ModeCard;Landroid/view/View;)V
    .locals 1

    .line 1178
    iget-object p2, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    iget-object v0, p1, Lru/stalker/cs/MpLobby$ModeCard;->type:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 1179
    iget-object p1, p1, Lru/stalker/cs/MpLobby$ModeCard;->type:Ljava/lang/String;

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->setType(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 1180
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->show(Landroid/widget/FrameLayout;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildModes$45$ru-stalker-cs-MpLobby(ILandroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x2

    if-ne p1, p2, :cond_0

    .line 1193
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cs/MpLobby$Host;->openSocial()V

    return-void

    .line 1194
    :cond_0
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->show(Landroid/widget/FrameLayout;)V

    const/4 p1, 0x1

    .line 1195
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildModes$46$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 1201
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->startSearch(Ljava/util/Set;)V

    return-void
.end method

.method synthetic lambda$buildSearch$49$ru-stalker-cs-MpLobby(Lru/stalker/cs/MpLobby$CheckRow;Landroid/view/View;)V
    .locals 1

    .line 1301
    iget-boolean p2, p1, Lru/stalker/cs/MpLobby$CheckRow;->on:Z

    const/4 v0, 0x1

    xor-int/2addr p2, v0

    iput-boolean p2, p1, Lru/stalker/cs/MpLobby$CheckRow;->on:Z

    .line 1302
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->checked()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    iput-boolean v0, p1, Lru/stalker/cs/MpLobby$CheckRow;->on:Z

    .line 1303
    :cond_0
    invoke-virtual {p1}, Lru/stalker/cs/MpLobby$CheckRow;->invalidate()V

    .line 1304
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "mp_checked"

    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildSearch$50$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 1319
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->cancelSearch(Z)V

    return-void
.end method

.method synthetic lambda$buildTab$22$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 622
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cs/MpLobby$Host;->openSocial()V

    return-void
.end method

.method synthetic lambda$buildTop$25$ru-stalker-cs-MpLobby(ZLandroid/view/View;)V
    .locals 0

    .line 676
    iput-boolean p1, p0, Lru/stalker/cs/MpLobby;->topAll:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->buildTab(I)V

    return-void
.end method

.method synthetic lambda$buildTop$26$ru-stalker-cs-MpLobby(Lorg/json/JSONObject;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V
    .locals 5

    .line 699
    iget v0, p0, Lru/stalker/cs/MpLobby;->tab:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_3

    :goto_0
    if-eqz p2, :cond_2

    .line 701
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ge v0, p1, :cond_2

    const/16 p1, 0x32

    if-ge v0, p1, :cond_2

    .line 702
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "profile"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 703
    const-string v2, "place"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "#"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "v"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v3

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " \u0423\u0411\u0418\u0422\u041e"

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v1, v2, p1}, Lru/stalker/cs/MpLobby;->personRow(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    if-nez p2, :cond_7

    .line 705
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c."

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 708
    :cond_3
    const-string p2, "mine"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_4

    const/4 v1, 0x1

    .line 709
    invoke-direct {p0, p2, v1}, Lru/stalker/cs/MpLobby;->rankRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 710
    :cond_4
    iget-boolean p2, p0, Lru/stalker/cs/MpLobby;->topAll:Z

    if-eqz p2, :cond_5

    const-string p2, "\u0412\u0430\u0441 \u0435\u0449\u0451 \u043d\u0435\u0442 \u0432 \u0440\u0435\u0439\u0442\u0438\u043d\u0433\u0435 \u2014 \u0441\u044b\u0433\u0440\u0430\u0439\u0442\u0435 \u0441\u0435\u0442\u0435\u0432\u043e\u0439 \u0431\u043e\u0439: \u043e\u0447\u043a\u0438 \u0434\u0430\u044e\u0442 \u0443\u0431\u0438\u0439\u0441\u0442\u0432\u0430, \u043f\u043e\u0431\u0435\u0434\u044b \u0438 \u0434\u043e\u0438\u0433\u0440\u0430\u043d\u043d\u044b\u0435 \u0431\u043e\u0438."

    goto :goto_1

    .line 711
    :cond_5
    const-string p2, "\u041d\u0430 \u044d\u0442\u043e\u0439 \u043d\u0435\u0434\u0435\u043b\u0435 \u0432\u044b \u0435\u0449\u0451 \u043d\u0435 \u0441\u0440\u0430\u0436\u0430\u043b\u0438\u0441\u044c \u2014 \u043a\u0430\u0436\u0434\u044b\u0439 \u0431\u043e\u0439 \u043f\u043e\u0434\u043d\u0438\u043c\u0430\u0435\u0442 \u0432 \u0442\u0430\u0431\u043b\u0438\u0446\u0435, \u043b\u0443\u0447\u0448\u0438\u0435 \u0432\u0438\u0434\u043d\u044b \u0432 \u00ab\u0428\u0442\u0430\u0431\u0435\u00bb \u0443 \u0432\u0441\u0435\u0445."

    .line 710
    :goto_1
    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 712
    :goto_2
    const-string p2, "list"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    move p2, v0

    :goto_3
    if-eqz p1, :cond_6

    .line 713
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p2, v1, :cond_6

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lru/stalker/cs/MpLobby;->rankRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    :cond_6
    if-eqz p1, :cond_8

    .line 714
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-nez p1, :cond_7

    goto :goto_5

    :cond_7
    :goto_4
    return-void

    :cond_8
    :goto_5
    const-string p1, "\u0422\u0430\u0431\u043b\u0438\u0446\u0430 \u043f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u0430 \u2014 \u043f\u0435\u0440\u0432\u044b\u0439 \u0431\u043e\u0439 \u043d\u0435\u0434\u0435\u043b\u0438 \u0441\u0440\u0430\u0437\u0443 \u0432\u044b\u0432\u0435\u0434\u0435\u0442 \u0432 \u043b\u0438\u0434\u0435\u0440\u044b."

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$buildTop$27$ru-stalker-cs-MpLobby(Landroid/widget/LinearLayout;)V
    .locals 8

    .line 686
    const-string v0, "id"

    .line 0
    const-string v1, "top?by=ks&g=all&p=all&me="

    const-string v2, "mp?v=top&p="

    const/4 v3, 0x0

    .line 689
    :try_start_0
    iget-boolean v4, p0, Lru/stalker/cs/MpLobby;->topAll:Z

    if-eqz v4, :cond_0

    const-string v4, "all"

    goto :goto_0

    :cond_0
    const-string v4, "week"

    :goto_0
    iget-object v5, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "&me="

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v2

    .line 690
    invoke-virtual {v2}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v0, v2, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    move-object v7, v3

    move-object v3, v0

    move-object v0, v7

    goto :goto_1

    .line 692
    :cond_1
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v0

    .line 693
    invoke-virtual {v0}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v0, v0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "list"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_2
    move-object v0, v3

    .line 698
    :goto_1
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda30;

    invoke-direct {v2, p0, v3, v0, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda30;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONObject;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$buySkin$38$ru-stalker-cs-MpLobby(Lru/stalker/cs/ShopApi$Reply;ILjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 5

    .line 1096
    const-string v0, "balance"

    const/16 v1, 0x199

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v2

    if-nez v2, :cond_0

    iget v2, p1, Lru/stalker/cs/ShopApi$Reply;->code:I

    if-ne v2, v1, :cond_3

    iget-object v2, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "error"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "owned"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1097
    :cond_0
    invoke-virtual {p1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result p6

    if-eqz p6, :cond_1

    iget-object p1, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iget-wide v1, p0, Lru/stalker/cs/MpLobby;->balance:J

    int-to-long v3, p2

    sub-long/2addr v1, v3

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/cs/MpLobby;->balance:J

    .line 1098
    :cond_1
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->ownedSkins:Ljava/util/Set;

    invoke-interface {p1, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1099
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u0444\u043e\u0440\u043c\u0430 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u043a\u0443\u043f\u043b\u0435\u043d\u0430"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1100
    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    .line 1101
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->top:Lru/stalker/cs/MpLobby$TopBar;

    iget-object p2, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    iget-wide v0, p0, Lru/stalker/cs/MpLobby;->balance:J

    invoke-virtual {p1, p2, v0, v1}, Lru/stalker/cs/MpLobby$TopBar;->bind(Lorg/json/JSONObject;J)V

    .line 1102
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "mp_skin"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1103
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u0424\u043e\u0440\u043c\u0430 \u00ab"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb \u0432\u0430\u0448\u0430 \u0438 \u0443\u0436\u0435 \u043d\u0430\u0434\u0435\u0442\u0430"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    .line 1104
    iget p1, p0, Lru/stalker/cs/MpLobby;->tab:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_2

    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->buildTab(I)V

    .line 1105
    :cond_2
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->refreshHero()V

    return-void

    .line 1108
    :cond_3
    invoke-interface {p6}, Ljava/lang/Runnable;->run()V

    if-nez p1, :cond_4

    .line 1109
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c \u2014 \u0436\u0435\u0442\u043e\u043d\u044b \u043d\u0435 \u0441\u043f\u0438\u0441\u0430\u043d\u044b"

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    return-void

    .line 1110
    :cond_4
    iget p2, p1, Lru/stalker/cs/ShopApi$Reply;->code:I

    const/16 p3, 0x192

    if-ne p2, p3, :cond_5

    .line 1111
    iget-object p1, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iget-wide p2, p0, Lru/stalker/cs/MpLobby;->balance:J

    invoke-virtual {p1, v0, p2, p3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/cs/MpLobby;->balance:J

    .line 1112
    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    .line 1113
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cs/MpLobby$Host;->openTopup()V

    return-void

    .line 1114
    :cond_5
    iget p2, p1, Lru/stalker/cs/ShopApi$Reply;->code:I

    if-ne p2, v1, :cond_6

    .line 1115
    const-string p1, "\u0426\u0435\u043d\u0430 \u043e\u0431\u043d\u043e\u0432\u0438\u043b\u0430\u0441\u044c \u2014 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0444\u043e\u0440\u043c\u0443 \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 1116
    iput-object p1, p0, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    .line 1117
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->refresh()V

    return-void

    .line 1118
    :cond_6
    iget p2, p1, Lru/stalker/cs/ShopApi$Reply;->code:I

    const/16 p3, 0x193

    if-ne p2, p3, :cond_7

    const-string p1, "\u041a\u043e\u0448\u0435\u043b\u0451\u043a \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0443 \u2014 \u043d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    return-void

    .line 1119
    :cond_7
    iget p1, p1, Lru/stalker/cs/ShopApi$Reply;->code:I

    const/16 p2, 0x1ad

    if-ne p1, p2, :cond_8

    const-string p1, "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u0447\u0430\u0441\u0442\u043e \u2014 \u043f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u043c\u0438\u043d\u0443\u0442\u0443"

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    return-void

    .line 1120
    :cond_8
    const-string p1, "\u042d\u0442\u0430 \u0444\u043e\u0440\u043c\u0430 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buySkin$39$ru-stalker-cs-MpLobby(Ljava/lang/String;Ljava/lang/String;ILjava/io/File;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 8

    .line 0
    const-string v0, "skin:"

    .line 1087
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1088
    const-string v2, "w"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1089
    const-string p1, "s"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1090
    const-string p1, "n"

    const/4 v0, 0x1

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1091
    const-string p1, "p"

    invoke-virtual {v1, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1092
    const-string p1, "buy"

    invoke-static {p4, p1, v1}, Lru/stalker/cs/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    move-object v2, p1

    .line 1095
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda77;

    move-object v1, p0

    move-object v4, p2

    move v3, p3

    move-object v5, p5

    move-object v6, p6

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda77;-><init>(Lru/stalker/cs/MpLobby;Lru/stalker/cs/ShopApi$Reply;ILjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$createAndQueue$58$ru-stalker-cs-MpLobby(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1541
    iget-boolean v0, p0, Lru/stalker/cs/MpLobby;->searching:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lru/stalker/cs/MpLobby;->searchSeq:I

    if-ne p1, v0, :cond_0

    invoke-direct {p0, p2, p3, p1}, Lru/stalker/cs/MpLobby;->createAndQueue(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$createAndQueue$59$ru-stalker-cs-MpLobby(I)V
    .locals 1

    .line 1557
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/cs/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$createAndQueue$60$ru-stalker-cs-MpLobby(ILjava/lang/String;Ljava/lang/String;Lru/stalker/cs/ShopApi$Reply;)V
    .locals 3

    .line 1536
    iget-boolean v0, p0, Lru/stalker/cs/MpLobby;->searching:Z

    if-eqz v0, :cond_9

    iget v0, p0, Lru/stalker/cs/MpLobby;->searchSeq:I

    if-eq p1, v0, :cond_0

    goto/16 :goto_5

    :cond_0
    if-eqz p4, :cond_5

    .line 1537
    invoke-virtual {p4}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 1549
    :cond_1
    iget-object p2, p4, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const/4 v0, 0x0

    if-nez p2, :cond_2

    move-object p2, v0

    goto :goto_0

    :cond_2
    iget-object p2, p4, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p4, "room"

    invoke-virtual {p2, p4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    :goto_0
    if-nez p2, :cond_3

    goto :goto_1

    .line 1550
    :cond_3
    const-string p4, "id"

    invoke-virtual {p2, p4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    const/4 p2, 0x1

    .line 1551
    iput-boolean p2, p0, Lru/stalker/cs/MpLobby;->queued:Z

    .line 1552
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cs/MpLobby;->queueSince:J

    .line 1553
    iget-object p2, p0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string p4, "\u0416\u0414\u0423 \u0421\u041e\u041f\u0415\u0420\u041d\u0418\u041a\u0410"

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1554
    iget-object p2, p0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "\u0436\u0434\u0443 \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0430: \u0431\u043e\u0439 "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u0432 \u043e\u0447\u0435\u0440\u0435\u0434\u0438"

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1556
    invoke-direct {p0, p3}, Lru/stalker/cs/MpLobby;->have(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_4

    sget-object p2, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-boolean p2, p2, Lru/stalker/cs/DownloadService$State;->running:Z

    if-nez p2, :cond_4

    iget-object p2, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-static {p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p2, p3}, Lru/stalker/cs/MpLobby$Host;->startMpDownload(Ljava/util/List;)V

    .line 1557
    :cond_4
    iget-object p2, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance p3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda17;

    invoke-direct {p3, p0, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda17;-><init>(Lru/stalker/cs/MpLobby;I)V

    const-wide/16 v0, 0x7d0

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_5
    :goto_2
    if-nez p4, :cond_6

    .line 1538
    const-string v0, "\u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438"

    goto :goto_3

    :cond_6
    iget v0, p4, Lru/stalker/cs/ShopApi$Reply;->code:I

    invoke-static {p4}, Lru/stalker/cs/SocialApi;->error(Lru/stalker/cs/ShopApi$Reply;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0441\u0431\u043e\u0440: \u043e\u0442\u043a\u0430\u0437 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    if-eqz p4, :cond_7

    .line 1540
    iget v0, p4, Lru/stalker/cs/ShopApi$Reply;->code:I

    const/16 v1, 0x1ad

    if-ne v0, v1, :cond_7

    .line 1541
    iget-object p4, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p1, p2, p3}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cs/MpLobby;ILjava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, 0x1388

    invoke-virtual {p4, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_7
    if-nez p4, :cond_8

    .line 1544
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_4

    :cond_8
    invoke-static {p4}, Lru/stalker/cs/SocialApi;->error(Lru/stalker/cs/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_4
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    .line 1545
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->stopSearchUi()V

    .line 1546
    const-string p1, "\u043e\u0448\u0438\u0431\u043a\u0430 \u0441\u0431\u043e\u0440\u0430"

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->flushLog(Ljava/lang/String;)V

    :cond_9
    :goto_5
    return-void
.end method

.method synthetic lambda$findStep$52$ru-stalker-cs-MpLobby(ILjava/util/Set;)V
    .locals 0

    .line 1456
    invoke-direct {p0, p1, p2}, Lru/stalker/cs/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$findStep$53$ru-stalker-cs-MpLobby(ILjava/util/Set;)V
    .locals 0

    .line 1505
    invoke-direct {p0, p1, p2}, Lru/stalker/cs/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$findStep$54$ru-stalker-cs-MpLobby(ILorg/json/JSONObject;Ljava/util/Set;)V
    .locals 28

    .line 0
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 1421
    iget-boolean v4, v0, Lru/stalker/cs/MpLobby;->searching:Z

    if-eqz v4, :cond_20

    iget v4, v0, Lru/stalker/cs/MpLobby;->searchSeq:I

    if-eq v1, v4, :cond_0

    goto/16 :goto_f

    :cond_0
    if-eqz v2, :cond_1

    .line 1422
    iput-object v2, v0, Lru/stalker/cs/MpLobby;->coop:Lorg/json/JSONObject;

    goto :goto_0

    .line 1423
    :cond_1
    const-string v4, "\u043f\u043e\u0438\u0441\u043a: \u0441\u043f\u0438\u0441\u043e\u043a \u0431\u043e\u0451\u0432 \u043d\u0435 \u043f\u043e\u043b\u0443\u0447\u0435\u043d"

    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1424
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const/4 v6, 0x0

    if-nez v2, :cond_2

    move-object v7, v6

    goto :goto_1

    .line 1425
    :cond_2
    const-string v7, "mine"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 1426
    :goto_1
    iget-boolean v8, v0, Lru/stalker/cs/MpLobby;->queued:Z

    const-string v9, "\u0421\u041e\u041f\u0415\u0420\u041d\u0418\u041a \u041d\u0410\u0419\u0414\u0415\u041d"

    const-string v10, "id"

    const/4 v11, 0x0

    if-eqz v8, :cond_6

    if-eqz v2, :cond_6

    if-nez v7, :cond_3

    move-object v8, v6

    goto :goto_2

    .line 1427
    :cond_3
    const-string v8, "members"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    :goto_2
    if-eqz v7, :cond_5

    .line 1428
    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iget-object v13, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4

    goto :goto_3

    :cond_4
    if-eqz v8, :cond_6

    .line 1435
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-lez v12, :cond_6

    .line 1436
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    invoke-virtual {v8, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v4, "nick"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0432 \u0431\u043e\u0439 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u0432\u0441\u0442\u0443\u043f\u0438\u043b "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2014 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u044e \u0438\u0433\u0440\u0443"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1437
    iput-boolean v11, v0, Lru/stalker/cs/MpLobby;->queued:Z

    .line 1438
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1439
    invoke-direct {v0}, Lru/stalker/cs/MpLobby;->bindParty()V

    .line 1440
    invoke-direct/range {p0 .. p1}, Lru/stalker/cs/MpLobby;->launchMine(I)V

    return-void

    .line 1429
    :cond_5
    :goto_3
    iget-object v8, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "\u0441\u0432\u043e\u0439 \u0431\u043e\u0439 "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u043f\u0440\u043e\u043f\u0430\u043b \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u2014 \u0438\u0449\u0443 \u0437\u0430\u043d\u043e\u0432\u043e"

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1430
    iput-boolean v11, v0, Lru/stalker/cs/MpLobby;->queued:Z

    .line 1431
    iput-boolean v11, v0, Lru/stalker/cs/MpLobby;->queueOwn:Z

    .line 1432
    iput-object v6, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    .line 1433
    iput-wide v4, v0, Lru/stalker/cs/MpLobby;->searchStart:J

    .line 1434
    iget-object v8, v0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string v12, "\u041f\u041e\u0418\u0421\u041a \u0411\u041e\u042f"

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1446
    :cond_6
    iget-boolean v8, v0, Lru/stalker/cs/MpLobby;->queued:Z

    const-string v12, "mp_bots"

    const/4 v13, 0x1

    if-eqz v8, :cond_7

    if-eqz v7, :cond_7

    const-string v8, "role"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v14, "host"

    invoke-virtual {v14, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    iget-wide v14, v0, Lru/stalker/cs/MpLobby;->queueSince:J

    sub-long v14, v4, v14

    const-wide/16 v16, 0x3a98

    cmp-long v8, v14, v16

    if-ltz v8, :cond_7

    iget-object v8, v0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    .line 1447
    invoke-interface {v8, v12, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 1448
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0437\u0430 15 \u0441 \u043d\u0438\u043a\u0442\u043e \u043d\u0435 \u0432\u0441\u0442\u0443\u043f\u0438\u043b \u0432 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2014 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u044e \u0431\u043e\u0439 \u0441 \u0431\u043e\u0442\u0430\u043c\u0438"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1449
    iput-boolean v11, v0, Lru/stalker/cs/MpLobby;->queued:Z

    .line 1450
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string v3, "\u0411\u041e\u0419 \u0421 \u0411\u041e\u0422\u0410\u041c\u0418"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1451
    invoke-direct {v0}, Lru/stalker/cs/MpLobby;->bindParty()V

    .line 1452
    invoke-direct/range {p0 .. p1}, Lru/stalker/cs/MpLobby;->launchMine(I)V

    return-void

    .line 1455
    :cond_7
    iget-boolean v8, v0, Lru/stalker/cs/MpLobby;->queued:Z

    const-wide/16 v14, 0x7d0

    if-eqz v8, :cond_8

    iget-boolean v6, v0, Lru/stalker/cs/MpLobby;->queueOwn:Z

    if-eqz v6, :cond_8

    .line 1456
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v4, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda45;

    invoke-direct {v4, v0, v1, v3}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda45;-><init>(Lru/stalker/cs/MpLobby;ILjava/util/Set;)V

    invoke-virtual {v2, v4, v14, v15}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_8
    if-eqz v8, :cond_9

    .line 1462
    iget-wide v14, v0, Lru/stalker/cs/MpLobby;->queueSince:J

    sub-long v14, v4, v14

    const-wide/16 v18, 0x2710

    cmp-long v6, v14, v18

    if-ltz v6, :cond_9

    iget-object v6, v0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v6, v12, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_9

    .line 1463
    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1464
    sget-object v8, Lru/stalker/cs/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    array-length v12, v8

    move v14, v11

    :goto_4
    if-ge v14, v12, :cond_a

    aget-object v15, v8, v14

    aget-object v15, v15, v11

    invoke-interface {v6, v15}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    :cond_9
    move-object v6, v3

    .line 1466
    :cond_a
    iget-boolean v8, v0, Lru/stalker/cs/MpLobby;->queued:Z

    const-string v12, "at"

    if-eqz v8, :cond_b

    if-eqz v7, :cond_b

    invoke-virtual {v7, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    goto :goto_5

    :cond_b
    const-wide v7, 0x7fffffffffffffffL

    :goto_5
    if-nez v2, :cond_c

    const/4 v2, 0x0

    goto :goto_6

    .line 1469
    :cond_c
    const-string v14, "open"

    invoke-virtual {v2, v14}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    :goto_6
    move v14, v11

    move/from16 v20, v14

    move/from16 v21, v20

    const/4 v11, 0x0

    const/4 v15, 0x0

    .line 1470
    :goto_7
    const-string v13, "max"

    move-wide/from16 v22, v4

    const-string v4, "mode"

    const-string v5, "ready"

    move-wide/from16 v24, v7

    const-string v7, "size"

    if-eqz v2, :cond_18

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v14, v8, :cond_18

    .line 1471
    invoke-virtual {v2, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_d

    const/4 v4, 0x0

    goto :goto_8

    .line 1472
    :cond_d
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cs/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_8
    move-object/from16 p2, v2

    move-object/from16 v19, v9

    if-eqz v4, :cond_16

    const/4 v2, 0x1

    .line 1473
    invoke-virtual {v8, v7, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    const/16 v2, 0x8

    invoke-virtual {v8, v13, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-lt v9, v2, :cond_e

    goto/16 :goto_a

    .line 1474
    :cond_e
    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    const-string v9, "queue"

    if-eqz v2, :cond_f

    move/from16 v2, v20

    add-int/lit8 v20, v2, 0x1

    goto :goto_9

    :cond_f
    move/from16 v2, v20

    .line 1475
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v13

    if-eqz v13, :cond_10

    add-int/lit8 v21, v21, 0x1

    :cond_10
    move/from16 v20, v2

    .line 1476
    :goto_9
    invoke-interface {v6, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_11

    goto :goto_b

    .line 1477
    :cond_11
    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    if-eqz v15, :cond_12

    .line 1478
    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v15, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-le v2, v4, :cond_17

    :cond_12
    move-object v15, v8

    goto :goto_b

    .line 1479
    :cond_13
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_17

    .line 1480
    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long v2, v4, v24

    if-gtz v2, :cond_17

    if-nez v2, :cond_14

    .line 1481
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    if-eqz v2, :cond_14

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v7, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_14

    goto :goto_b

    :cond_14
    if-eqz v11, :cond_15

    .line 1482
    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v26

    cmp-long v2, v4, v26

    if-gez v2, :cond_17

    :cond_15
    move-object v11, v8

    goto :goto_b

    :cond_16
    :goto_a
    move/from16 v2, v20

    move/from16 v20, v2

    :cond_17
    :goto_b
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v2, p2

    move-object/from16 v9, v19

    move-wide/from16 v4, v22

    move-wide/from16 v7, v24

    goto/16 :goto_7

    :cond_18
    move-object/from16 v19, v9

    move/from16 v2, v20

    move/from16 v8, v21

    if-nez v15, :cond_19

    move-object v15, v11

    :cond_19
    if-eqz v15, :cond_1b

    .line 1486
    invoke-virtual {v15, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1487
    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v15, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1a

    const-string v11, ""

    goto :goto_c

    :cond_1a
    const-string v11, " (\u0436\u0434\u0451\u0442 \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0430)"

    :goto_c
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, ", \u0432\u044b\u0431\u0440\u0430\u043d "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "/"

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_d

    .line 1488
    :cond_1b
    const-string v4, ", \u043f\u043e\u0434\u0445\u043e\u0434\u044f\u0449\u0438\u0445 \u043d\u0435\u0442"

    :goto_d
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u043f\u043e\u0438\u0441\u043a: \u0433\u043e\u0442\u043e\u0432\u044b\u0445 \u0431\u043e\u0451\u0432 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", \u0432 \u043e\u0447\u0435\u0440\u0435\u0434\u0438 "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1486
    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    if-eqz v15, :cond_1e

    .line 1490
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1c

    const-string v9, "\u0411\u041e\u0419 \u041d\u0410\u0419\u0414\u0415\u041d"

    goto :goto_e

    :cond_1c
    move-object/from16 v9, v19

    :goto_e
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1491
    iget-boolean v2, v0, Lru/stalker/cs/MpLobby;->queued:Z

    if-eqz v2, :cond_1d

    iget-object v2, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    invoke-virtual {v15, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0443\u0445\u043e\u0436\u0443 \u0438\u0437 \u0441\u0432\u043e\u0435\u0433\u043e \u0431\u043e\u044f "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u0432 "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    :cond_1d
    const/4 v2, 0x0

    .line 1493
    iput-boolean v2, v0, Lru/stalker/cs/MpLobby;->queued:Z

    const/4 v2, 0x0

    .line 1494
    iput-object v2, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    .line 1495
    invoke-direct {v0, v15, v1}, Lru/stalker/cs/MpLobby;->joinAndStart(Lorg/json/JSONObject;I)V

    return-void

    .line 1498
    :cond_1e
    iget-boolean v2, v0, Lru/stalker/cs/MpLobby;->queued:Z

    if-nez v2, :cond_1f

    iget-wide v4, v0, Lru/stalker/cs/MpLobby;->searchStart:J

    sub-long v4, v22, v4

    const-wide/16 v6, 0x1b58

    cmp-long v2, v4, v6

    if-ltz v2, :cond_1f

    .line 1499
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1500
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v3

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    int-to-double v5, v5

    mul-double/2addr v3, v5

    double-to-int v3, v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 1501
    const-string v3, "\u043f\u043e\u0438\u0441\u043a: \u0437\u0430 7 \u0441 \u0433\u043e\u0442\u043e\u0432\u044b\u0445 \u0431\u043e\u0451\u0432 \u043d\u0435\u0442 \u2014 \u0441\u043e\u0431\u0438\u0440\u0430\u044e \u0441\u0432\u043e\u0439 \u0438 \u0436\u0434\u0443 \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0430"

    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1502
    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->randomMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3, v1}, Lru/stalker/cs/MpLobby;->createAndQueue(Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    .line 1505
    :cond_1f
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v4, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda46;

    invoke-direct {v4, v0, v1, v3}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda46;-><init>(Lru/stalker/cs/MpLobby;ILjava/util/Set;)V

    const-wide/16 v5, 0x7d0

    invoke-virtual {v2, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_20
    :goto_f
    return-void
.end method

.method synthetic lambda$findStep$55$ru-stalker-cs-MpLobby(ILjava/util/Set;)V
    .locals 4

    .line 0
    const-string v0, "coop?me="

    const/4 v1, 0x0

    .line 1414
    :try_start_0
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&g=cs"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v0

    .line 1415
    invoke-virtual {v0}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1417
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u043f\u043e\u0438\u0441\u043a: \u0441\u043f\u0438\u0441\u043e\u043a \u0431\u043e\u0451\u0432: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1420
    :cond_0
    :goto_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda43;

    invoke-direct {v2, p0, p1, v1, p2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda43;-><init>(Lru/stalker/cs/MpLobby;ILorg/json/JSONObject;Ljava/util/Set;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$joinAndStart$56$ru-stalker-cs-MpLobby(I)V
    .locals 1

    .line 1525
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/cs/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$joinAndStart$57$ru-stalker-cs-MpLobby(ILru/stalker/cs/ShopApi$Reply;)V
    .locals 3

    .line 1521
    iget-boolean v0, p0, Lru/stalker/cs/MpLobby;->searching:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lru/stalker/cs/MpLobby;->searchSeq:I

    if-eq p1, v0, :cond_0

    goto :goto_3

    :cond_0
    if-eqz p2, :cond_2

    .line 1522
    invoke-virtual {p2}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1528
    :cond_1
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->launchMine(I)V

    return-void

    :cond_2
    :goto_0
    if-nez p2, :cond_3

    .line 1523
    const-string v0, "\u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438"

    goto :goto_1

    :cond_3
    iget v0, p2, Lru/stalker/cs/ShopApi$Reply;->code:I

    invoke-static {p2}, Lru/stalker/cs/SocialApi;->error(Lru/stalker/cs/ShopApi$Reply;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0432\u0445\u043e\u0434: \u043e\u0442\u043a\u0430\u0437 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    if-nez p2, :cond_4

    .line 1524
    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_2

    :cond_4
    invoke-static {p2}, Lru/stalker/cs/SocialApi;->error(Lru/stalker/cs/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    :goto_2
    invoke-direct {p0, p2}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    .line 1525
    iget-object p2, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cs/MpLobby;I)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    :goto_3
    return-void
.end method

.method synthetic lambda$launchMine$61$ru-stalker-cs-MpLobby(I)V
    .locals 0

    .line 1577
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->launchMine(I)V

    return-void
.end method

.method synthetic lambda$launchMine$63$ru-stalker-cs-MpLobby(I)V
    .locals 1

    .line 1592
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/cs/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$launchMine$64$ru-stalker-cs-MpLobby(I)V
    .locals 0

    .line 1596
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->launchMine(I)V

    return-void
.end method

.method synthetic lambda$launchMine$66$ru-stalker-cs-MpLobby(ILorg/json/JSONObject;)V
    .locals 16

    .line 0
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    .line 1571
    iget-boolean v3, v0, Lru/stalker/cs/MpLobby;->searching:Z

    if-eqz v3, :cond_b

    iget v3, v0, Lru/stalker/cs/MpLobby;->searchSeq:I

    if-eq v1, v3, :cond_0

    goto/16 :goto_2

    :cond_0
    if-nez v2, :cond_1

    const/4 v4, 0x0

    goto :goto_0

    .line 1572
    :cond_1
    const-string v4, "mine"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    :goto_0
    if-nez v4, :cond_2

    .line 1573
    const-string v2, "\u0441\u0432\u043e\u044f \u043a\u043e\u043c\u043d\u0430\u0442\u0430 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 (\u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d\u0430?) \u2014 \u0438\u0449\u0443 \u0434\u0440\u0443\u0433\u043e\u0439 \u0431\u043e\u0439"

    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    const-string v2, "\u0411\u043e\u0439 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d \u2014 \u0438\u0449\u0443 \u0434\u0440\u0443\u0433\u043e\u0439"

    invoke-direct {v0, v2}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    invoke-direct {v0}, Lru/stalker/cs/MpLobby;->checked()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lru/stalker/cs/MpLobby;->findStep(ILjava/util/Set;)V

    return-void

    .line 1574
    :cond_2
    iput-object v2, v0, Lru/stalker/cs/MpLobby;->coop:Lorg/json/JSONObject;

    .line 1575
    const-string v2, "role"

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "host"

    invoke-virtual {v6, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    const-string v7, "id"

    if-eqz v5, :cond_3

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    .line 1576
    :cond_3
    const-string v5, "mode"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lru/stalker/cs/MpLobby;->mapOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 1577
    invoke-direct {v0, v8}, Lru/stalker/cs/MpLobby;->have(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_4

    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda72;

    invoke-direct {v2, v0, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda72;-><init>(Lru/stalker/cs/MpLobby;I)V

    invoke-direct {v0, v8, v2}, Lru/stalker/cs/MpLobby;->downloadThen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 1578
    :cond_4
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    const-string v9, "room"

    const-string v10, "leave"

    const-string v11, "action"

    const-wide/16 v12, 0x0

    if-nez v8, :cond_7

    const-string v8, "waitReady"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_7

    const-string v8, "ready"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_7

    .line 1579
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 1580
    iget-wide v5, v0, Lru/stalker/cs/MpLobby;->waitHostSince:J

    cmp-long v5, v5, v12

    if-nez v5, :cond_5

    .line 1581
    iput-wide v2, v0, Lru/stalker/cs/MpLobby;->waitHostSince:J

    .line 1582
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "\u0436\u0434\u0443 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430: \u043a\u043e\u043c\u043d\u0430\u0442\u0430 "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u0435\u0449\u0451 \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0442\u0430 \u043d\u0430 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0435"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1584
    const-string v5, "\u0421\u043e\u043f\u0435\u0440\u043d\u0438\u043a \u043d\u0430\u0439\u0434\u0435\u043d! \u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442 \u043a\u0430\u0440\u0442\u0443 \u2014 \u043e\u0431\u044b\u0447\u043d\u043e \u0434\u043e \u043c\u0438\u043d\u0443\u0442\u044b. \u041d\u0435 \u043e\u0442\u043c\u0435\u043d\u044f\u0439\u0442\u0435 \u043f\u043e\u0438\u0441\u043a"

    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    .line 1586
    :cond_5
    iget-wide v5, v0, Lru/stalker/cs/MpLobby;->waitHostSince:J

    sub-long v5, v2, v5

    const-wide/32 v14, 0x249f0

    cmp-long v5, v5, v14

    if-lez v5, :cond_6

    .line 1587
    const-string v5, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b \u0431\u043e\u0439 \u0437\u0430 150 \u0441 \u2014 \u0443\u0445\u043e\u0436\u0443 \u0438 \u0438\u0449\u0443 \u0434\u0440\u0443\u0433\u043e\u0439"

    invoke-direct {v0, v5}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1588
    iput-wide v12, v0, Lru/stalker/cs/MpLobby;->waitHostSince:J

    .line 1589
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v11, v10, v9, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    new-instance v5, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda73;

    invoke-direct {v5}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda73;-><init>()V

    invoke-direct {v0, v4, v5}, Lru/stalker/cs/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/cs/MpLobby$Done;)V

    .line 1590
    iput-wide v2, v0, Lru/stalker/cs/MpLobby;->searchStart:J

    .line 1591
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string v3, "\u041f\u041e\u0418\u0421\u041a \u0411\u041e\u042f"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1592
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda74;

    invoke-direct {v3, v0, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda74;-><init>(Lru/stalker/cs/MpLobby;I)V

    const-wide/16 v4, 0x5dc

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 1595
    :cond_6
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string v3, "\u041a\u041e\u041c\u0410\u041d\u0414\u0418\u0420 \u0413\u0420\u0423\u0417\u0418\u0422 \u0411\u041e\u0419"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1596
    iget-object v2, v0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda75;

    invoke-direct {v3, v0, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda75;-><init>(Lru/stalker/cs/MpLobby;I)V

    const-wide/16 v4, 0x9c4

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 1599
    :cond_7
    iput-wide v12, v0, Lru/stalker/cs/MpLobby;->waitHostSince:J

    .line 1600
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v14, "size"

    .line 1601
    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    const-string v15, "max"

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v15

    const-string v12, "relay"

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v3, "\u0437\u0430\u043f\u0443\u0441\u043a \u0438\u0433\u0440\u044b: \u043a\u043e\u043c\u043d\u0430\u0442\u0430 "

    invoke-direct {v13, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", \u0440\u043e\u043b\u044c "

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", \u0438\u0433\u0440\u043e\u043a\u043e\u0432 "

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 "

    invoke-virtual {v13, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1600
    invoke-direct {v0, v1}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1604
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1605
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    .line 1606
    iput-object v3, v0, Lru/stalker/cs/MpLobby;->searchRoom:Ljava/lang/String;

    .line 1607
    invoke-direct {v0}, Lru/stalker/cs/MpLobby;->stopSearchUi()V

    .line 1608
    iget-object v3, v0, Lru/stalker/cs/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->show(Landroid/widget/FrameLayout;)V

    .line 1609
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, v0, Lru/stalker/cs/MpLobby;->launchedAt:J

    .line 1610
    iget-object v3, v0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    iget-object v5, v0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    const-string v6, "nick"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Lru/stalker/cs/MpLobby$Host;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a

    const-wide/16 v4, 0x0

    .line 1612
    iput-wide v4, v0, Lru/stalker/cs/MpLobby;->launchedAt:J

    if-eqz v2, :cond_8

    .line 1613
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, " \u2014 \u0440\u0430\u0441\u043f\u0443\u0441\u043a\u0430\u044e \u0441\u0432\u043e\u0439 \u0431\u043e\u0439 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_1

    :cond_8
    const-string v4, ""

    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0437\u0430\u043f\u0443\u0441\u043a \u043d\u0435 \u043d\u0430\u0447\u0430\u043b\u0441\u044f: "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 1614
    invoke-direct {v0, v3}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    if-eqz v2, :cond_9

    .line 1615
    filled-new-array {v11, v10, v9, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda76;

    invoke-direct {v2}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda76;-><init>()V

    invoke-direct {v0, v1, v2}, Lru/stalker/cs/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/cs/MpLobby$Done;)V

    .line 1616
    :cond_9
    const-string v1, "\u043e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    invoke-direct {v0, v1}, Lru/stalker/cs/MpLobby;->flushLog(Ljava/lang/String;)V

    return-void

    .line 1619
    :cond_a
    const-string v1, "\u0437\u0430\u043f\u0443\u0441\u043a \u0431\u043e\u044f"

    invoke-direct {v0, v1}, Lru/stalker/cs/MpLobby;->flushLog(Ljava/lang/String;)V

    :cond_b
    :goto_2
    return-void
.end method

.method synthetic lambda$launchMine$67$ru-stalker-cs-MpLobby(I)V
    .locals 4

    .line 0
    const-string v0, "coop?me="

    const/4 v1, 0x0

    .line 1566
    :try_start_0
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&g=cs"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v0

    .line 1567
    invoke-virtual {v0}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 1570
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda23;

    invoke-direct {v2, p0, p1, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda23;-><init>(Lru/stalker/cs/MpLobby;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$liveRow$72$ru-stalker-cs-MpLobby(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 1813
    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lru/stalker/cs/MpLobby;->showCard(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$measurePing$6$ru-stalker-cs-MpLobby(J)V
    .locals 2

    .line 0
    const-wide v0, 0x7fffffffffffffffL

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    long-to-int p1, p1

    .line 322
    :goto_0
    iput p1, p0, Lru/stalker/cs/MpLobby;->ping:I

    if-gez p1, :cond_1

    .line 323
    const-string p1, "\u041d\u0415\u0422 \u0421\u0412\u042f\u0417\u0418"

    goto :goto_1

    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u043c\u0441"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u043f\u0438\u043d\u0433 \u0434\u043e \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0438 5.181.108.174:5450: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 324
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->bindServer()V

    return-void
.end method

.method synthetic lambda$measurePing$7$ru-stalker-cs-MpLobby()V
    .locals 9

    .line 0
    const-wide v0, 0x7fffffffffffffffL

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_0

    .line 314
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 315
    :try_start_0
    new-instance v5, Ljava/net/Socket;

    invoke-direct {v5}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 316
    :try_start_1
    new-instance v6, Ljava/net/InetSocketAddress;

    const-string v7, "5.181.108.174"

    const/16 v8, 0x154a

    invoke-direct {v6, v7, v8}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v7, 0x9c4

    invoke-virtual {v5, v6, v7}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 317
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v3

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 318
    :try_start_2
    invoke-virtual {v5}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception v3

    .line 315
    :try_start_3
    invoke-virtual {v5}, Ljava/net/Socket;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v4

    :try_start_4
    invoke-virtual {v3, v4}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v3
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 321
    :cond_0
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v3, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda68;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda68;-><init>(Lru/stalker/cs/MpLobby;J)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$openSection$0$ru-stalker-cs-MpLobby(I)V
    .locals 0

    .line 227
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$personRow$76$ru-stalker-cs-MpLobby(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 2004
    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lru/stalker/cs/MpLobby;->showCard(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$pickMap$47$ru-stalker-cs-MpLobby(Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 3

    .line 1246
    iget-object p3, p0, Lru/stalker/cs/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mp_map_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1247
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1248
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->bindData()V

    return-void
.end method

.method synthetic lambda$pickMap$48$ru-stalker-cs-MpLobby(Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 0

    .line 1254
    iget-object p2, p0, Lru/stalker/cs/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$post$71$ru-stalker-cs-MpLobby(Lorg/json/JSONObject;Lru/stalker/cs/MpLobby$Done;)V
    .locals 2

    .line 1698
    :try_start_0
    const-string v0, "coop"

    invoke-static {v0, p1}, Lru/stalker/cs/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 1700
    :goto_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda64;

    invoke-direct {v1, p2, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda64;-><init>(Lru/stalker/cs/MpLobby$Done;Lru/stalker/cs/ShopApi$Reply;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$rankRow$28$ru-stalker-cs-MpLobby(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 723
    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lru/stalker/cs/MpLobby;->showCard(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$refresh$1$ru-stalker-cs-MpLobby(Ljava/util/Set;)V
    .locals 1

    .line 275
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ownedSkins:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ownedSkins:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method synthetic lambda$refresh$2$ru-stalker-cs-MpLobby(Lorg/json/JSONArray;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    return-void
.end method

.method synthetic lambda$refresh$3$ru-stalker-cs-MpLobby(Lorg/json/JSONObject;)V
    .locals 0

    .line 292
    iput-object p1, p0, Lru/stalker/cs/MpLobby;->hq:Lorg/json/JSONObject;

    return-void
.end method

.method synthetic lambda$refresh$4$ru-stalker-cs-MpLobby(Lorg/json/JSONObject;Lorg/json/JSONObject;JI)V
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    .line 301
    iput-object p1, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    :cond_0
    if-eqz p2, :cond_1

    .line 302
    iput-object p2, p0, Lru/stalker/cs/MpLobby;->coop:Lorg/json/JSONObject;

    :cond_1
    const-wide/16 p1, 0x0

    cmp-long p1, p3, p1

    if-ltz p1, :cond_2

    .line 303
    iput-wide p3, p0, Lru/stalker/cs/MpLobby;->balance:J

    :cond_2
    if-ltz p5, :cond_3

    .line 304
    iput p5, p0, Lru/stalker/cs/MpLobby;->online:I

    .line 305
    :cond_3
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->bindData()V

    return-void
.end method

.method synthetic lambda$refresh$5$ru-stalker-cs-MpLobby()V
    .locals 13

    .line 0
    const-string v0, "wallet?w="

    const-string v1, "me?id="

    const/4 v2, 0x0

    const-wide/16 v3, -0x1

    const/4 v5, -0x1

    .line 262
    :try_start_0
    iget-object v6, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v6}, Lru/stalker/cs/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v1

    .line 263
    iget-object v6, v1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-eqz v6, :cond_2

    .line 264
    invoke-virtual {v1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v6

    if-eqz v6, :cond_0

    iget-object v6, v1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v7, "profile"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :cond_0
    move-object v6, v2

    .line 265
    :goto_0
    :try_start_1
    iget-object v7, v1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v8, "counters"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 266
    const-string v8, "online"

    if-eqz v7, :cond_1

    :try_start_2
    invoke-virtual {v7, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    goto :goto_1

    :cond_1
    iget-object v1, v1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v1, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    :goto_1
    move v5, v1

    goto :goto_2

    :cond_2
    move-object v6, v2

    .line 268
    :goto_2
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v1}, Lru/stalker/cs/MpLobby$Host;->shopDir()Ljava/io/File;

    move-result-object v1

    iget-object v7, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v7}, Lru/stalker/cs/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lru/stalker/cs/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v7, "skins"

    if-eqz v1, :cond_4

    .line 270
    :try_start_3
    iget-object v1, v0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v8, "balance"

    invoke-virtual {v1, v8, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 271
    iget-object v0, v0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 273
    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1}, Ljava/util/HashSet;-><init>()V

    const/4 v8, 0x0

    .line 274
    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_3

    invoke-virtual {v0, v8}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 275
    :cond_3
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v8, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda24;

    invoke-direct {v8, p0, v1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda24;-><init>(Lru/stalker/cs/MpLobby;Ljava/util/Set;)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 278
    :cond_4
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-nez v0, :cond_5

    .line 279
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cs/MpLobby$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "prices"

    invoke-static {v0, v1}, Lru/stalker/cs/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v0

    .line 280
    invoke-virtual {v0}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, v0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 281
    iget-object v0, v0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 282
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v7, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda25;

    invoke-direct {v7, p0, v0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda25;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONArray;)V

    invoke-virtual {v1, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    .line 285
    :cond_5
    const-string v0, "id"

    if-eqz v6, :cond_6

    .line 286
    :try_start_4
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "coop?me="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&g=cs"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v1

    .line 287
    invoke-virtual {v1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v7

    if-eqz v7, :cond_6

    iget-object v1, v1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    move-object v2, v1

    :cond_6
    if-eqz v6, :cond_7

    .line 289
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "&me="

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_7
    const-string v0, ""

    :goto_4
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "mp?v=hq&g=cs"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object v0

    .line 290
    invoke-virtual {v0}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 291
    iget-object v0, v0, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    .line 292
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v7, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda26;

    invoke-direct {v7, p0, v0}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda26;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONObject;)V

    invoke-virtual {v1, v7}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :cond_8
    move-object v9, v2

    move-object v8, v6

    goto :goto_6

    :catch_0
    move-exception v0

    move-object v1, v2

    move-object v2, v6

    goto :goto_5

    :catch_1
    move-exception v0

    move-object v1, v2

    .line 295
    :goto_5
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    move-object v9, v1

    move-object v8, v2

    :goto_6
    move-wide v10, v3

    move v12, v5

    .line 300
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v6, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;

    move-object v7, p0

    invoke-direct/range {v6 .. v12}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda27;-><init>(Lru/stalker/cs/MpLobby;Lorg/json/JSONObject;Lorg/json/JSONObject;JI)V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$savePortrait$40$ru-stalker-cs-MpLobby(Lru/stalker/cs/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_0

    .line 1134
    invoke-virtual {p1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "profile"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1135
    iget-object p1, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    .line 1136
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->bindData()V

    .line 1137
    const-string p1, "\u041e\u0431\u043b\u0438\u043a \u0431\u043e\u0439\u0446\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 1138
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lru/stalker/cs/SocialApi;->error(Lru/stalker/cs/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->say(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$savePortrait$41$ru-stalker-cs-MpLobby(Lorg/json/JSONObject;)V
    .locals 2

    .line 1131
    :try_start_0
    const-string v0, "me"

    invoke-static {v0, p1}, Lru/stalker/cs/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 1133
    :goto_0
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda44;-><init>(Lru/stalker/cs/MpLobby;Lru/stalker/cs/ShopApi$Reply;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$showCard$73$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 1833
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->closeCard()V

    return-void
.end method

.method synthetic lambda$showCard$74$ru-stalker-cs-MpLobby(Landroid/widget/FrameLayout;Lorg/json/JSONObject;Lru/stalker/cs/MpLobby$Panel;)V
    .locals 1

    .line 1851
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    if-ne v0, p1, :cond_0

    if-eqz p2, :cond_0

    const-string p1, "profile"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p3, p1, p2}, Lru/stalker/cs/MpLobby;->fillCard(Lru/stalker/cs/MpLobby$Panel;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showCard$75$ru-stalker-cs-MpLobby(Ljava/lang/String;Landroid/widget/FrameLayout;Lru/stalker/cs/MpLobby$Panel;)V
    .locals 3

    .line 0
    const-string v0, "mp?v=card&id="

    const/4 v1, 0x0

    .line 1847
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cs/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cs/ShopApi$Reply;

    move-result-object p1

    .line 1848
    invoke-virtual {p1}, Lru/stalker/cs/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lru/stalker/cs/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p1

    .line 1851
    :catch_0
    :cond_0
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0, p2, v1, p3}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cs/MpLobby;Landroid/widget/FrameLayout;Lorg/json/JSONObject;Lru/stalker/cs/MpLobby$Panel;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$showResultOnce$8$ru-stalker-cs-MpLobby(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 404
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->closeCard()V

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cs/MpLobby;->startSearch(Ljava/util/Set;)V

    return-void
.end method

.method synthetic lambda$showResultOnce$9$ru-stalker-cs-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 408
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->closeCard()V

    return-void
.end method

.method synthetic lambda$showcase$34$ru-stalker-cs-MpLobby(Ljava/lang/String;)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    .line 938
    iget-object p1, p0, Lru/stalker/cs/MpLobby;->vitrina:Lru/stalker/cs/ModelView;

    if-eqz p1, :cond_0

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lru/stalker/cs/ModelView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showcase$35$ru-stalker-cs-MpLobby(Ljava/util/List;ILandroid/view/View;)V
    .locals 0

    .line 942
    invoke-direct {p0, p1, p2}, Lru/stalker/cs/MpLobby;->openSkins(Ljava/util/List;I)V

    return-void
.end method

.method synthetic lambda$showcase$36$ru-stalker-cs-MpLobby(Ljava/util/List;ILandroid/view/View;)V
    .locals 0

    .line 969
    invoke-direct {p0, p1, p2}, Lru/stalker/cs/MpLobby;->openSkins(Ljava/util/List;I)V

    return-void
.end method

.method synthetic lambda$wearSkin$37$ru-stalker-cs-MpLobby(Ljava/lang/String;)V
    .locals 7

    .line 1072
    :try_start_0
    const-string v0, "mp"

    const-string v1, "action"

    const-string v2, "skin"

    const-string v3, "skin"

    const-string v5, "w"

    iget-object v4, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v4}, Lru/stalker/cs/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    move-object v4, p1

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cs/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/cs/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cs/ShopApi$Reply;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method onHide()V
    .locals 3

    const/4 v0, 0x0

    .line 231
    iput-boolean v0, p0, Lru/stalker/cs/MpLobby;->visible:Z

    .line 232
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/cs/MpLobby;->poll:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 233
    iget-boolean v1, p0, Lru/stalker/cs/MpLobby;->searching:Z

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->cancelSearch(Z)V

    .line 234
    :cond_0
    const-string v0, "\u043b\u043e\u0431\u0431\u0438 \u0437\u0430\u043a\u0440\u044b\u0442\u043e"

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 235
    const-string v0, "\u0432\u044b\u0445\u043e\u0434 \u0438\u0437 \u043b\u043e\u0431\u0431\u0438"

    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->flushLog(Ljava/lang/String;)V

    return-void
.end method

.method onShow()V
    .locals 7

    const/4 v0, 0x1

    .line 213
    iput-boolean v0, p0, Lru/stalker/cs/MpLobby;->visible:Z

    const-wide/16 v0, 0x0

    .line 214
    iput-wide v0, p0, Lru/stalker/cs/MpLobby;->launchedAt:J

    .line 215
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v1}, Lru/stalker/cs/MpLobby$Host;->shopDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cs/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 216
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    const-string v1, "nick"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u043f\u043e\u043a\u0430 \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d"

    :goto_0
    iget-object v1, p0, Lru/stalker/cs/MpLobby;->host:Lru/stalker/cs/MpLobby$Host;

    invoke-interface {v1}, Lru/stalker/cs/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, "\u0435\u0441\u0442\u044c"

    goto :goto_1

    :cond_1
    const-string v1, "\u041d\u0415\u0422"

    :goto_1
    iget-object v2, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    .line 217
    invoke-direct {p0, v2}, Lru/stalker/cs/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lru/stalker/cs/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v4}, Lru/stalker/cs/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lru/stalker/cs/MpLobby;->have(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_2

    const-string v4, ""

    goto :goto_2

    :cond_2
    const-string v4, " (\u043d\u0435\u0442 \u0432 \u043a\u043e\u043f\u0438\u0438)"

    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u043b\u043e\u0431\u0431\u0438 \u043e\u0442\u043a\u0440\u044b\u0442\u043e: \u043f\u0440\u043e\u0444\u0438\u043b\u044c "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \u0438\u0433\u0440\u0430 "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \u0440\u0435\u0436\u0438\u043c "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \u043a\u0430\u0440\u0442\u0430 "

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 216
    invoke-direct {p0, v0}, Lru/stalker/cs/MpLobby;->log(Ljava/lang/String;)V

    .line 218
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->refresh()V

    .line 219
    invoke-direct {p0}, Lru/stalker/cs/MpLobby;->measurePing()V

    .line 220
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 221
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/MpLobby;->poll:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method openSection(Ljava/lang/String;)V
    .locals 5

    .line 226
    const-string v0, "gear"

    const-string v1, "friends"

    const-string v2, "fight"

    const-string v3, "custom"

    const-string v4, "top"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_0

    .line 227
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/MpLobby$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cs/MpLobby;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method view()Landroid/view/View;
    .locals 1

    .line 208
    iget-object v0, p0, Lru/stalker/cs/MpLobby;->root:Landroid/widget/FrameLayout;

    return-object v0
.end method
