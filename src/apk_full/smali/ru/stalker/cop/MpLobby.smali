.class final Lru/stalker/cop/MpLobby;
.super Ljava/lang/Object;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/MpLobby$Plate;,
        Lru/stalker/cop/MpLobby$Host;,
        Lru/stalker/cop/MpLobby$TopBar;,
        Lru/stalker/cop/MpLobby$MapCard;,
        Lru/stalker/cop/MpLobby$ModeCard;,
        Lru/stalker/cop/MpLobby$Panel;,
        Lru/stalker/cop/MpLobby$IconDrawable;,
        Lru/stalker/cop/MpLobby$Icons;,
        Lru/stalker/cop/MpLobby$SkinCard;,
        Lru/stalker/cop/MpLobby$Portrait;,
        Lru/stalker/cop/MpLobby$ShowcaseBg;,
        Lru/stalker/cop/MpLobby$Radar;,
        Lru/stalker/cop/MpLobby$CheckRow;,
        Lru/stalker/cop/MpLobby$Done;,
        Lru/stalker/cop/MpLobby$Bar;,
        Lru/stalker/cop/MpLobby$Dot;,
        Lru/stalker/cop/MpLobby$XpBar;
    }
.end annotation


# static fields
.field static final ACC:I = -0x1ac6d2

.field static final ACC_DARK:I = -0x4fe1ec

.field static final ACC_HI:I = -0x95b3

.field static final ACC_ICON:I = -0xc262c

.field static final ACC_TEXT:I = -0xc3d45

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

.field static final RED:I = -0x1ac6d2

.field static final RED_HI:I = -0x95b3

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
            "Lru/stalker/cop/MpLobby$ModeCard;",
            ">;"
        }
    .end annotation
.end field

.field private change:Lru/stalker/cop/MpLobby$Plate;

.field private final checks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/cop/MpLobby$CheckRow;",
            ">;"
        }
    .end annotation
.end field

.field private final clock:Ljava/lang/Runnable;

.field private coop:Lorg/json/JSONObject;

.field private final ctx:Landroid/content/Context;

.field private fightRight:Landroid/view/View;

.field private fighter:Lru/stalker/cop/MpHq$FighterPlate;

.field private go:Lru/stalker/cop/MpLobby$Plate;

.field private hero:Lru/stalker/cop/ModelView;

.field private heroBox:Landroid/view/View;

.field private heroFailed:Z

.field private heroName:Landroid/widget/TextView;

.field private heroNoGame:Z

.field private heroSkin:Ljava/lang/String;

.field private final hideToast:Ljava/lang/Runnable;

.field private final host:Lru/stalker/cop/MpLobby$Host;

.field private hq:Lorg/json/JSONObject;

.field private final hub:Landroid/widget/FrameLayout;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private launchedAt:J

.field private liveTicker:Lru/stalker/cop/MpHq$LiveTicker;

.field private final log:Ljava/lang/StringBuilder;

.field private logSeq:I

.field private mapCard:Lru/stalker/cop/MpLobby$MapCard;

.field private me:Lorg/json/JSONObject;

.field private final menu:[Lru/stalker/cop/MpLobby$Plate;

.field private modeHead:Lru/stalker/cop/MpLobby$Plate;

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

.field private radar:Lru/stalker/cop/MpLobby$Radar;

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

.field private skin3d:Lru/stalker/cop/SkinView3D;

.field private skinCatalog:Lorg/json/JSONArray;

.field private final stage:Landroid/widget/FrameLayout;

.field private tab:I

.field private final tabBody:Landroid/widget/FrameLayout;

.field private tabScroll:Landroid/widget/ScrollView;

.field private final toast:Landroid/widget/TextView;

.field private final top:Lru/stalker/cop/MpLobby$TopBar;

.field private topAll:Z

.field private topStrip:Lru/stalker/cop/MpHq$TopStrip;

.field private type:Ljava/lang/String;

.field private final ui:Landroid/os/Handler;

.field private visible:Z

.field private vitrina:Lru/stalker/cop/ModelView;

.field private waitHostSince:J


# direct methods
.method static bridge synthetic -$$Nest$fgetbalance(Lru/stalker/cop/MpLobby;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/cop/MpLobby;->balance:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetctx(Lru/stalker/cop/MpLobby;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetfighter(Lru/stalker/cop/MpLobby;)Lru/stalker/cop/MpHq$FighterPlate;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->fighter:Lru/stalker/cop/MpHq$FighterPlate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lru/stalker/cop/MpLobby;)Lru/stalker/cop/MpLobby$Host;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethq(Lru/stalker/cop/MpLobby;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethub(Lru/stalker/cop/MpLobby;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetme(Lru/stalker/cop/MpLobby;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetownedSkins(Lru/stalker/cop/MpLobby;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->ownedSkins:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetprefs(Lru/stalker/cop/MpLobby;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearchStart(Lru/stalker/cop/MpLobby;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/cop/MpLobby;->searchStart:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetsearchTime(Lru/stalker/cop/MpLobby;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->searchTime:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearching(Lru/stalker/cop/MpLobby;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cop/MpLobby;->searching:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettoast(Lru/stalker/cop/MpLobby;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->toast:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/cop/MpLobby;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvisible(Lru/stalker/cop/MpLobby;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cop/MpLobby;->visible:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mbuySkin(Lru/stalker/cop/MpLobby;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lru/stalker/cop/MpLobby;->buySkin(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclose3D(Lru/stalker/cop/MpLobby;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->close3D()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mflushLog(Lru/stalker/cop/MpLobby;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->flushLog(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mhave(Lru/stalker/cop/MpLobby;Ljava/lang/String;)Z
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->have(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mlog(Lru/stalker/cop/MpLobby;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpx(Lru/stalker/cop/MpLobby;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lru/stalker/cop/MpLobby;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->refresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$msay(Lru/stalker/cop/MpLobby;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mselectTab(Lru/stalker/cop/MpLobby;I)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->selectTab(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshow(Lru/stalker/cop/MpLobby;Landroid/widget/FrameLayout;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowCard(Lru/stalker/cop/MpLobby;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/MpLobby;->showCard(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mstopSearchUi(Lru/stalker/cop/MpLobby;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->stopSearchUi()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mwearSkin(Lru/stalker/cop/MpLobby;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/MpLobby;->wearSkin(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smrankColor(Ljava/lang/String;)I
    .locals 0

    invoke-static {p0}, Lru/stalker/cop/MpLobby;->rankColor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 77
    sget-object v0, Lru/stalker/cop/CopHome;->COND:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    sget-object v0, Lru/stalker/cop/CopHome;->COND_REG:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/cop/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    .line 83
    const-string v0, "\u0421\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u0435"

    const-string v1, "\u0414\u0440\u0443\u0437\u044c\u044f"

    const-string v2, "\u0411\u043e\u0439"

    const-string v3, "\u0421\u0432\u043e\u0438 \u0431\u043e\u0438"

    const-string v4, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    const/4 v0, 0x3

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    .line 84
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/cop/MpLobby;->TAB_ICONS:[I

    .line 2303
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/cop/MpLobby;->BITMAPS:Ljava/util/Map;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/cop/MpLobby$Host;Landroid/content/SharedPreferences;)V
    .locals 10

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    .line 97
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->log:Ljava/lang/StringBuilder;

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

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->session:Ljava/lang/String;

    const-wide/16 v0, -0x1

    .line 109
    iput-wide v0, p0, Lru/stalker/cop/MpLobby;->balance:J

    .line 112
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->ownedSkins:Ljava/util/Set;

    const/4 v0, -0x1

    .line 127
    iput v0, p0, Lru/stalker/cop/MpLobby;->builtTab:I

    .line 128
    const-string v1, ""

    iput-object v1, p0, Lru/stalker/cop/MpLobby;->builtKey:Ljava/lang/String;

    .line 129
    iput v0, p0, Lru/stalker/cop/MpLobby;->online:I

    iput v0, p0, Lru/stalker/cop/MpLobby;->ping:I

    const/4 v0, 0x0

    .line 132
    iput v0, p0, Lru/stalker/cop/MpLobby;->tab:I

    .line 137
    sget-object v1, Lru/stalker/cop/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    array-length v1, v1

    new-array v1, v1, [Lru/stalker/cop/MpLobby$Plate;

    iput-object v1, p0, Lru/stalker/cop/MpLobby;->menu:[Lru/stalker/cop/MpLobby$Plate;

    .line 146
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/cop/MpLobby;->cards:Ljava/util/List;

    .line 151
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/cop/MpLobby;->checks:Ljava/util/List;

    .line 248
    new-instance v1, Lru/stalker/cop/MpLobby$1;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$1;-><init>(Lru/stalker/cop/MpLobby;)V

    iput-object v1, p0, Lru/stalker/cop/MpLobby;->poll:Ljava/lang/Runnable;

    .line 1389
    new-instance v1, Lru/stalker/cop/MpLobby$3;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$3;-><init>(Lru/stalker/cop/MpLobby;)V

    iput-object v1, p0, Lru/stalker/cop/MpLobby;->clock:Ljava/lang/Runnable;

    .line 1729
    new-instance v1, Lru/stalker/cop/MpLobby$5;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$5;-><init>(Lru/stalker/cop/MpLobby;)V

    iput-object v1, p0, Lru/stalker/cop/MpLobby;->hideToast:Ljava/lang/Runnable;

    .line 162
    iput-object p1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    .line 163
    iput-object p2, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    .line 164
    iput-object p3, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    .line 165
    sget-object p2, Lru/stalker/cop/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    aget-object p2, p2, v0

    aget-object p2, p2, v0

    const-string v1, "mp_type"

    invoke-interface {p3, v1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    .line 166
    invoke-static {p2}, Lru/stalker/cop/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    sget-object p2, Lru/stalker/cop/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    aget-object p2, p2, v0

    aget-object p2, p2, v0

    iput-object p2, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    .line 168
    :cond_0
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/cop/MpLobby;->root:Landroid/widget/FrameLayout;

    const p3, -0xfafbfc

    .line 169
    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 p3, 0x1

    .line 170
    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 171
    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lru/stalker/cop/MpLobby;->bg:Landroid/widget/ImageView;

    .line 172
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 173
    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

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
    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p2, p3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 178
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lru/stalker/cop/MpLobby;->stage:Landroid/widget/FrameLayout;

    .line 179
    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 180
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x44480000    # 800.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v1

    const/high16 v2, 0x43c80000    # 400.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    const/16 v3, 0x11

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->screen()Landroid/widget/FrameLayout;

    move-result-object p3

    iput-object p3, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    .line 183
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->screen()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->modes:Landroid/widget/FrameLayout;

    .line 184
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->screen()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    .line 185
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    .line 186
    new-instance v0, Lru/stalker/cop/MpLobby$TopBar;

    invoke-direct {v0, p0, p1}, Lru/stalker/cop/MpLobby$TopBar;-><init>(Lru/stalker/cop/MpLobby;Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->top:Lru/stalker/cop/MpLobby$TopBar;

    .line 188
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->buildHub()V

    .line 189
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->buildModes()V

    .line 190
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->buildSearch()V

    .line 192
    sget-object v8, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v9, 0x3d23d70a    # 0.04f

    const-string v5, ""

    const/high16 v6, 0x41400000    # 12.0f

    const v7, -0x17110e

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/MpLobby;->toast:Landroid/widget/TextView;

    .line 193
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41800000    # 16.0f

    .line 194
    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v0

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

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
    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v1

    const v2, -0x1ac6d2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 198
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x8

    .line 199
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v0, 0x440c0000    # 560.0f

    .line 200
    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->px(F)I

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

    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 205
    invoke-direct {p0, p3}, Lru/stalker/cop/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private action(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 3

    .line 1742
    new-instance v0, Lru/stalker/cop/MpLobby$Plate;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f01044f

    invoke-direct {v0, v1, v2, p1}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 1743
    iput p1, v0, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 1744
    invoke-virtual {v0, p2}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1745
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42380000    # 46.0f

    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result p2

    const/4 v1, -0x1

    invoke-direct {p1, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Lru/stalker/cop/MpLobby$Plate;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private addSkinRows(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lru/stalker/cop/MpLobby$SkinCard;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    move v2, v1

    .line 832
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    const/high16 v5, 0x40c00000    # 6.0f

    const/4 v6, -0x1

    if-ge v2, v3, :cond_3

    .line 833
    rem-int/lit8 v3, v2, 0x4

    if-nez v3, :cond_0

    .line 834
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 835
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 836
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x43160000    # 150.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v7

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 837
    invoke-direct {p0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 838
    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 840
    :cond_0
    invoke-interface {p2, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/MpLobby$SkinCard;

    .line 841
    iget v7, v3, Lru/stalker/cop/MpLobby$SkinCard;->price:I

    if-eqz v7, :cond_2

    iget-object v7, p0, Lru/stalker/cop/MpLobby;->ownedSkins:Ljava/util/Set;

    iget-object v8, v3, Lru/stalker/cop/MpLobby$SkinCard;->id:Ljava/lang/String;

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
    iput-boolean v7, v3, Lru/stalker/cop/MpLobby$SkinCard;->owned:Z

    .line 842
    iget-object v7, v3, Lru/stalker/cop/MpLobby$SkinCard;->id:Ljava/lang/String;

    invoke-virtual {v7, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    iput-boolean v7, v3, Lru/stalker/cop/MpLobby$SkinCard;->worn:Z

    .line 843
    new-instance v7, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda51;

    invoke-direct {v7, p0, p2, v3}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda51;-><init>(Lru/stalker/cop/MpLobby;Ljava/util/List;Lru/stalker/cop/MpLobby$SkinCard;)V

    invoke-virtual {v3, v7}, Lru/stalker/cop/MpLobby$SkinCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 844
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 845
    invoke-direct {p0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 846
    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 848
    :cond_3
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x4

    rem-int/2addr p1, p2

    :goto_3
    if-eqz p1, :cond_4

    if-ge p1, p2, :cond_4

    .line 849
    new-instance p3, Landroid/view/View;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {p3, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 850
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v1, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 851
    invoke-direct {p0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 852
    invoke-virtual {v0, p3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_3

    :cond_4
    return-void
.end method

.method private beginSearchUi(Ljava/lang/String;)I
    .locals 3

    .line 1364
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->show(Landroid/widget/FrameLayout;)V

    const/4 v0, 0x1

    .line 1365
    iput-boolean v0, p0, Lru/stalker/cop/MpLobby;->searching:Z

    .line 1366
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lru/stalker/cop/MpLobby;->searchStart:J

    const/4 v1, 0x0

    .line 1367
    iput-object v1, p0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    const/4 v1, 0x0

    .line 1368
    iput-boolean v1, p0, Lru/stalker/cop/MpLobby;->queued:Z

    .line 1369
    iput-boolean v1, p0, Lru/stalker/cop/MpLobby;->queueOwn:Z

    const-wide/16 v1, 0x0

    .line 1370
    iput-wide v1, p0, Lru/stalker/cop/MpLobby;->waitHostSince:J

    .line 1371
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1372
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->radar:Lru/stalker/cop/MpLobby$Radar;

    iput-boolean v0, p1, Lru/stalker/cop/MpLobby$Radar;->spin:Z

    .line 1373
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->clock:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1374
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->clock:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 1375
    iget p1, p0, Lru/stalker/cop/MpLobby;->searchSeq:I

    add-int/2addr p1, v0

    iput p1, p0, Lru/stalker/cop/MpLobby;->searchSeq:I

    return p1
.end method

.method private bindData()V
    .locals 5

    .line 332
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->top:Lru/stalker/cop/MpLobby$TopBar;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    iget-wide v2, p0, Lru/stalker/cop/MpLobby;->balance:J

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cop/MpLobby$TopBar;->bind(Lorg/json/JSONObject;J)V

    .line 333
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->refreshHero()V

    .line 334
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->bindHq()V

    .line 335
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 336
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->modeHead:Lru/stalker/cop/MpLobby$Plate;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/cop/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lru/stalker/cop/MpLobby$Plate;->title:Ljava/lang/String;

    .line 337
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->modeHead:Lru/stalker/cop/MpLobby$Plate;

    invoke-virtual {v1}, Lru/stalker/cop/MpLobby$Plate;->invalidate()V

    .line 338
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->mapCard:Lru/stalker/cop/MpLobby$MapCard;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v2}, Lru/stalker/cop/MpLobby;->modeArt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v0}, Lru/stalker/cop/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->have(Ljava/lang/String;)Z

    move-result v0

    const/4 v4, 0x1

    xor-int/2addr v0, v4

    invoke-virtual {v1, v2, v3, v0}, Lru/stalker/cop/MpLobby$MapCard;->set(ILjava/lang/String;Z)V

    .line 339
    iget v0, p0, Lru/stalker/cop/MpLobby;->online:I

    if-ltz v0, :cond_0

    .line 340
    new-instance v0, Landroid/text/SpannableString;

    iget v1, p0, Lru/stalker/cop/MpLobby;->online:I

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
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->onlineText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 343
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->onlineText:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 344
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/MpLobby$ModeCard;

    .line 345
    iget-object v2, v1, Lru/stalker/cop/MpLobby$ModeCard;->type:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lru/stalker/cop/MpLobby$ModeCard;->selected:Z

    .line 346
    iget-object v2, v1, Lru/stalker/cop/MpLobby$ModeCard;->type:Ljava/lang/String;

    invoke-direct {p0, v2}, Lru/stalker/cop/MpLobby;->playersIn(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lru/stalker/cop/MpLobby$ModeCard;->count:I

    .line 347
    invoke-virtual {v1}, Lru/stalker/cop/MpLobby$ModeCard;->invalidate()V

    goto :goto_1

    .line 349
    :cond_1
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->bindParty()V

    .line 352
    iget v0, p0, Lru/stalker/cop/MpLobby;->tab:I

    if-eqz v0, :cond_2

    .line 353
    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->tabKey(I)Ljava/lang/String;

    move-result-object v0

    .line 354
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->builtKey:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget v0, p0, Lru/stalker/cop/MpLobby;->tab:I

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->buildTab(I)V

    :cond_2
    return-void
.end method

.method private bindHq()V
    .locals 7

    .line 360
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    const-string v1, "me"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    .line 361
    :goto_0
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->fighter:Lru/stalker/cop/MpHq$FighterPlate;

    iput-object v0, v1, Lru/stalker/cop/MpHq$FighterPlate;->me:Lorg/json/JSONObject;

    .line 362
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->fighter:Lru/stalker/cop/MpHq$FighterPlate;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    const/4 v3, 0x0

    if-nez v2, :cond_1

    move-object v2, v3

    goto :goto_1

    :cond_1
    const-string v4, "myWeek"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    :goto_1
    iput-object v2, v1, Lru/stalker/cop/MpHq$FighterPlate;->week:Lorg/json/JSONObject;

    .line 363
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->fighter:Lru/stalker/cop/MpHq$FighterPlate;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-nez v2, :cond_3

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    move v2, v4

    goto :goto_3

    :cond_3
    :goto_2
    move v2, v5

    :goto_3
    invoke-virtual {v1, v2}, Lru/stalker/cop/MpHq$FighterPlate;->setVisibility(I)V

    .line 364
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->fighter:Lru/stalker/cop/MpHq$FighterPlate;

    invoke-virtual {v1}, Lru/stalker/cop/MpHq$FighterPlate;->invalidate()V

    .line 365
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->topStrip:Lru/stalker/cop/MpHq$TopStrip;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    if-nez v2, :cond_4

    move-object v2, v3

    goto :goto_4

    :cond_4
    const-string v6, "top"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    :goto_4
    iput-object v2, v1, Lru/stalker/cop/MpHq$TopStrip;->top:Lorg/json/JSONArray;

    .line 366
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->topStrip:Lru/stalker/cop/MpHq$TopStrip;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    if-eqz v2, :cond_5

    move v2, v5

    goto :goto_5

    :cond_5
    move v2, v4

    :goto_5
    invoke-virtual {v1, v2}, Lru/stalker/cop/MpHq$TopStrip;->setVisibility(I)V

    .line 367
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->topStrip:Lru/stalker/cop/MpHq$TopStrip;

    invoke-virtual {v1}, Lru/stalker/cop/MpHq$TopStrip;->invalidate()V

    .line 368
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->liveTicker:Lru/stalker/cop/MpHq$LiveTicker;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    if-nez v2, :cond_6

    goto :goto_6

    :cond_6
    const-string v3, "live"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    :goto_6
    iput-object v3, v1, Lru/stalker/cop/MpHq$LiveTicker;->live:Lorg/json/JSONArray;

    .line 369
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->liveTicker:Lru/stalker/cop/MpHq$LiveTicker;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    if-nez v2, :cond_7

    move v2, v5

    goto :goto_7

    :cond_7
    const-string v3, "fighting"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    :goto_7
    iput v2, v1, Lru/stalker/cop/MpHq$LiveTicker;->fighting:I

    .line 370
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->liveTicker:Lru/stalker/cop/MpHq$LiveTicker;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    if-eqz v2, :cond_8

    move v4, v5

    :cond_8
    invoke-virtual {v1, v4}, Lru/stalker/cop/MpHq$LiveTicker;->setVisibility(I)V

    .line 371
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->liveTicker:Lru/stalker/cop/MpHq$LiveTicker;

    invoke-virtual {v1}, Lru/stalker/cop/MpHq$LiveTicker;->invalidate()V

    .line 372
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->top:Lru/stalker/cop/MpLobby$TopBar;

    invoke-virtual {v1, v0}, Lru/stalker/cop/MpLobby$TopBar;->bindRank(Lorg/json/JSONObject;)V

    .line 373
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->showResultOnce()V

    return-void
.end method

.method private bindParty()V
    .locals 7

    .line 1331
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->partyList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 1332
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1333
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->partyList:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lru/stalker/cop/MpLobby;->memberRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1334
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->coop:Lorg/json/JSONObject;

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

    .line 1335
    const-string v2, "mode"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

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

    .line 1336
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_6

    const/4 v3, 0x2

    if-ge v2, v3, :cond_6

    .line 1337
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 1338
    iget-object v4, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v4, :cond_5

    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, p0, Lru/stalker/cop/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3, v0}, Lru/stalker/cop/MpLobby;->memberRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1340
    :cond_6
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_7

    .line 1341
    new-instance v0, Lru/stalker/cop/MpLobby$Plate;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f010454

    const-string v3, "+  \u041f\u041e\u0417\u0412\u0410\u0422\u042c"

    invoke-direct {v0, v1, v2, v3}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 1342
    iput v1, v0, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    const v1, 0x800003

    .line 1343
    iput v1, v0, Lru/stalker/cop/MpLobby$Plate;->align:I

    const v1, 0x3df5c28f    # 0.12f

    .line 1344
    iput v1, v0, Lru/stalker/cop/MpLobby$Plate;->textLeft:F

    .line 1345
    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda46;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda46;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1346
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42200000    # 40.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 1347
    invoke-direct {p0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1348
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    :goto_3
    return-void
.end method

.method private bindServer()V
    .locals 4

    .line 415
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->serverText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget v1, p0, Lru/stalker/cop/MpLobby;->ping:I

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

    .line 2307
    sget-object v0, Lru/stalker/cop/MpLobby;->BITMAPS:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    .line 2309
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 2310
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

    .line 628
    iget-object v1, v0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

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

    .line 629
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_2

    .line 630
    const-string v2, "\u0421\u0415\u0419\u0427\u0410\u0421 \u0412 \u0411\u041e\u042e"

    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v2, v8

    .line 631
    :goto_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->liveRow(Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 632
    :cond_1
    const-string v1, "\u041e\u0422\u041a\u0420\u042b\u0422\u042b\u0415 \u0411\u041e\u0418"

    invoke-direct {v0, v1}, Lru/stalker/cop/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 634
    :cond_2
    iget-object v1, v0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    .line 635
    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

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

    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda42;

    invoke-direct {v2, v0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda42;-><init>(Lru/stalker/cop/MpLobby;)V

    .line 634
    invoke-direct {v0, v1, v2}, Lru/stalker/cop/MpLobby;->action(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 636
    iget-object v1, v0, Lru/stalker/cop/MpLobby;->coop:Lorg/json/JSONObject;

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

    .line 638
    invoke-virtual {v9}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v10, v2, :cond_8

    .line 639
    invoke-virtual {v9, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    .line 640
    const-string v2, "mode"

    if-nez v11, :cond_4

    move-object v3, v7

    goto :goto_4

    :cond_4
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_4
    if-nez v3, :cond_5

    goto/16 :goto_6

    :cond_5
    add-int/lit8 v12, v1, 0x1

    .line 643
    invoke-virtual {v11, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v2

    const/4 v4, 0x1

    add-int/2addr v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 644
    invoke-static {v3}, Lru/stalker/cop/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v13, "host"

    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_6

    const-string v3, ""

    goto :goto_5

    .line 645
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

    new-instance v5, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda43;

    invoke-direct {v5, v0, v11}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda43;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONObject;)V

    move-object v15, v2

    move-object v2, v1

    move-object v1, v15

    .line 644
    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/MpLobby;->roomRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    .line 646
    invoke-virtual {v11, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v2

    if-ltz v2, :cond_7

    .line 647
    instance-of v3, v1, Landroid/widget/LinearLayout;

    if-eqz v3, :cond_7

    .line 648
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41d00000    # 26.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 649
    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 650
    move-object v4, v1

    check-cast v4, Landroid/widget/LinearLayout;

    new-instance v5, Lru/stalker/cop/MpHq$RankBadge;

    iget-object v11, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v11, v2}, Lru/stalker/cop/MpHq$RankBadge;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v4, v5, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 652
    :cond_7
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v1, v12

    :goto_6
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_3

    :cond_8
    if-nez v1, :cond_9

    .line 654
    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0442\u044b\u0445 \u0431\u043e\u0451\u0432 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0442 \u2014 \u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u0432\u043e\u0439: \u043e\u043d \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c \u0443 \u0432\u0441\u0435\u0445, \u0438 \u043a \u043d\u0435\u043c\u0443 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0442\u0441\u044f."

    invoke-direct {v0, v1}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_9
    return-void
.end method

.method private buildFriends(Landroid/widget/LinearLayout;)V
    .locals 2

    .line 1137
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda62;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda62;-><init>(Lru/stalker/cop/MpLobby;Landroid/widget/LinearLayout;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private buildGear(Landroid/widget/LinearLayout;)V
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v8, p1

    .line 728
    invoke-direct {v1}, Lru/stalker/cop/MpLobby;->paidItems()Ljava/util/List;

    move-result-object v0

    .line 729
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v9, -0x1

    if-nez v2, :cond_0

    .line 730
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x43380000    # 184.0f

    invoke-direct {v1, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v2, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 731
    invoke-direct {v1, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 732
    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby;->showcase(Ljava/util/List;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 734
    :cond_0
    const-string v0, "\u0424\u043e\u0440\u043c\u0443 \u0432\u0438\u0434\u044f\u0442 \u0432\u0441\u0435 \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0438 \u0432 \u0431\u043e\u044e \u043d\u0430\u0441\u043c\u0435\u0440\u0442\u044c \u2014 \u0438 \u0432 \u044d\u043a\u0437\u043e\u0441\u043a\u0435\u043b\u0435\u0442\u0435 \u0442\u043e\u0436\u0435. \u0412 \u043a\u043e\u043c\u0430\u043d\u0434\u043d\u044b\u0445 \u0431\u043e\u044f\u0445 \u043d\u0430 \u0432\u0430\u0441 \u0444\u043e\u0440\u043c\u0430 \u0432\u0430\u0448\u0435\u0439 \u043a\u043e\u043c\u0430\u043d\u0434\u044b."

    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 735
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x0

    .line 736
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 737
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 738
    iget-object v11, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    iget-wide v2, v1, Lru/stalker/cop/MpLobby;->balance:J

    const-wide/16 v4, 0x0

    cmp-long v2, v2, v4

    if-ltz v2, :cond_1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget-wide v3, v1, Lru/stalker/cop/MpLobby;->balance:J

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

    sget-object v15, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v16, 0x3d75c28f    # 0.06f

    const/high16 v13, 0x41500000    # 13.0f

    const v14, -0xd4dcd

    invoke-static/range {v11 .. v16}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    .line 740
    new-instance v3, Lru/stalker/cop/MpLobby$IconDrawable;

    iget-object v4, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v5, -0xd4dcd

    const/high16 v6, 0x41800000    # 16.0f

    const/4 v7, 0x5

    invoke-direct {v3, v4, v7, v5, v6}, Lru/stalker/cop/MpLobby$IconDrawable;-><init>(Landroid/content/Context;IIF)V

    const/4 v11, 0x0

    invoke-virtual {v2, v3, v11, v11, v11}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 741
    invoke-direct {v1, v12}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 742
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v3, v10, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 743
    new-instance v2, Lru/stalker/cop/MpLobby$Plate;

    iget-object v3, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v4, 0x7f010454

    const-string v5, "\u041f\u041e\u041f\u041e\u041b\u041d\u0418\u0422\u042c"

    invoke-direct {v2, v3, v4, v5}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v3, 0x41300000    # 11.0f

    .line 744
    iput v3, v2, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 745
    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda8;

    invoke-direct {v3, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda8;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v2, v3}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 746
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42f00000    # 120.0f

    invoke-direct {v1, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    const/high16 v5, 0x42080000    # 34.0f

    invoke-direct {v1, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 747
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 748
    invoke-direct {v1, v12}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 749
    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 751
    iget-object v0, v1, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "mp_skin"

    const-string v3, "free_1"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    .line 752
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    move v2, v10

    .line 753
    :goto_1
    iget-object v3, v1, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-eqz v3, :cond_3

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 754
    iget-object v3, v1, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    invoke-virtual {v3, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_2

    move-object v9, v0

    move v11, v2

    goto :goto_2

    :cond_2
    move-object v4, v0

    .line 756
    new-instance v0, Lru/stalker/cop/MpLobby$SkinCard;

    move v5, v2

    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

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

    invoke-direct/range {v0 .. v7}, Lru/stalker/cop/MpLobby$SkinCard;-><init>(Lru/stalker/cop/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    .line 757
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

    .line 759
    new-instance v0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda9;

    invoke-direct {v0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda9;-><init>()V

    invoke-static {v9, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 761
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/high16 v11, 0x41200000    # 10.0f

    if-nez v0, :cond_4

    .line 762
    const-string v0, "\u0424\u041e\u0420\u041c\u042b \u0417\u0410 \u0416\u0415\u0422\u041e\u041d\u042b"

    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 763
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 764
    invoke-direct {v1, v11}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 765
    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 766
    invoke-direct {v1, v8, v9, v15}, Lru/stalker/cop/MpLobby;->addSkinRows(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;)V

    goto :goto_3

    .line 767
    :cond_4
    iget-object v0, v1, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-nez v0, :cond_5

    .line 768
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u043c \u0444\u043e\u0440\u043c\u044b \u0438\u0437 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u0430\u2026"

    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 770
    :cond_5
    :goto_3
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    const/4 v12, 0x1

    move v14, v12

    :goto_4
    const/4 v0, 0x6

    if-gt v14, v0, :cond_6

    .line 772
    new-instance v0, Lru/stalker/cop/MpLobby$SkinCard;

    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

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

    invoke-direct/range {v0 .. v7}, Lru/stalker/cop/MpLobby$SkinCard;-><init>(Lru/stalker/cop/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v9, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    goto :goto_4

    .line 773
    :cond_6
    const-string v0, "\u041e\u0411\u042b\u0427\u041d\u042b\u0415"

    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 774
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 775
    invoke-direct {v1, v11}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 776
    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 777
    invoke-direct {v1, v8, v9, v15}, Lru/stalker/cop/MpLobby;->addSkinRows(Landroid/widget/LinearLayout;Ljava/util/List;Ljava/lang/String;)V

    .line 779
    const-string v0, "\u041f\u041e\u0420\u0422\u0420\u0415\u0422 \u0412 \u041b\u041e\u0411\u0411\u0418"

    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 780
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 781
    invoke-direct {v1, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 782
    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 784
    iget-object v0, v1, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    const-string v2, "portrait"

    invoke-virtual {v0, v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    move v2, v12

    const/4 v11, 0x0

    :goto_5
    const/16 v3, 0xe6

    if-gt v2, v3, :cond_9

    add-int/lit8 v3, v2, -0x1

    .line 786
    rem-int/lit8 v3, v3, 0xa

    if-nez v3, :cond_7

    .line 787
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 788
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 789
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42580000    # 54.0f

    invoke-direct {v1, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40c00000    # 6.0f

    .line 790
    invoke-direct {v1, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 791
    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v11, v3

    .line 793
    :cond_7
    new-instance v3, Lru/stalker/cop/MpLobby$Portrait;

    iget-object v4, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Lru/stalker/cop/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    .line 794
    iget-object v4, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v4, v2}, Lru/stalker/cop/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v4

    if-ne v2, v0, :cond_8

    move v5, v12

    goto :goto_6

    :cond_8
    move v5, v10

    :goto_6
    invoke-virtual {v3, v4, v5}, Lru/stalker/cop/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 796
    new-instance v4, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda10;

    invoke-direct {v4, v1, v2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cop/MpLobby;I)V

    invoke-virtual {v3, v4}, Lru/stalker/cop/MpLobby$Portrait;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 797
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x1

    invoke-direct {v4, v10, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v7, 0x40c00000    # 6.0f

    .line 798
    invoke-direct {v1, v7}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 799
    invoke-virtual {v11, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_9
    return-void
.end method

.method private buildHub()V
    .locals 15

    .line 463
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->stage:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    move v1, v0

    .line 465
    :goto_0
    sget-object v2, Lru/stalker/cop/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    array-length v3, v2

    const v4, 0x800003

    if-ge v1, v3, :cond_1

    .line 466
    new-instance v6, Lru/stalker/cop/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    if-nez v1, :cond_0

    const v5, 0x7f010451

    goto :goto_1

    :cond_0
    const v5, 0x7f010450

    :goto_1
    aget-object v2, v2, v1

    sget-object v7, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v2, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v3, v5, v2}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 467
    sget-object v2, Lru/stalker/cop/MpLobby;->TAB_ICONS:[I

    aget v2, v2, v1

    iput v2, v6, Lru/stalker/cop/MpLobby$Plate;->icon:I

    const/high16 v2, 0x41580000    # 13.5f

    .line 468
    iput v2, v6, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 469
    iput v4, v6, Lru/stalker/cop/MpLobby$Plate;->align:I

    const v2, 0x3e99999a    # 0.3f

    .line 470
    iput v2, v6, Lru/stalker/cop/MpLobby$Plate;->textLeft:F

    .line 472
    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda64;

    invoke-direct {v2, p0, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda64;-><init>(Lru/stalker/cop/MpLobby;I)V

    invoke-virtual {v6, v2}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 473
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->menu:[Lru/stalker/cop/MpLobby$Plate;

    aput-object v6, v2, v1

    .line 474
    iget-object v5, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    mul-int/lit8 v2, v1, 0x2c

    add-int/lit8 v2, v2, 0x34

    int-to-float v8, v2

    const/high16 v9, 0x43320000    # 178.0f

    const/high16 v10, 0x42200000    # 40.0f

    const/high16 v7, -0x3f400000    # -6.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 477
    :cond_1
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 478
    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 479
    iput-object v2, p0, Lru/stalker/cop/MpLobby;->fightRight:Landroid/view/View;

    .line 481
    new-instance v0, Lru/stalker/cop/ModelView;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda27;

    invoke-direct {v5, v3}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda27;-><init>(Lru/stalker/cop/MpLobby$Host;)V

    invoke-direct {v0, v1, v5}, Lru/stalker/cop/ModelView;-><init>(Landroid/content/Context;Ljava/util/function/Supplier;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    const/4 v1, 0x1

    .line 482
    iput-boolean v1, v0, Lru/stalker/cop/ModelView;->transparent:Z

    .line 483
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    const/16 v3, 0x1e

    iput v3, v0, Lru/stalker/cop/ModelView;->fps:I

    .line 484
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    const/4 v3, 0x3

    iput v3, v0, Lru/stalker/cop/ModelView;->weapon:I

    .line 485
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    const/high16 v3, 0x41e00000    # 28.0f

    iput v3, v0, Lru/stalker/cop/ModelView;->yaw:F

    iput v3, v0, Lru/stalker/cop/ModelView;->baseYaw:F

    .line 486
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda67;

    invoke-direct {v3, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda67;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cop/ModelView;->setListener(Lru/stalker/cop/ModelView$Listener;)V

    .line 495
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda68;

    invoke-direct {v3, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda68;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cop/ModelView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 496
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    invoke-virtual {v0}, Lru/stalker/cop/ModelView;->supported()Z

    move-result v0

    if-nez v0, :cond_2

    iput-boolean v1, p0, Lru/stalker/cop/MpLobby;->heroFailed:Z

    .line 497
    :cond_2
    iget-object v6, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    const/high16 v9, 0x43a80000    # 336.0f

    const/high16 v10, 0x438f0000    # 286.0f

    const/high16 v7, 0x432c0000    # 172.0f

    const/high16 v8, 0x42200000    # 40.0f

    move-object v5, v2

    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 498
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 499
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 500
    iget-object v7, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v12, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    move-object v11, v12

    const v12, 0x3e851eb8    # 0.26f

    const-string v8, "\u0422\u0412\u041e\u0419 \u0411\u041e\u0415\u0426"

    const/high16 v9, 0x41180000    # 9.5f

    const v10, -0x655852

    invoke-static/range {v7 .. v12}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 501
    iget-object v8, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    move-object v12, v11

    const v11, -0x17110e

    const v13, 0x3d75c28f    # 0.06f

    const-string v9, ""

    const/high16 v10, 0x41880000    # 17.0f

    invoke-static/range {v8 .. v13}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    move-object v11, v12

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->heroName:Landroid/widget/TextView;

    const/high16 v3, 0x40800000    # 4.0f

    .line 502
    invoke-direct {p0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, -0x1000000

    const/4 v7, 0x0

    invoke-virtual {v0, v3, v7, v7, v5}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 503
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->heroName:Landroid/widget/TextView;

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 504
    new-instance v0, Lru/stalker/cop/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const-string v5, "\u0421\u041c\u0415\u041d\u0418\u0422\u042c \u0424\u041e\u0420\u041c\u0423  \u203a"

    const v12, 0x7f010454

    invoke-direct {v0, v3, v12, v5}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v3, 0x41180000    # 9.5f

    .line 505
    iput v3, v0, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 506
    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda69;

    invoke-direct {v3, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda69;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 507
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42ec0000    # 118.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v7

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40400000    # 3.0f

    .line 508
    invoke-direct {p0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 509
    invoke-virtual {v6, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 510
    iput-object v6, p0, Lru/stalker/cop/MpLobby;->heroBox:Landroid/view/View;

    .line 511
    iget-boolean v0, p0, Lru/stalker/cop/MpLobby;->heroFailed:Z

    const/16 v14, 0x8

    if-eqz v0, :cond_3

    .line 512
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    invoke-virtual {v0, v14}, Lru/stalker/cop/ModelView;->setVisibility(I)V

    .line 513
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_3
    const/high16 v9, 0x43160000    # 150.0f

    const/high16 v10, 0x428c0000    # 70.0f

    const/high16 v7, 0x43400000    # 192.0f

    const/high16 v8, 0x42580000    # 54.0f

    move-object v5, v2

    .line 515
    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 516
    new-instance v0, Lru/stalker/cop/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v5, 0x7f010453

    const-string v6, ""

    invoke-direct {v0, v3, v5, v6}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->modeHead:Lru/stalker/cop/MpLobby$Plate;

    const/high16 v3, 0x41880000    # 17.0f

    .line 517
    iput v3, v0, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 518
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->modeHead:Lru/stalker/cop/MpLobby$Plate;

    iput v4, v0, Lru/stalker/cop/MpLobby$Plate;->align:I

    .line 519
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->modeHead:Lru/stalker/cop/MpLobby$Plate;

    const v3, 0x3da3d70a    # 0.08f

    iput v3, v0, Lru/stalker/cop/MpLobby$Plate;->textLeft:F

    .line 520
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->modeHead:Lru/stalker/cop/MpLobby$Plate;

    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda70;

    invoke-direct {v3, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda70;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 521
    iget-object v3, p0, Lru/stalker/cop/MpLobby;->modeHead:Lru/stalker/cop/MpLobby$Plate;

    const/high16 v6, 0x438b0000    # 278.0f

    const/high16 v7, 0x42380000    # 46.0f

    const/high16 v4, 0x44010000    # 516.0f

    const/high16 v5, 0x42680000    # 58.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 522
    new-instance v0, Lru/stalker/cop/MpLobby$MapCard;

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, p0, v3}, Lru/stalker/cop/MpLobby$MapCard;-><init>(Lru/stalker/cop/MpLobby;Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->mapCard:Lru/stalker/cop/MpLobby$MapCard;

    .line 523
    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda71;

    invoke-direct {v3, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda71;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cop/MpLobby$MapCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 524
    iget-object v3, p0, Lru/stalker/cop/MpLobby;->mapCard:Lru/stalker/cop/MpLobby$MapCard;

    const/high16 v6, 0x43930000    # 294.0f

    const/high16 v7, 0x42c00000    # 96.0f

    const/high16 v4, 0x43fa0000    # 500.0f

    const/high16 v5, 0x42dc0000    # 110.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 525
    new-instance v0, Lru/stalker/cop/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const-string v4, "\u0421\u041c\u0415\u041d\u0418\u0422\u042c  \u203a"

    invoke-direct {v0, v3, v12, v4}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->change:Lru/stalker/cop/MpLobby$Plate;

    const/high16 v3, 0x41200000    # 10.0f

    .line 526
    iput v3, v0, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 527
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->change:Lru/stalker/cop/MpLobby$Plate;

    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda72;

    invoke-direct {v3, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda72;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v3}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 528
    iget-object v3, p0, Lru/stalker/cop/MpLobby;->change:Lru/stalker/cop/MpLobby$Plate;

    const/high16 v6, 0x42b80000    # 92.0f

    const/high16 v7, 0x41c00000    # 24.0f

    const v4, 0x442d8000    # 694.0f

    const/high16 v5, 0x43300000    # 176.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 529
    new-instance v0, Lru/stalker/cop/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v4, 0x7f01044f

    const-string v5, "\u0412 \u0411\u041e\u0419  \u203a"

    invoke-direct {v0, v3, v4, v5}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->go:Lru/stalker/cop/MpLobby$Plate;

    const/high16 v3, 0x42080000    # 34.0f

    .line 530
    iput v3, v0, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 531
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->go:Lru/stalker/cop/MpLobby$Plate;

    const-string v3, "\u0411\u042b\u0421\u0422\u0420\u042b\u0419 \u041f\u041e\u0418\u0421\u041a"

    iput-object v3, v0, Lru/stalker/cop/MpLobby$Plate;->sub:Ljava/lang/String;

    .line 532
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->go:Lru/stalker/cop/MpLobby$Plate;

    iput-boolean v1, v0, Lru/stalker/cop/MpLobby$Plate;->italic:Z

    .line 533
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->go:Lru/stalker/cop/MpLobby$Plate;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda73;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda73;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 534
    iget-object v3, p0, Lru/stalker/cop/MpLobby;->go:Lru/stalker/cop/MpLobby$Plate;

    const/high16 v6, 0x43900000    # 288.0f

    const/high16 v7, 0x42a40000    # 82.0f

    const/high16 v4, 0x43fe0000    # 508.0f

    const/high16 v5, 0x435e0000    # 222.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 535
    iget-object v8, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    move-object v12, v11

    const v11, -0x17110e

    const v13, 0x3dcccccd    # 0.1f

    const-string v9, ""

    const/high16 v10, 0x41280000    # 10.5f

    invoke-static/range {v8 .. v13}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->onlineText:Landroid/widget/TextView;

    const v1, 0x800015

    .line 536
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 537
    iget-object v3, p0, Lru/stalker/cop/MpLobby;->onlineText:Landroid/widget/TextView;

    const/high16 v6, 0x43480000    # 200.0f

    const/high16 v7, 0x41900000    # 18.0f

    const v4, 0x44138000    # 590.0f

    const/high16 v5, 0x439b0000    # 310.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 539
    new-instance v0, Lru/stalker/cop/MpHq$TopStrip;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/cop/MpHq$TopStrip;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->topStrip:Lru/stalker/cop/MpHq$TopStrip;

    .line 540
    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda74;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda74;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/cop/MpHq$TopStrip;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 541
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->topStrip:Lru/stalker/cop/MpHq$TopStrip;

    invoke-virtual {v0, v14}, Lru/stalker/cop/MpHq$TopStrip;->setVisibility(I)V

    .line 542
    iget-object v3, p0, Lru/stalker/cop/MpLobby;->topStrip:Lru/stalker/cop/MpHq$TopStrip;

    const/high16 v6, 0x43940000    # 296.0f

    const/high16 v7, 0x42880000    # 68.0f

    const/high16 v4, 0x43440000    # 196.0f

    const/high16 v5, 0x43a30000    # 326.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 543
    new-instance v0, Lru/stalker/cop/MpHq$LiveTicker;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/cop/MpHq$LiveTicker;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->liveTicker:Lru/stalker/cop/MpHq$LiveTicker;

    .line 544
    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda65;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda65;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/cop/MpHq$LiveTicker;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 545
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->liveTicker:Lru/stalker/cop/MpHq$LiveTicker;

    invoke-virtual {v0, v14}, Lru/stalker/cop/MpHq$LiveTicker;->setVisibility(I)V

    .line 546
    iget-object v3, p0, Lru/stalker/cop/MpLobby;->liveTicker:Lru/stalker/cop/MpHq$LiveTicker;

    const/high16 v6, 0x43930000    # 294.0f

    const/high16 v7, 0x42500000    # 52.0f

    const/high16 v4, 0x43fa0000    # 500.0f

    const/high16 v5, 0x43a70000    # 334.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 547
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 549
    new-instance v0, Lru/stalker/cop/MpHq$FighterPlate;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/cop/MpHq$FighterPlate;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/cop/MpLobby;->fighter:Lru/stalker/cop/MpHq$FighterPlate;

    .line 550
    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda66;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda66;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/cop/MpHq$FighterPlate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 551
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->fighter:Lru/stalker/cop/MpHq$FighterPlate;

    invoke-virtual {v0, v14}, Lru/stalker/cop/MpHq$FighterPlate;->setVisibility(I)V

    .line 552
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->fighter:Lru/stalker/cop/MpHq$FighterPlate;

    const/high16 v5, 0x432a0000    # 170.0f

    const/high16 v6, 0x42e80000    # 116.0f

    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v4, 0x438b0000    # 278.0f

    invoke-static/range {v1 .. v6}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 553
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 554
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v14}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method private buildModes()V
    .locals 16

    move-object/from16 v1, p0

    .line 1164
    iget-object v0, v1, Lru/stalker/cop/MpLobby;->stage:Landroid/widget/FrameLayout;

    iget-object v2, v1, Lru/stalker/cop/MpLobby;->modes:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1165
    sget-object v0, Lru/stalker/cop/GameFiles;->MP_TYPES:[[Ljava/lang/String;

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

    .line 1168
    sget-object v2, Lru/stalker/cop/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    aget-object v2, v2, v15

    .line 1169
    new-instance v8, Lru/stalker/cop/MpLobby$ModeCard;

    move-object v3, v2

    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    move-object v4, v3

    aget-object v3, v4, v14

    aget-object v0, v4, v0

    sget-object v5, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    aget-object v4, v4, v14

    invoke-direct {v1, v4}, Lru/stalker/cop/MpLobby;->modeArt(Ljava/lang/String;)I

    move-result v5

    move-object v4, v0

    move-object v0, v8

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/MpLobby$ModeCard;-><init>(Lru/stalker/cop/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 1170
    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda31;

    invoke-direct {v2, v1, v0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda31;-><init>(Lru/stalker/cop/MpLobby;Lru/stalker/cop/MpLobby$ModeCard;)V

    invoke-virtual {v0, v2}, Lru/stalker/cop/MpLobby$ModeCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1175
    iget-object v2, v1, Lru/stalker/cop/MpLobby;->cards:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1176
    iget-object v7, v1, Lru/stalker/cop/MpLobby;->modes:Landroid/widget/FrameLayout;

    int-to-float v2, v15

    const/high16 v3, 0x43220000    # 162.0f

    mul-float/2addr v2, v3

    add-float v9, v13, v2

    const/high16 v10, 0x42580000    # 54.0f

    const/high16 v12, 0x437a0000    # 250.0f

    invoke-static/range {v7 .. v12}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 1178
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

    .line 1179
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

    .line 1181
    new-instance v6, Lru/stalker/cop/MpLobby$Plate;

    iget-object v4, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    aget-object v5, v2, v3

    aget-object v5, v5, v14

    const v7, 0x7f010454

    invoke-direct {v6, v4, v7, v5}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 1182
    aget-object v4, v2, v3

    aget-object v4, v4, v0

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v6, Lru/stalker/cop/MpLobby$Plate;->icon:I

    const/high16 v4, 0x41380000    # 11.5f

    .line 1183
    iput v4, v6, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 1185
    new-instance v4, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda32;

    invoke-direct {v4, v1, v3}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda32;-><init>(Lru/stalker/cop/MpLobby;I)V

    invoke-virtual {v6, v4}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1190
    iget-object v5, v1, Lru/stalker/cop/MpLobby;->modes:Landroid/widget/FrameLayout;

    mul-int/lit16 v4, v3, 0x9e

    add-int/lit8 v4, v4, 0x12

    int-to-float v7, v4

    const/high16 v9, 0x43160000    # 150.0f

    const/high16 v10, 0x42300000    # 44.0f

    const/high16 v8, 0x43a20000    # 324.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1192
    :cond_1
    new-instance v5, Lru/stalker/cop/MpLobby$Plate;

    iget-object v0, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f01044e

    const-string v3, "\u041d\u0410\u0419\u0422\u0418 \u0411\u041e\u0419  \u00bb"

    invoke-direct {v5, v0, v2, v3}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v0, 0x41c00000    # 24.0f

    .line 1193
    iput v0, v5, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 1194
    new-instance v0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda33;

    invoke-direct {v0, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda33;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v5, v0}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1195
    iget-object v4, v1, Lru/stalker/cop/MpLobby;->modes:Landroid/widget/FrameLayout;

    const/high16 v8, 0x438d0000    # 282.0f

    const/high16 v9, 0x42800000    # 64.0f

    const/high16 v6, 0x43fd0000    # 506.0f

    const/high16 v7, 0x439c0000    # 312.0f

    invoke-static/range {v4 .. v9}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    return-void
.end method

.method private buildSearch()V
    .locals 21

    move-object/from16 v0, p0

    .line 1255
    iget-object v1, v0, Lru/stalker/cop/MpLobby;->stage:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1256
    iget-object v4, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v9, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    move-object v8, v9

    const v9, 0x3d75c28f    # 0.06f

    const-string v5, "\u0421\u0415\u0422\u0415\u0412\u0410\u042f \u0418\u0413\u0420\u0410"

    const/high16 v6, 0x41b00000    # 22.0f

    const v7, -0x17110e

    invoke-static/range {v4 .. v9}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    move-object v9, v8

    invoke-static {v1}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    .line 1257
    new-instance v1, Lru/stalker/cop/MpLobby$IconDrawable;

    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v4, -0x1ac6d2

    const/high16 v5, 0x41d00000    # 26.0f

    const/16 v6, 0xa

    invoke-direct {v1, v2, v6, v4, v5}, Lru/stalker/cop/MpLobby$IconDrawable;-><init>(Landroid/content/Context;IIF)V

    const/4 v11, 0x0

    invoke-virtual {v3, v1, v11, v11, v11}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1258
    invoke-direct {v0, v1}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 1259
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v6, 0x43960000    # 300.0f

    const/high16 v7, 0x42000000    # 32.0f

    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1260
    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v8, -0x1ac6d2

    const v10, 0x3e4ccccd    # 0.2f

    const-string v6, "\u041f\u0420\u0418\u041f\u042f\u0422\u042c \u0416\u0414\u0401\u0422"

    const/high16 v7, 0x41100000    # 9.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v13

    .line 1261
    iget-object v12, v0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v16, 0x43480000    # 200.0f

    const/high16 v17, 0x41600000    # 14.0f

    const/high16 v14, 0x42580000    # 54.0f

    const/high16 v15, 0x42180000    # 38.0f

    invoke-static/range {v12 .. v17}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1263
    new-instance v2, Lru/stalker/cop/MpLobby$Panel;

    iget-object v1, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v1}, Lru/stalker/cop/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 1264
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 1265
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x41400000    # 12.0f

    .line 1266
    invoke-direct {v0, v13}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v0, v14}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v0, v13}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v0, v14}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1267
    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lru/stalker/cop/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1268
    const-string v3, "\u041e\u0422\u0420\u042f\u0414"

    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1269
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/cop/MpLobby;->partyList:Landroid/widget/LinearLayout;

    .line 1270
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1271
    iget-object v3, v0, Lru/stalker/cop/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1272
    iget-object v1, v0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v5, 0x43560000    # 214.0f

    const/high16 v6, 0x43500000    # 208.0f

    const/high16 v3, 0x41d00000    # 26.0f

    const/high16 v4, 0x42840000    # 66.0f

    invoke-static/range {v1 .. v6}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1274
    new-instance v1, Lru/stalker/cop/MpLobby$Radar;

    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/cop/MpLobby$Radar;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lru/stalker/cop/MpLobby;->radar:Lru/stalker/cop/MpLobby$Radar;

    .line 1275
    iget-object v15, v0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v19, 0x436c0000    # 236.0f

    const/high16 v20, 0x436c0000    # 236.0f

    const/high16 v17, 0x438d0000    # 282.0f

    const/high16 v18, 0x42280000    # 42.0f

    move-object/from16 v16, v1

    invoke-static/range {v15 .. v20}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1276
    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v8, -0x17110e

    const v10, 0x3d23d70a    # 0.04f

    const-string v6, "\u041f\u041e\u0418\u0421\u041a \u0411\u041e\u042f"

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    const/16 v2, 0x11

    .line 1277
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1278
    iget-object v3, v0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    const/high16 v7, 0x433c0000    # 188.0f

    const/high16 v8, 0x41d00000    # 26.0f

    const/high16 v5, 0x43990000    # 306.0f

    const/high16 v6, 0x430c0000    # 140.0f

    invoke-static/range {v3 .. v8}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1279
    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v8, -0x95b3

    const-string v6, "00:00"

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/MpLobby;->searchTime:Landroid/widget/TextView;

    .line 1280
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1281
    iget-object v3, v0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lru/stalker/cop/MpLobby;->searchTime:Landroid/widget/TextView;

    const/high16 v7, 0x430c0000    # 140.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/high16 v5, 0x43a50000    # 330.0f

    const/high16 v6, 0x43280000    # 168.0f

    invoke-static/range {v3 .. v8}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1283
    new-instance v1, Lru/stalker/cop/MpLobby$Panel;

    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/cop/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 1284
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1285
    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1286
    invoke-direct {v0, v13}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v0, v14}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v0, v13}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v0, v14}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1287
    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lru/stalker/cop/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1288
    const-string v3, "\u0420\u0415\u0416\u0418\u041c\u042b"

    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1289
    iget-object v3, v0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "mp_checked"

    invoke-interface {v3, v4, v11}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 1290
    sget-object v4, Lru/stalker/cop/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/4 v8, -0x1

    if-ge v7, v5, :cond_1

    aget-object v9, v4, v7

    .line 1291
    new-instance v10, Lru/stalker/cop/MpLobby$CheckRow;

    iget-object v12, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    aget-object v13, v9, v6

    invoke-static {v13}, Lru/stalker/cop/MpLobby;->shortName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v10, v12, v13, v15}, Lru/stalker/cop/MpLobby$CheckRow;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    if-nez v3, :cond_0

    .line 1292
    aget-object v9, v9, v6

    iget-object v12, v0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    goto :goto_1

    :cond_0
    aget-object v9, v9, v6

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    :goto_1
    iput-boolean v9, v10, Lru/stalker/cop/MpLobby$CheckRow;->on:Z

    .line 1293
    new-instance v9, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda37;

    invoke-direct {v9, v0, v10}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda37;-><init>(Lru/stalker/cop/MpLobby;Lru/stalker/cop/MpLobby$CheckRow;)V

    invoke-virtual {v10, v9}, Lru/stalker/cop/MpLobby$CheckRow;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1299
    iget-object v9, v0, Lru/stalker/cop/MpLobby;->checks:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1300
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x41f00000    # 30.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v12

    invoke-direct {v9, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 1302
    :cond_1
    iget-object v15, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v19, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v20, 0x3d75c28f    # 0.06f

    const-string v16, "\u0421\u0415\u0420\u0412\u0415\u0420: \u041f\u0415\u0422\u0415\u0420\u0411\u0423\u0420\u0413"

    const/high16 v17, 0x41200000    # 10.0f

    const v18, -0xb3269c

    invoke-static/range {v15 .. v20}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/cop/MpLobby;->serverText:Landroid/widget/TextView;

    .line 1303
    new-instance v4, Lru/stalker/cop/MpLobby$IconDrawable;

    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v6, -0xb3269c

    const/high16 v7, 0x41600000    # 14.0f

    const/16 v9, 0xb

    invoke-direct {v4, v5, v9, v6, v7}, Lru/stalker/cop/MpLobby$IconDrawable;-><init>(Landroid/content/Context;IIF)V

    invoke-virtual {v3, v4, v11, v11, v11}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 1304
    iget-object v3, v0, Lru/stalker/cop/MpLobby;->serverText:Landroid/widget/TextView;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 1305
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1306
    invoke-direct {v0, v14}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1307
    iget-object v4, v0, Lru/stalker/cop/MpLobby;->serverText:Landroid/widget/TextView;

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1308
    iget-object v15, v0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v19, 0x43560000    # 214.0f

    const/high16 v20, 0x43440000    # 196.0f

    const/high16 v17, 0x440c0000    # 560.0f

    const/high16 v18, 0x42980000    # 76.0f

    move-object/from16 v16, v1

    invoke-static/range {v15 .. v20}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1310
    new-instance v3, Lru/stalker/cop/MpLobby$Plate;

    iget-object v1, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f01044d

    const-string v4, "\u041e\u0422\u041c\u0415\u041d\u0410"

    invoke-direct {v3, v1, v2, v4}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 1311
    iput v1, v3, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 1312
    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda38;

    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda38;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v3, v1}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1313
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v6, 0x43500000    # 208.0f

    const/high16 v7, 0x42580000    # 54.0f

    const/high16 v4, 0x43940000    # 296.0f

    const/high16 v5, 0x43960000    # 300.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    return-void
.end method

.method private buildTab(I)V
    .locals 18

    move-object/from16 v0, p0

    move/from16 v1, p1

    .line 588
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->tabScroll:Landroid/widget/ScrollView;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    iget v4, v0, Lru/stalker/cop/MpLobby;->builtTab:I

    if-ne v4, v1, :cond_0

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    goto :goto_0

    :cond_0
    move v2, v3

    .line 589
    :goto_0
    iput v1, v0, Lru/stalker/cop/MpLobby;->builtTab:I

    .line 590
    invoke-direct/range {p0 .. p1}, Lru/stalker/cop/MpLobby;->tabKey(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/cop/MpLobby;->builtKey:Ljava/lang/String;

    .line 591
    iget-object v4, v0, Lru/stalker/cop/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 592
    new-instance v6, Lru/stalker/cop/MpLobby$Panel;

    iget-object v4, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v6, v4}, Lru/stalker/cop/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 593
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x1

    .line 594
    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41900000    # 18.0f

    .line 595
    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v9

    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v0, v8}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v8

    invoke-virtual {v4, v7, v9, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 596
    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v6, v4, v5}, Lru/stalker/cop/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 597
    iget-object v5, v0, Lru/stalker/cop/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    const v9, 0x44138000    # 590.0f

    const/high16 v10, 0x43960000    # 300.0f

    const/high16 v7, 0x43440000    # 196.0f

    const/high16 v8, 0x42500000    # 52.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 598
    iget-object v12, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v5, Lru/stalker/cop/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    aget-object v5, v5, v1

    sget-object v6, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    sget-object v16, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v17, 0x3df5c28f    # 0.12f

    const/high16 v14, 0x41900000    # 18.0f

    const v15, -0x17110e

    invoke-static/range {v12 .. v17}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v5

    .line 599
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 600
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 601
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 602
    new-instance v6, Landroid/widget/ScrollView;

    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 603
    invoke-virtual {v6, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 605
    invoke-virtual {v6, v11}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v7, 0x42080000    # 34.0f

    .line 606
    invoke-direct {v0, v7}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v7

    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 607
    invoke-virtual {v6, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 608
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v3, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 609
    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 610
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 611
    iput-object v6, v0, Lru/stalker/cop/MpLobby;->tabScroll:Landroid/widget/ScrollView;

    if-lez v2, :cond_1

    .line 612
    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda19;

    invoke-direct {v3, v6, v2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda19;-><init>(Landroid/widget/ScrollView;I)V

    invoke-virtual {v6, v3}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 613
    :cond_1
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v2, :cond_2

    .line 614
    const-string v1, "\u0427\u0442\u043e\u0431\u044b \u0441\u0440\u0430\u0436\u0430\u0442\u044c\u0441\u044f \u0432 \u0441\u0435\u0442\u0438, \u0437\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u2014 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043e\u0431\u0449\u0438\u0439 \u0441 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u043c\u0438\u00bb: \u043d\u0438\u043a, \u043f\u043e\u0440\u0442\u0440\u0435\u0442 \u0438 \u0443\u0440\u043e\u0432\u0435\u043d\u044c."

    invoke-direct {v0, v1}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 615
    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda20;

    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cop/MpLobby;)V

    const-string v2, "\u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    invoke-direct {v0, v2, v1}, Lru/stalker/cop/MpLobby;->action(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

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

    .line 622
    :cond_3
    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->buildFriends(Landroid/widget/LinearLayout;)V

    return-void

    .line 621
    :cond_4
    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->buildGear(Landroid/widget/LinearLayout;)V

    return-void

    .line 620
    :cond_5
    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->buildTop(Landroid/widget/LinearLayout;)V

    return-void

    .line 619
    :cond_6
    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->buildCustom(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private buildTop(Landroid/widget/LinearLayout;)V
    .locals 11

    .line 663
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 664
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

    .line 667
    :goto_1
    new-instance v5, Lru/stalker/cop/MpLobby$Plate;

    iget-object v6, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    iget-boolean v7, p0, Lru/stalker/cop/MpLobby;->topAll:Z

    if-ne v3, v7, :cond_1

    const v7, 0x7f010451

    goto :goto_2

    :cond_1
    const v7, 0x7f010454

    :goto_2
    if-eqz v3, :cond_2

    const-string v8, "\u0412\u0421\u0401 \u0412\u0420\u0415\u041c\u042f"

    goto :goto_3

    :cond_2
    const-string v8, "\u042d\u0422\u0410 \u041d\u0415\u0414\u0415\u041b\u042f"

    :goto_3
    invoke-direct {v5, v6, v7, v8}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v6, 0x41380000    # 11.5f

    .line 668
    iput v6, v5, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 669
    new-instance v6, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda35;

    invoke-direct {v6, p0, v3}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda35;-><init>(Lru/stalker/cop/MpLobby;Z)V

    invoke-virtual {v5, v6}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 670
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42f80000    # 124.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    invoke-direct {p0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 671
    invoke-direct {p0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 672
    invoke-virtual {v0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 674
    :cond_3
    iget-object v5, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v9, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v10, 0x3d75c28f    # 0.06f

    const-string v6, "\u0423\u0411\u0418\u0419\u0421\u0422\u0412\u041e +10 \u00b7 \u041f\u041e\u0411\u0415\u0414\u0410 +50 \u00b7 \u041f\u0415\u0420\u0412\u0410\u042f \u041f\u041e\u0411\u0415\u0414\u0410 \u0414\u041d\u042f +100 \u041e\u041f\u042b\u0422\u0410"

    const/high16 v7, 0x41100000    # 9.0f

    const v8, -0x655852

    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    const v3, 0x800015

    .line 675
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 676
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 677
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 678
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda36;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda36;-><init>(Lru/stalker/cop/MpLobby;Landroid/widget/LinearLayout;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private buySkin(Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 10

    .line 1074
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cop/MpLobby$Host;->shopDir()Ljava/io/File;

    move-result-object v6

    .line 1075
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/cop/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 1076
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043f\u043e\u043a\u0443\u043f\u043a\u0430 \u0444\u043e\u0440\u043c\u044b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0437\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1077
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda22;

    move-object v2, p0

    move-object v4, p1

    move-object v8, p2

    move v5, p3

    move-object v7, p4

    move-object v9, p5

    invoke-direct/range {v1 .. v9}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda22;-><init>(Lru/stalker/cop/MpLobby;Ljava/lang/String;Ljava/lang/String;ILjava/io/File;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private cancelSearch(Z)V
    .locals 4

    .line 1641
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 1642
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

    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1643
    const-string v1, "\u043e\u0442\u043c\u0435\u043d\u0430 \u043f\u043e\u0438\u0441\u043a\u0430"

    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->flushLog(Ljava/lang/String;)V

    .line 1644
    iget v1, p0, Lru/stalker/cop/MpLobby;->searchSeq:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lru/stalker/cop/MpLobby;->searchSeq:I

    .line 1645
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->stopSearchUi()V

    if-eqz v0, :cond_1

    .line 1646
    const-string v1, "leave"

    const-string v2, "room"

    const-string v3, "action"

    filled-new-array {v3, v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda4;

    invoke-direct {v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda4;-><init>()V

    invoke-direct {p0, v0, v1}, Lru/stalker/cop/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/cop/MpLobby$Done;)V

    :cond_1
    const/4 v0, 0x0

    .line 1647
    iput-object v0, p0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    const/4 v0, 0x0

    .line 1648
    iput-boolean v0, p0, Lru/stalker/cop/MpLobby;->queued:Z

    if-eqz p1, :cond_2

    .line 1649
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->show(Landroid/widget/FrameLayout;)V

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

    .line 1325
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1326
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->checks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/MpLobby$CheckRow;

    iget-boolean v3, v2, Lru/stalker/cop/MpLobby$CheckRow;->on:Z

    if-eqz v3, :cond_0

    iget-object v2, v2, Lru/stalker/cop/MpLobby$CheckRow;->type:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private close3D()V
    .locals 2

    .line 1051
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->skin3d:Lru/stalker/cop/SkinView3D;

    if-nez v0, :cond_0

    return-void

    .line 1052
    :cond_0
    invoke-virtual {v0}, Lru/stalker/cop/SkinView3D;->release()V

    .line 1053
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->skin3d:Lru/stalker/cop/SkinView3D;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 1054
    iput-object v0, p0, Lru/stalker/cop/MpLobby;->skin3d:Lru/stalker/cop/SkinView3D;

    .line 1055
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0, v1}, Lru/stalker/cop/ModelView;->setPaused(Z)V

    .line 1056
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    if-eqz v0, :cond_2

    invoke-virtual {v0, v1}, Lru/stalker/cop/ModelView;->setPaused(Z)V

    .line 1057
    :cond_2
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->refreshHero()V

    return-void
.end method

.method private closeCard()V
    .locals 2

    .line 1852
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 1853
    :cond_0
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 1854
    iput-object v0, p0, Lru/stalker/cop/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    return-void
.end method

.method private createAndQueue(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 11

    .line 1530
    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->have(Ljava/lang/String;)Z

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

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 1531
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

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0, p3, p1, p2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda40;-><init>(Lru/stalker/cop/MpLobby;ILjava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0, v0, v1}, Lru/stalker/cop/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/cop/MpLobby$Done;)V

    return-void
.end method

.method private downloadThen(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 4

    .line 1621
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    .line 1622
    iget-boolean v1, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    const-string v2, "\u043a\u0430\u0440\u0442\u0430 "

    if-eqz v1, :cond_0

    const-string v1, "mp"

    iget-object v3, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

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

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    const-string p1, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0438\u0434\u0451\u0442 \u0434\u0440\u0443\u0433\u0430\u044f \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u2014 \u0434\u043e\u0436\u0434\u0438\u0442\u0435\u0441\u044c \u0435\u0451 \u043e\u043a\u043e\u043d\u0447\u0430\u043d\u0438\u044f"

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->stopSearchUi()V

    return-void

    .line 1623
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u044e"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1624
    iget-boolean v0, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-static {p1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Lru/stalker/cop/MpLobby$Host;->startMpDownload(Ljava/util/List;)V

    .line 1625
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    invoke-static {p1}, Lru/stalker/cop/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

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

    .line 1626
    new-instance v0, Lru/stalker/cop/MpLobby$4;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/cop/MpLobby$4;-><init>(Lru/stalker/cop/MpLobby;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 1637
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    const-wide/16 v1, 0x1f4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private fillCard(Lru/stalker/cop/MpLobby$Panel;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 32

    move-object/from16 v1, p0

    move-object/from16 v5, p2

    move-object/from16 v7, p3

    .line 1858
    invoke-virtual/range {p1 .. p1}, Lru/stalker/cop/MpLobby$Panel;->removeAllViews()V

    if-nez v5, :cond_0

    goto/16 :goto_17

    .line 1860
    :cond_0
    const-string v0, "mp"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 1861
    const-string v11, "points"

    if-nez v8, :cond_1

    const-wide/16 v12, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    move-wide v12, v2

    .line 1862
    :goto_0
    invoke-static {v12, v13}, Lru/stalker/cop/MpHq;->rankOf(J)I

    move-result v3

    invoke-static {v3}, Lru/stalker/cop/MpHq;->rankColor(I)I

    move-result v4

    .line 1864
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

    .line 1865
    :cond_3
    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "cop__skin_"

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

    .line 1868
    :try_start_0
    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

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

    .line 1871
    :goto_3
    new-instance v17, Lru/stalker/cop/MpLobby$6;

    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    move v6, v3

    move v3, v4

    move-object v4, v0

    move-object/from16 v0, v17

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/MpLobby$6;-><init>(Lru/stalker/cop/MpLobby;Landroid/content/Context;ILandroid/graphics/Bitmap;Lorg/json/JSONObject;I)V

    move v4, v3

    move v3, v6

    const/high16 v20, 0x43280000    # 168.0f

    const/high16 v21, 0x43980000    # 304.0f

    const/high16 v18, 0x41400000    # 12.0f

    const/high16 v19, 0x41600000    # 14.0f

    move-object/from16 v16, p1

    .line 1886
    invoke-static/range {v16 .. v21}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1887
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 1888
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v26, 0x43ba0000    # 372.0f

    const/high16 v27, 0x439c0000    # 312.0f

    const/high16 v24, 0x43420000    # 194.0f

    const/high16 v25, 0x41400000    # 12.0f

    move-object/from16 v22, p1

    move-object/from16 v23, v0

    .line 1889
    invoke-static/range {v22 .. v27}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    move-object/from16 v10, v23

    .line 1890
    const-string v0, "clan"

    invoke-virtual {v5, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 1891
    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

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

    sget-object v14, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v17

    const v14, -0x17110e

    .line 1892
    invoke-static {v5, v14}, Lru/stalker/cop/HubViews;->nickColor(Lorg/json/JSONObject;I)I

    move-result v19

    sget-object v28, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v21, 0x3d4ccccd    # 0.05f

    const/high16 v18, 0x41b00000    # 22.0f

    move-object/from16 v16, v2

    move-object/from16 v20, v28

    .line 1891
    invoke-static/range {v16 .. v21}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    .line 1893
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1894
    invoke-static {v5}, Lru/stalker/cop/HubViews;->titleOf(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v0

    .line 1895
    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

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

    .line 1896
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

    .line 1895
    invoke-static/range {v24 .. v29}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1898
    new-instance v0, Lru/stalker/cop/MpLobby$7;

    iget-object v2, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    move-object v9, v6

    move-wide v5, v12

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/MpLobby$7;-><init>(Lru/stalker/cop/MpLobby;Landroid/content/Context;IIJ)V

    .line 1921
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42680000    # 58.0f

    invoke-direct {v1, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 1922
    invoke-direct {v1, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1923
    invoke-virtual {v10, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v7, :cond_9

    const/4 v0, 0x0

    goto :goto_8

    .line 1925
    :cond_9
    const-string v0, "week"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    :goto_8
    if-nez v8, :cond_a

    const/4 v2, 0x0

    goto :goto_9

    .line 1927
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

    .line 1928
    const-string v2, "kills"

    if-nez v8, :cond_c

    const-wide/16 v5, 0x0

    goto :goto_b

    :cond_c
    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    :goto_b
    invoke-static {v5, v6}, Lru/stalker/cop/MpHq;->num(J)Ljava/lang/String;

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
    invoke-static {v5, v6, v13, v14}, Lru/stalker/cop/MpHq;->kd(JJ)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u0423/\u0421"

    filled-new-array {v6, v5}, [Ljava/lang/String;

    move-result-object v27

    if-nez v7, :cond_f

    .line 1929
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

    invoke-static {v5, v6}, Lru/stalker/cop/MpHq;->num(J)Ljava/lang/String;

    move-result-object v0

    :goto_f
    const-string v5, "\u041d\u0415\u0414\u0415\u041b\u042f"

    filled-new-array {v5, v0}, [Ljava/lang/String;

    move-result-object v29

    filled-new-array/range {v24 .. v29}, [[Ljava/lang/String;

    move-result-object v0

    .line 1930
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 1931
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v6, 0x0

    :goto_10
    const/4 v8, -0x2

    const/4 v13, 0x6

    if-ge v6, v13, :cond_11

    .line 1932
    aget-object v13, v0, v6

    .line 1933
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v15, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v14, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x1

    .line 1934
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1935
    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    move/from16 v17, v15

    .line 1936
    invoke-direct {v1}, Lru/stalker/cop/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v15, 0x40800000    # 4.0f

    .line 1937
    invoke-direct {v1, v15}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v1, v15}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    const/4 v15, 0x0

    invoke-virtual {v14, v15, v3, v15, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1938
    iget-object v3, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    aget-object v25, v13, v17

    sget-object v28, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v29, 0x3ca3d70a    # 0.02f

    const/high16 v26, 0x41700000    # 15.0f

    const v27, -0x17110e

    move-object/from16 v24, v3

    invoke-static/range {v24 .. v29}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    const/16 v4, 0x11

    .line 1939
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1940
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1941
    iget-object v3, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const/4 v15, 0x0

    aget-object v27, v13, v15

    const v29, -0x655852

    const v31, 0x3dcccccd    # 0.1f

    move-object/from16 v30, v28

    const/high16 v28, 0x41080000    # 8.5f

    move-object/from16 v26, v3

    invoke-static/range {v26 .. v31}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    .line 1942
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1943
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1944
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v3, v15, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40800000    # 4.0f

    .line 1945
    invoke-direct {v1, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1946
    invoke-virtual {v5, v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v6, 0x1

    const/high16 v3, 0x41000000    # 8.0f

    const/4 v4, -0x1

    goto/16 :goto_10

    .line 1948
    :cond_11
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v0, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 1949
    invoke-direct {v1, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1950
    invoke-virtual {v10, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v7, :cond_12

    const/4 v14, 0x0

    goto :goto_11

    .line 1952
    :cond_12
    const-string v0, "last"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    .line 1953
    :goto_11
    iget-object v0, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v27, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v28, 0x3e0f5c29    # 0.14f

    const-string v24, "\u041f\u041e\u0421\u041b\u0415\u0414\u041d\u0418\u0415 \u0411\u041e\u0418"

    const/high16 v25, 0x41200000    # 10.0f

    const v26, -0xc3d45

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v28}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v3, 0x41000000    # 8.0f

    .line 1954
    invoke-direct {v1, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v1, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    const/4 v15, 0x0

    invoke-virtual {v0, v15, v3, v15, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1955
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-nez v7, :cond_13

    .line 1956
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e\u2026"

    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_12

    :cond_13
    if-eqz v14, :cond_14

    .line 1957
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_15

    :cond_14
    const-string v0, "\u0411\u043e\u0451\u0432 \u043f\u043e\u043a\u0430 \u043d\u0435 \u0431\u044b\u043b\u043e."

    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_15
    :goto_12
    const/4 v6, 0x0

    :goto_13
    if-eqz v14, :cond_1a

    .line 1958
    invoke-virtual {v14}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-ge v6, v0, :cond_1a

    const/4 v0, 0x4

    if-ge v6, v0, :cond_1a

    .line 1959
    invoke-virtual {v14, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    .line 1960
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

    .line 1961
    :goto_14
    new-instance v7, Landroid/text/SpannableStringBuilder;

    invoke-direct {v7}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 1962
    invoke-virtual {v7, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1963
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_18

    sget-object v3, Lru/stalker/cop/MpHq;->MEDALS:[I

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

    .line 1964
    invoke-virtual {v7, v9}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    const-string v5, "mapName"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v8, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    const-string v5, " \u00b7 "

    invoke-virtual {v3, v5}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    const-string v5, "modeName"

    .line 1965
    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v8, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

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

    .line 1966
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

    .line 1967
    iget-object v0, v1, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v27, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v28, 0x3cf5c28f    # 0.03f

    const-string v24, ""

    const/high16 v25, 0x41280000    # 10.5f

    const v26, -0x655852

    move-object/from16 v23, v0

    invoke-static/range {v23 .. v28}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    .line 1968
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1969
    invoke-direct {v1, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v1, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    const/4 v15, 0x0

    invoke-virtual {v0, v15, v3, v15, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1970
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

    .line 1404
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cop/MpLobby;ILjava/util/Set;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static fit(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 4

    const/4 v0, 0x1

    .line 2070
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2071
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2072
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

    .line 2073
    invoke-virtual {p0, v2, v1, v0, v3}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    return-object p0
.end method

.method private flushLog(Ljava/lang/String;)V
    .locals 14

    .line 1668
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    return-void

    .line 1670
    :cond_0
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->log:Ljava/lang/StringBuilder;

    monitor-enter v1

    .line 1671
    :try_start_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_1

    monitor-exit v1

    return-void

    .line 1672
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 1673
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->log:Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 1674
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1675
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 1677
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

    .line 1678
    const-string v0, "android"

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1679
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

    .line 1681
    :catch_0
    const-string v0, ""

    .line 1682
    :try_start_2
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v0, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-object v9, v0

    .line 1683
    const-string v2, "session"

    iget-object v3, p0, Lru/stalker/cop/MpLobby;->session:Ljava/lang/String;

    const-string v4, "seq"

    iget v0, p0, Lru/stalker/cop/MpLobby;->logSeq:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lru/stalker/cop/MpLobby;->logSeq:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "reason"

    const-string v8, "launcher"

    const-string v10, "device"

    const-string v12, "events"

    move-object v7, p1

    filled-new-array/range {v2 .. v13}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1684
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda63;

    invoke-direct {v1, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda63;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 1674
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
            "Lru/stalker/cop/SkinView3D$Item;",
            ">;"
        }
    .end annotation

    .line 886
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x1

    :goto_0
    const/4 v2, 0x6

    if-gt v1, v2, :cond_0

    .line 887
    new-instance v3, Lru/stalker/cop/SkinView3D$Item;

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

    invoke-direct/range {v3 .. v8}, Lru/stalker/cop/SkinView3D$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method private have(Ljava/lang/String;)Z
    .locals 1

    .line 441
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cop/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/cop/GameFiles;->dmMapExists(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private header(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 6

    .line 1750
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3dcccccd    # 0.1f

    const/high16 v2, 0x41800000    # 16.0f

    const v3, -0x17110e

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p1

    .line 1751
    new-instance v0, Lru/stalker/cop/MpLobby$Bar;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/cop/MpLobby$Bar;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x40c00000    # 6.0f

    .line 1752
    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const/high16 v0, 0x40800000    # 4.0f

    .line 1753
    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private hubBg()I
    .locals 1

    .line 1712
    iget-boolean v0, p0, Lru/stalker/cop/MpLobby;->heroFailed:Z

    if-eqz v0, :cond_0

    const v0, 0x7f01044b

    return v0

    :cond_0
    const v0, 0x7f01044c

    return v0
.end method

.method private joinAndStart(Lorg/json/JSONObject;I)V
    .locals 5

    .line 1515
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

    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1516
    const-string v1, "room"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "action"

    const-string v2, "join"

    filled-new-array {v0, v2, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    new-instance v0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda11;

    invoke-direct {v0, p0, p2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda11;-><init>(Lru/stalker/cop/MpLobby;I)V

    invoke-direct {p0, p1, v0}, Lru/stalker/cop/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/cop/MpLobby$Done;)V

    return-void
.end method

.method static synthetic lambda$buildGear$30(Lru/stalker/cop/MpLobby$SkinCard;Lru/stalker/cop/MpLobby$SkinCard;)I
    .locals 2

    .line 759
    iget-object v0, p1, Lru/stalker/cop/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lru/stalker/cop/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/cop/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    .line 760
    iget-object p1, p1, Lru/stalker/cop/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/cop/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result p1

    iget-object p0, p0, Lru/stalker/cop/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-static {p0}, Lru/stalker/cop/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result p0

    :goto_0
    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_0
    iget p1, p1, Lru/stalker/cop/MpLobby$SkinCard;->price:I

    iget p0, p0, Lru/stalker/cop/MpLobby$SkinCard;->price:I

    goto :goto_0
.end method

.method static synthetic lambda$buildTab$21(Landroid/widget/ScrollView;I)V
    .locals 1

    const/4 v0, 0x0

    .line 612
    invoke-virtual {p0, v0, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$cancelSearch$68(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$flushLog$69(Lorg/json/JSONObject;)V
    .locals 1

    .line 1685
    :try_start_0
    const-string v0, "mp-log"

    invoke-static {v0, p0}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic lambda$launchMine$62(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$launchMine$65(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$paidItems$33(Lru/stalker/cop/SkinView3D$Item;Lru/stalker/cop/SkinView3D$Item;)I
    .locals 2

    .line 880
    iget-object v0, p1, Lru/stalker/cop/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Lru/stalker/cop/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/cop/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    .line 881
    iget-object p1, p1, Lru/stalker/cop/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/cop/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result p1

    iget-object p0, p0, Lru/stalker/cop/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {p0}, Lru/stalker/cop/MpLobby;->rankOrder(Ljava/lang/String;)I

    move-result p0

    :goto_0
    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_0
    iget p1, p1, Lru/stalker/cop/SkinView3D$Item;->price:I

    iget p0, p0, Lru/stalker/cop/SkinView3D$Item;->price:I

    goto :goto_0
.end method

.method static synthetic lambda$post$70(Lru/stalker/cop/MpLobby$Done;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 0

    .line 1696
    invoke-interface {p0, p1}, Lru/stalker/cop/MpLobby$Done;->done(Lru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method

.method private launchMine(I)V
    .locals 2

    .line 1559
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda45;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda45;-><init>(Lru/stalker/cop/MpLobby;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static level(Lorg/json/JSONObject;)I
    .locals 2

    .line 2045
    const-string v0, "level"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_0

    return v0

    .line 2046
    :cond_0
    const-string v0, "xp"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lru/stalker/cop/MpLobby;->levelOf(J)I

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

    .line 2054
    invoke-static {v1}, Lru/stalker/cop/MpLobby;->levelStart(I)J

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

    .line 2050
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

    .line 1783
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1784
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1785
    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v1

    invoke-direct {p0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1786
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1787
    const-string v1, "dur"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    .line 1788
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const-string v3, "modeName"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "mapName"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    div-int/lit8 v5, v1, 0x3c

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    rem-int/lit8 v1, v1, 0x3c

    .line 1789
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

    sget-object v6, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v7, 0x3d23d70a    # 0.04f

    const/high16 v4, 0x41400000    # 12.0f

    const v5, -0xc3d45

    .line 1788
    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1790
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 1791
    const-string v2, "board"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    const/4 v5, 0x4

    if-eqz p1, :cond_3

    .line 1793
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_3

    if-ge v4, v5, :cond_3

    .line 1794
    invoke-virtual {p1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 1795
    const-string v6, "profile"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-nez v2, :cond_0

    if-eqz v6, :cond_0

    move-object v2, v6

    .line 1797
    :cond_0
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    if-lez v7, :cond_1

    const-string v7, "   "

    invoke-virtual {v1, v7}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1798
    :cond_1
    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    .line 1799
    invoke-static {v5}, Lru/stalker/cop/MpHq$LiveTicker;->leaderName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1800
    invoke-static {v6}, Lru/stalker/cop/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v6

    .line 1801
    new-instance v8, Landroid/text/style/ForegroundColorSpan;

    if-ltz v6, :cond_2

    invoke-static {v6}, Lru/stalker/cop/MpHq;->rankColor(I)I

    move-result v6

    goto :goto_1

    :cond_2
    const v6, -0x17110e

    :goto_1
    invoke-direct {v8, v6}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v6

    invoke-virtual {v1, v8, v7, v6, v3}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1802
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

    .line 1804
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

    .line 1805
    :cond_4
    iget-object v4, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v8, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v9, 0x3cf5c28f    # 0.03f

    const-string v5, ""

    const/high16 v6, 0x41280000    # 10.5f

    const v7, -0x655852

    invoke-static/range {v4 .. v9}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p1

    .line 1806
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1807
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v2, :cond_5

    .line 1809
    new-instance p1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0, v2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda6;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONObject;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1810
    :cond_5
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {p1, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 1811
    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1812
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private log(Ljava/lang/String;)V
    .locals 5

    .line 1660
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->log:Ljava/lang/StringBuilder;

    monitor-enter v0

    .line 1661
    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const v2, 0xea60

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->log:Ljava/lang/StringBuilder;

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

    .line 1662
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1663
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

    .line 444
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->maps(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 445
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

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

    .line 446
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p1

    .line 447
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

    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->have(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    return-object v1

    .line 448
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "mp_pool"

    return-object p1

    :cond_3
    const/4 p1, 0x0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1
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

    .line 438
    invoke-static {p1}, Lru/stalker/cop/GameFiles;->mpMapsAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private static match()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 2084
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private measurePing()V
    .locals 2

    .line 311
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda41;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private memberRow(Lorg/json/JSONObject;Z)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2009
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 2010
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 2011
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x40c00000    # 6.0f

    .line 2012
    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v7

    invoke-virtual {v2, v5, v3, v7, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2013
    invoke-direct {v0}, Lru/stalker/cop/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2014
    new-instance v5, Lru/stalker/cop/MpLobby$Portrait;

    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Lru/stalker/cop/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    .line 2015
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const-string v8, "portrait"

    const/4 v9, 0x1

    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v7, v8}, Lru/stalker/cop/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v5, v7, v3}, Lru/stalker/cop/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 2016
    iput-boolean v9, v5, Lru/stalker/cop/MpLobby$Portrait;->online:Z

    .line 2017
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42100000    # 36.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v10

    invoke-direct {v0, v8}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v8

    invoke-direct {v7, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2018
    invoke-direct {v0, v6}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 2019
    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2020
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2021
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2022
    iget-object v10, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const-string v6, "nick"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    sget-object v14, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v15, 0x3d23d70a    # 0.04f

    const/high16 v12, 0x41500000    # 13.0f

    const v13, -0x17110e

    invoke-static/range {v10 .. v15}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2023
    invoke-static {v1}, Lru/stalker/cop/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v6

    .line 2024
    iget-object v12, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    if-ltz v6, :cond_0

    invoke-static {v6}, Lru/stalker/cop/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v7

    sget-object v8, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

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
    invoke-static {v1}, Lru/stalker/cop/MpLobby;->level(Lorg/json/JSONObject;)I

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

    .line 2025
    invoke-static {v6}, Lru/stalker/cop/MpHq;->rankColor(I)I

    move-result v1

    goto :goto_1

    :cond_1
    const v1, -0x655852

    :goto_1
    move v15, v1

    const v17, 0x3d75c28f    # 0.06f

    move-object/from16 v16, v14

    const/high16 v14, 0x41180000    # 9.5f

    .line 2024
    invoke-static/range {v12 .. v17}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2026
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_2

    .line 2027
    new-instance v1, Lru/stalker/cop/MpLobby$8;

    iget-object v3, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v0, v3}, Lru/stalker/cop/MpLobby$8;-><init>(Lru/stalker/cop/MpLobby;Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41b00000    # 22.0f

    .line 2030
    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2027
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2031
    :cond_2
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    const/4 v5, -0x1

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2032
    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2033
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private modeArt(Ljava/lang/String;)I
    .locals 2

    .line 452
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

    const p1, 0x7f010440

    return p1

    :pswitch_0
    const p1, 0x7f010442

    return p1

    :pswitch_1
    const p1, 0x7f010441

    return p1

    :pswitch_2
    const p1, 0x7f010452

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

    .line 1736
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v4, Lru/stalker/cop/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v5, 0x3ca3d70a    # 0.02f

    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x655852

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40800000    # 4.0f

    .line 1737
    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private open3D(Ljava/util/List;Lru/stalker/cop/MpLobby$SkinCard;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cop/MpLobby$SkinCard;",
            ">;",
            "Lru/stalker/cop/MpLobby$SkinCard;",
            ")V"
        }
    .end annotation

    .line 858
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 859
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/MpLobby$SkinCard;

    new-instance v3, Lru/stalker/cop/SkinView3D$Item;

    iget-object v4, v2, Lru/stalker/cop/MpLobby$SkinCard;->id:Ljava/lang/String;

    iget-object v5, v2, Lru/stalker/cop/MpLobby$SkinCard;->name:Ljava/lang/String;

    iget-object v6, v2, Lru/stalker/cop/MpLobby$SkinCard;->desc:Ljava/lang/String;

    iget v7, v2, Lru/stalker/cop/MpLobby$SkinCard;->price:I

    iget-object v8, v2, Lru/stalker/cop/MpLobby$SkinCard;->rank:Ljava/lang/String;

    invoke-direct/range {v3 .. v8}, Lru/stalker/cop/SkinView3D$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 860
    :cond_0
    invoke-interface {p1, p2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-direct {p0, v0, p1}, Lru/stalker/cop/MpLobby;->openSkins(Ljava/util/List;I)V

    return-void
.end method

.method private openSkins(Ljava/util/List;I)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cop/SkinView3D$Item;",
            ">;I)V"
        }
    .end annotation

    .line 892
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->skin3d:Lru/stalker/cop/SkinView3D;

    if-nez v0, :cond_3

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 893
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/SkinView3D$Item;

    iget-object v0, v0, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "3D-\u0432\u0438\u0442\u0440\u0438\u043d\u0430: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 894
    new-instance v1, Lru/stalker/cop/SkinView3D;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cop/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v3

    new-instance v6, Lru/stalker/cop/MpLobby$2;

    invoke-direct {v6, p0}, Lru/stalker/cop/MpLobby$2;-><init>(Lru/stalker/cop/MpLobby;)V

    move-object v4, p1

    move v5, p2

    invoke-direct/range {v1 .. v6}, Lru/stalker/cop/SkinView3D;-><init>(Landroid/content/Context;Ljava/io/File;Ljava/util/List;ILru/stalker/cop/SkinView3D$Actions;)V

    iput-object v1, p0, Lru/stalker/cop/MpLobby;->skin3d:Lru/stalker/cop/SkinView3D;

    .line 903
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    const/4 p2, 0x1

    if-eqz p1, :cond_1

    invoke-virtual {p1, p2}, Lru/stalker/cop/ModelView;->setPaused(Z)V

    .line 904
    :cond_1
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    if-eqz p1, :cond_2

    invoke-virtual {p1, p2}, Lru/stalker/cop/ModelView;->setPaused(Z)V

    .line 905
    :cond_2
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->root:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lru/stalker/cop/MpLobby;->skin3d:Lru/stalker/cop/SkinView3D;

    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 906
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->toast:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->bringToFront()V

    :cond_3
    :goto_0
    return-void
.end method

.method private openWorn3D()V
    .locals 6

    .line 865
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "mp_skin"

    const-string v2, "free_1"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 866
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->paidItems()Ljava/util/List;

    move-result-object v1

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->freeItems()Ljava/util/List;

    move-result-object v2

    const/4 v3, 0x0

    move v4, v3

    .line 867
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_1

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/SkinView3D$Item;

    iget-object v5, v5, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-direct {p0, v1, v4}, Lru/stalker/cop/MpLobby;->openSkins(Ljava/util/List;I)V

    return-void

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    move v1, v3

    .line 869
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cop/SkinView3D$Item;

    iget-object v4, v4, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    move v1, v3

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 870
    :cond_3
    invoke-direct {p0, v2, v1}, Lru/stalker/cop/MpLobby;->openSkins(Ljava/util/List;I)V

    return-void
.end method

.method private paidItems()Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/cop/SkinView3D$Item;",
            ">;"
        }
    .end annotation

    .line 875
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 876
    :goto_0
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-eqz v2, :cond_1

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 877
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    invoke-virtual {v2, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 878
    new-instance v3, Lru/stalker/cop/SkinView3D$Item;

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

    invoke-direct/range {v3 .. v8}, Lru/stalker/cop/SkinView3D$Item;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 880
    :cond_1
    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda2;

    invoke-direct {v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda2;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private personRow(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v3, p2

    .line 1975
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v8, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 1976
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1977
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 1978
    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    invoke-virtual {v8, v2, v9, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1979
    invoke-direct {v0}, Lru/stalker/cop/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v3, :cond_1

    .line 1980
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1981
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const-string v4, "\u25cf"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    const v4, -0xb3269c

    goto :goto_0

    :cond_0
    const v4, -0x95b3

    :goto_0
    move v5, v4

    sget-object v6, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v7, 0x3d23d70a    # 0.04f

    const/high16 v4, 0x41300000    # 11.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x42380000    # 46.0f

    .line 1982
    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1983
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1985
    :cond_1
    new-instance v2, Lru/stalker/cop/MpLobby$Portrait;

    iget-object v3, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/cop/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    .line 1986
    iget-object v3, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const-string v4, "portrait"

    const/4 v5, 0x1

    invoke-virtual {v1, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v3, v4}, Lru/stalker/cop/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-virtual {v2, v3, v9}, Lru/stalker/cop/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 1987
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42000000    # 32.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1988
    invoke-direct {v0, v10}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1989
    invoke-virtual {v8, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1990
    invoke-static {v1}, Lru/stalker/cop/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v2

    if-ltz v2, :cond_2

    .line 1992
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v3, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40c00000    # 6.0f

    .line 1993
    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1994
    new-instance v4, Lru/stalker/cop/MpHq$RankBadge;

    iget-object v6, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6, v2}, Lru/stalker/cop/MpHq$RankBadge;-><init>(Landroid/content/Context;I)V

    invoke-virtual {v8, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1996
    :cond_2
    iget-object v10, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const-string v3, "nick"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const v3, -0x17110e

    invoke-static {v1, v3}, Lru/stalker/cop/HubViews;->nickColor(Lorg/json/JSONObject;I)I

    move-result v13

    sget-object v14, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v15, 0x3d23d70a    # 0.04f

    const/high16 v12, 0x41500000    # 13.0f

    invoke-static/range {v10 .. v15}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v9, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v18, v14

    .line 1997
    iget-object v14, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v17, -0x655852

    const v19, 0x3d75c28f    # 0.06f

    const/high16 v16, 0x41300000    # 11.0f

    move-object/from16 v15, p3

    invoke-static/range {v14 .. v19}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-ltz v2, :cond_3

    .line 1999
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 2000
    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda34;

    invoke-direct {v2, v0, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda34;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONObject;)V

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2002
    :cond_3
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42280000    # 42.0f

    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40a00000    # 5.0f

    .line 2003
    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2004
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v8
.end method

.method private pickMap()V
    .locals 17

    move-object/from16 v0, p0

    .line 1206
    iget-object v1, v0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-direct {v0, v1}, Lru/stalker/cop/MpLobby;->maps(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 1207
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, -0x50000000

    .line 1208
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v3, 0x1

    .line 1209
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1210
    new-instance v4, Lru/stalker/cop/MpLobby$Panel;

    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Lru/stalker/cop/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 1211
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1212
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41800000    # 16.0f

    .line 1213
    invoke-direct {v0, v6}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v9

    invoke-direct {v0, v6}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    invoke-direct {v0, v8}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v8

    invoke-virtual {v5, v7, v9, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1214
    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lru/stalker/cop/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1215
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    iget-object v6, v0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-static {v6}, Lru/stalker/cop/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u041a\u0410\u0420\u0422\u0410 \u00b7 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v11, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v12, 0x3df5c28f    # 0.12f

    const/high16 v9, 0x41800000    # 16.0f

    const v10, -0x17110e

    invoke-static/range {v7 .. v12}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1216
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1217
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1218
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1219
    invoke-virtual {v3, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1220
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 1221
    invoke-direct {v0, v11}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1222
    invoke-virtual {v5, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1223
    iget-object v3, v0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    move v7, v9

    .line 1225
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v11

    if-ge v7, v11, :cond_3

    .line 1226
    rem-int/lit8 v11, v7, 0x3

    const/high16 v12, 0x40c00000    # 6.0f

    if-nez v11, :cond_0

    .line 1227
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1228
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1229
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42180000    # 38.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v13

    invoke-direct {v11, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1230
    invoke-direct {v0, v12}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v13

    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1231
    invoke-virtual {v6, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1233
    :cond_0
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 1234
    invoke-direct {v0, v11}, Lru/stalker/cop/MpLobby;->have(Ljava/lang/String;)Z

    move-result v13

    .line 1235
    new-instance v14, Lru/stalker/cop/MpLobby$Plate;

    iget-object v15, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_1

    const v16, 0x7f010451

    goto :goto_1

    :cond_1
    const v16, 0x7f010454

    :goto_1
    move/from16 v12, v16

    if-eqz v13, :cond_2

    .line 1236
    const-string v13, ""

    goto :goto_2

    :cond_2
    const-string v13, "\u2193 "

    :goto_2
    invoke-static {v11}, Lru/stalker/cop/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v14, v15, v12, v8}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v8, 0x41300000    # 11.0f

    .line 1237
    iput v8, v14, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 1238
    new-instance v8, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda49;

    invoke-direct {v8, v0, v11, v2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda49;-><init>(Lru/stalker/cop/MpLobby;Ljava/lang/String;Landroid/widget/FrameLayout;)V

    invoke-virtual {v14, v8}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1243
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v11, 0x0

    invoke-direct {v8, v11, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 1244
    invoke-direct {v0, v12}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1245
    invoke-virtual {v5, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    move v8, v9

    move v9, v11

    goto/16 :goto_0

    .line 1247
    :cond_3
    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda50;

    invoke-direct {v1, v0, v2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda50;-><init>(Lru/stalker/cop/MpLobby;Landroid/widget/FrameLayout;)V

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1248
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x440c0000    # 560.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    const/high16 v5, 0x43a00000    # 320.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v5

    const/16 v6, 0x11

    invoke-direct {v1, v3, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1249
    iget-object v1, v0, Lru/stalker/cop/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static players(I)Ljava/lang/String;
    .locals 3

    .line 2316
    rem-int/lit8 v0, p0, 0x64

    rem-int/lit8 p0, p0, 0xa

    const/16 v1, 0xb

    .line 2317
    const-string v2, "\u0418\u0413\u0420\u041e\u041a\u041e\u0412"

    if-lt v0, v1, :cond_0

    const/16 v1, 0xe

    if-gt v0, v1, :cond_0

    return-object v2

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 2318
    const-string p0, "\u0418\u0413\u0420\u041e\u041a"

    return-object p0

    :cond_1
    const/4 v0, 0x2

    if-lt p0, v0, :cond_2

    const/4 v0, 0x4

    if-gt p0, v0, :cond_2

    .line 2319
    const-string p0, "\u0418\u0413\u0420\u041e\u041a\u0410"

    return-object p0

    :cond_2
    return-object v2
.end method

.method private playersIn(Ljava/lang/String;)I
    .locals 7

    .line 421
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->coop:Lorg/json/JSONObject;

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

    invoke-static {v4}, Lru/stalker/cop/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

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
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->coop:Lorg/json/JSONObject;

    const-string v1, "mine"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 428
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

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

.method private post(Lorg/json/JSONObject;Lru/stalker/cop/MpLobby$Done;)V
    .locals 2

    .line 1692
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda60;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda60;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONObject;Lru/stalker/cop/MpLobby$Done;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private px(F)I
    .locals 1

    .line 2058
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/cop/CopHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private randomMap(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 1507
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1508
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->maps(Ljava/lang/String;)Ljava/util/List;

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

    invoke-direct {p0, v2}, Lru/stalker/cop/MpLobby;->have(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-static {v2}, Lru/stalker/cop/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1509
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 1510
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

    .line 822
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
    const p0, -0x95b3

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

    .line 813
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

    .line 817
    const-string p0, "\u041e\u0411\u042b\u0427\u041d\u0410\u042f"

    return-object p0

    .line 815
    :pswitch_0
    const-string p0, "\u042d\u041b\u0418\u0422\u041d\u0410\u042f"

    return-object p0

    .line 816
    :pswitch_1
    const-string p0, "\u041e\u0421\u041e\u0411\u0410\u042f"

    return-object p0

    .line 814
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

    .line 804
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

    .line 714
    const-string v0, "profile"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 715
    new-instance v1, Lru/stalker/cop/MpHq$RankRow;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v3, -0x1ac6d2

    invoke-direct {v1, v2, p1, p2, v3}, Lru/stalker/cop/MpHq$RankRow;-><init>(Landroid/content/Context;Lorg/json/JSONObject;ZI)V

    if-eqz v0, :cond_0

    .line 716
    new-instance p1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0, v0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda7;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONObject;)V

    invoke-virtual {v1, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 717
    :cond_0
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42380000    # 46.0f

    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result p2

    const/4 v0, -0x1

    invoke-direct {p1, v0, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x40a00000    # 5.0f

    .line 718
    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 719
    invoke-virtual {v1, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private ready()Z
    .locals 6

    .line 1379
    iget-wide v0, p0, Lru/stalker/cop/MpLobby;->launchedAt:J

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iget-wide v4, p0, Lru/stalker/cop/MpLobby;->launchedAt:J

    sub-long/2addr v2, v4

    const-wide/16 v4, 0x7530

    cmp-long v0, v2, v4

    if-gez v0, :cond_0

    .line 1380
    const-string v0, "\u043f\u043e\u0438\u0441\u043a \u043d\u0435 \u043d\u0430\u0447\u0430\u0442: \u0438\u0433\u0440\u0430 \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u0442\u0441\u044f"

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1381
    const-string v0, "\u0418\u0433\u0440\u0430 \u0443\u0436\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u0442\u0441\u044f"

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    return v1

    .line 1384
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v0, :cond_1

    const-string v0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0437\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb"

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cop/MpLobby$Host;->openSocial()V

    return v1

    .line 1385
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cop/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u0438\u0433\u0440\u0443"

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    return v1

    :cond_2
    const/4 v0, 0x1

    return v0
.end method

.method private refresh()V
    .locals 2

    .line 257
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda18;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private refreshHero()V
    .locals 8

    .line 1016
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 1017
    :cond_0
    iget-boolean v1, p0, Lru/stalker/cop/MpLobby;->heroFailed:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lru/stalker/cop/MpLobby;->heroNoGame:Z

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lru/stalker/cop/ModelView;->supported()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cop/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1019
    iput-boolean v2, p0, Lru/stalker/cop/MpLobby;->heroNoGame:Z

    iput-boolean v2, p0, Lru/stalker/cop/MpLobby;->heroFailed:Z

    const/4 v0, 0x0

    .line 1020
    iput-object v0, p0, Lru/stalker/cop/MpLobby;->heroSkin:Ljava/lang/String;

    .line 1021
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    invoke-virtual {v0, v2}, Lru/stalker/cop/ModelView;->setVisibility(I)V

    .line 1022
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->heroBox:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 1023
    iget v0, p0, Lru/stalker/cop/MpLobby;->tab:I

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->bg:Landroid/widget/ImageView;

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->hubBg()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1025
    :cond_1
    iget-boolean v0, p0, Lru/stalker/cop/MpLobby;->heroFailed:Z

    if-eqz v0, :cond_2

    goto/16 :goto_4

    .line 1026
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "mp_skin"

    const-string v3, "free_1"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1027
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

    .line 1029
    :goto_0
    const-string v3, "free"

    move-object v4, v3

    move v3, v2

    :goto_1
    iget-object v5, p0, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v2, v5, :cond_5

    .line 1030
    iget-object v5, p0, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    invoke-virtual {v5, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 1031
    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    .line 1032
    const-string v3, "n"

    invoke-virtual {v5, v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1033
    const-string v3, "t"

    const-string v4, "base"

    invoke-virtual {v5, v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1034
    const-string v4, "p"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    move v7, v4

    move-object v4, v3

    move v3, v7

    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 1037
    :cond_5
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->heroName:Landroid/widget/TextView;

    sget-object v5, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v1, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1038
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->heroName:Landroid/widget/TextView;

    if-lez v3, :cond_6

    invoke-static {v4}, Lru/stalker/cop/SkinView3D;->rankColor(Ljava/lang/String;)I

    move-result v2

    goto :goto_2

    :cond_6
    const v2, -0x17110e

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1040
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    if-lez v3, :cond_7

    invoke-static {v0, v4, v3}, Lru/stalker/cop/SkinView3D;->accentOf(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v2

    goto :goto_3

    :cond_7
    const v2, -0x1ac6d2

    :goto_3
    invoke-virtual {v1, v2}, Lru/stalker/cop/ModelView;->setAccent(I)V

    .line 1041
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->heroSkin:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    .line 1042
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v1, v0}, Lru/stalker/cop/SkinView3D;->visualOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    .line 1044
    iput-object v0, p0, Lru/stalker/cop/MpLobby;->heroSkin:Ljava/lang/String;

    .line 1045
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    invoke-virtual {v0, v1}, Lru/stalker/cop/ModelView;->show(Ljava/lang/String;)V

    :cond_8
    :goto_4
    return-void
.end method

.method private roomRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    .line 1758
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1759
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 1760
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 1761
    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    invoke-virtual {v1, v4, v2, v6, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1762
    invoke-direct {v0}, Lru/stalker/cop/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1763
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 1764
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1765
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v6, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    move-object/from16 v8, p1

    invoke-virtual {v8, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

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

    sget-object v11, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v12, 0x3d23d70a    # 0.04f

    const/high16 v9, 0x41480000    # 12.5f

    const v10, -0x17110e

    invoke-static/range {v7 .. v12}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1766
    iget-object v12, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v7, p3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    sget-object v16, Lru/stalker/cop/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v17, 0x3ca3d70a    # 0.02f

    const/high16 v14, 0x41200000    # 10.0f

    const v15, -0x655852

    invoke-static/range {v12 .. v17}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1767
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1768
    iget-object v9, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v12, -0x17110e

    const v14, 0x3d23d70a    # 0.04f

    move-object v13, v11

    const/high16 v11, 0x41400000    # 12.0f

    move-object/from16 v10, p4

    invoke-static/range {v9 .. v14}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1769
    new-instance v2, Lru/stalker/cop/MpLobby$Plate;

    iget-object v4, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v6, 0x7f010454

    const-string v7, "\u0412\u041e\u0419\u0422\u0418"

    invoke-direct {v2, v4, v6, v7}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v4, 0x41300000    # 11.0f

    .line 1770
    iput v4, v2, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    move-object/from16 v4, p5

    .line 1771
    invoke-virtual {v2, v4}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1772
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42b00000    # 88.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    const/high16 v7, 0x41f00000    # 30.0f

    invoke-direct {v0, v7}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1773
    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1774
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1775
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42380000    # 46.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1776
    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1777
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private rowBg()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 2038
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x33e9ebec

    const v3, -0x66f1f2f3

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 2040
    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v1

    const v2, 0x33ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private savePortrait(I)V
    .locals 10

    .line 1119
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    return-void

    .line 1120
    :cond_0
    const-string v1, "nick"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    const-string v1, "bio"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    const-string v1, "faction"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "portrait"

    .line 1121
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v2, "nick"

    const-string v4, "bio"

    const-string v6, "faction"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/Object;

    move-result-object p1

    .line 1120
    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1122
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda75;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONObject;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private say(Ljava/lang/String;)V
    .locals 3

    .line 1722
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->toast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1723
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->toast:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1724
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->toast:Landroid/widget/TextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1725
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hideToast:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 1726
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hideToast:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private screen()Landroid/widget/FrameLayout;
    .locals 2

    .line 1715
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1716
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    const/16 v1, 0x8

    .line 1717
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-object v0
.end method

.method private selectTab(I)V
    .locals 4

    .line 558
    iput p1, p0, Lru/stalker/cop/MpLobby;->tab:I

    const/4 v0, 0x0

    move v1, v0

    .line 559
    :goto_0
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->menu:[Lru/stalker/cop/MpLobby$Plate;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 560
    aget-object v2, v2, v1

    if-ne v1, p1, :cond_0

    const v3, 0x7f010451

    goto :goto_1

    :cond_0
    const v3, 0x7f010450

    :goto_1
    invoke-virtual {v2, v3}, Lru/stalker/cop/MpLobby$Plate;->setImage(I)V

    .line 561
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->menu:[Lru/stalker/cop/MpLobby$Plate;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lru/stalker/cop/MpLobby$Plate;->invalidate()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    if-nez p1, :cond_2

    .line 564
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 565
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->fightRight:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 566
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->bg:Landroid/widget/ImageView;

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->hubBg()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    .line 569
    :cond_2
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->fightRight:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 570
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 571
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->buildTab(I)V

    return-void
.end method

.method private setType(Ljava/lang/String;)V
    .locals 2

    .line 1199
    iput-object p1, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    .line 1200
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mp_type"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1201
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->bindData()V

    return-void
.end method

.method static shade(IFI)I
    .locals 1

    shl-int/lit8 p2, p2, 0x18

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, p1

    .line 2065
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

    .line 1317
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    const-string v0, "ah"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "cta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 1320
    invoke-static {p0}, Lru/stalker/cop/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1319
    :cond_0
    const-string p0, "\u0417\u0410\u0425\u0412\u0410\u0422"

    return-object p0

    .line 1318
    :cond_1
    const-string p0, "\u041e\u0425\u041e\u0422\u0410"

    return-object p0
.end method

.method private show(Landroid/widget/FrameLayout;)V
    .locals 7

    .line 1703
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->modes:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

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

    .line 1704
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->top:Lru/stalker/cop/MpLobby$TopBar;

    invoke-virtual {v0}, Lru/stalker/cop/MpLobby$TopBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->top:Lru/stalker/cop/MpLobby$TopBar;

    invoke-virtual {v0}, Lru/stalker/cop/MpLobby$TopBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->top:Lru/stalker/cop/MpLobby$TopBar;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 1705
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    if-eq p1, v0, :cond_3

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->top:Lru/stalker/cop/MpLobby$TopBar;

    const/high16 v5, 0x44480000    # 800.0f

    const/high16 v6, 0x42300000    # 44.0f

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    goto :goto_2

    :cond_3
    move-object v1, p1

    .line 1706
    :goto_2
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->bg:Landroid/widget/ImageView;

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    if-ne v1, v0, :cond_4

    iget v0, p0, Lru/stalker/cop/MpLobby;->tab:I

    if-nez v0, :cond_4

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->hubBg()I

    move-result v0

    goto :goto_3

    :cond_4
    const v0, 0x7f010440

    :goto_3
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 p1, 0x0

    .line 1707
    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 1708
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

    .line 1824
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_0

    .line 1825
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->closeCard()V

    .line 1826
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v1, -0xffafbfc

    .line 1827
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v1, 0x1

    .line 1828
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1829
    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda15;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1830
    iput-object v0, p0, Lru/stalker/cop/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    .line 1831
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1832
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1833
    invoke-virtual {v3, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1834
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x44480000    # 800.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    const/high16 v4, 0x43c80000    # 400.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v4

    const/16 v5, 0x11

    invoke-direct {v1, v2, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1835
    new-instance v4, Lru/stalker/cop/MpLobby$Panel;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v1}, Lru/stalker/cop/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    const/high16 v7, 0x44110000    # 580.0f

    const/high16 v8, 0x43a60000    # 332.0f

    const/high16 v5, 0x42dc0000    # 110.0f

    const/high16 v6, 0x42080000    # 34.0f

    .line 1836
    invoke-static/range {v3 .. v8}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    const/4 v1, 0x0

    .line 1837
    invoke-direct {p0, v4, p2, v1}, Lru/stalker/cop/MpLobby;->fillCard(Lru/stalker/cop/MpLobby$Panel;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    const/4 p2, 0x0

    .line 1838
    invoke-virtual {v0, p2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 1839
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p2, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v1, 0xa0

    invoke-virtual {p2, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1840
    iget-object p2, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0, p1, v0, v4}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cop/MpLobby;Ljava/lang/String;Landroid/widget/FrameLayout;Lru/stalker/cop/MpLobby$Panel;)V

    invoke-interface {p2, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private showResultOnce()V
    .locals 20

    move-object/from16 v0, p0

    .line 381
    iget-object v1, v0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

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
    iget-object v3, v0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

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

    iget-object v4, v0, Lru/stalker/cop/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    if-nez v4, :cond_5

    iget-boolean v4, v0, Lru/stalker/cop/MpLobby;->searching:Z

    if-eqz v4, :cond_2

    goto/16 :goto_3

    .line 384
    :cond_2
    const-string v4, "at"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    .line 385
    iget-object v6, v0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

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
    iget-object v6, v0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    invoke-interface {v6, v9, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v4

    invoke-interface {v4}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 387
    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v5, -0xffafbfc

    .line 388
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v5, 0x1

    .line 389
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 390
    iput-object v4, v0, Lru/stalker/cop/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    .line 391
    iget-object v5, v0, Lru/stalker/cop/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v4, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    new-instance v7, Landroid/widget/FrameLayout;

    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v7, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 393
    invoke-virtual {v7, v5}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 394
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x44480000    # 800.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    const/high16 v8, 0x43c80000    # 400.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v8

    const/16 v13, 0x11

    invoke-direct {v5, v6, v8, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v7, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 395
    new-instance v14, Lru/stalker/cop/MpLobby$Panel;

    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v14, v5}, Lru/stalker/cop/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    const/high16 v11, 0x440c0000    # 560.0f

    const/high16 v12, 0x43aa0000    # 340.0f

    const/high16 v9, 0x42f00000    # 120.0f

    const/high16 v10, 0x41f00000    # 30.0f

    move-object v8, v14

    .line 396
    invoke-static/range {v7 .. v12}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 397
    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    sget-object v9, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v10, 0x3e99999a    # 0.3f

    const-string v6, "\u0418\u0422\u041e\u0413\u0418 \u0411\u041e\u042f"

    const/high16 v7, 0x41200000    # 10.0f

    const v8, -0xc3d45

    invoke-static/range {v5 .. v10}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v15

    .line 398
    invoke-virtual {v15, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v18, 0x440c0000    # 560.0f

    const/high16 v19, 0x41800000    # 16.0f

    const/16 v16, 0x0

    const/high16 v17, 0x41000000    # 8.0f

    .line 399
    invoke-static/range {v14 .. v19}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 400
    new-instance v15, Lru/stalker/cop/MpHq$ResultView;

    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    const-string v3, "points"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-direct {v15, v5, v1, v2, v3}, Lru/stalker/cop/MpHq$ResultView;-><init>(Landroid/content/Context;Lorg/json/JSONObject;J)V

    const/high16 v19, 0x43830000    # 262.0f

    const/high16 v17, 0x41900000    # 18.0f

    invoke-static/range {v14 .. v19}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 401
    new-instance v15, Lru/stalker/cop/MpLobby$Plate;

    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v3, 0x7f01044f

    const-string v5, "\u0415\u0429\u0401 \u0411\u041e\u0419  \u203a"

    invoke-direct {v15, v2, v3, v5}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 402
    iput v2, v15, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 403
    const-string v2, "mode"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_4

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_4
    iget-object v1, v0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    .line 404
    :goto_2
    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda52;

    invoke-direct {v2, v0, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda52;-><init>(Lru/stalker/cop/MpLobby;Ljava/lang/String;)V

    invoke-virtual {v15, v2}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v18, 0x43660000    # 230.0f

    const/high16 v19, 0x42400000    # 48.0f

    const/high16 v16, 0x43960000    # 300.0f

    const/high16 v17, 0x438d0000    # 282.0f

    .line 405
    invoke-static/range {v14 .. v19}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 406
    new-instance v15, Lru/stalker/cop/MpLobby$Plate;

    iget-object v1, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f010454

    const-string v3, "\u0417\u0410\u041a\u0420\u042b\u0422\u042c"

    invoke-direct {v15, v1, v2, v3}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 407
    iput v1, v15, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    .line 408
    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda53;

    invoke-direct {v1, v0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda53;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v15, v1}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v18, 0x43200000    # 160.0f

    const/high16 v19, 0x42080000    # 34.0f

    const/high16 v16, 0x42200000    # 40.0f

    const/high16 v17, 0x43910000    # 290.0f

    .line 409
    invoke-static/range {v14 .. v19}, Lru/stalker/cop/CopHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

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
            "Lru/stalker/cop/SkinView3D$Item;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 914
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 915
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cop/SkinView3D$Item;

    const-string v5, "legend"

    iget-object v6, v4, Lru/stalker/cop/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ownedSkins:Ljava/util/Set;

    iget-object v6, v4, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 916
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

    check-cast v4, Lru/stalker/cop/SkinView3D$Item;

    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ownedSkins:Ljava/util/Set;

    iget-object v6, v4, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_2

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 917
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    const/4 v3, 0x0

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/SkinView3D$Item;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 918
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

    .line 919
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    int-to-long v7, v7

    rem-long/2addr v3, v7

    long-to-int v3, v3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/SkinView3D$Item;

    .line 920
    invoke-interface {v1, v2}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v3

    .line 921
    iget-object v4, v2, Lru/stalker/cop/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {v4}, Lru/stalker/cop/SkinView3D;->rankColor(Ljava/lang/String;)I

    move-result v10

    iget-object v4, v2, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object v7, v2, Lru/stalker/cop/SkinView3D$Item;->rank:Ljava/lang/String;

    iget v8, v2, Lru/stalker/cop/SkinView3D$Item;->price:I

    invoke-static {v4, v7, v8}, Lru/stalker/cop/SkinView3D;->accentOf(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v4

    .line 923
    new-instance v13, Landroid/widget/FrameLayout;

    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v13, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 924
    new-instance v7, Lru/stalker/cop/MpLobby$ShowcaseBg;

    iget-object v8, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8, v4, v10}, Lru/stalker/cop/MpLobby$ShowcaseBg;-><init>(Landroid/content/Context;II)V

    invoke-static {}, Lru/stalker/cop/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v13, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 925
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    const/4 v8, 0x1

    if-nez v7, :cond_5

    .line 926
    new-instance v7, Lru/stalker/cop/ModelView;

    iget-object v9, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    iget-object v11, v0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-static {v11}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v12, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda27;

    invoke-direct {v12, v11}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda27;-><init>(Lru/stalker/cop/MpLobby$Host;)V

    invoke-direct {v7, v9, v12}, Lru/stalker/cop/ModelView;-><init>(Landroid/content/Context;Ljava/util/function/Supplier;)V

    iput-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    .line 927
    iput-boolean v8, v7, Lru/stalker/cop/ModelView;->transparent:Z

    .line 928
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    const/16 v9, 0x1e

    iput v9, v7, Lru/stalker/cop/ModelView;->fps:I

    .line 929
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    const/4 v9, 0x3

    iput v9, v7, Lru/stalker/cop/ModelView;->weapon:I

    .line 930
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    const/high16 v9, 0x42000000    # 32.0f

    iput v9, v7, Lru/stalker/cop/ModelView;->yaw:F

    iput v9, v7, Lru/stalker/cop/ModelView;->baseYaw:F

    .line 931
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    new-instance v9, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda28;

    invoke-direct {v9, v0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda28;-><init>(Lru/stalker/cop/MpLobby;)V

    invoke-virtual {v7, v9}, Lru/stalker/cop/ModelView;->setListener(Lru/stalker/cop/ModelView$Listener;)V

    .line 933
    :cond_5
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    invoke-virtual {v7}, Lru/stalker/cop/ModelView;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    if-eqz v7, :cond_6

    iget-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    invoke-virtual {v7}, Lru/stalker/cop/ModelView;->getParent()Landroid/view/ViewParent;

    move-result-object v7

    check-cast v7, Landroid/view/ViewGroup;

    iget-object v9, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    invoke-virtual {v7, v9}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 934
    :cond_6
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    invoke-virtual {v7, v4}, Lru/stalker/cop/ModelView;->setAccent(I)V

    .line 935
    iget-object v4, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    new-instance v7, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda29;

    invoke-direct {v7, v0, v1, v3}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda29;-><init>(Lru/stalker/cop/MpLobby;Ljava/util/List;I)V

    invoke-virtual {v4, v7}, Lru/stalker/cop/ModelView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 936
    iget-object v4, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    iget-object v7, v2, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-static {v4, v7}, Lru/stalker/cop/SkinView3D;->visualOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_7

    .line 937
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    invoke-virtual {v7, v4}, Lru/stalker/cop/ModelView;->show(Ljava/lang/String;)V

    .line 939
    :cond_7
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    invoke-virtual {v7}, Lru/stalker/cop/ModelView;->supported()Z

    move-result v7

    const v9, 0x800003

    const/4 v14, -0x1

    if-eqz v7, :cond_9

    if-nez v4, :cond_8

    goto :goto_2

    .line 945
    :cond_8
    iget-object v4, v0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x437a0000    # 250.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v11

    invoke-direct {v7, v11, v14, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v13, v4, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 940
    :cond_9
    :goto_2
    new-instance v4, Landroid/widget/ImageView;

    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 941
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 942
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    iget-object v11, v2, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v15, "cop__skin_"

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "drawable"

    const-string v15, "ru.stalker.soc"

    invoke-virtual {v7, v11, v12, v15}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v7

    if-eqz v7, :cond_a

    .line 943
    iget-object v11, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v11, v7}, Lru/stalker/cop/MpLobby;->bitmap(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 944
    :cond_a
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v11, 0x43520000    # 210.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v11

    invoke-direct {v7, v11, v14, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v13, v4, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 947
    :goto_3
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 948
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 949
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 950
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

    .line 951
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

    .line 952
    iget-object v15, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u2605  \u0412\u0418\u0422\u0420\u0418\u041d\u0410 \u0414\u041d\u042f  \u00b7  "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    sget-object v19, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v20, 0x3e3851ec    # 0.18f

    const/high16 v17, 0x41200000    # 10.0f

    const v18, -0xd4dcd

    invoke-static/range {v15 .. v20}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v5

    .line 953
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 954
    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    iget-object v6, v2, Lru/stalker/cop/SkinView3D$Item;->name:Ljava/lang/String;

    sget-object v7, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v18

    const v20, -0x17110e

    const v22, 0x3d4ccccd    # 0.05f

    move-object/from16 v21, v19

    const/high16 v19, 0x41e00000    # 28.0f

    move-object/from16 v17, v5

    invoke-static/range {v17 .. v22}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    move-object/from16 v19, v21

    invoke-static {v5}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v6, 0x40c00000    # 6.0f

    .line 955
    invoke-direct {v0, v6}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v6

    int-to-float v6, v6

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    invoke-virtual {v5, v6, v8, v8, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 956
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 957
    iget-object v7, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    iget-object v5, v2, Lru/stalker/cop/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {v5}, Lru/stalker/cop/SkinView3D;->rankName(Ljava/lang/String;)Ljava/lang/String;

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

    invoke-static/range {v7 .. v12}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cop/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 958
    iget-object v5, v0, Lru/stalker/cop/MpLobby;->ownedSkins:Ljava/util/Set;

    iget-object v6, v2, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    iget-object v6, v2, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object v7, v0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "mp_skin"

    const-string v9, "free_1"

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    .line 959
    new-instance v7, Lru/stalker/cop/MpLobby$Plate;

    iget-object v8, v0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    if-eqz v6, :cond_b

    const-string v2, "\u041d\u0410\u0414\u0415\u0422\u0410"

    goto :goto_4

    :cond_b
    if-eqz v5, :cond_c

    const-string v2, "\u041d\u0410\u0414\u0415\u0422\u042c"

    goto :goto_4

    :cond_c
    iget v2, v2, Lru/stalker/cop/SkinView3D$Item;->price:I

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "\u041a\u0423\u041f\u0418\u0422\u042c \u0417\u0410 "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "  \u203a"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_4
    const v6, 0x7f01044f

    invoke-direct {v7, v8, v6, v2}, Lru/stalker/cop/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 960
    iput v2, v7, Lru/stalker/cop/MpLobby$Plate;->textSp:F

    if-eqz v5, :cond_d

    const/4 v2, 0x0

    goto :goto_5

    .line 961
    :cond_d
    const-string v2, "\u0421\u041c\u041e\u0422\u0420\u0415\u0422\u042c \u0412 3D"

    :goto_5
    iput-object v2, v7, Lru/stalker/cop/MpLobby$Plate;->sub:Ljava/lang/String;

    .line 962
    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda30;

    invoke-direct {v2, v0, v1, v3}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda30;-><init>(Lru/stalker/cop/MpLobby;Ljava/util/List;I)V

    invoke-virtual {v7, v2}, Lru/stalker/cop/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 963
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x43660000    # 230.0f

    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    const/high16 v3, 0x42600000    # 56.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 964
    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 965
    invoke-virtual {v4, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 966
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x43700000    # 240.0f

    .line 967
    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v2, 0x41400000    # 12.0f

    .line 968
    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 969
    invoke-virtual {v13, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v13
.end method

.method static shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V
    .locals 1

    .line 2079
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    cmpl-float v0, p1, p2

    if-lez v0, :cond_0

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_0

    .line 2080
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

    .line 1355
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->ready()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 1356
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->checks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/MpLobby$CheckRow;

    iget-object v2, v1, Lru/stalker/cop/MpLobby$CheckRow;->type:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lru/stalker/cop/MpLobby$CheckRow;->on:Z

    invoke-virtual {v1}, Lru/stalker/cop/MpLobby$CheckRow;->invalidate()V

    goto :goto_0

    .line 1357
    :cond_1
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "mp_checked"

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->checked()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1358
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->checked()Ljava/util/Set;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0431\u044b\u0441\u0442\u0440\u044b\u0439 \u043f\u043e\u0438\u0441\u043a: \u0440\u0435\u0436\u0438\u043c\u044b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1359
    const-string p1, "\u041f\u041e\u0418\u0421\u041a \u0411\u041e\u042f"

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->beginSearchUi(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/cop/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method private stopSearchUi()V
    .locals 2

    const/4 v0, 0x0

    .line 1653
    iput-boolean v0, p0, Lru/stalker/cop/MpLobby;->searching:Z

    .line 1654
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->radar:Lru/stalker/cop/MpLobby$Radar;

    iput-boolean v0, v1, Lru/stalker/cop/MpLobby$Radar;->spin:Z

    .line 1655
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->clock:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private tabKey(I)Ljava/lang/String;
    .locals 9

    .line 578
    const-string v0, ""

    const/4 v1, 0x0

    const/4 v2, 0x1

    const-string v3, "|"

    if-eq p1, v2, :cond_4

    const/4 v4, 0x3

    if-eq p1, v4, :cond_1

    .line 583
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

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

    .line 581
    :cond_1
    iget-object v4, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v4, :cond_2

    move v4, v2

    goto :goto_0

    :cond_2
    move v4, v1

    :goto_0
    iget-wide v5, p0, Lru/stalker/cop/MpLobby;->balance:J

    new-instance v7, Ljava/util/TreeSet;

    iget-object v8, p0, Lru/stalker/cop/MpLobby;->ownedSkins:Ljava/util/Set;

    invoke-direct {v7, v8}, Ljava/util/TreeSet;-><init>(Ljava/util/Collection;)V

    invoke-static {v7}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p0, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-eqz v8, :cond_3

    move v1, v2

    :cond_3
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v8, "mp_skin"

    .line 582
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

    .line 579
    :cond_4
    iget-object v4, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v4, :cond_5

    move v1, v2

    :cond_5
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->coop:Lorg/json/JSONObject;

    if-nez v2, :cond_6

    move-object v2, v0

    goto :goto_1

    :cond_6
    const-string v4, "open"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    .line 580
    :goto_1
    iget-object v4, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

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

    .line 433
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    :goto_0
    if-lez v0, :cond_2

    add-int/lit8 v1, v0, 0x1

    .line 434
    const-string v2, "mp_"

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->isSpArena(Ljava/lang/String;)Z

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

    .line 1061
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mp_skin"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1062
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0444\u043e\u0440\u043c\u0430 \u0431\u043e\u0439\u0446\u0430: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1064
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda39;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda39;-><init>(Lru/stalker/cop/MpLobby;Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1067
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u0424\u043e\u0440\u043c\u0430 \u00ab"

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb \u043d\u0430\u0434\u0435\u0442\u0430 \u2014 \u0435\u0451 \u0443\u0432\u0438\u0434\u044f\u0442 \u0432 \u0431\u043e\u044e \u043d\u0430\u0441\u043c\u0435\u0440\u0442\u044c"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    .line 1068
    iget p1, p0, Lru/stalker/cop/MpLobby;->tab:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_1

    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->buildTab(I)V

    .line 1069
    :cond_1
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->refreshHero()V

    return-void
.end method


# virtual methods
.method back()Z
    .locals 3

    .line 240
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->skin3d:Lru/stalker/cop/SkinView3D;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/cop/SkinView3D;->back()Z

    move-result v0

    return v0

    .line 241
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->closeCard()V

    return v1

    .line 242
    :cond_1
    iget-boolean v0, p0, Lru/stalker/cop/MpLobby;->searching:Z

    if-eqz v0, :cond_2

    invoke-direct {p0, v1}, Lru/stalker/cop/MpLobby;->cancelSearch(Z)V

    return v1

    .line 243
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->modes:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->search:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_3

    goto :goto_0

    .line 244
    :cond_3
    iget v0, p0, Lru/stalker/cop/MpLobby;->tab:I

    const/4 v2, 0x0

    if-eqz v0, :cond_4

    invoke-direct {p0, v2}, Lru/stalker/cop/MpLobby;->selectTab(I)V

    return v1

    :cond_4
    return v2

    .line 243
    :cond_5
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return v1
.end method

.method synthetic lambda$addSkinRows$32$ru-stalker-cop-MpLobby(Ljava/util/List;Lru/stalker/cop/MpLobby$SkinCard;Landroid/view/View;)V
    .locals 0

    .line 843
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/MpLobby;->open3D(Ljava/util/List;Lru/stalker/cop/MpLobby$SkinCard;)V

    return-void
.end method

.method synthetic lambda$bindParty$51$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 1345
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cop/MpLobby$Host;->openSocial()V

    return-void
.end method

.method synthetic lambda$buildCustom$23$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 2

    .line 635
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->ready()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u0421\u041e\u0411\u0418\u0420\u0410\u042e \u0411\u041e\u0419"

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->beginSearchUi(Ljava/lang/String;)I

    move-result p1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lru/stalker/cop/MpLobby;->queueOwn:Z

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v0, v1, p1}, Lru/stalker/cop/MpLobby;->createAndQueue(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildCustom$24$ru-stalker-cop-MpLobby(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 645
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->ready()Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "\u0412\u0425\u041e\u0416\u0423 \u0412 \u0411\u041e\u0419"

    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->beginSearchUi(Ljava/lang/String;)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/MpLobby;->joinAndStart(Lorg/json/JSONObject;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildFriends$42$ru-stalker-cop-MpLobby(Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V
    .locals 8

    .line 1145
    iget v0, p0, Lru/stalker/cop/MpLobby;->tab:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-eqz p1, :cond_4

    .line 1147
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 1148
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_3

    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 1151
    invoke-static {v2}, Lru/stalker/cop/MpHq;->rankIn(Lorg/json/JSONObject;)I

    move-result v3

    .line 1152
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

    .line 1153
    invoke-static {v3}, Lru/stalker/cop/MpHq;->rankTitle(I)Ljava/lang/String;

    move-result-object v3

    sget-object v7, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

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

    .line 1152
    :goto_2
    invoke-direct {p0, v2, v4, v3}, Lru/stalker/cop/MpLobby;->personRow(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    if-nez p1, :cond_5

    .line 1155
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c."

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_5
    if-nez v1, :cond_6

    .line 1156
    const-string p1, "\u0414\u0440\u0443\u0437\u0435\u0439 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u2014 \u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0438\u0445 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb: \u043f\u043e\u0442\u043e\u043c \u0437\u043e\u0432\u0438\u0442\u0435 \u0432 \u0431\u043e\u0439 \u0438\u0437 \u00ab\u041f\u043e\u0438\u0441\u043a\u0430 \u0431\u043e\u044f\u00bb."

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_6
    :goto_4
    return-void
.end method

.method synthetic lambda$buildFriends$43$ru-stalker-cop-MpLobby(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 0
    const-string v0, "friends?id="

    const/4 v1, 0x0

    .line 1140
    :try_start_0
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    .line 1141
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "friends"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 1144
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v1, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$buildGear$29$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 745
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cop/MpLobby$Host;->openTopup()V

    return-void
.end method

.method synthetic lambda$buildGear$31$ru-stalker-cop-MpLobby(ILandroid/view/View;)V
    .locals 0

    .line 796
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->savePortrait(I)V

    return-void
.end method

.method synthetic lambda$buildHub$10$ru-stalker-cop-MpLobby(ILandroid/view/View;)V
    .locals 0

    .line 472
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildHub$11$ru-stalker-cop-MpLobby(Ljava/lang/String;)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    goto :goto_1

    :cond_0
    const/4 p1, 0x1

    .line 489
    iput-boolean p1, p0, Lru/stalker/cop/MpLobby;->heroFailed:Z

    .line 490
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cop/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lru/stalker/cop/MpLobby;->heroNoGame:Z

    .line 491
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->hero:Lru/stalker/cop/ModelView;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lru/stalker/cop/ModelView;->setVisibility(I)V

    .line 492
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->heroBox:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 493
    iget p1, p0, Lru/stalker/cop/MpLobby;->tab:I

    if-nez p1, :cond_2

    iget-object p1, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result p1

    if-nez p1, :cond_2

    iget-object p1, p0, Lru/stalker/cop/MpLobby;->bg:Landroid/widget/ImageView;

    const v0, 0x7f01044b

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$buildHub$12$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 495
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->openWorn3D()V

    return-void
.end method

.method synthetic lambda$buildHub$13$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x3

    .line 506
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildHub$14$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 520
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->modes:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method synthetic lambda$buildHub$15$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 523
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->pickMap()V

    return-void
.end method

.method synthetic lambda$buildHub$16$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 527
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->pickMap()V

    return-void
.end method

.method synthetic lambda$buildHub$17$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 533
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->startSearch(Ljava/util/Set;)V

    return-void
.end method

.method synthetic lambda$buildHub$18$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x2

    .line 540
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildHub$19$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 544
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildHub$20$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 1

    .line 550
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz p1, :cond_0

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->fighter:Lru/stalker/cop/MpHq$FighterPlate;

    iget-object v0, v0, Lru/stalker/cop/MpHq$FighterPlate;->me:Lorg/json/JSONObject;

    invoke-direct {p0, p1, v0}, Lru/stalker/cop/MpLobby;->showCard(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void

    :cond_0
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cop/MpLobby$Host;->openSocial()V

    return-void
.end method

.method synthetic lambda$buildModes$44$ru-stalker-cop-MpLobby(Lru/stalker/cop/MpLobby$ModeCard;Landroid/view/View;)V
    .locals 1

    .line 1171
    iget-object p2, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    iget-object v0, p1, Lru/stalker/cop/MpLobby$ModeCard;->type:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 1172
    iget-object p1, p1, Lru/stalker/cop/MpLobby$ModeCard;->type:Ljava/lang/String;

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->setType(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 1173
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->show(Landroid/widget/FrameLayout;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildModes$45$ru-stalker-cop-MpLobby(ILandroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x2

    if-ne p1, p2, :cond_0

    .line 1186
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cop/MpLobby$Host;->openSocial()V

    return-void

    .line 1187
    :cond_0
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->show(Landroid/widget/FrameLayout;)V

    const/4 p1, 0x1

    .line 1188
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildModes$46$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 1194
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->startSearch(Ljava/util/Set;)V

    return-void
.end method

.method synthetic lambda$buildSearch$49$ru-stalker-cop-MpLobby(Lru/stalker/cop/MpLobby$CheckRow;Landroid/view/View;)V
    .locals 1

    .line 1294
    iget-boolean p2, p1, Lru/stalker/cop/MpLobby$CheckRow;->on:Z

    const/4 v0, 0x1

    xor-int/2addr p2, v0

    iput-boolean p2, p1, Lru/stalker/cop/MpLobby$CheckRow;->on:Z

    .line 1295
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->checked()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    iput-boolean v0, p1, Lru/stalker/cop/MpLobby$CheckRow;->on:Z

    .line 1296
    :cond_0
    invoke-virtual {p1}, Lru/stalker/cop/MpLobby$CheckRow;->invalidate()V

    .line 1297
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "mp_checked"

    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildSearch$50$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 1312
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->cancelSearch(Z)V

    return-void
.end method

.method synthetic lambda$buildTab$22$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 615
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cop/MpLobby$Host;->openSocial()V

    return-void
.end method

.method synthetic lambda$buildTop$25$ru-stalker-cop-MpLobby(ZLandroid/view/View;)V
    .locals 0

    .line 669
    iput-boolean p1, p0, Lru/stalker/cop/MpLobby;->topAll:Z

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->buildTab(I)V

    return-void
.end method

.method synthetic lambda$buildTop$26$ru-stalker-cop-MpLobby(Lorg/json/JSONObject;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V
    .locals 5

    .line 692
    iget v0, p0, Lru/stalker/cop/MpLobby;->tab:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto/16 :goto_4

    :cond_0
    const/4 v0, 0x0

    if-nez p1, :cond_3

    :goto_0
    if-eqz p2, :cond_2

    .line 694
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result p1

    if-ge v0, p1, :cond_2

    const/16 p1, 0x32

    if-ge v0, p1, :cond_2

    .line 695
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v1, "profile"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 696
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

    invoke-direct {p0, v1, v2, p1}, Lru/stalker/cop/MpLobby;->personRow(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    if-nez p2, :cond_7

    .line 698
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c."

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 701
    :cond_3
    const-string p2, "mine"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_4

    const/4 v1, 0x1

    .line 702
    invoke-direct {p0, p2, v1}, Lru/stalker/cop/MpLobby;->rankRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_2

    .line 703
    :cond_4
    iget-boolean p2, p0, Lru/stalker/cop/MpLobby;->topAll:Z

    if-eqz p2, :cond_5

    const-string p2, "\u0412\u0430\u0441 \u0435\u0449\u0451 \u043d\u0435\u0442 \u0432 \u0440\u0435\u0439\u0442\u0438\u043d\u0433\u0435 \u2014 \u0441\u044b\u0433\u0440\u0430\u0439\u0442\u0435 \u0441\u0435\u0442\u0435\u0432\u043e\u0439 \u0431\u043e\u0439: \u043e\u0447\u043a\u0438 \u0434\u0430\u044e\u0442 \u0443\u0431\u0438\u0439\u0441\u0442\u0432\u0430, \u043f\u043e\u0431\u0435\u0434\u044b \u0438 \u0434\u043e\u0438\u0433\u0440\u0430\u043d\u043d\u044b\u0435 \u0431\u043e\u0438."

    goto :goto_1

    .line 704
    :cond_5
    const-string p2, "\u041d\u0430 \u044d\u0442\u043e\u0439 \u043d\u0435\u0434\u0435\u043b\u0435 \u0432\u044b \u0435\u0449\u0451 \u043d\u0435 \u0441\u0440\u0430\u0436\u0430\u043b\u0438\u0441\u044c \u2014 \u043a\u0430\u0436\u0434\u044b\u0439 \u0431\u043e\u0439 \u043f\u043e\u0434\u043d\u0438\u043c\u0430\u0435\u0442 \u0432 \u0442\u0430\u0431\u043b\u0438\u0446\u0435, \u043b\u0443\u0447\u0448\u0438\u0435 \u0432\u0438\u0434\u043d\u044b \u0432 \u00ab\u0428\u0442\u0430\u0431\u0435\u00bb \u0443 \u0432\u0441\u0435\u0445."

    .line 703
    :goto_1
    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 705
    :goto_2
    const-string p2, "list"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    move p2, v0

    :goto_3
    if-eqz p1, :cond_6

    .line 706
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge p2, v1, :cond_6

    invoke-virtual {p1, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lru/stalker/cop/MpLobby;->rankRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_3

    :cond_6
    if-eqz p1, :cond_8

    .line 707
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

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$buildTop$27$ru-stalker-cop-MpLobby(Landroid/widget/LinearLayout;)V
    .locals 8

    .line 679
    const-string v0, "id"

    .line 0
    const-string v1, "top?by=ks&g=all&p=all&me="

    const-string v2, "mp?v=top&p="

    const/4 v3, 0x0

    .line 682
    :try_start_0
    iget-boolean v4, p0, Lru/stalker/cop/MpLobby;->topAll:Z

    if-eqz v4, :cond_0

    const-string v4, "all"

    goto :goto_0

    :cond_0
    const-string v4, "week"

    :goto_0
    iget-object v5, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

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

    invoke-static {v2}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v2

    .line 683
    invoke-virtual {v2}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v4

    if-eqz v4, :cond_1

    iget-object v0, v2, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    move-object v7, v3

    move-object v3, v0

    move-object v0, v7

    goto :goto_1

    .line 685
    :cond_1
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    .line 686
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "list"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    :cond_2
    move-object v0, v3

    .line 691
    :goto_1
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda17;

    invoke-direct {v2, p0, v3, v0, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda17;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONObject;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$buySkin$38$ru-stalker-cop-MpLobby(Lru/stalker/cop/ShopApi$Reply;ILjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 5

    .line 1089
    const-string v0, "balance"

    const/16 v1, 0x199

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-nez v2, :cond_0

    iget v2, p1, Lru/stalker/cop/ShopApi$Reply;->code:I

    if-ne v2, v1, :cond_3

    iget-object v2, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "error"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "owned"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 1090
    :cond_0
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result p6

    if-eqz p6, :cond_1

    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iget-wide v1, p0, Lru/stalker/cop/MpLobby;->balance:J

    int-to-long v3, p2

    sub-long/2addr v1, v3

    invoke-virtual {p1, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/cop/MpLobby;->balance:J

    .line 1091
    :cond_1
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->ownedSkins:Ljava/util/Set;

    invoke-interface {p1, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1092
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u0444\u043e\u0440\u043c\u0430 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u043a\u0443\u043f\u043b\u0435\u043d\u0430"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1093
    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    .line 1094
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->top:Lru/stalker/cop/MpLobby$TopBar;

    iget-object p2, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    iget-wide v0, p0, Lru/stalker/cop/MpLobby;->balance:J

    invoke-virtual {p1, p2, v0, v1}, Lru/stalker/cop/MpLobby$TopBar;->bind(Lorg/json/JSONObject;J)V

    .line 1095
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "mp_skin"

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1096
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u0424\u043e\u0440\u043c\u0430 \u00ab"

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb \u0432\u0430\u0448\u0430 \u0438 \u0443\u0436\u0435 \u043d\u0430\u0434\u0435\u0442\u0430"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    .line 1097
    iget p1, p0, Lru/stalker/cop/MpLobby;->tab:I

    const/4 p2, 0x3

    if-ne p1, p2, :cond_2

    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->buildTab(I)V

    .line 1098
    :cond_2
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->refreshHero()V

    return-void

    .line 1101
    :cond_3
    invoke-interface {p6}, Ljava/lang/Runnable;->run()V

    if-nez p1, :cond_4

    .line 1102
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c \u2014 \u0436\u0435\u0442\u043e\u043d\u044b \u043d\u0435 \u0441\u043f\u0438\u0441\u0430\u043d\u044b"

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    return-void

    .line 1103
    :cond_4
    iget p2, p1, Lru/stalker/cop/ShopApi$Reply;->code:I

    const/16 p3, 0x192

    if-ne p2, p3, :cond_5

    .line 1104
    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iget-wide p2, p0, Lru/stalker/cop/MpLobby;->balance:J

    invoke-virtual {p1, v0, p2, p3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    iput-wide p1, p0, Lru/stalker/cop/MpLobby;->balance:J

    .line 1105
    invoke-interface {p4}, Ljava/lang/Runnable;->run()V

    .line 1106
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/cop/MpLobby$Host;->openTopup()V

    return-void

    .line 1107
    :cond_5
    iget p2, p1, Lru/stalker/cop/ShopApi$Reply;->code:I

    if-ne p2, v1, :cond_6

    .line 1108
    const-string p1, "\u0426\u0435\u043d\u0430 \u043e\u0431\u043d\u043e\u0432\u0438\u043b\u0430\u0441\u044c \u2014 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0444\u043e\u0440\u043c\u0443 \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    const/4 p1, 0x0

    .line 1109
    iput-object p1, p0, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    .line 1110
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->refresh()V

    return-void

    .line 1111
    :cond_6
    iget p2, p1, Lru/stalker/cop/ShopApi$Reply;->code:I

    const/16 p3, 0x193

    if-ne p2, p3, :cond_7

    const-string p1, "\u041a\u043e\u0448\u0435\u043b\u0451\u043a \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0443 \u2014 \u043d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    return-void

    .line 1112
    :cond_7
    iget p1, p1, Lru/stalker/cop/ShopApi$Reply;->code:I

    const/16 p2, 0x1ad

    if-ne p1, p2, :cond_8

    const-string p1, "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u0447\u0430\u0441\u0442\u043e \u2014 \u043f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u043c\u0438\u043d\u0443\u0442\u0443"

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    return-void

    .line 1113
    :cond_8
    const-string p1, "\u042d\u0442\u0430 \u0444\u043e\u0440\u043c\u0430 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u0430"

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buySkin$39$ru-stalker-cop-MpLobby(Ljava/lang/String;Ljava/lang/String;ILjava/io/File;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 8

    .line 0
    const-string v0, "skin:"

    .line 1080
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    .line 1081
    const-string v2, "w"

    invoke-virtual {v1, v2, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1082
    const-string p1, "s"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1083
    const-string p1, "n"

    const/4 v0, 0x1

    invoke-virtual {v1, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1084
    const-string p1, "p"

    invoke-virtual {v1, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1085
    const-string p1, "buy"

    invoke-static {p4, p1, v1}, Lru/stalker/cop/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    move-object v2, p1

    .line 1088
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;

    move-object v1, p0

    move-object v4, p2

    move v3, p3

    move-object v5, p5

    move-object v6, p6

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda48;-><init>(Lru/stalker/cop/MpLobby;Lru/stalker/cop/ShopApi$Reply;ILjava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$createAndQueue$58$ru-stalker-cop-MpLobby(ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1537
    iget-boolean v0, p0, Lru/stalker/cop/MpLobby;->searching:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lru/stalker/cop/MpLobby;->searchSeq:I

    if-ne p1, v0, :cond_0

    invoke-direct {p0, p2, p3, p1}, Lru/stalker/cop/MpLobby;->createAndQueue(Ljava/lang/String;Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$createAndQueue$59$ru-stalker-cop-MpLobby(I)V
    .locals 1

    .line 1553
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/cop/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$createAndQueue$60$ru-stalker-cop-MpLobby(ILjava/lang/String;Ljava/lang/String;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 3

    .line 1532
    iget-boolean v0, p0, Lru/stalker/cop/MpLobby;->searching:Z

    if-eqz v0, :cond_9

    iget v0, p0, Lru/stalker/cop/MpLobby;->searchSeq:I

    if-eq p1, v0, :cond_0

    goto/16 :goto_5

    :cond_0
    if-eqz p4, :cond_5

    .line 1533
    invoke-virtual {p4}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_2

    .line 1545
    :cond_1
    iget-object p2, p4, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const/4 v0, 0x0

    if-nez p2, :cond_2

    move-object p2, v0

    goto :goto_0

    :cond_2
    iget-object p2, p4, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p4, "room"

    invoke-virtual {p2, p4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    :goto_0
    if-nez p2, :cond_3

    goto :goto_1

    .line 1546
    :cond_3
    const-string p4, "id"

    invoke-virtual {p2, p4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    const/4 p2, 0x1

    .line 1547
    iput-boolean p2, p0, Lru/stalker/cop/MpLobby;->queued:Z

    .line 1548
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cop/MpLobby;->queueSince:J

    .line 1549
    iget-object p2, p0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string p4, "\u0416\u0414\u0423 \u0421\u041e\u041f\u0415\u0420\u041d\u0418\u041a\u0410"

    invoke-virtual {p2, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1550
    iget-object p2, p0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "\u0436\u0434\u0443 \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0430: \u0431\u043e\u0439 "

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u0432 \u043e\u0447\u0435\u0440\u0435\u0434\u0438"

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1552
    invoke-direct {p0, p3}, Lru/stalker/cop/MpLobby;->have(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_4

    sget-object p2, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-boolean p2, p2, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez p2, :cond_4

    iget-object p2, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-static {p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    invoke-interface {p2, p3}, Lru/stalker/cop/MpLobby$Host;->startMpDownload(Ljava/util/List;)V

    .line 1553
    :cond_4
    iget-object p2, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance p3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda1;

    invoke-direct {p3, p0, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/MpLobby;I)V

    const-wide/16 v0, 0x7d0

    invoke-virtual {p2, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_5
    :goto_2
    if-nez p4, :cond_6

    .line 1534
    const-string v0, "\u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438"

    goto :goto_3

    :cond_6
    iget v0, p4, Lru/stalker/cop/ShopApi$Reply;->code:I

    invoke-static {p4}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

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

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    if-eqz p4, :cond_7

    .line 1536
    iget v0, p4, Lru/stalker/cop/ShopApi$Reply;->code:I

    const/16 v1, 0x1ad

    if-ne v0, v1, :cond_7

    .line 1537
    iget-object p4, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, p1, p2, p3}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/MpLobby;ILjava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, 0x1388

    invoke-virtual {p4, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_7
    if-nez p4, :cond_8

    .line 1540
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_4

    :cond_8
    invoke-static {p4}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_4
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    .line 1541
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->stopSearchUi()V

    .line 1542
    const-string p1, "\u043e\u0448\u0438\u0431\u043a\u0430 \u0441\u0431\u043e\u0440\u0430"

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->flushLog(Ljava/lang/String;)V

    :cond_9
    :goto_5
    return-void
.end method

.method synthetic lambda$findStep$52$ru-stalker-cop-MpLobby(ILjava/util/Set;)V
    .locals 0

    .line 1449
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$findStep$53$ru-stalker-cop-MpLobby(ILjava/util/Set;)V
    .locals 0

    .line 1501
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$findStep$54$ru-stalker-cop-MpLobby(ILorg/json/JSONObject;Ljava/util/Set;)V
    .locals 28

    .line 0
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 1414
    iget-boolean v4, v0, Lru/stalker/cop/MpLobby;->searching:Z

    if-eqz v4, :cond_23

    iget v4, v0, Lru/stalker/cop/MpLobby;->searchSeq:I

    if-eq v1, v4, :cond_0

    goto/16 :goto_11

    :cond_0
    if-eqz v2, :cond_1

    .line 1415
    iput-object v2, v0, Lru/stalker/cop/MpLobby;->coop:Lorg/json/JSONObject;

    goto :goto_0

    .line 1416
    :cond_1
    const-string v4, "\u043f\u043e\u0438\u0441\u043a: \u0441\u043f\u0438\u0441\u043e\u043a \u0431\u043e\u0451\u0432 \u043d\u0435 \u043f\u043e\u043b\u0443\u0447\u0435\u043d"

    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1417
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    const/4 v6, 0x0

    if-nez v2, :cond_2

    move-object v7, v6

    goto :goto_1

    .line 1418
    :cond_2
    const-string v7, "mine"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 1419
    :goto_1
    iget-boolean v8, v0, Lru/stalker/cop/MpLobby;->queued:Z

    const-string v9, "\u0421\u041e\u041f\u0415\u0420\u041d\u0418\u041a \u041d\u0410\u0419\u0414\u0415\u041d"

    const-string v10, "id"

    const/4 v11, 0x0

    if-eqz v8, :cond_6

    if-eqz v2, :cond_6

    if-nez v7, :cond_3

    move-object v8, v6

    goto :goto_2

    .line 1420
    :cond_3
    const-string v8, "members"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    :goto_2
    if-eqz v7, :cond_5

    .line 1421
    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iget-object v13, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_4

    goto :goto_3

    :cond_4
    if-eqz v8, :cond_6

    .line 1428
    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-lez v12, :cond_6

    .line 1429
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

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

    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1430
    iput-boolean v11, v0, Lru/stalker/cop/MpLobby;->queued:Z

    .line 1431
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1432
    invoke-direct {v0}, Lru/stalker/cop/MpLobby;->bindParty()V

    .line 1433
    invoke-direct/range {p0 .. p1}, Lru/stalker/cop/MpLobby;->launchMine(I)V

    return-void

    .line 1422
    :cond_5
    :goto_3
    iget-object v8, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "\u0441\u0432\u043e\u0439 \u0431\u043e\u0439 "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u043f\u0440\u043e\u043f\u0430\u043b \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u2014 \u0438\u0449\u0443 \u0437\u0430\u043d\u043e\u0432\u043e"

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v8}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1423
    iput-boolean v11, v0, Lru/stalker/cop/MpLobby;->queued:Z

    .line 1424
    iput-boolean v11, v0, Lru/stalker/cop/MpLobby;->queueOwn:Z

    .line 1425
    iput-object v6, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    .line 1426
    iput-wide v4, v0, Lru/stalker/cop/MpLobby;->searchStart:J

    .line 1427
    iget-object v8, v0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string v12, "\u041f\u041e\u0418\u0421\u041a \u0411\u041e\u042f"

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1439
    :cond_6
    iget-boolean v8, v0, Lru/stalker/cop/MpLobby;->queued:Z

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

    iget-wide v14, v0, Lru/stalker/cop/MpLobby;->queueSince:J

    sub-long v14, v4, v14

    const-wide/16 v16, 0x3a98

    cmp-long v8, v14, v16

    if-ltz v8, :cond_7

    iget-object v8, v0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    .line 1440
    invoke-interface {v8, v12, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_7

    .line 1441
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0437\u0430 15 \u0441 \u043d\u0438\u043a\u0442\u043e \u043d\u0435 \u0432\u0441\u0442\u0443\u043f\u0438\u043b \u0432 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u2014 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u044e \u0431\u043e\u0439 \u0441 \u0431\u043e\u0442\u0430\u043c\u0438"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1442
    iput-boolean v11, v0, Lru/stalker/cop/MpLobby;->queued:Z

    .line 1443
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string v3, "\u0411\u041e\u0419 \u0421 \u0411\u041e\u0422\u0410\u041c\u0418"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1444
    invoke-direct {v0}, Lru/stalker/cop/MpLobby;->bindParty()V

    .line 1445
    invoke-direct/range {p0 .. p1}, Lru/stalker/cop/MpLobby;->launchMine(I)V

    return-void

    .line 1448
    :cond_7
    iget-boolean v8, v0, Lru/stalker/cop/MpLobby;->queued:Z

    const-wide/16 v14, 0x7d0

    if-eqz v8, :cond_8

    iget-boolean v6, v0, Lru/stalker/cop/MpLobby;->queueOwn:Z

    if-eqz v6, :cond_8

    .line 1449
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v4, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda76;

    invoke-direct {v4, v0, v1, v3}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda76;-><init>(Lru/stalker/cop/MpLobby;ILjava/util/Set;)V

    invoke-virtual {v2, v4, v14, v15}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_8
    if-eqz v8, :cond_9

    .line 1455
    iget-wide v14, v0, Lru/stalker/cop/MpLobby;->queueSince:J

    sub-long v14, v4, v14

    const-wide/16 v18, 0x2710

    cmp-long v6, v14, v18

    if-ltz v6, :cond_9

    iget-object v6, v0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v6, v12, v13}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v6

    if-nez v6, :cond_9

    .line 1456
    new-instance v6, Ljava/util/LinkedHashSet;

    invoke-direct {v6}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1457
    sget-object v8, Lru/stalker/cop/GameFiles;->MP_TYPES:[[Ljava/lang/String;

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

    .line 1459
    :cond_a
    iget-boolean v8, v0, Lru/stalker/cop/MpLobby;->queued:Z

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

    .line 1462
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

    .line 1463
    :goto_7
    const-string v13, "max"

    move-wide/from16 v22, v4

    const-string v4, "ready"

    const-string v5, "size"

    move-wide/from16 v24, v7

    const-string v7, "mode"

    if-eqz v2, :cond_1a

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v14, v8, :cond_1a

    .line 1464
    invoke-virtual {v2, v14}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_d

    move-object/from16 p2, v2

    const/4 v2, 0x0

    goto :goto_8

    .line 1465
    :cond_d
    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    invoke-static/range {v26 .. v26}, Lru/stalker/cop/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v26

    move-object/from16 p2, v2

    move-object/from16 v2, v26

    :goto_8
    move-object/from16 v26, v9

    move/from16 v19, v14

    if-eqz v2, :cond_18

    const/4 v9, 0x1

    .line 1466
    invoke-virtual {v8, v5, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    move/from16 v27, v9

    const/16 v9, 0x8

    invoke-virtual {v8, v13, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    if-lt v14, v9, :cond_e

    :goto_9
    move/from16 v14, v20

    goto/16 :goto_b

    .line 1468
    :cond_e
    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/16 v13, 0x3a

    invoke-virtual {v7, v13}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    add-int/lit8 v7, v7, 0x1

    invoke-virtual {v9, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 1469
    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lru/stalker/cop/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_f

    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_10

    goto :goto_9

    :cond_f
    invoke-static {v7}, Lru/stalker/cop/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_10

    goto :goto_9

    .line 1470
    :cond_10
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    const-string v9, "queue"

    if-eqz v7, :cond_11

    move/from16 v14, v20

    add-int/lit8 v20, v14, 0x1

    goto :goto_a

    :cond_11
    move/from16 v14, v20

    .line 1471
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_12

    add-int/lit8 v21, v21, 0x1

    :cond_12
    move/from16 v20, v14

    .line 1472
    :goto_a
    invoke-interface {v6, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_13

    goto :goto_c

    .line 1473
    :cond_13
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_15

    if-eqz v15, :cond_14

    .line 1474
    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-le v2, v4, :cond_19

    :cond_14
    move-object v15, v8

    goto :goto_c

    .line 1475
    :cond_15
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 1476
    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    cmp-long v2, v4, v24

    if-gtz v2, :cond_19

    if-nez v2, :cond_16

    .line 1477
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    if-eqz v2, :cond_16

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v7, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    invoke-virtual {v2, v7}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_16

    goto :goto_c

    :cond_16
    if-eqz v11, :cond_17

    .line 1478
    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v13

    cmp-long v2, v4, v13

    if-gez v2, :cond_19

    :cond_17
    move-object v11, v8

    goto :goto_c

    :cond_18
    move/from16 v14, v20

    const/16 v27, 0x1

    :goto_b
    move/from16 v20, v14

    :cond_19
    :goto_c
    add-int/lit8 v14, v19, 0x1

    move-object/from16 v2, p2

    move-wide/from16 v4, v22

    move-wide/from16 v7, v24

    move-object/from16 v9, v26

    goto/16 :goto_7

    :cond_1a
    move-object/from16 v26, v9

    move/from16 v14, v20

    move/from16 v2, v21

    if-nez v15, :cond_1b

    move-object v15, v11

    :cond_1b
    if-eqz v15, :cond_1d

    .line 1482
    invoke-virtual {v15, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1483
    invoke-virtual {v15, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v15, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v15, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1c

    const-string v9, ""

    goto :goto_d

    :cond_1c
    const-string v9, " (\u0436\u0434\u0451\u0442 \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0430)"

    :goto_d
    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, ", \u0432\u044b\u0431\u0440\u0430\u043d "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_e

    .line 1484
    :cond_1d
    const-string v5, ", \u043f\u043e\u0434\u0445\u043e\u0434\u044f\u0449\u0438\u0445 \u043d\u0435\u0442"

    :goto_e
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u043f\u043e\u0438\u0441\u043a: \u0433\u043e\u0442\u043e\u0432\u044b\u0445 \u0431\u043e\u0451\u0432 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", \u0432 \u043e\u0447\u0435\u0440\u0435\u0434\u0438 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1482
    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    if-eqz v15, :cond_20

    .line 1486
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    invoke-virtual {v15, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1e

    const-string v9, "\u0411\u041e\u0419 \u041d\u0410\u0419\u0414\u0415\u041d"

    goto :goto_f

    :cond_1e
    move-object/from16 v9, v26

    :goto_f
    invoke-virtual {v2, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1487
    iget-boolean v2, v0, Lru/stalker/cop/MpLobby;->queued:Z

    if-eqz v2, :cond_1f

    iget-object v2, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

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

    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    :cond_1f
    const/4 v2, 0x0

    .line 1489
    iput-boolean v2, v0, Lru/stalker/cop/MpLobby;->queued:Z

    const/4 v2, 0x0

    .line 1490
    iput-object v2, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    .line 1491
    invoke-direct {v0, v15, v1}, Lru/stalker/cop/MpLobby;->joinAndStart(Lorg/json/JSONObject;I)V

    return-void

    .line 1494
    :cond_20
    iget-boolean v2, v0, Lru/stalker/cop/MpLobby;->queued:Z

    if-nez v2, :cond_22

    iget-wide v4, v0, Lru/stalker/cop/MpLobby;->searchStart:J

    sub-long v4, v22, v4

    const-wide/16 v6, 0x1b58

    cmp-long v2, v4, v6

    if-ltz v2, :cond_22

    .line 1495
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1496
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

    .line 1497
    const-string v3, "\u043f\u043e\u0438\u0441\u043a: \u0437\u0430 7 \u0441 \u0433\u043e\u0442\u043e\u0432\u044b\u0445 \u0431\u043e\u0451\u0432 \u043d\u0435\u0442 \u2014 \u0441\u043e\u0431\u0438\u0440\u0430\u044e \u0441\u0432\u043e\u0439 \u0438 \u0436\u0434\u0443 \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0430"

    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1498
    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/GameFiles;->isSpArena(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_21

    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_10

    :cond_21
    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->randomMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :goto_10
    invoke-direct {v0, v2, v3, v1}, Lru/stalker/cop/MpLobby;->createAndQueue(Ljava/lang/String;Ljava/lang/String;I)V

    return-void

    .line 1501
    :cond_22
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v4, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda77;

    invoke-direct {v4, v0, v1, v3}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda77;-><init>(Lru/stalker/cop/MpLobby;ILjava/util/Set;)V

    const-wide/16 v5, 0x7d0

    invoke-virtual {v2, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_23
    :goto_11
    return-void
.end method

.method synthetic lambda$findStep$55$ru-stalker-cop-MpLobby(ILjava/util/Set;)V
    .locals 4

    .line 0
    const-string v0, "coop?me="

    const/4 v1, 0x0

    .line 1407
    :try_start_0
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&g=cop"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    .line 1408
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1410
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u043f\u043e\u0438\u0441\u043a: \u0441\u043f\u0438\u0441\u043e\u043a \u0431\u043e\u0451\u0432: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1413
    :cond_0
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda59;

    invoke-direct {v2, p0, p1, v1, p2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda59;-><init>(Lru/stalker/cop/MpLobby;ILorg/json/JSONObject;Ljava/util/Set;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$joinAndStart$56$ru-stalker-cop-MpLobby(I)V
    .locals 1

    .line 1521
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/cop/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$joinAndStart$57$ru-stalker-cop-MpLobby(ILru/stalker/cop/ShopApi$Reply;)V
    .locals 3

    .line 1517
    iget-boolean v0, p0, Lru/stalker/cop/MpLobby;->searching:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lru/stalker/cop/MpLobby;->searchSeq:I

    if-eq p1, v0, :cond_0

    goto :goto_3

    :cond_0
    if-eqz p2, :cond_2

    .line 1518
    invoke-virtual {p2}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 1524
    :cond_1
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->launchMine(I)V

    return-void

    :cond_2
    :goto_0
    if-nez p2, :cond_3

    .line 1519
    const-string v0, "\u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438"

    goto :goto_1

    :cond_3
    iget v0, p2, Lru/stalker/cop/ShopApi$Reply;->code:I

    invoke-static {p2}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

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

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    if-nez p2, :cond_4

    .line 1520
    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_2

    :cond_4
    invoke-static {p2}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    :goto_2
    invoke-direct {p0, p2}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    .line 1521
    iget-object p2, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda47;

    invoke-direct {v0, p0, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda47;-><init>(Lru/stalker/cop/MpLobby;I)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    :goto_3
    return-void
.end method

.method synthetic lambda$launchMine$61$ru-stalker-cop-MpLobby(I)V
    .locals 0

    .line 1573
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->launchMine(I)V

    return-void
.end method

.method synthetic lambda$launchMine$63$ru-stalker-cop-MpLobby(I)V
    .locals 1

    .line 1588
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/cop/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$launchMine$64$ru-stalker-cop-MpLobby(I)V
    .locals 0

    .line 1592
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->launchMine(I)V

    return-void
.end method

.method synthetic lambda$launchMine$66$ru-stalker-cop-MpLobby(ILorg/json/JSONObject;)V
    .locals 16

    .line 0
    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    .line 1567
    iget-boolean v3, v0, Lru/stalker/cop/MpLobby;->searching:Z

    if-eqz v3, :cond_b

    iget v3, v0, Lru/stalker/cop/MpLobby;->searchSeq:I

    if-eq v1, v3, :cond_0

    goto/16 :goto_2

    :cond_0
    if-nez v2, :cond_1

    const/4 v4, 0x0

    goto :goto_0

    .line 1568
    :cond_1
    const-string v4, "mine"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    :goto_0
    if-nez v4, :cond_2

    .line 1569
    const-string v2, "\u0441\u0432\u043e\u044f \u043a\u043e\u043c\u043d\u0430\u0442\u0430 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 (\u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d\u0430?) \u2014 \u0438\u0449\u0443 \u0434\u0440\u0443\u0433\u043e\u0439 \u0431\u043e\u0439"

    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    const-string v2, "\u0411\u043e\u0439 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d \u2014 \u0438\u0449\u0443 \u0434\u0440\u0443\u0433\u043e\u0439"

    invoke-direct {v0, v2}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    invoke-direct {v0}, Lru/stalker/cop/MpLobby;->checked()Ljava/util/Set;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lru/stalker/cop/MpLobby;->findStep(ILjava/util/Set;)V

    return-void

    .line 1570
    :cond_2
    iput-object v2, v0, Lru/stalker/cop/MpLobby;->coop:Lorg/json/JSONObject;

    .line 1571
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

    iput-object v5, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    .line 1572
    :cond_3
    const-string v5, "mode"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lru/stalker/cop/CoopApi;->dmMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 1573
    invoke-direct {v0, v8}, Lru/stalker/cop/MpLobby;->have(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_4

    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda54;

    invoke-direct {v2, v0, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda54;-><init>(Lru/stalker/cop/MpLobby;I)V

    invoke-direct {v0, v8, v2}, Lru/stalker/cop/MpLobby;->downloadThen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 1574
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

    .line 1575
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    .line 1576
    iget-wide v5, v0, Lru/stalker/cop/MpLobby;->waitHostSince:J

    cmp-long v5, v5, v12

    if-nez v5, :cond_5

    .line 1577
    iput-wide v2, v0, Lru/stalker/cop/MpLobby;->waitHostSince:J

    .line 1578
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

    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1580
    const-string v5, "\u0421\u043e\u043f\u0435\u0440\u043d\u0438\u043a \u043d\u0430\u0439\u0434\u0435\u043d! \u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u0442 \u043a\u0430\u0440\u0442\u0443 \u2014 \u043e\u0431\u044b\u0447\u043d\u043e \u0434\u043e \u043c\u0438\u043d\u0443\u0442\u044b. \u041d\u0435 \u043e\u0442\u043c\u0435\u043d\u044f\u0439\u0442\u0435 \u043f\u043e\u0438\u0441\u043a"

    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    .line 1582
    :cond_5
    iget-wide v5, v0, Lru/stalker/cop/MpLobby;->waitHostSince:J

    sub-long v5, v2, v5

    const-wide/32 v14, 0x249f0

    cmp-long v5, v5, v14

    if-lez v5, :cond_6

    .line 1583
    const-string v5, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440 \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b \u0431\u043e\u0439 \u0437\u0430 150 \u0441 \u2014 \u0443\u0445\u043e\u0436\u0443 \u0438 \u0438\u0449\u0443 \u0434\u0440\u0443\u0433\u043e\u0439"

    invoke-direct {v0, v5}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1584
    iput-wide v12, v0, Lru/stalker/cop/MpLobby;->waitHostSince:J

    .line 1585
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v11, v10, v9, v4}, [Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v4

    new-instance v5, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda55;

    invoke-direct {v5}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda55;-><init>()V

    invoke-direct {v0, v4, v5}, Lru/stalker/cop/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/cop/MpLobby$Done;)V

    .line 1586
    iput-wide v2, v0, Lru/stalker/cop/MpLobby;->searchStart:J

    .line 1587
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string v3, "\u041f\u041e\u0418\u0421\u041a \u0411\u041e\u042f"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1588
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda56;

    invoke-direct {v3, v0, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda56;-><init>(Lru/stalker/cop/MpLobby;I)V

    const-wide/16 v4, 0x5dc

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 1591
    :cond_6
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string v3, "\u041a\u041e\u041c\u0410\u041d\u0414\u0418\u0420 \u0413\u0420\u0423\u0417\u0418\u0422 \u0411\u041e\u0419"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1592
    iget-object v2, v0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda57;

    invoke-direct {v3, v0, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda57;-><init>(Lru/stalker/cop/MpLobby;I)V

    const-wide/16 v4, 0x9c4

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 1595
    :cond_7
    iput-wide v12, v0, Lru/stalker/cop/MpLobby;->waitHostSince:J

    .line 1596
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v14, "size"

    .line 1597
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

    .line 1596
    invoke-direct {v0, v1}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1600
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1601
    invoke-virtual {v4, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    .line 1602
    iput-object v3, v0, Lru/stalker/cop/MpLobby;->searchRoom:Ljava/lang/String;

    .line 1603
    invoke-direct {v0}, Lru/stalker/cop/MpLobby;->stopSearchUi()V

    .line 1604
    iget-object v3, v0, Lru/stalker/cop/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->show(Landroid/widget/FrameLayout;)V

    .line 1605
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    iput-wide v5, v0, Lru/stalker/cop/MpLobby;->launchedAt:J

    .line 1606
    iget-object v3, v0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    iget-object v5, v0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    const-string v6, "nick"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v3, v4, v5}, Lru/stalker/cop/MpLobby$Host;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_a

    const-wide/16 v4, 0x0

    .line 1608
    iput-wide v4, v0, Lru/stalker/cop/MpLobby;->launchedAt:J

    if-eqz v2, :cond_8

    .line 1609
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

    invoke-direct {v0, v4}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 1610
    invoke-direct {v0, v3}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    if-eqz v2, :cond_9

    .line 1611
    filled-new-array {v11, v10, v9, v1}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda58;

    invoke-direct {v2}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda58;-><init>()V

    invoke-direct {v0, v1, v2}, Lru/stalker/cop/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/cop/MpLobby$Done;)V

    .line 1612
    :cond_9
    const-string v1, "\u043e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    invoke-direct {v0, v1}, Lru/stalker/cop/MpLobby;->flushLog(Ljava/lang/String;)V

    return-void

    .line 1615
    :cond_a
    const-string v1, "\u0437\u0430\u043f\u0443\u0441\u043a \u0431\u043e\u044f"

    invoke-direct {v0, v1}, Lru/stalker/cop/MpLobby;->flushLog(Ljava/lang/String;)V

    :cond_b
    :goto_2
    return-void
.end method

.method synthetic lambda$launchMine$67$ru-stalker-cop-MpLobby(I)V
    .locals 4

    .line 0
    const-string v0, "coop?me="

    const/4 v1, 0x0

    .line 1562
    :try_start_0
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&g=cop"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    .line 1563
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 1566
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda5;-><init>(Lru/stalker/cop/MpLobby;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$liveRow$72$ru-stalker-cop-MpLobby(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 1809
    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lru/stalker/cop/MpLobby;->showCard(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$measurePing$6$ru-stalker-cop-MpLobby(J)V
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
    iput p1, p0, Lru/stalker/cop/MpLobby;->ping:I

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

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 324
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->bindServer()V

    return-void
.end method

.method synthetic lambda$measurePing$7$ru-stalker-cop-MpLobby()V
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
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v3, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda44;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda44;-><init>(Lru/stalker/cop/MpLobby;J)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$openSection$0$ru-stalker-cop-MpLobby(I)V
    .locals 0

    .line 227
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$personRow$76$ru-stalker-cop-MpLobby(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 2000
    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lru/stalker/cop/MpLobby;->showCard(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$pickMap$47$ru-stalker-cop-MpLobby(Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 3

    .line 1239
    iget-object p3, p0, Lru/stalker/cop/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mp_map_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1240
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1241
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->bindData()V

    return-void
.end method

.method synthetic lambda$pickMap$48$ru-stalker-cop-MpLobby(Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 0

    .line 1247
    iget-object p2, p0, Lru/stalker/cop/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$post$71$ru-stalker-cop-MpLobby(Lorg/json/JSONObject;Lru/stalker/cop/MpLobby$Done;)V
    .locals 2

    .line 1694
    :try_start_0
    const-string v0, "coop"

    invoke-static {v0, p1}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 1696
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda13;

    invoke-direct {v1, p2, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda13;-><init>(Lru/stalker/cop/MpLobby$Done;Lru/stalker/cop/ShopApi$Reply;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$rankRow$28$ru-stalker-cop-MpLobby(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 716
    const-string p2, "id"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2, p1}, Lru/stalker/cop/MpLobby;->showCard(Ljava/lang/String;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$refresh$1$ru-stalker-cop-MpLobby(Ljava/util/Set;)V
    .locals 1

    .line 275
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ownedSkins:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ownedSkins:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method synthetic lambda$refresh$2$ru-stalker-cop-MpLobby(Lorg/json/JSONArray;)V
    .locals 0

    .line 282
    iput-object p1, p0, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    return-void
.end method

.method synthetic lambda$refresh$3$ru-stalker-cop-MpLobby(Lorg/json/JSONObject;)V
    .locals 0

    .line 292
    iput-object p1, p0, Lru/stalker/cop/MpLobby;->hq:Lorg/json/JSONObject;

    return-void
.end method

.method synthetic lambda$refresh$4$ru-stalker-cop-MpLobby(Lorg/json/JSONObject;Lorg/json/JSONObject;JI)V
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    .line 301
    iput-object p1, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    :cond_0
    if-eqz p2, :cond_1

    .line 302
    iput-object p2, p0, Lru/stalker/cop/MpLobby;->coop:Lorg/json/JSONObject;

    :cond_1
    const-wide/16 p1, 0x0

    cmp-long p1, p3, p1

    if-ltz p1, :cond_2

    .line 303
    iput-wide p3, p0, Lru/stalker/cop/MpLobby;->balance:J

    :cond_2
    if-ltz p5, :cond_3

    .line 304
    iput p5, p0, Lru/stalker/cop/MpLobby;->online:I

    .line 305
    :cond_3
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->bindData()V

    return-void
.end method

.method synthetic lambda$refresh$5$ru-stalker-cop-MpLobby()V
    .locals 13

    .line 0
    const-string v0, "wallet?w="

    const-string v1, "me?id="

    const/4 v2, 0x0

    const-wide/16 v3, -0x1

    const/4 v5, -0x1

    .line 262
    :try_start_0
    iget-object v6, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v6}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v1

    .line 263
    iget-object v6, v1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-eqz v6, :cond_2

    .line 264
    invoke-virtual {v1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v6

    if-eqz v6, :cond_0

    iget-object v6, v1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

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
    iget-object v7, v1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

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
    iget-object v1, v1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v1, v8, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    :goto_1
    move v5, v1

    goto :goto_2

    :cond_2
    move-object v6, v2

    .line 268
    :goto_2
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v1}, Lru/stalker/cop/MpLobby$Host;->shopDir()Ljava/io/File;

    move-result-object v1

    iget-object v7, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v7}, Lru/stalker/cop/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lru/stalker/cop/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    const-string v7, "skins"

    if-eqz v1, :cond_4

    .line 270
    :try_start_3
    iget-object v1, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v8, "balance"

    invoke-virtual {v1, v8, v3, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 271
    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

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
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v8, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda23;

    invoke-direct {v8, p0, v1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda23;-><init>(Lru/stalker/cop/MpLobby;Ljava/util/Set;)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 278
    :cond_4
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->skinCatalog:Lorg/json/JSONArray;

    if-nez v0, :cond_5

    .line 279
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/cop/MpLobby$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    const-string v1, "prices"

    invoke-static {v0, v1}, Lru/stalker/cop/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    .line 280
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 281
    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 282
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v7, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda24;

    invoke-direct {v7, p0, v0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda24;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONArray;)V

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

    const-string v1, "&g=cop"

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v1

    .line 287
    invoke-virtual {v1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v7

    if-eqz v7, :cond_6

    iget-object v1, v1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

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

    const-string v7, "mp?v=hq&g=cop"

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    .line 290
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_8

    .line 291
    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    .line 292
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v7, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda25;

    invoke-direct {v7, p0, v0}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda25;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONObject;)V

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

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    move-object v9, v1

    move-object v8, v2

    :goto_6
    move-wide v10, v3

    move v12, v5

    .line 300
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v6, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda26;

    move-object v7, p0

    invoke-direct/range {v6 .. v12}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda26;-><init>(Lru/stalker/cop/MpLobby;Lorg/json/JSONObject;Lorg/json/JSONObject;JI)V

    invoke-virtual {v0, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$savePortrait$40$ru-stalker-cop-MpLobby(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_0

    .line 1127
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "profile"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1128
    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    .line 1129
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->bindData()V

    .line 1130
    const-string p1, "\u041e\u0431\u043b\u0438\u043a \u0431\u043e\u0439\u0446\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 1131
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->say(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$savePortrait$41$ru-stalker-cop-MpLobby(Lorg/json/JSONObject;)V
    .locals 2

    .line 1124
    :try_start_0
    const-string v0, "me"

    invoke-static {v0, p1}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 1126
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda21;-><init>(Lru/stalker/cop/MpLobby;Lru/stalker/cop/ShopApi$Reply;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$showCard$73$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 1829
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->closeCard()V

    return-void
.end method

.method synthetic lambda$showCard$74$ru-stalker-cop-MpLobby(Landroid/widget/FrameLayout;Lorg/json/JSONObject;Lru/stalker/cop/MpLobby$Panel;)V
    .locals 1

    .line 1847
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->cardLayer:Landroid/widget/FrameLayout;

    if-ne v0, p1, :cond_0

    if-eqz p2, :cond_0

    const-string p1, "profile"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p3, p1, p2}, Lru/stalker/cop/MpLobby;->fillCard(Lru/stalker/cop/MpLobby$Panel;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showCard$75$ru-stalker-cop-MpLobby(Ljava/lang/String;Landroid/widget/FrameLayout;Lru/stalker/cop/MpLobby$Panel;)V
    .locals 3

    .line 0
    const-string v0, "mp?v=card&id="

    const/4 v1, 0x0

    .line 1843
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p1

    .line 1844
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p1

    .line 1847
    :catch_0
    :cond_0
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda12;

    invoke-direct {v0, p0, p2, v1, p3}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cop/MpLobby;Landroid/widget/FrameLayout;Lorg/json/JSONObject;Lru/stalker/cop/MpLobby$Panel;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$showResultOnce$8$ru-stalker-cop-MpLobby(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 404
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->closeCard()V

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/MpLobby;->startSearch(Ljava/util/Set;)V

    return-void
.end method

.method synthetic lambda$showResultOnce$9$ru-stalker-cop-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 408
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->closeCard()V

    return-void
.end method

.method synthetic lambda$showcase$34$ru-stalker-cop-MpLobby(Ljava/lang/String;)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    .line 931
    iget-object p1, p0, Lru/stalker/cop/MpLobby;->vitrina:Lru/stalker/cop/ModelView;

    if-eqz p1, :cond_0

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Lru/stalker/cop/ModelView;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showcase$35$ru-stalker-cop-MpLobby(Ljava/util/List;ILandroid/view/View;)V
    .locals 0

    .line 935
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/MpLobby;->openSkins(Ljava/util/List;I)V

    return-void
.end method

.method synthetic lambda$showcase$36$ru-stalker-cop-MpLobby(Ljava/util/List;ILandroid/view/View;)V
    .locals 0

    .line 962
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/MpLobby;->openSkins(Ljava/util/List;I)V

    return-void
.end method

.method synthetic lambda$wearSkin$37$ru-stalker-cop-MpLobby(Ljava/lang/String;)V
    .locals 7

    .line 1065
    :try_start_0
    const-string v0, "mp"

    const-string v1, "action"

    const-string v2, "skin"

    const-string v3, "skin"

    const-string v5, "w"

    iget-object v4, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v4}, Lru/stalker/cop/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v6

    move-object v4, p1

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/cop/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method onHide()V
    .locals 3

    const/4 v0, 0x0

    .line 231
    iput-boolean v0, p0, Lru/stalker/cop/MpLobby;->visible:Z

    .line 232
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/cop/MpLobby;->poll:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 233
    iget-boolean v1, p0, Lru/stalker/cop/MpLobby;->searching:Z

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->cancelSearch(Z)V

    .line 234
    :cond_0
    const-string v0, "\u043b\u043e\u0431\u0431\u0438 \u0437\u0430\u043a\u0440\u044b\u0442\u043e"

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 235
    const-string v0, "\u0432\u044b\u0445\u043e\u0434 \u0438\u0437 \u043b\u043e\u0431\u0431\u0438"

    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->flushLog(Ljava/lang/String;)V

    return-void
.end method

.method onShow()V
    .locals 7

    const/4 v0, 0x1

    .line 213
    iput-boolean v0, p0, Lru/stalker/cop/MpLobby;->visible:Z

    const-wide/16 v0, 0x0

    .line 214
    iput-wide v0, p0, Lru/stalker/cop/MpLobby;->launchedAt:J

    .line 215
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v1}, Lru/stalker/cop/MpLobby$Host;->shopDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 216
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    const-string v1, "nick"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u043f\u043e\u043a\u0430 \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d"

    :goto_0
    iget-object v1, p0, Lru/stalker/cop/MpLobby;->host:Lru/stalker/cop/MpLobby$Host;

    invoke-interface {v1}, Lru/stalker/cop/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, "\u0435\u0441\u0442\u044c"

    goto :goto_1

    :cond_1
    const-string v1, "\u041d\u0415\u0422"

    :goto_1
    iget-object v2, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    .line 217
    invoke-direct {p0, v2}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lru/stalker/cop/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v4}, Lru/stalker/cop/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lru/stalker/cop/MpLobby;->have(Ljava/lang/String;)Z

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
    invoke-direct {p0, v0}, Lru/stalker/cop/MpLobby;->log(Ljava/lang/String;)V

    .line 218
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->refresh()V

    .line 219
    invoke-direct {p0}, Lru/stalker/cop/MpLobby;->measurePing()V

    .line 220
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 221
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/MpLobby;->poll:Ljava/lang/Runnable;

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
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda61;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/MpLobby$$ExternalSyntheticLambda61;-><init>(Lru/stalker/cop/MpLobby;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method view()Landroid/view/View;
    .locals 1

    .line 208
    iget-object v0, p0, Lru/stalker/cop/MpLobby;->root:Landroid/widget/FrameLayout;

    return-object v0
.end method
