.class final Lru/stalker/anomaly/MpLobby;
.super Ljava/lang/Object;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/MpLobby$Plate;,
        Lru/stalker/anomaly/MpLobby$Host;,
        Lru/stalker/anomaly/MpLobby$TopBar;,
        Lru/stalker/anomaly/MpLobby$MapCard;,
        Lru/stalker/anomaly/MpLobby$ModeCard;,
        Lru/stalker/anomaly/MpLobby$Panel;,
        Lru/stalker/anomaly/MpLobby$Portrait;,
        Lru/stalker/anomaly/MpLobby$Icons;,
        Lru/stalker/anomaly/MpLobby$IconDrawable;,
        Lru/stalker/anomaly/MpLobby$Radar;,
        Lru/stalker/anomaly/MpLobby$CheckRow;,
        Lru/stalker/anomaly/MpLobby$Done;,
        Lru/stalker/anomaly/MpLobby$Bar;,
        Lru/stalker/anomaly/MpLobby$Dot;,
        Lru/stalker/anomaly/MpLobby$XpBar;
    }
.end annotation


# static fields
.field static final ACC:I = -0x1168b1

.field static final ACC_DARK:I = -0x5fa6e1

.field static final ACC_HI:I = -0x4076

.field static final ACC_ICON:I = -0x112207

.field static final ACC_TEXT:I = -0x1d3b0b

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

.field static final COND:Landroid/graphics/Typeface;

.field static final COND_REG:Landroid/graphics/Typeface;

.field static final DIM:I = -0x655852

.field private static final FIND_MS:J = 0x1b58L

.field static final GREEN:I = -0xb3269c

.field static final ICE:I = -0x17110e

.field static final PANEL_BOTTOM:I = -0xff9f9fa

.field static final PANEL_TOP:I = -0x19f2f3f4

.field private static final PREF_CHECKED:Ljava/lang/String; = "mp_checked"

.field private static final PREF_MAP:Ljava/lang/String; = "mp_map_"

.field private static final PREF_TYPE:Ljava/lang/String; = "mp_type"

.field static final RED:I = -0x1168b1

.field static final RED_HI:I = -0x4076

.field private static final RELAY_HOST:Ljava/lang/String; = "5.181.108.174"

.field private static final RELAY_PORT:I = 0x154a

.field private static final SOON:Z = true

.field private static final TAB_CUSTOM:I = 0x1

.field private static final TAB_FIGHT:I = 0x0

.field private static final TAB_FRIENDS:I = 0x4

.field private static final TAB_GEAR:I = 0x3

.field private static final TAB_ICONS:[I

.field private static final TAB_NAMES:[Ljava/lang/String;

.field private static final TAB_TOP:I = 0x2


# instance fields
.field private balance:J

.field private final bg:Landroid/widget/ImageView;

.field private final cards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/MpLobby$ModeCard;",
            ">;"
        }
    .end annotation
.end field

.field private change:Lru/stalker/anomaly/MpLobby$Plate;

.field private final checks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/MpLobby$CheckRow;",
            ">;"
        }
    .end annotation
.end field

.field private final clock:Ljava/lang/Runnable;

.field private coop:Lorg/json/JSONObject;

.field private final ctx:Landroid/content/Context;

.field private fightRight:Landroid/view/View;

.field private go:Lru/stalker/anomaly/MpLobby$Plate;

.field private final hideToast:Ljava/lang/Runnable;

.field private final host:Lru/stalker/anomaly/MpLobby$Host;

.field private final hub:Landroid/widget/FrameLayout;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private final log:Ljava/lang/StringBuilder;

.field private logSeq:I

.field private mapCard:Lru/stalker/anomaly/MpLobby$MapCard;

.field private me:Lorg/json/JSONObject;

.field private final menu:[Lru/stalker/anomaly/MpLobby$Plate;

.field private modeHead:Lru/stalker/anomaly/MpLobby$Plate;

.field private final modes:Landroid/widget/FrameLayout;

.field private online:I

.field private onlineText:Landroid/widget/TextView;

.field private partyList:Landroid/widget/LinearLayout;

.field private ping:I

.field private final poll:Ljava/lang/Runnable;

.field private final prefs:Landroid/content/SharedPreferences;

.field private radar:Lru/stalker/anomaly/MpLobby$Radar;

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

.field private final stage:Landroid/widget/FrameLayout;

.field private tab:I

.field private final tabBody:Landroid/widget/FrameLayout;

.field private final toast:Landroid/widget/TextView;

.field private final top:Lru/stalker/anomaly/MpLobby$TopBar;

.field private type:Ljava/lang/String;

.field private final ui:Landroid/os/Handler;

.field private visible:Z


# direct methods
.method static bridge synthetic -$$Nest$fgethost(Lru/stalker/anomaly/MpLobby;)Lru/stalker/anomaly/MpLobby$Host;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MpLobby;->host:Lru/stalker/anomaly/MpLobby$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethub(Lru/stalker/anomaly/MpLobby;)Landroid/widget/FrameLayout;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearchStart(Lru/stalker/anomaly/MpLobby;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/anomaly/MpLobby;->searchStart:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetsearchTime(Lru/stalker/anomaly/MpLobby;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MpLobby;->searchTime:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsearching(Lru/stalker/anomaly/MpLobby;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/MpLobby;->searching:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettoast(Lru/stalker/anomaly/MpLobby;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MpLobby;->toast:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/anomaly/MpLobby;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetvisible(Lru/stalker/anomaly/MpLobby;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/MpLobby;->visible:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mrefresh(Lru/stalker/anomaly/MpLobby;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->refresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mselectTab(Lru/stalker/anomaly/MpLobby;I)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->selectTab(I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshow(Lru/stalker/anomaly/MpLobby;Landroid/widget/FrameLayout;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 5

    .line 74
    sget-object v0, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    sget-object v0, Lru/stalker/anomaly/CsHome;->COND_REG:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/anomaly/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    .line 80
    const-string v0, "\u0421\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u0435"

    const-string v1, "\u0414\u0440\u0443\u0437\u044c\u044f"

    const-string v2, "\u0411\u043e\u0439"

    const-string v3, "\u0421\u0432\u043e\u0438 \u0431\u043e\u0438"

    const-string v4, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    const/4 v0, 0x3

    const/4 v1, 0x4

    const/4 v2, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x2

    .line 81
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/MpLobby;->TAB_ICONS:[I

    .line 1366
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/MpLobby;->BITMAPS:Ljava/util/Map;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/MpLobby$Host;Landroid/content/SharedPreferences;)V
    .locals 10

    .line 129
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    .line 91
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    .line 97
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->log:Ljava/lang/StringBuilder;

    .line 98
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

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->session:Ljava/lang/String;

    const-wide/16 v0, -0x1

    .line 103
    iput-wide v0, p0, Lru/stalker/anomaly/MpLobby;->balance:J

    const/4 v0, -0x1

    .line 104
    iput v0, p0, Lru/stalker/anomaly/MpLobby;->online:I

    iput v0, p0, Lru/stalker/anomaly/MpLobby;->ping:I

    const/4 v0, 0x0

    .line 107
    iput v0, p0, Lru/stalker/anomaly/MpLobby;->tab:I

    .line 112
    sget-object v1, Lru/stalker/anomaly/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    array-length v1, v1

    new-array v1, v1, [Lru/stalker/anomaly/MpLobby$Plate;

    iput-object v1, p0, Lru/stalker/anomaly/MpLobby;->menu:[Lru/stalker/anomaly/MpLobby$Plate;

    .line 118
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/MpLobby;->cards:Ljava/util/List;

    .line 123
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/MpLobby;->checks:Ljava/util/List;

    .line 213
    new-instance v1, Lru/stalker/anomaly/MpLobby$1;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/MpLobby$1;-><init>(Lru/stalker/anomaly/MpLobby;)V

    iput-object v1, p0, Lru/stalker/anomaly/MpLobby;->poll:Ljava/lang/Runnable;

    .line 769
    new-instance v1, Lru/stalker/anomaly/MpLobby$2;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/MpLobby$2;-><init>(Lru/stalker/anomaly/MpLobby;)V

    iput-object v1, p0, Lru/stalker/anomaly/MpLobby;->clock:Ljava/lang/Runnable;

    .line 996
    new-instance v1, Lru/stalker/anomaly/MpLobby$3;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/MpLobby$3;-><init>(Lru/stalker/anomaly/MpLobby;)V

    iput-object v1, p0, Lru/stalker/anomaly/MpLobby;->hideToast:Ljava/lang/Runnable;

    .line 130
    iput-object p1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    .line 131
    iput-object p2, p0, Lru/stalker/anomaly/MpLobby;->host:Lru/stalker/anomaly/MpLobby$Host;

    .line 132
    iput-object p3, p0, Lru/stalker/anomaly/MpLobby;->prefs:Landroid/content/SharedPreferences;

    .line 133
    sget-object p2, Lru/stalker/anomaly/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    aget-object p2, p2, v0

    aget-object p2, p2, v0

    const-string v1, "mp_type"

    invoke-interface {p3, v1, p2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    .line 134
    invoke-static {p2}, Lru/stalker/anomaly/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    sget-object p2, Lru/stalker/anomaly/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    aget-object p2, p2, v0

    aget-object p2, p2, v0

    iput-object p2, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    .line 136
    :cond_0
    new-instance p2, Landroid/widget/FrameLayout;

    invoke-direct {p2, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/anomaly/MpLobby;->root:Landroid/widget/FrameLayout;

    const p3, -0xfafbfc

    .line 137
    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 p3, 0x1

    .line 138
    invoke-virtual {p2, p3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 139
    new-instance p3, Landroid/widget/ImageView;

    invoke-direct {p3, p1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lru/stalker/anomaly/MpLobby;->bg:Landroid/widget/ImageView;

    .line 140
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 141
    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p2, p3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance p3, Landroid/view/View;

    invoke-direct {p3, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 143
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

    .line 145
    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p2, p3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lru/stalker/anomaly/MpLobby;->stage:Landroid/widget/FrameLayout;

    .line 147
    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 148
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x44480000    # 800.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v1

    const/high16 v2, 0x43c80000    # 400.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v2

    const/16 v3, 0x11

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->screen()Landroid/widget/FrameLayout;

    move-result-object p3

    iput-object p3, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    .line 151
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->screen()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->modes:Landroid/widget/FrameLayout;

    .line 152
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->screen()Landroid/widget/FrameLayout;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    .line 153
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    .line 154
    new-instance v0, Lru/stalker/anomaly/MpLobby$TopBar;

    invoke-direct {v0, p0, p1}, Lru/stalker/anomaly/MpLobby$TopBar;-><init>(Lru/stalker/anomaly/MpLobby;Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->top:Lru/stalker/anomaly/MpLobby$TopBar;

    .line 156
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->buildHub()V

    .line 157
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->buildModes()V

    .line 158
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->buildSearch()V

    .line 160
    sget-object v8, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v9, 0x3d23d70a    # 0.04f

    const-string v5, ""

    const/high16 v6, 0x41400000    # 12.0f

    const v7, -0x17110e

    move-object v4, p1

    invoke-static/range {v4 .. v9}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby;->toast:Landroid/widget/TextView;

    .line 161
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41800000    # 16.0f

    .line 162
    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v1

    const/high16 v2, 0x41100000    # 9.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v2

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v0

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 163
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0xfeff1f2

    .line 164
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 165
    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v1

    const v2, -0x1168b1

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 166
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v0, 0x8

    .line 167
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v0, 0x440c0000    # 560.0f

    .line 168
    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 169
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x51

    const/4 v2, -0x2

    invoke-direct {v0, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p2, p1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 171
    invoke-virtual {p1}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p2, 0x41900000    # 18.0f

    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 173
    invoke-direct {p0, p3}, Lru/stalker/anomaly/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method private action(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 3

    .line 1009
    new-instance v0, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f010080

    invoke-direct {v0, v1, v2, p1}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 p1, 0x41500000    # 13.0f

    .line 1010
    iput p1, v0, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    .line 1011
    invoke-virtual {v0, p2}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1012
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42380000    # 46.0f

    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result p2

    const/4 v1, -0x1

    invoke-direct {p1, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/MpLobby$Plate;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private beginSearchUi(Ljava/lang/String;)I
    .locals 3

    .line 751
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->show(Landroid/widget/FrameLayout;)V

    const/4 v0, 0x1

    .line 752
    iput-boolean v0, p0, Lru/stalker/anomaly/MpLobby;->searching:Z

    .line 753
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v1

    iput-wide v1, p0, Lru/stalker/anomaly/MpLobby;->searchStart:J

    const/4 v1, 0x0

    .line 754
    iput-object v1, p0, Lru/stalker/anomaly/MpLobby;->searchRoom:Ljava/lang/String;

    .line 755
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->searchTitle:Landroid/widget/TextView;

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 756
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->radar:Lru/stalker/anomaly/MpLobby$Radar;

    iput-boolean v0, p1, Lru/stalker/anomaly/MpLobby$Radar;->spin:Z

    .line 757
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->clock:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 758
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->clock:Ljava/lang/Runnable;

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 759
    iget p1, p0, Lru/stalker/anomaly/MpLobby;->searchSeq:I

    add-int/2addr p1, v0

    iput p1, p0, Lru/stalker/anomaly/MpLobby;->searchSeq:I

    return p1
.end method

.method private bindData()V
    .locals 5

    .line 277
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->top:Lru/stalker/anomaly/MpLobby$TopBar;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    iget-wide v2, p0, Lru/stalker/anomaly/MpLobby;->balance:J

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/MpLobby$TopBar;->bind(Lorg/json/JSONObject;J)V

    .line 278
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 279
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->modeHead:Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-static {v2}, Lru/stalker/anomaly/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v1, Lru/stalker/anomaly/MpLobby$Plate;->title:Ljava/lang/String;

    .line 280
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->modeHead:Lru/stalker/anomaly/MpLobby$Plate;

    invoke-virtual {v1}, Lru/stalker/anomaly/MpLobby$Plate;->invalidate()V

    .line 281
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->mapCard:Lru/stalker/anomaly/MpLobby$MapCard;

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->modeArt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->have(Ljava/lang/String;)Z

    move-result v0

    const/4 v4, 0x1

    xor-int/2addr v0, v4

    invoke-virtual {v1, v2, v3, v0}, Lru/stalker/anomaly/MpLobby$MapCard;->set(ILjava/lang/String;Z)V

    .line 282
    iget v0, p0, Lru/stalker/anomaly/MpLobby;->online:I

    if-ltz v0, :cond_0

    .line 283
    new-instance v0, Landroid/text/SpannableString;

    iget v1, p0, Lru/stalker/anomaly/MpLobby;->online:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u25cf  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0412 \u0421\u0415\u0422\u0418"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 284
    new-instance v1, Landroid/text/style/ForegroundColorSpan;

    const v2, -0xb3269c

    invoke-direct {v1, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v4, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 285
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->onlineText:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 286
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->onlineText:Landroid/widget/TextView;

    const-string v1, ""

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 287
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->cards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MpLobby$ModeCard;

    .line 288
    iget-object v2, v1, Lru/stalker/anomaly/MpLobby$ModeCard;->type:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lru/stalker/anomaly/MpLobby$ModeCard;->selected:Z

    .line 289
    iget-object v2, v1, Lru/stalker/anomaly/MpLobby$ModeCard;->type:Ljava/lang/String;

    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->playersIn(Ljava/lang/String;)I

    move-result v2

    iput v2, v1, Lru/stalker/anomaly/MpLobby$ModeCard;->count:I

    .line 290
    invoke-virtual {v1}, Lru/stalker/anomaly/MpLobby$ModeCard;->invalidate()V

    goto :goto_1

    .line 292
    :cond_1
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->bindParty()V

    .line 293
    iget v0, p0, Lru/stalker/anomaly/MpLobby;->tab:I

    if-eqz v0, :cond_2

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->buildTab(I)V

    :cond_2
    return-void
.end method

.method private bindParty()V
    .locals 7

    .line 718
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->partyList:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 719
    :cond_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 720
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->partyList:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    invoke-direct {p0, v0, v2}, Lru/stalker/anomaly/MpLobby;->memberRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 721
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->coop:Lorg/json/JSONObject;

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

    .line 722
    const-string v2, "mode"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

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

    .line 723
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_6

    const/4 v3, 0x2

    if-ge v2, v3, :cond_6

    .line 724
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 725
    iget-object v4, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v4, :cond_5

    const-string v4, "id"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v6, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_5

    iget-object v4, p0, Lru/stalker/anomaly/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-direct {p0, v3, v0}, Lru/stalker/anomaly/MpLobby;->memberRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 727
    :cond_6
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_7

    .line 728
    new-instance v0, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f010085

    const-string v3, "+  \u041f\u041e\u0417\u0412\u0410\u0422\u042c"

    invoke-direct {v0, v1, v2, v3}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 729
    iput v1, v0, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    const v1, 0x800003

    .line 730
    iput v1, v0, Lru/stalker/anomaly/MpLobby$Plate;->align:I

    const v1, 0x3df5c28f    # 0.12f

    .line 731
    iput v1, v0, Lru/stalker/anomaly/MpLobby$Plate;->textLeft:F

    .line 732
    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 733
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42200000    # 40.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 734
    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 735
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_7
    :goto_3
    return-void
.end method

.method private bindServer()V
    .locals 4

    .line 297
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->serverText:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    iget v1, p0, Lru/stalker/anomaly/MpLobby;->ping:I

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

    .line 1370
    sget-object v0, Lru/stalker/anomaly/MpLobby;->BITMAPS:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    if-nez v1, :cond_1

    .line 1372
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 1373
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v0, p1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object p0

    :cond_1
    return-object v1
.end method

.method private buildCustom(Landroid/widget/LinearLayout;)V
    .locals 12

    .line 447
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    .line 448
    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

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

    new-instance v2, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda39;

    invoke-direct {v2, p0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda39;-><init>(Lru/stalker/anomaly/MpLobby;)V

    .line 447
    invoke-direct {p0, v1, v2}, Lru/stalker/anomaly/MpLobby;->action(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 449
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->coop:Lorg/json/JSONObject;

    const/4 v6, 0x0

    if-nez v1, :cond_0

    move-object v7, v6

    goto :goto_0

    :cond_0
    const-string v2, "open"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    move-object v7, v1

    :goto_0
    const/4 v1, 0x0

    move v8, v1

    :goto_1
    if-eqz v7, :cond_4

    .line 451
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v8, v2, :cond_4

    .line 452
    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 453
    const-string v3, "mode"

    if-nez v2, :cond_1

    move-object v4, v6

    goto :goto_2

    :cond_1
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_2
    if-nez v4, :cond_2

    goto :goto_4

    :cond_2
    add-int/lit8 v9, v1, 0x1

    .line 456
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v5, 0x1

    add-int/2addr v3, v5

    invoke-virtual {v1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    .line 457
    invoke-static {v4}, Lru/stalker/anomaly/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1}, Lru/stalker/anomaly/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "host"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-nez v10, :cond_3

    const-string v4, ""

    goto :goto_3

    .line 458
    :cond_3
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v10, "nick"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :goto_3
    const-string v10, "size"

    invoke-virtual {v2, v10, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const-string v10, "max"

    const/16 v11, 0x8

    invoke-virtual {v2, v10, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move-object v10, v1

    move-object v1, v3

    move-object v3, v4

    move-object v4, v5

    new-instance v5, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda40;

    invoke-direct {v5, p0, v2}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda40;-><init>(Lru/stalker/anomaly/MpLobby;Lorg/json/JSONObject;)V

    move-object v0, p0

    move-object v2, v10

    .line 457
    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/MpLobby;->roomRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v1, v9

    :goto_4
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_1

    :cond_4
    if-nez v1, :cond_5

    .line 460
    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0442\u044b\u0445 \u0431\u043e\u0451\u0432 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0442 \u2014 \u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u0432\u043e\u0439: \u043e\u043d \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c \u0443 \u0432\u0441\u0435\u0445, \u0438 \u043a \u043d\u0435\u043c\u0443 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u0442\u0441\u044f."

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5
    return-void
.end method

.method private buildFriends(Landroid/widget/LinearLayout;)V
    .locals 2

    .line 526
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda33;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda33;-><init>(Lru/stalker/anomaly/MpLobby;Landroid/widget/LinearLayout;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private buildGear(Landroid/widget/LinearLayout;)V
    .locals 10

    .line 486
    const-string v0, "\u041e\u0431\u043b\u0438\u043a \u0431\u043e\u0439\u0446\u0430: \u043f\u043e\u0440\u0442\u0440\u0435\u0442 \u0432\u0438\u0434\u0435\u043d \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0430\u043c \u0432 \u043b\u043e\u0431\u0431\u0438, \u0432 \u043e\u0442\u0440\u044f\u0434\u0435 \u0438 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb. \u041e\u0440\u0443\u0436\u0438\u0435 \u0438 \u0431\u0440\u043e\u043d\u044e \u043f\u043e\u043a\u0443\u043f\u0430\u0435\u0442\u0435 \u0432 \u0431\u043e\u044e."

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 488
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    const-string v1, "portrait"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v1, 0x0

    move v3, v2

    :goto_0
    const/16 v4, 0xe6

    if-gt v3, v4, :cond_2

    add-int/lit8 v4, v3, -0x1

    .line 490
    rem-int/lit8 v4, v4, 0xa

    const/high16 v5, 0x40c00000    # 6.0f

    const/4 v6, -0x1

    const/4 v7, 0x0

    if-nez v4, :cond_0

    .line 491
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 492
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 493
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42580000    # 54.0f

    invoke-direct {p0, v8}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v8

    invoke-direct {v4, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 494
    invoke-direct {p0, v5}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 495
    invoke-virtual {p1, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 497
    :cond_0
    new-instance v4, Lru/stalker/anomaly/MpLobby$Portrait;

    iget-object v8, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v8}, Lru/stalker/anomaly/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    .line 498
    iget-object v8, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v8, v3}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v8

    if-ne v3, v0, :cond_1

    move v9, v2

    goto :goto_1

    :cond_1
    move v9, v7

    :goto_1
    invoke-virtual {v4, v8, v9}, Lru/stalker/anomaly/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 500
    new-instance v8, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda29;

    invoke-direct {v8, p0, v3}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda29;-><init>(Lru/stalker/anomaly/MpLobby;I)V

    invoke-virtual {v4, v8}, Lru/stalker/anomaly/MpLobby$Portrait;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 501
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v7, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 502
    invoke-direct {p0, v5}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v5

    iput v5, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 503
    invoke-virtual {v1, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private buildHub()V
    .locals 11

    .line 351
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->stage:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    move v1, v0

    .line 353
    :goto_0
    sget-object v2, Lru/stalker/anomaly/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    array-length v3, v2

    const v4, 0x800003

    if-ge v1, v3, :cond_1

    .line 354
    new-instance v6, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    if-nez v1, :cond_0

    const v5, 0x7f010082

    goto :goto_1

    :cond_0
    const v5, 0x7f010081

    :goto_1
    aget-object v2, v2, v1

    sget-object v7, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v2, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v3, v5, v2}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 355
    sget-object v2, Lru/stalker/anomaly/MpLobby;->TAB_ICONS:[I

    aget v2, v2, v1

    iput v2, v6, Lru/stalker/anomaly/MpLobby$Plate;->icon:I

    const/high16 v2, 0x41580000    # 13.5f

    .line 356
    iput v2, v6, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    .line 357
    iput v4, v6, Lru/stalker/anomaly/MpLobby$Plate;->align:I

    const v2, 0x3e99999a    # 0.3f

    .line 358
    iput v2, v6, Lru/stalker/anomaly/MpLobby$Plate;->textLeft:F

    .line 360
    new-instance v2, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/MpLobby;I)V

    invoke-virtual {v6, v2}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 361
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->menu:[Lru/stalker/anomaly/MpLobby$Plate;

    aput-object v6, v2, v1

    .line 362
    iget-object v5, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    mul-int/lit8 v2, v1, 0x2c

    add-int/lit8 v2, v2, 0x34

    int-to-float v8, v2

    const/high16 v9, 0x43320000    # 178.0f

    const/high16 v10, 0x42200000    # 40.0f

    const/high16 v7, -0x3f400000    # -6.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 365
    :cond_1
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 366
    invoke-virtual {v2, v0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 367
    iput-object v2, p0, Lru/stalker/anomaly/MpLobby;->fightRight:Landroid/view/View;

    .line 368
    new-instance v0, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v3, 0x7f010084

    const-string v5, ""

    invoke-direct {v0, v1, v3, v5}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->modeHead:Lru/stalker/anomaly/MpLobby$Plate;

    const/high16 v1, 0x41880000    # 17.0f

    .line 369
    iput v1, v0, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    .line 370
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->modeHead:Lru/stalker/anomaly/MpLobby$Plate;

    iput v4, v0, Lru/stalker/anomaly/MpLobby$Plate;->align:I

    .line 371
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->modeHead:Lru/stalker/anomaly/MpLobby$Plate;

    const v1, 0x3da3d70a    # 0.08f

    iput v1, v0, Lru/stalker/anomaly/MpLobby$Plate;->textLeft:F

    .line 372
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->modeHead:Lru/stalker/anomaly/MpLobby$Plate;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 373
    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->modeHead:Lru/stalker/anomaly/MpLobby$Plate;

    const/high16 v6, 0x438b0000    # 278.0f

    const/high16 v7, 0x42380000    # 46.0f

    const/high16 v4, 0x44010000    # 516.0f

    const/high16 v5, 0x42680000    # 58.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 374
    new-instance v0, Lru/stalker/anomaly/MpLobby$MapCard;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lru/stalker/anomaly/MpLobby$MapCard;-><init>(Lru/stalker/anomaly/MpLobby;Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->mapCard:Lru/stalker/anomaly/MpLobby$MapCard;

    .line 375
    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/MpLobby$MapCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 376
    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->mapCard:Lru/stalker/anomaly/MpLobby$MapCard;

    const/high16 v6, 0x43930000    # 294.0f

    const/high16 v7, 0x42c00000    # 96.0f

    const/high16 v4, 0x43fa0000    # 500.0f

    const/high16 v5, 0x42dc0000    # 110.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 377
    new-instance v0, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v3, 0x7f010085

    const-string v4, "\u0421\u041c\u0415\u041d\u0418\u0422\u042c  \u203a"

    invoke-direct {v0, v1, v3, v4}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->change:Lru/stalker/anomaly/MpLobby$Plate;

    const/high16 v1, 0x41200000    # 10.0f

    .line 378
    iput v1, v0, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    .line 379
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->change:Lru/stalker/anomaly/MpLobby$Plate;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 380
    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->change:Lru/stalker/anomaly/MpLobby$Plate;

    const/high16 v6, 0x42b80000    # 92.0f

    const/high16 v7, 0x41c00000    # 24.0f

    const v4, 0x442d8000    # 694.0f

    const/high16 v5, 0x43300000    # 176.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 381
    new-instance v0, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v3, 0x7f010080

    const-string v4, "\u0412 \u0411\u041e\u0419  \u203a"

    invoke-direct {v0, v1, v3, v4}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->go:Lru/stalker/anomaly/MpLobby$Plate;

    const/high16 v1, 0x42080000    # 34.0f

    .line 382
    iput v1, v0, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    .line 383
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->go:Lru/stalker/anomaly/MpLobby$Plate;

    const-string v1, "\u0411\u042b\u0421\u0422\u0420\u042b\u0419 \u041f\u041e\u0418\u0421\u041a"

    iput-object v1, v0, Lru/stalker/anomaly/MpLobby$Plate;->sub:Ljava/lang/String;

    .line 384
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->go:Lru/stalker/anomaly/MpLobby$Plate;

    const/4 v1, 0x1

    iput-boolean v1, v0, Lru/stalker/anomaly/MpLobby$Plate;->italic:Z

    .line 385
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->go:Lru/stalker/anomaly/MpLobby$Plate;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/MpLobby;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 386
    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->go:Lru/stalker/anomaly/MpLobby$Plate;

    const/high16 v6, 0x43900000    # 288.0f

    const/high16 v7, 0x42a40000    # 82.0f

    const/high16 v4, 0x43fe0000    # 508.0f

    const/high16 v5, 0x435e0000    # 222.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 387
    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    sget-object v7, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v8, 0x3dcccccd    # 0.1f

    const-string v4, ""

    const/high16 v5, 0x41280000    # 10.5f

    const v6, -0x17110e

    invoke-static/range {v3 .. v8}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->onlineText:Landroid/widget/TextView;

    const v1, 0x800015

    .line 388
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 389
    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->onlineText:Landroid/widget/TextView;

    const/high16 v6, 0x43480000    # 200.0f

    const/high16 v7, 0x41900000    # 18.0f

    const v4, 0x44138000    # 590.0f

    const/high16 v5, 0x439b0000    # 310.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 390
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 391
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 392
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method private buildModes()V
    .locals 16

    move-object/from16 v1, p0

    .line 551
    iget-object v0, v1, Lru/stalker/anomaly/MpLobby;->stage:Landroid/widget/FrameLayout;

    iget-object v2, v1, Lru/stalker/anomaly/MpLobby;->modes:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 552
    sget-object v0, Lru/stalker/anomaly/GameFiles;->MP_TYPES:[[Ljava/lang/String;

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

    .line 555
    sget-object v2, Lru/stalker/anomaly/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    aget-object v2, v2, v15

    .line 556
    new-instance v8, Lru/stalker/anomaly/MpLobby$ModeCard;

    move-object v3, v2

    iget-object v2, v1, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    move-object v4, v3

    aget-object v3, v4, v14

    aget-object v0, v4, v0

    sget-object v5, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v0, v5}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    aget-object v4, v4, v14

    invoke-direct {v1, v4}, Lru/stalker/anomaly/MpLobby;->modeArt(Ljava/lang/String;)I

    move-result v5

    move-object v4, v0

    move-object v0, v8

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/MpLobby$ModeCard;-><init>(Lru/stalker/anomaly/MpLobby;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    .line 557
    new-instance v2, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda41;

    invoke-direct {v2, v1, v0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda41;-><init>(Lru/stalker/anomaly/MpLobby;Lru/stalker/anomaly/MpLobby$ModeCard;)V

    invoke-virtual {v0, v2}, Lru/stalker/anomaly/MpLobby$ModeCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 562
    iget-object v2, v1, Lru/stalker/anomaly/MpLobby;->cards:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 563
    iget-object v7, v1, Lru/stalker/anomaly/MpLobby;->modes:Landroid/widget/FrameLayout;

    int-to-float v2, v15

    const/high16 v3, 0x43220000    # 162.0f

    mul-float/2addr v2, v3

    add-float v9, v13, v2

    const/high16 v10, 0x42580000    # 54.0f

    const/high16 v12, 0x437a0000    # 250.0f

    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    add-int/lit8 v15, v15, 0x1

    goto :goto_0

    .line 565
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

    .line 566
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

    .line 568
    new-instance v6, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v4, v1, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    aget-object v5, v2, v3

    aget-object v5, v5, v14

    const v7, 0x7f010085

    invoke-direct {v6, v4, v7, v5}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 569
    aget-object v4, v2, v3

    aget-object v4, v4, v0

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    iput v4, v6, Lru/stalker/anomaly/MpLobby$Plate;->icon:I

    const/high16 v4, 0x41380000    # 11.5f

    .line 570
    iput v4, v6, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    .line 572
    new-instance v4, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda42;

    invoke-direct {v4, v1, v3}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda42;-><init>(Lru/stalker/anomaly/MpLobby;I)V

    invoke-virtual {v6, v4}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 577
    iget-object v5, v1, Lru/stalker/anomaly/MpLobby;->modes:Landroid/widget/FrameLayout;

    mul-int/lit16 v4, v3, 0x9e

    add-int/lit8 v4, v4, 0x12

    int-to-float v7, v4

    const/high16 v9, 0x43160000    # 150.0f

    const/high16 v10, 0x42300000    # 44.0f

    const/high16 v8, 0x43a20000    # 324.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 579
    :cond_1
    new-instance v5, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v0, v1, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f01007f

    const-string v3, "\u041d\u0410\u0419\u0422\u0418 \u0411\u041e\u0419  \u00bb"

    invoke-direct {v5, v0, v2, v3}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v0, 0x41c00000    # 24.0f

    .line 580
    iput v0, v5, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    .line 581
    new-instance v0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda43;

    invoke-direct {v0, v1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda43;-><init>(Lru/stalker/anomaly/MpLobby;)V

    invoke-virtual {v5, v0}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 582
    iget-object v4, v1, Lru/stalker/anomaly/MpLobby;->modes:Landroid/widget/FrameLayout;

    const/high16 v8, 0x438d0000    # 282.0f

    const/high16 v9, 0x42800000    # 64.0f

    const/high16 v6, 0x43fd0000    # 506.0f

    const/high16 v7, 0x439c0000    # 312.0f

    invoke-static/range {v4 .. v9}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    return-void
.end method

.method private buildSearch()V
    .locals 21

    move-object/from16 v0, p0

    .line 642
    iget-object v1, v0, Lru/stalker/anomaly/MpLobby;->stage:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    iget-object v4, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    sget-object v9, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    move-object v8, v9

    const v9, 0x3d75c28f    # 0.06f

    const-string v5, "\u0421\u0415\u0422\u0415\u0412\u0410\u042f \u0418\u0413\u0420\u0410"

    const/high16 v6, 0x41b00000    # 22.0f

    const v7, -0x17110e

    invoke-static/range {v4 .. v9}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    move-object v9, v8

    invoke-static {v1}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    .line 644
    new-instance v1, Lru/stalker/anomaly/MpLobby$IconDrawable;

    iget-object v2, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v4, -0x1168b1

    const/high16 v5, 0x41d00000    # 26.0f

    const/16 v6, 0xa

    invoke-direct {v1, v2, v6, v4, v5}, Lru/stalker/anomaly/MpLobby$IconDrawable;-><init>(Landroid/content/Context;IIF)V

    const/4 v11, 0x0

    invoke-virtual {v3, v1, v11, v11, v11}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 645
    invoke-direct {v0, v1}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 646
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v6, 0x43960000    # 300.0f

    const/high16 v7, 0x42000000    # 32.0f

    const/high16 v4, 0x41900000    # 18.0f

    const/high16 v5, 0x41200000    # 10.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 647
    iget-object v5, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v8, -0x1168b1

    const v10, 0x3e4ccccd    # 0.2f

    const-string v6, "\u0417\u041e\u041d\u0410 \u0416\u0414\u0401\u0422"

    const/high16 v7, 0x41100000    # 9.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v13

    .line 648
    iget-object v12, v0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v16, 0x43480000    # 200.0f

    const/high16 v17, 0x41600000    # 14.0f

    const/high16 v14, 0x42580000    # 54.0f

    const/high16 v15, 0x42180000    # 38.0f

    invoke-static/range {v12 .. v17}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 650
    new-instance v2, Lru/stalker/anomaly/MpLobby$Panel;

    iget-object v1, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 651
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 652
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x41400000    # 12.0f

    .line 653
    invoke-direct {v0, v13}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    const/high16 v14, 0x41000000    # 8.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v0, v13}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v0, v14}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 654
    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Lru/stalker/anomaly/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 655
    const-string v3, "\u041e\u0422\u0420\u042f\u0414"

    invoke-direct {v0, v3}, Lru/stalker/anomaly/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 656
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/anomaly/MpLobby;->partyList:Landroid/widget/LinearLayout;

    .line 657
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 658
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->partyList:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 659
    iget-object v1, v0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v5, 0x43560000    # 214.0f

    const/high16 v6, 0x43500000    # 208.0f

    const/high16 v3, 0x41d00000    # 26.0f

    const/high16 v4, 0x42840000    # 66.0f

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 661
    new-instance v1, Lru/stalker/anomaly/MpLobby$Radar;

    iget-object v2, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/anomaly/MpLobby$Radar;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lru/stalker/anomaly/MpLobby;->radar:Lru/stalker/anomaly/MpLobby$Radar;

    .line 662
    iget-object v15, v0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v19, 0x436c0000    # 236.0f

    const/high16 v20, 0x436c0000    # 236.0f

    const/high16 v17, 0x438d0000    # 282.0f

    const/high16 v18, 0x42280000    # 42.0f

    move-object/from16 v16, v1

    invoke-static/range {v15 .. v20}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 663
    iget-object v5, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v8, -0x17110e

    const v10, 0x3d23d70a    # 0.04f

    const-string v6, "\u041f\u041e\u0418\u0421\u041a \u0411\u041e\u042f"

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/MpLobby;->searchTitle:Landroid/widget/TextView;

    const/16 v2, 0x11

    .line 664
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 665
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lru/stalker/anomaly/MpLobby;->searchTitle:Landroid/widget/TextView;

    const/high16 v7, 0x433c0000    # 188.0f

    const/high16 v8, 0x41d00000    # 26.0f

    const/high16 v5, 0x43990000    # 306.0f

    const/high16 v6, 0x430c0000    # 140.0f

    invoke-static/range {v3 .. v8}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 666
    iget-object v5, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const/16 v8, -0x4076

    const-string v6, "00:00"

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-static/range {v5 .. v10}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/MpLobby;->searchTime:Landroid/widget/TextView;

    .line 667
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 668
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    iget-object v4, v0, Lru/stalker/anomaly/MpLobby;->searchTime:Landroid/widget/TextView;

    const/high16 v7, 0x430c0000    # 140.0f

    const/high16 v8, 0x41f00000    # 30.0f

    const/high16 v5, 0x43a50000    # 330.0f

    const/high16 v6, 0x43280000    # 168.0f

    invoke-static/range {v3 .. v8}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 670
    new-instance v1, Lru/stalker/anomaly/MpLobby$Panel;

    iget-object v2, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/anomaly/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 671
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 672
    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 673
    invoke-direct {v0, v13}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    invoke-direct {v0, v14}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v0, v13}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v0, v14}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 674
    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Lru/stalker/anomaly/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 675
    const-string v3, "\u0420\u0415\u0416\u0418\u041c\u042b"

    invoke-direct {v0, v3}, Lru/stalker/anomaly/MpLobby;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 676
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->prefs:Landroid/content/SharedPreferences;

    const-string v4, "mp_checked"

    invoke-interface {v3, v4, v11}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 677
    sget-object v4, Lru/stalker/anomaly/GameFiles;->MP_TYPES:[[Ljava/lang/String;

    array-length v5, v4

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    const/4 v8, -0x1

    if-ge v7, v5, :cond_1

    aget-object v9, v4, v7

    .line 678
    new-instance v10, Lru/stalker/anomaly/MpLobby$CheckRow;

    iget-object v12, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    aget-object v13, v9, v6

    invoke-static {v13}, Lru/stalker/anomaly/MpLobby;->shortName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v10, v12, v13, v15}, Lru/stalker/anomaly/MpLobby$CheckRow;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    if-nez v3, :cond_0

    .line 679
    aget-object v9, v9, v6

    iget-object v12, v0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-virtual {v9, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    goto :goto_1

    :cond_0
    aget-object v9, v9, v6

    invoke-interface {v3, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    :goto_1
    iput-boolean v9, v10, Lru/stalker/anomaly/MpLobby$CheckRow;->on:Z

    .line 680
    new-instance v9, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda21;

    invoke-direct {v9, v0, v10}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda21;-><init>(Lru/stalker/anomaly/MpLobby;Lru/stalker/anomaly/MpLobby$CheckRow;)V

    invoke-virtual {v10, v9}, Lru/stalker/anomaly/MpLobby$CheckRow;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 686
    iget-object v9, v0, Lru/stalker/anomaly/MpLobby;->checks:Ljava/util/List;

    invoke-interface {v9, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 687
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x41f00000    # 30.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v12

    invoke-direct {v9, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 689
    :cond_1
    iget-object v15, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    sget-object v19, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v20, 0x3d75c28f    # 0.06f

    const-string v16, "\u0421\u0415\u0420\u0412\u0415\u0420: \u041f\u0415\u0422\u0415\u0420\u0411\u0423\u0420\u0413"

    const/high16 v17, 0x41200000    # 10.0f

    const v18, -0xb3269c

    invoke-static/range {v15 .. v20}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/MpLobby;->serverText:Landroid/widget/TextView;

    .line 690
    new-instance v4, Lru/stalker/anomaly/MpLobby$IconDrawable;

    iget-object v5, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v6, -0xb3269c

    const/high16 v7, 0x41600000    # 14.0f

    const/16 v9, 0xb

    invoke-direct {v4, v5, v9, v6, v7}, Lru/stalker/anomaly/MpLobby$IconDrawable;-><init>(Landroid/content/Context;IIF)V

    invoke-virtual {v3, v4, v11, v11, v11}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 691
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->serverText:Landroid/widget/TextView;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 692
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 693
    invoke-direct {v0, v14}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 694
    iget-object v4, v0, Lru/stalker/anomaly/MpLobby;->serverText:Landroid/widget/TextView;

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 695
    iget-object v15, v0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v19, 0x43560000    # 214.0f

    const/high16 v20, 0x43440000    # 196.0f

    const/high16 v17, 0x440c0000    # 560.0f

    const/high16 v18, 0x42980000    # 76.0f

    move-object/from16 v16, v1

    invoke-static/range {v15 .. v20}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 697
    new-instance v3, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v1, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v2, 0x7f01007e

    const-string v4, "\u041e\u0422\u041c\u0415\u041d\u0410"

    invoke-direct {v3, v1, v2, v4}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 698
    iput v1, v3, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    .line 699
    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda22;

    invoke-direct {v1, v0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda22;-><init>(Lru/stalker/anomaly/MpLobby;)V

    invoke-virtual {v3, v1}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 700
    iget-object v2, v0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    const/high16 v6, 0x43500000    # 208.0f

    const/high16 v7, 0x42580000    # 54.0f

    const/high16 v4, 0x43940000    # 296.0f

    const/high16 v5, 0x43960000    # 300.0f

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    return-void
.end method

.method private buildTab(I)V
    .locals 14

    .line 415
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 416
    new-instance v2, Lru/stalker/anomaly/MpLobby$Panel;

    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 417
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 418
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 419
    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v5

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v1

    invoke-direct {p0, v4}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 420
    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lru/stalker/anomaly/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 421
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    const v5, 0x44138000    # 590.0f

    const/high16 v6, 0x43960000    # 300.0f

    const/high16 v3, 0x43440000    # 196.0f

    const/high16 v4, 0x42500000    # 52.0f

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 422
    iget-object v8, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    sget-object v1, Lru/stalker/anomaly/MpLobby;->TAB_NAMES:[Ljava/lang/String;

    aget-object v1, v1, p1

    sget-object v2, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    sget-object v12, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v13, 0x3df5c28f    # 0.12f

    const/high16 v10, 0x41900000    # 18.0f

    const v11, -0x17110e

    invoke-static/range {v8 .. v13}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    .line 423
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 424
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 425
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 426
    new-instance v2, Landroid/widget/ScrollView;

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 427
    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 428
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 429
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 430
    invoke-direct {p0, v3}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 431
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    .line 433
    const-string p1, "\u0427\u0442\u043e\u0431\u044b \u0441\u0440\u0430\u0436\u0430\u0442\u044c\u0441\u044f \u0432 \u0441\u0435\u0442\u0438, \u0437\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u2014 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u043e\u0431\u0449\u0438\u0439 \u0441 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u043c\u0438\u00bb: \u043d\u0438\u043a, \u043f\u043e\u0440\u0442\u0440\u0435\u0442 \u0438 \u0443\u0440\u043e\u0432\u0435\u043d\u044c."

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 434
    new-instance p1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda12;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/MpLobby;)V

    const-string v0, "\u0421\u041e\u0417\u0414\u0410\u0422\u042c \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    invoke-direct {p0, v0, p1}, Lru/stalker/anomaly/MpLobby;->action(Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_0
    if-eq p1, v7, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    return-void

    .line 441
    :cond_1
    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->buildFriends(Landroid/widget/LinearLayout;)V

    return-void

    .line 440
    :cond_2
    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->buildGear(Landroid/widget/LinearLayout;)V

    return-void

    .line 439
    :cond_3
    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->buildTop(Landroid/widget/LinearLayout;)V

    return-void

    .line 438
    :cond_4
    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->buildCustom(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method private buildTop(Landroid/widget/LinearLayout;)V
    .locals 2

    .line 464
    const-string v0, "\u041b\u0443\u0447\u0448\u0438\u0435 \u0431\u043e\u0439\u0446\u044b \u2014 \u043f\u043e \u0447\u0438\u0441\u043b\u0443 \u0443\u0431\u0438\u0442\u044b\u0445 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432 \u0432\u043e \u0432\u0441\u0435\u0445 \u0438\u0433\u0440\u0430\u0445."

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 465
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda19;-><init>(Lru/stalker/anomaly/MpLobby;Landroid/widget/LinearLayout;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private cancelSearch(Z)V
    .locals 4

    .line 912
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->searchRoom:Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 913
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

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 914
    const-string v1, "\u043e\u0442\u043c\u0435\u043d\u0430 \u043f\u043e\u0438\u0441\u043a\u0430"

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->flushLog(Ljava/lang/String;)V

    .line 915
    iget v1, p0, Lru/stalker/anomaly/MpLobby;->searchSeq:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lru/stalker/anomaly/MpLobby;->searchSeq:I

    .line 916
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->stopSearchUi()V

    if-eqz v0, :cond_1

    .line 917
    const-string v1, "leave"

    const-string v2, "room"

    const-string v3, "action"

    filled-new-array {v3, v1, v2, v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda15;

    invoke-direct {v1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda15;-><init>()V

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/anomaly/MpLobby$Done;)V

    :cond_1
    const/4 v0, 0x0

    .line 918
    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->searchRoom:Ljava/lang/String;

    if-eqz p1, :cond_2

    .line 919
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->show(Landroid/widget/FrameLayout;)V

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

    .line 712
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    .line 713
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->checks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/MpLobby$CheckRow;

    iget-boolean v3, v2, Lru/stalker/anomaly/MpLobby$CheckRow;->on:Z

    if-eqz v3, :cond_0

    iget-object v2, v2, Lru/stalker/anomaly/MpLobby$CheckRow;->type:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private createAndStart(Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 11

    .line 845
    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->have(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    const-string v0, " (\u043a\u0430\u0440\u0442\u0443 \u043d\u0443\u0436\u043d\u043e \u0441\u043a\u0430\u0447\u0430\u0442\u044c)"

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0441\u0431\u043e\u0440 \u0431\u043e\u044f "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 846
    invoke-static {p3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v3, "action"

    const-string v4, "create"

    const-string v5, "open"

    const-string v7, "mode"

    const-string v9, "proto"

    filled-new-array/range {v3 .. v10}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;

    move-object v2, p0

    move-object v4, p1

    move-object v5, p2

    move v6, p3

    move v3, p4

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda18;-><init>(Lru/stalker/anomaly/MpLobby;ILjava/lang/String;Ljava/lang/String;Z)V

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/anomaly/MpLobby$Done;)V

    return-void
.end method

.method private downloadThen(Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 909
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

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

    .line 780
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda17;-><init>(Lru/stalker/anomaly/MpLobby;ILjava/util/Set;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static fit(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 4

    const/4 v0, 0x1

    .line 1132
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1133
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1134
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

    .line 1135
    invoke-virtual {p0, v2, v1, v0, v3}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    return-object p0
.end method

.method private flushLog(Ljava/lang/String;)V
    .locals 14

    .line 938
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    return-void

    .line 940
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->log:Ljava/lang/StringBuilder;

    monitor-enter v1

    .line 941
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v0

    if-nez v0, :cond_1

    monitor-exit v1

    return-void

    .line 942
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    .line 943
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->log:Ljava/lang/StringBuilder;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    .line 944
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 945
    new-instance v11, Lorg/json/JSONObject;

    invoke-direct {v11}, Lorg/json/JSONObject;-><init>()V

    .line 947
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

    .line 948
    const-string v0, "android"

    sget-object v1, Landroid/os/Build$VERSION;->RELEASE:Ljava/lang/String;

    invoke-virtual {v11, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 949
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

    .line 951
    :catch_0
    const-string v0, ""

    .line 952
    :try_start_2
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v1

    iget-object v0, v1, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :catch_1
    move-object v9, v0

    .line 953
    const-string v2, "session"

    iget-object v3, p0, Lru/stalker/anomaly/MpLobby;->session:Ljava/lang/String;

    const-string v4, "seq"

    iget v0, p0, Lru/stalker/anomaly/MpLobby;->logSeq:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lru/stalker/anomaly/MpLobby;->logSeq:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "reason"

    const-string v8, "launcher"

    const-string v10, "device"

    const-string v12, "events"

    move-object v7, p1

    filled-new-array/range {v2 .. v13}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 954
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda13;

    invoke-direct {v1, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda13;-><init>(Lorg/json/JSONObject;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :catchall_0
    move-exception v0

    move-object p1, v0

    .line 944
    :try_start_3
    monitor-exit v1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private have(Ljava/lang/String;)Z
    .locals 1

    .line 329
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->host:Lru/stalker/anomaly/MpLobby$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/GameFiles;->dmMapExists(Ljava/io/File;Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method private header(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 6

    .line 1017
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    sget-object v4, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3dcccccd    # 0.1f

    const/high16 v2, 0x41800000    # 16.0f

    const v3, -0x17110e

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p1

    .line 1018
    new-instance v0, Lru/stalker/anomaly/MpLobby$Bar;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/anomaly/MpLobby$Bar;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawablesRelativeWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x40c00000    # 6.0f

    .line 1019
    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    const/high16 v0, 0x40800000    # 4.0f

    .line 1020
    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private joinAndStart(Lorg/json/JSONObject;I)V
    .locals 5

    .line 830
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

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 831
    const-string v1, "room"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "action"

    const-string v2, "join"

    filled-new-array {v0, v2, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    new-instance v0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p2}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda14;-><init>(Lru/stalker/anomaly/MpLobby;I)V

    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/anomaly/MpLobby$Done;)V

    return-void
.end method

.method static synthetic lambda$cancelSearch$40(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$flushLog$41(Lorg/json/JSONObject;)V
    .locals 1

    .line 955
    :try_start_0
    const-string v0, "mp-log"

    invoke-static {v0, p0}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static synthetic lambda$launchMine$37(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 0

    return-void
.end method

.method static synthetic lambda$post$42(Lru/stalker/anomaly/MpLobby$Done;Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 0

    .line 966
    invoke-interface {p0, p1}, Lru/stalker/anomaly/MpLobby$Done;->done(Lru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method

.method private launchMine(I)V
    .locals 2

    .line 866
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda23;-><init>(Lru/stalker/anomaly/MpLobby;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method static level(Lorg/json/JSONObject;)I
    .locals 2

    .line 1107
    const-string v0, "level"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_0

    return v0

    .line 1108
    :cond_0
    const-string v0, "xp"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    invoke-static {v0, v1}, Lru/stalker/anomaly/MpLobby;->levelOf(J)I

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

    .line 1116
    invoke-static {v1}, Lru/stalker/anomaly/MpLobby;->levelStart(I)J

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

    .line 1112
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

.method private log(Ljava/lang/String;)V
    .locals 5

    .line 930
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->log:Ljava/lang/StringBuilder;

    monitor-enter v0

    .line 931
    :try_start_0
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->log:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const v2, 0xea60

    if-ge v1, v2, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->log:Ljava/lang/StringBuilder;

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

    .line 932
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 p1, 0xa

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 933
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

    .line 332
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->maps(Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    .line 333
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->prefs:Landroid/content/SharedPreferences;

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

    .line 334
    invoke-interface {v0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object p1

    .line 335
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

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->have(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    return-object v1

    .line 336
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

.method private static mapOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 316
    invoke-static {p0}, Lru/stalker/anomaly/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 317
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

    .line 326
    invoke-static {p1}, Lru/stalker/anomaly/GameFiles;->mpMapsAll(Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method private static match()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 1146
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private measurePing()V
    .locals 2

    .line 256
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda25;-><init>(Lru/stalker/anomaly/MpLobby;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private memberRow(Lorg/json/JSONObject;Z)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1073
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 1074
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 1075
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x40c00000    # 6.0f

    .line 1076
    invoke-direct {v0, v4}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v7

    invoke-virtual {v2, v5, v3, v7, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1077
    invoke-direct {v0}, Lru/stalker/anomaly/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1078
    new-instance v5, Lru/stalker/anomaly/MpLobby$Portrait;

    iget-object v7, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Lru/stalker/anomaly/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    .line 1079
    iget-object v7, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const-string v8, "portrait"

    const/4 v9, 0x1

    invoke-virtual {v1, v8, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    invoke-static {v7, v8}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v5, v7, v3}, Lru/stalker/anomaly/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 1080
    iput-boolean v9, v5, Lru/stalker/anomaly/MpLobby$Portrait;->online:Z

    .line 1081
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42100000    # 36.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v10

    invoke-direct {v0, v8}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v8

    invoke-direct {v7, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1082
    invoke-direct {v0, v6}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1083
    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1084
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1085
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1086
    iget-object v10, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const-string v6, "nick"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v7, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    sget-object v14, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v15, 0x3d23d70a    # 0.04f

    const/high16 v12, 0x41500000    # 13.0f

    const v13, -0x17110e

    invoke-static/range {v10 .. v15}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1087
    iget-object v12, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v1}, Lru/stalker/anomaly/MpLobby;->level(Lorg/json/JSONObject;)I

    move-result v1

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0423\u0420. "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const v15, -0x655852

    const v17, 0x3d75c28f    # 0.06f

    move-object/from16 v16, v14

    const/high16 v14, 0x41180000    # 9.5f

    invoke-static/range {v12 .. v17}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1088
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p2, :cond_0

    .line 1089
    new-instance v1, Lru/stalker/anomaly/MpLobby$4;

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v0, v3}, Lru/stalker/anomaly/MpLobby$4;-><init>(Lru/stalker/anomaly/MpLobby;Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41b00000    # 22.0f

    .line 1092
    invoke-direct {v0, v5}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v6

    invoke-direct {v0, v5}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v5

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1089
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1093
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42300000    # 44.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    const/4 v5, -0x1

    invoke-direct {v1, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1094
    invoke-direct {v0, v4}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1095
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private modeArt(Ljava/lang/String;)I
    .locals 2

    .line 340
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

    const p1, 0x7f010001

    return p1

    :pswitch_0
    const p1, 0x7f010003

    return p1

    :pswitch_1
    const p1, 0x7f010002

    return p1

    :pswitch_2
    const p1, 0x7f010083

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

    .line 1003
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    sget-object v4, Lru/stalker/anomaly/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v5, 0x3ca3d70a    # 0.02f

    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x655852

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40800000    # 4.0f

    .line 1004
    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private personRow(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 12

    .line 1049
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1050
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1051
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 1052
    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v4

    invoke-virtual {v0, v2, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1053
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p2, :cond_1

    .line 1054
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 1055
    iget-object v4, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const-string v2, "\u25cf"

    invoke-virtual {p2, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    const v2, -0xb3269c

    goto :goto_0

    :cond_0
    const/16 v2, -0x4076

    :goto_0
    move v7, v2

    sget-object v8, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v9, 0x3d23d70a    # 0.04f

    const/high16 v6, 0x41300000    # 11.0f

    move-object v5, p2

    invoke-static/range {v4 .. v9}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p2

    const/high16 v2, 0x42380000    # 46.0f

    .line 1056
    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v2

    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1057
    invoke-virtual {v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1059
    :cond_1
    new-instance p2, Lru/stalker/anomaly/MpLobby$Portrait;

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {p2, v2}, Lru/stalker/anomaly/MpLobby$Portrait;-><init>(Landroid/content/Context;)V

    .line 1060
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const-string v4, "portrait"

    const/4 v5, 0x1

    invoke-virtual {p1, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    invoke-static {v2, v4}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {p2, v2, v1}, Lru/stalker/anomaly/MpLobby$Portrait;->set(Landroid/graphics/Bitmap;Z)V

    .line 1061
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42000000    # 32.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v5

    invoke-direct {p0, v4}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v4

    invoke-direct {v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1062
    invoke-direct {p0, v3}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1063
    invoke-virtual {v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1064
    iget-object v4, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const-string p2, "nick"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v8, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v9, 0x3d23d70a    # 0.04f

    const/high16 v6, 0x41500000    # 13.0f

    const v7, -0x17110e

    invoke-static/range {v4 .. v9}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1065
    iget-object v6, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v9, -0x655852

    const v11, 0x3d75c28f    # 0.06f

    move-object v10, v8

    const/high16 v8, 0x41300000    # 11.0f

    move-object v7, p3

    invoke-static/range {v6 .. v11}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1066
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42280000    # 42.0f

    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result p2

    const/4 p3, -0x1

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x40a00000    # 5.0f

    .line 1067
    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1068
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private pickMap()V
    .locals 17

    move-object/from16 v0, p0

    .line 593
    iget-object v1, v0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-direct {v0, v1}, Lru/stalker/anomaly/MpLobby;->maps(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    .line 594
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v3, -0x50000000

    .line 595
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v3, 0x1

    .line 596
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 597
    new-instance v4, Lru/stalker/anomaly/MpLobby$Panel;

    iget-object v5, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Lru/stalker/anomaly/MpLobby$Panel;-><init>(Landroid/content/Context;)V

    .line 598
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 599
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41800000    # 16.0f

    .line 600
    invoke-direct {v0, v6}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v7

    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v9

    invoke-direct {v0, v6}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v6

    invoke-direct {v0, v8}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v8

    invoke-virtual {v5, v7, v9, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 601
    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lru/stalker/anomaly/MpLobby$Panel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 602
    iget-object v7, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    iget-object v6, v0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-static {v6}, Lru/stalker/anomaly/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u041a\u0410\u0420\u0422\u0410 \u00b7 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v11, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v12, 0x3df5c28f    # 0.12f

    const/high16 v9, 0x41800000    # 16.0f

    const v10, -0x17110e

    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 603
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 604
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 605
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v7, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v3, v7}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 606
    invoke-virtual {v3, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 607
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 608
    invoke-direct {v0, v11}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 609
    invoke-virtual {v5, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 610
    iget-object v3, v0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    move v7, v9

    .line 612
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v11

    if-ge v7, v11, :cond_3

    .line 613
    rem-int/lit8 v11, v7, 0x3

    const/high16 v12, 0x40c00000    # 6.0f

    if-nez v11, :cond_0

    .line 614
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v5, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 615
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 616
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42180000    # 38.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v13

    invoke-direct {v11, v8, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 617
    invoke-direct {v0, v12}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v13

    iput v13, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 618
    invoke-virtual {v6, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 620
    :cond_0
    invoke-interface {v1, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    .line 621
    invoke-direct {v0, v11}, Lru/stalker/anomaly/MpLobby;->have(Ljava/lang/String;)Z

    move-result v13

    .line 622
    new-instance v14, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v15, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-virtual {v11, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_1

    const v16, 0x7f010082

    goto :goto_1

    :cond_1
    const v16, 0x7f010085

    :goto_1
    move/from16 v12, v16

    if-eqz v13, :cond_2

    .line 623
    const-string v13, ""

    goto :goto_2

    :cond_2
    const-string v13, "\u2193 "

    :goto_2
    invoke-static {v11}, Lru/stalker/anomaly/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    sget-object v9, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v14, v15, v12, v8}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v8, 0x41300000    # 11.0f

    .line 624
    iput v8, v14, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    .line 625
    new-instance v8, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda9;

    invoke-direct {v8, v0, v11, v2}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/MpLobby;Ljava/lang/String;Landroid/widget/FrameLayout;)V

    invoke-virtual {v14, v8}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 630
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v11, 0x0

    invoke-direct {v8, v11, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 631
    invoke-direct {v0, v12}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 632
    invoke-virtual {v5, v14, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    move v8, v9

    move v9, v11

    goto/16 :goto_0

    .line 634
    :cond_3
    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda10;

    invoke-direct {v1, v0, v2}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/MpLobby;Landroid/widget/FrameLayout;)V

    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 635
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x440c0000    # 560.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    const/high16 v5, 0x43a00000    # 320.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v5

    const/16 v6, 0x11

    invoke-direct {v1, v3, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 636
    iget-object v1, v0, Lru/stalker/anomaly/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/anomaly/MpLobby;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static players(I)Ljava/lang/String;
    .locals 3

    .line 1379
    rem-int/lit8 v0, p0, 0x64

    rem-int/lit8 p0, p0, 0xa

    const/16 v1, 0xb

    .line 1380
    const-string v2, "\u0418\u0413\u0420\u041e\u041a\u041e\u0412"

    if-lt v0, v1, :cond_0

    const/16 v1, 0xe

    if-gt v0, v1, :cond_0

    return-object v2

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    .line 1381
    const-string p0, "\u0418\u0413\u0420\u041e\u041a"

    return-object p0

    :cond_1
    const/4 v0, 0x2

    if-lt p0, v0, :cond_2

    const/4 v0, 0x4

    if-gt p0, v0, :cond_2

    .line 1382
    const-string p0, "\u0418\u0413\u0420\u041e\u041a\u0410"

    return-object p0

    :cond_2
    return-object v2
.end method

.method private playersIn(Ljava/lang/String;)I
    .locals 7

    .line 303
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->coop:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 304
    :cond_0
    const-string v2, "open"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move v2, v1

    .line 305
    :goto_0
    const-string v3, "size"

    const-string v4, "mode"

    const/4 v5, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v1, v6, :cond_2

    .line 306
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz v6, :cond_1

    .line 307
    invoke-virtual {v6, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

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

    .line 309
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->coop:Lorg/json/JSONObject;

    const-string v1, "mine"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 310
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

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

.method private post(Lorg/json/JSONObject;Lru/stalker/anomaly/MpLobby$Done;)V
    .locals 2

    .line 962
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda34;-><init>(Lru/stalker/anomaly/MpLobby;Lorg/json/JSONObject;Lru/stalker/anomaly/MpLobby$Done;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private px(F)I
    .locals 1

    .line 1120
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/anomaly/CsHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private randomMap(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 822
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 823
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->maps(Ljava/lang/String;)Ljava/util/List;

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

    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->have(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 824
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 825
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

.method private ready()Z
    .locals 1

    .line 763
    const-string v0, "\u0421\u0435\u0442\u0435\u0432\u044b\u0435 \u0431\u043e\u0438 \u0432 Anomaly \u0441\u043a\u043e\u0440\u043e: \u0433\u043e\u0442\u043e\u0432\u0438\u043c \u043a\u0430\u0440\u0442\u044b \u0438 \u043f\u0440\u0430\u0432\u0438\u043b\u0430 \u043f\u043e\u0434 \u043c\u043e\u0434. \u0423\u0436\u0435 \u0441\u0435\u0439\u0447\u0430\u0441 \u2014 \u0432 \u00ab\u0417\u043e\u0432\u0435\u00bb, \u00ab\u0422\u0435\u043d\u0438\u00bb \u0438 \u00ab\u041d\u0435\u0431\u0435\u00bb"

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->say(Ljava/lang/String;)V

    const/4 v0, 0x0

    return v0
.end method

.method private refresh()V
    .locals 2

    .line 222
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda38;-><init>(Lru/stalker/anomaly/MpLobby;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private roomRow(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    .line 1025
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 1026
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 1027
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 1028
    invoke-direct {v0, v3}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v6

    invoke-virtual {v1, v4, v2, v6, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1029
    invoke-direct {v0}, Lru/stalker/anomaly/MpLobby;->rowBg()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1030
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x1

    .line 1031
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1032
    iget-object v7, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    sget-object v6, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    move-object/from16 v8, p1

    invoke-virtual {v8, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    sget-object v8, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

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

    sget-object v11, Lru/stalker/anomaly/MpLobby;->COND:Landroid/graphics/Typeface;

    const v12, 0x3d23d70a    # 0.04f

    const/high16 v9, 0x41480000    # 12.5f

    const v10, -0x17110e

    invoke-static/range {v7 .. v12}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1033
    iget-object v12, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u041a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v7, p3

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    sget-object v16, Lru/stalker/anomaly/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v17, 0x3ca3d70a    # 0.02f

    const/high16 v14, 0x41200000    # 10.0f

    const v15, -0x655852

    invoke-static/range {v12 .. v17}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1034
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1035
    iget-object v9, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v12, -0x17110e

    const v14, 0x3d23d70a    # 0.04f

    move-object v13, v11

    const/high16 v11, 0x41400000    # 12.0f

    move-object/from16 v10, p4

    invoke-static/range {v9 .. v14}, Lru/stalker/anomaly/CsHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1036
    new-instance v2, Lru/stalker/anomaly/MpLobby$Plate;

    iget-object v4, v0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    const v6, 0x7f010085

    const-string v7, "\u0412\u041e\u0419\u0422\u0418"

    invoke-direct {v2, v4, v6, v7}, Lru/stalker/anomaly/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v4, 0x41300000    # 11.0f

    .line 1037
    iput v4, v2, Lru/stalker/anomaly/MpLobby$Plate;->textSp:F

    move-object/from16 v4, p5

    .line 1038
    invoke-virtual {v2, v4}, Lru/stalker/anomaly/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1039
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42b00000    # 88.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v6

    const/high16 v7, 0x41f00000    # 30.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1040
    invoke-direct {v0, v3}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    iput v3, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1041
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1042
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42380000    # 46.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1043
    invoke-direct {v0, v5}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1044
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private rowBg()Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 1100
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, -0x33e9ebec

    const v3, -0x66f1f2f3

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1102
    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->px(F)I

    move-result v1

    const v2, 0x33ffffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private savePortrait(I)V
    .locals 10

    .line 508
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    return-void

    .line 509
    :cond_0
    const-string v1, "nick"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    const-string v1, "bio"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    const-string v1, "faction"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "portrait"

    .line 510
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const-string v2, "nick"

    const-string v4, "bio"

    const-string v6, "faction"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/Object;

    move-result-object p1

    .line 509
    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 511
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda27;-><init>(Lru/stalker/anomaly/MpLobby;Lorg/json/JSONObject;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private say(Ljava/lang/String;)V
    .locals 3

    .line 989
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->toast:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 990
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->toast:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 991
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->toast:Landroid/widget/TextView;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 992
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->hideToast:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 993
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->hideToast:Ljava/lang/Runnable;

    const-wide/16 v1, 0xbb8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private screen()Landroid/widget/FrameLayout;
    .locals 2

    .line 982
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 983
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    const/16 v1, 0x8

    .line 984
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-object v0
.end method

.method private selectTab(I)V
    .locals 4

    .line 396
    iput p1, p0, Lru/stalker/anomaly/MpLobby;->tab:I

    const/4 v0, 0x0

    move v1, v0

    .line 397
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->menu:[Lru/stalker/anomaly/MpLobby$Plate;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    .line 398
    aget-object v2, v2, v1

    if-ne v1, p1, :cond_0

    const v3, 0x7f010082

    goto :goto_1

    :cond_0
    const v3, 0x7f010081

    :goto_1
    invoke-virtual {v2, v3}, Lru/stalker/anomaly/MpLobby$Plate;->setImage(I)V

    .line 399
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->menu:[Lru/stalker/anomaly/MpLobby$Plate;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Lru/stalker/anomaly/MpLobby$Plate;->invalidate()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    const/16 v1, 0x8

    if-nez p1, :cond_2

    .line 402
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 403
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->fightRight:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 404
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->bg:Landroid/widget/ImageView;

    const v0, 0x7f01007d

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    .line 407
    :cond_2
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->fightRight:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 408
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->tabBody:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 409
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->buildTab(I)V

    return-void
.end method

.method private setType(Ljava/lang/String;)V
    .locals 2

    .line 586
    iput-object p1, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    .line 587
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "mp_type"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 588
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->bindData()V

    return-void
.end method

.method static shade(IFI)I
    .locals 1

    shl-int/lit8 p2, p2, 0x18

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    int-to-float v0, v0

    mul-float/2addr v0, p1

    .line 1127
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

    .line 704
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    const-string v0, "ah"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "cta"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 707
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->mpTypeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lru/stalker/anomaly/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 706
    :cond_0
    const-string p0, "\u0417\u0410\u0425\u0412\u0410\u0422"

    return-object p0

    .line 705
    :cond_1
    const-string p0, "\u041e\u0425\u041e\u0422\u0410"

    return-object p0
.end method

.method private show(Landroid/widget/FrameLayout;)V
    .locals 7

    .line 973
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->modes:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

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

    .line 974
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->top:Lru/stalker/anomaly/MpLobby$TopBar;

    invoke-virtual {v0}, Lru/stalker/anomaly/MpLobby$TopBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->top:Lru/stalker/anomaly/MpLobby$TopBar;

    invoke-virtual {v0}, Lru/stalker/anomaly/MpLobby$TopBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->top:Lru/stalker/anomaly/MpLobby$TopBar;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 975
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    if-eq p1, v0, :cond_3

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->top:Lru/stalker/anomaly/MpLobby$TopBar;

    const/high16 v5, 0x44480000    # 800.0f

    const/high16 v6, 0x42300000    # 44.0f

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/CsHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    goto :goto_2

    :cond_3
    move-object v1, p1

    .line 976
    :goto_2
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->bg:Landroid/widget/ImageView;

    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    if-ne v1, v0, :cond_4

    iget v0, p0, Lru/stalker/anomaly/MpLobby;->tab:I

    if-nez v0, :cond_4

    const v0, 0x7f01007d

    goto :goto_3

    :cond_4
    const v0, 0x7f010001

    :goto_3
    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 p1, 0x0

    .line 977
    invoke-virtual {v1, p1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 978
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

.method static shrink(Landroid/graphics/Paint;Ljava/lang/String;F)V
    .locals 1

    .line 1141
    invoke-virtual {p0, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p1

    cmpl-float v0, p1, p2

    if-lez v0, :cond_0

    const/4 v0, 0x0

    cmpl-float v0, p2, v0

    if-lez v0, :cond_0

    .line 1142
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

    .line 742
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->ready()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 743
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->checks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MpLobby$CheckRow;

    iget-object v2, v1, Lru/stalker/anomaly/MpLobby$CheckRow;->type:Ljava/lang/String;

    invoke-interface {p1, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, v1, Lru/stalker/anomaly/MpLobby$CheckRow;->on:Z

    invoke-virtual {v1}, Lru/stalker/anomaly/MpLobby$CheckRow;->invalidate()V

    goto :goto_0

    .line 744
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "mp_checked"

    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->checked()Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 745
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->checked()Ljava/util/Set;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0431\u044b\u0441\u0442\u0440\u044b\u0439 \u043f\u043e\u0438\u0441\u043a: \u0440\u0435\u0436\u0438\u043c\u044b "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 746
    const-string p1, "\u041f\u041e\u0418\u0421\u041a \u0411\u041e\u042f"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->beginSearchUi(Ljava/lang/String;)I

    move-result p1

    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method private stopSearchUi()V
    .locals 2

    const/4 v0, 0x0

    .line 923
    iput-boolean v0, p0, Lru/stalker/anomaly/MpLobby;->searching:Z

    .line 924
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->radar:Lru/stalker/anomaly/MpLobby$Radar;

    iput-boolean v0, v1, Lru/stalker/anomaly/MpLobby$Radar;->spin:Z

    .line 925
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->clock:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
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

    .line 321
    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    :goto_0
    if-lez v0, :cond_1

    add-int/lit8 v1, v0, 0x1

    .line 322
    const-string v2, "mp_"

    invoke-virtual {p0, v2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;I)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method back()Z
    .locals 3

    .line 207
    iget-boolean v0, p0, Lru/stalker/anomaly/MpLobby;->searching:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->cancelSearch(Z)V

    return v1

    .line 208
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->modes:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->search:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 209
    :cond_1
    iget v0, p0, Lru/stalker/anomaly/MpLobby;->tab:I

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->selectTab(I)V

    return v1

    :cond_2
    return v2

    .line 208
    :cond_3
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return v1
.end method

.method synthetic lambda$bindParty$27$ru-stalker-anomaly-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 732
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->host:Lru/stalker/anomaly/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/MpLobby$Host;->openSocial()V

    return-void
.end method

.method synthetic lambda$buildCustom$11$ru-stalker-anomaly-MpLobby(Landroid/view/View;)V
    .locals 3

    .line 448
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->ready()Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u0421\u041e\u0411\u0418\u0420\u0410\u042e \u0411\u041e\u0419"

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->beginSearchUi(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    invoke-direct {p0, p1, v0, v2, v1}, Lru/stalker/anomaly/MpLobby;->createAndStart(Ljava/lang/String;Ljava/lang/String;ZI)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildCustom$12$ru-stalker-anomaly-MpLobby(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 458
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->ready()Z

    move-result p2

    if-eqz p2, :cond_0

    const-string p2, "\u0412\u0425\u041e\u0416\u0423 \u0412 \u0411\u041e\u0419"

    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->beginSearchUi(Ljava/lang/String;)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/MpLobby;->joinAndStart(Lorg/json/JSONObject;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildFriends$18$ru-stalker-anomaly-MpLobby(Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V
    .locals 7

    .line 534
    iget v0, p0, Lru/stalker/anomaly/MpLobby;->tab:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    goto :goto_3

    :cond_0
    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-eqz p1, :cond_3

    .line 536
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 537
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 540
    const-string v3, "online"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const-string v3, "\u25cf \u0412 \u0421\u0415\u0422\u0418"

    goto :goto_1

    :cond_2
    const-string v3, ""

    :goto_1
    const-string v4, "level"

    const/4 v5, 0x1

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0423\u0420. "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v2, v3, v4}, Lru/stalker/anomaly/MpLobby;->personRow(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    if-nez p1, :cond_4

    .line 542
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c."

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_4
    if-nez v1, :cond_5

    .line 543
    const-string p1, "\u0414\u0440\u0443\u0437\u0435\u0439 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u2014 \u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0438\u0445 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb: \u043f\u043e\u0442\u043e\u043c \u0437\u043e\u0432\u0438\u0442\u0435 \u0432 \u0431\u043e\u0439 \u0438\u0437 \u00ab\u041f\u043e\u0438\u0441\u043a\u0430 \u0431\u043e\u044f\u00bb."

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5
    :goto_3
    return-void
.end method

.method synthetic lambda$buildFriends$19$ru-stalker-anomaly-MpLobby(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 0
    const-string v0, "friends?id="

    const/4 v1, 0x0

    .line 529
    :try_start_0
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0

    .line 530
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "friends"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 533
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda11;

    invoke-direct {v2, p0, v1, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda11;-><init>(Lru/stalker/anomaly/MpLobby;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$buildGear$15$ru-stalker-anomaly-MpLobby(ILandroid/view/View;)V
    .locals 0

    .line 500
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->savePortrait(I)V

    return-void
.end method

.method synthetic lambda$buildHub$5$ru-stalker-anomaly-MpLobby(ILandroid/view/View;)V
    .locals 0

    .line 360
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildHub$6$ru-stalker-anomaly-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 372
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->modes:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->show(Landroid/widget/FrameLayout;)V

    return-void
.end method

.method synthetic lambda$buildHub$7$ru-stalker-anomaly-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 375
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->pickMap()V

    return-void
.end method

.method synthetic lambda$buildHub$8$ru-stalker-anomaly-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 379
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->pickMap()V

    return-void
.end method

.method synthetic lambda$buildHub$9$ru-stalker-anomaly-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 385
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->startSearch(Ljava/util/Set;)V

    return-void
.end method

.method synthetic lambda$buildModes$20$ru-stalker-anomaly-MpLobby(Lru/stalker/anomaly/MpLobby$ModeCard;Landroid/view/View;)V
    .locals 1

    .line 558
    iget-object p2, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    iget-object v0, p1, Lru/stalker/anomaly/MpLobby$ModeCard;->type:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 559
    iget-object p1, p1, Lru/stalker/anomaly/MpLobby$ModeCard;->type:Ljava/lang/String;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->setType(Ljava/lang/String;)V

    if-eqz p2, :cond_0

    .line 560
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->show(Landroid/widget/FrameLayout;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildModes$21$ru-stalker-anomaly-MpLobby(ILandroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x2

    if-ne p1, p2, :cond_0

    .line 573
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->host:Lru/stalker/anomaly/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/MpLobby$Host;->openSocial()V

    return-void

    .line 574
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->show(Landroid/widget/FrameLayout;)V

    const/4 p1, 0x1

    .line 575
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$buildModes$22$ru-stalker-anomaly-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 581
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-static {p1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->startSearch(Ljava/util/Set;)V

    return-void
.end method

.method synthetic lambda$buildSearch$25$ru-stalker-anomaly-MpLobby(Lru/stalker/anomaly/MpLobby$CheckRow;Landroid/view/View;)V
    .locals 1

    .line 681
    iget-boolean p2, p1, Lru/stalker/anomaly/MpLobby$CheckRow;->on:Z

    const/4 v0, 0x1

    xor-int/2addr p2, v0

    iput-boolean p2, p1, Lru/stalker/anomaly/MpLobby$CheckRow;->on:Z

    .line 682
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->checked()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_0

    iput-boolean v0, p1, Lru/stalker/anomaly/MpLobby$CheckRow;->on:Z

    .line 683
    :cond_0
    invoke-virtual {p1}, Lru/stalker/anomaly/MpLobby$CheckRow;->invalidate()V

    .line 684
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "mp_checked"

    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method synthetic lambda$buildSearch$26$ru-stalker-anomaly-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 699
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->cancelSearch(Z)V

    return-void
.end method

.method synthetic lambda$buildTab$10$ru-stalker-anomaly-MpLobby(Landroid/view/View;)V
    .locals 0

    .line 434
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->host:Lru/stalker/anomaly/MpLobby$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/MpLobby$Host;->openSocial()V

    return-void
.end method

.method synthetic lambda$buildTop$13$ru-stalker-anomaly-MpLobby(Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V
    .locals 6

    .line 473
    iget v0, p0, Lru/stalker/anomaly/MpLobby;->tab:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_2

    .line 474
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_2

    const/16 v1, 0x32

    if-ge v0, v1, :cond_2

    .line 475
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "profile"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_1

    .line 477
    :cond_1
    const-string v3, "place"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "#"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "v"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " \u0423\u0411\u0418\u0422\u041e"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v2, v3, v1}, Lru/stalker/anomaly/MpLobby;->personRow(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    if-nez p1, :cond_3

    .line 479
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c."

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->note(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_3
    :goto_2
    return-void
.end method

.method synthetic lambda$buildTop$14$ru-stalker-anomaly-MpLobby(Landroid/widget/LinearLayout;)V
    .locals 4

    .line 0
    const-string v0, "top?by=ks&g=all&p=all&me="

    const/4 v1, 0x0

    .line 468
    :try_start_0
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0

    .line 469
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "list"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 472
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0, v1, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda26;-><init>(Lru/stalker/anomaly/MpLobby;Lorg/json/JSONArray;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$createAndStart$33$ru-stalker-anomaly-MpLobby(ILjava/lang/String;Ljava/lang/String;Z)V
    .locals 1

    .line 852
    iget-boolean v0, p0, Lru/stalker/anomaly/MpLobby;->searching:Z

    if-eqz v0, :cond_0

    iget v0, p0, Lru/stalker/anomaly/MpLobby;->searchSeq:I

    if-ne p1, v0, :cond_0

    invoke-direct {p0, p2, p3, p4, p1}, Lru/stalker/anomaly/MpLobby;->createAndStart(Ljava/lang/String;Ljava/lang/String;ZI)V

    :cond_0
    return-void
.end method

.method synthetic lambda$createAndStart$34$ru-stalker-anomaly-MpLobby(ILjava/lang/String;Ljava/lang/String;ZLru/stalker/anomaly/ShopApi$Reply;)V
    .locals 6

    .line 847
    iget-boolean v0, p0, Lru/stalker/anomaly/MpLobby;->searching:Z

    if-eqz v0, :cond_6

    iget v0, p0, Lru/stalker/anomaly/MpLobby;->searchSeq:I

    if-eq p1, v0, :cond_0

    goto/16 :goto_3

    :cond_0
    if-eqz p5, :cond_2

    .line 848
    invoke-virtual {p5}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 860
    :cond_1
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->launchMine(I)V

    return-void

    :cond_2
    :goto_0
    if-nez p5, :cond_3

    .line 849
    const-string v0, "\u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438"

    goto :goto_1

    :cond_3
    iget v0, p5, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    invoke-static {p5}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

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

    const-string v2, "\u0441\u0431\u043e\u0440: \u043e\u0442\u043a\u0430\u0437 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    if-eqz p5, :cond_4

    .line 851
    iget v0, p5, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 v1, 0x1ad

    if-ne v0, v1, :cond_4

    .line 852
    iget-object p5, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;

    move-object v1, p0

    move v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda20;-><init>(Lru/stalker/anomaly/MpLobby;ILjava/lang/String;Ljava/lang/String;Z)V

    const-wide/16 p1, 0x1388

    invoke-virtual {p5, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_4
    move-object v1, p0

    if-nez p5, :cond_5

    .line 855
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_2

    :cond_5
    invoke-static {p5}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_2
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->say(Ljava/lang/String;)V

    .line 856
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->stopSearchUi()V

    .line 857
    const-string p1, "\u043e\u0448\u0438\u0431\u043a\u0430 \u0441\u0431\u043e\u0440\u0430"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->flushLog(Ljava/lang/String;)V

    return-void

    :cond_6
    :goto_3
    move-object v1, p0

    return-void
.end method

.method synthetic lambda$findStep$28$ru-stalker-anomaly-MpLobby(ILjava/util/Set;)V
    .locals 0

    .line 816
    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$findStep$29$ru-stalker-anomaly-MpLobby(ILorg/json/JSONObject;Ljava/util/Set;)V
    .locals 9

    .line 790
    iget-boolean v0, p0, Lru/stalker/anomaly/MpLobby;->searching:Z

    if-eqz v0, :cond_c

    iget v0, p0, Lru/stalker/anomaly/MpLobby;->searchSeq:I

    if-eq p1, v0, :cond_0

    goto/16 :goto_7

    :cond_0
    if-eqz p2, :cond_1

    .line 791
    iput-object p2, p0, Lru/stalker/anomaly/MpLobby;->coop:Lorg/json/JSONObject;

    goto :goto_0

    .line 792
    :cond_1
    const-string v0, "\u043f\u043e\u0438\u0441\u043a: \u0441\u043f\u0438\u0441\u043e\u043a \u0431\u043e\u0451\u0432 \u043d\u0435 \u043f\u043e\u043b\u0443\u0447\u0435\u043d"

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    :goto_0
    const/4 v0, 0x0

    if-nez p2, :cond_2

    move-object p2, v0

    goto :goto_1

    .line 794
    :cond_2
    const-string v1, "open"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    :goto_1
    const/4 v1, 0x0

    move-object v3, v0

    move v2, v1

    .line 795
    :goto_2
    const-string v4, "max"

    const-string v5, "mode"

    const/4 v6, 0x1

    const-string v7, "size"

    if-eqz p2, :cond_7

    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v2, v8, :cond_7

    .line 796
    invoke-virtual {p2, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    if-nez v8, :cond_3

    move-object v5, v0

    goto :goto_3

    .line 797
    :cond_3
    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/MpLobby;->typeOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_3
    if-eqz v5, :cond_6

    .line 798
    invoke-interface {p3, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v8, v7, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const/16 v6, 0x8

    invoke-virtual {v8, v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-lt v5, v4, :cond_4

    goto :goto_4

    :cond_4
    if-eqz v3, :cond_5

    .line 799
    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    if-le v4, v5, :cond_6

    :cond_5
    move-object v3, v8

    :cond_6
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    :cond_7
    if-nez p2, :cond_8

    goto :goto_5

    .line 801
    :cond_8
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v1

    :goto_5
    if-eqz v3, :cond_9

    .line 802
    const-string p2, "id"

    .line 801
    invoke-virtual {v3, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 802
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, ", \u0432\u044b\u0431\u0440\u0430\u043d "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " "

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, "/"

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_6

    :cond_9
    const-string p2, ", \u043f\u043e\u0434\u0445\u043e\u0434\u044f\u0449\u0438\u0445 \u043d\u0435\u0442"

    :goto_6
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u043f\u043e\u0438\u0441\u043a: \u043e\u0442\u043a\u0440\u044b\u0442\u044b\u0445 \u0431\u043e\u0451\u0432 "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 801
    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    if-eqz v3, :cond_a

    .line 804
    iget-object p2, p0, Lru/stalker/anomaly/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string p3, "\u0411\u041e\u0419 \u041d\u0410\u0419\u0414\u0415\u041d"

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 805
    invoke-direct {p0, v3, p1}, Lru/stalker/anomaly/MpLobby;->joinAndStart(Lorg/json/JSONObject;I)V

    return-void

    .line 808
    :cond_a
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/anomaly/MpLobby;->searchStart:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1b58

    cmp-long p2, v0, v2

    if-ltz p2, :cond_b

    .line 809
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2, p3}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 810
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p3

    int-to-double v2, p3

    mul-double/2addr v0, v2

    double-to-int p3, v0

    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    .line 811
    iget-object p3, p0, Lru/stalker/anomaly/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string v0, "\u0421\u041e\u0411\u0418\u0420\u0410\u042e \u0411\u041e\u0419"

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 812
    const-string p3, "\u043f\u043e\u0438\u0441\u043a: \u0437\u0430 7 \u0441 \u0431\u043e\u0451\u0432 \u043d\u0435\u0442 \u2014 \u0441\u043e\u0431\u0438\u0440\u0430\u044e \u0441\u0432\u043e\u0439"

    invoke-direct {p0, p3}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 813
    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->randomMap(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p0, p2, p3, v6, p1}, Lru/stalker/anomaly/MpLobby;->createAndStart(Ljava/lang/String;Ljava/lang/String;ZI)V

    return-void

    .line 816
    :cond_b
    iget-object p2, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, p1, p3}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/MpLobby;ILjava/util/Set;)V

    const-wide/16 v1, 0x7d0

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_c
    :goto_7
    return-void
.end method

.method synthetic lambda$findStep$30$ru-stalker-anomaly-MpLobby(ILjava/util/Set;)V
    .locals 4

    .line 0
    const-string v0, "coop?me="

    const/4 v1, 0x0

    .line 783
    :try_start_0
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&g=anomaly"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0

    .line 784
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 786
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u043f\u043e\u0438\u0441\u043a: \u0441\u043f\u0438\u0441\u043e\u043a \u0431\u043e\u0451\u0432: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 789
    :cond_0
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda32;

    invoke-direct {v2, p0, p1, v1, p2}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda32;-><init>(Lru/stalker/anomaly/MpLobby;ILorg/json/JSONObject;Ljava/util/Set;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$joinAndStart$31$ru-stalker-anomaly-MpLobby(I)V
    .locals 1

    .line 836
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->checked()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/MpLobby;->findStep(ILjava/util/Set;)V

    return-void
.end method

.method synthetic lambda$joinAndStart$32$ru-stalker-anomaly-MpLobby(ILru/stalker/anomaly/ShopApi$Reply;)V
    .locals 3

    .line 832
    iget-boolean v0, p0, Lru/stalker/anomaly/MpLobby;->searching:Z

    if-eqz v0, :cond_5

    iget v0, p0, Lru/stalker/anomaly/MpLobby;->searchSeq:I

    if-eq p1, v0, :cond_0

    goto :goto_3

    :cond_0
    if-eqz p2, :cond_2

    .line 833
    invoke-virtual {p2}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 839
    :cond_1
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->launchMine(I)V

    return-void

    :cond_2
    :goto_0
    if-nez p2, :cond_3

    .line 834
    const-string v0, "\u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438"

    goto :goto_1

    :cond_3
    iget v0, p2, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    invoke-static {p2}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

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

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    if-nez p2, :cond_4

    .line 835
    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_2

    :cond_4
    invoke-static {p2}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    :goto_2
    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->say(Ljava/lang/String;)V

    .line 836
    iget-object p2, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/MpLobby;I)V

    const-wide/16 v1, 0x5dc

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    :goto_3
    return-void
.end method

.method synthetic lambda$launchMine$35$ru-stalker-anomaly-MpLobby(I)V
    .locals 0

    .line 880
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->launchMine(I)V

    return-void
.end method

.method synthetic lambda$launchMine$36$ru-stalker-anomaly-MpLobby(I)V
    .locals 0

    .line 884
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->launchMine(I)V

    return-void
.end method

.method synthetic lambda$launchMine$38$ru-stalker-anomaly-MpLobby(ILorg/json/JSONObject;)V
    .locals 11

    .line 874
    iget-boolean v0, p0, Lru/stalker/anomaly/MpLobby;->searching:Z

    if-eqz v0, :cond_9

    iget v0, p0, Lru/stalker/anomaly/MpLobby;->searchSeq:I

    if-eq p1, v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const/4 v0, 0x0

    if-nez p2, :cond_1

    move-object v1, v0

    goto :goto_0

    .line 875
    :cond_1
    const-string v1, "mine"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_2

    .line 876
    const-string p2, "\u0441\u0432\u043e\u044f \u043a\u043e\u043c\u043d\u0430\u0442\u0430 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 (\u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d\u0430?) \u2014 \u0438\u0449\u0443 \u0434\u0440\u0443\u0433\u043e\u0439 \u0431\u043e\u0439"

    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    const-string p2, "\u0411\u043e\u0439 \u0440\u0430\u0441\u043f\u0443\u0449\u0435\u043d \u2014 \u0438\u0449\u0443 \u0434\u0440\u0443\u0433\u043e\u0439"

    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->say(Ljava/lang/String;)V

    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->checked()Ljava/util/Set;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/MpLobby;->findStep(ILjava/util/Set;)V

    return-void

    .line 877
    :cond_2
    iput-object p2, p0, Lru/stalker/anomaly/MpLobby;->coop:Lorg/json/JSONObject;

    .line 878
    const-string p2, "role"

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "host"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v4, "id"

    if-eqz v2, :cond_3

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/anomaly/MpLobby;->searchRoom:Ljava/lang/String;

    .line 879
    :cond_3
    const-string v2, "mode"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/MpLobby;->mapOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_4

    .line 880
    invoke-direct {p0, v5}, Lru/stalker/anomaly/MpLobby;->have(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_4

    new-instance p2, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda35;

    invoke-direct {p2, p0, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda35;-><init>(Lru/stalker/anomaly/MpLobby;I)V

    invoke-direct {p0, v5, p2}, Lru/stalker/anomaly/MpLobby;->downloadThen(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 881
    :cond_4
    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    const-string v5, "waitReady"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_5

    const-string v5, "ready"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 882
    iget-object p2, p0, Lru/stalker/anomaly/MpLobby;->searchTitle:Landroid/widget/TextView;

    const-string v0, "\u0416\u0414\u0423 \u041a\u041e\u041c\u0410\u041d\u0414\u0418\u0420\u0410"

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 883
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0436\u0434\u0443 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u0430: \u043a\u043e\u043c\u043d\u0430\u0442\u0430 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u0435\u0449\u0451 \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0442\u0430 \u043d\u0430 \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0435"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 884
    iget-object p2, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda36;

    invoke-direct {v0, p0, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda36;-><init>(Lru/stalker/anomaly/MpLobby;I)V

    const-wide/16 v1, 0x9c4

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 887
    :cond_5
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "size"

    .line 888
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-string v7, "max"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "relay"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u0437\u0430\u043f\u0443\u0441\u043a \u0438\u0433\u0440\u044b: \u043a\u043e\u043c\u043d\u0430\u0442\u0430 "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " "

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", \u0440\u043e\u043b\u044c "

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ", \u0438\u0433\u0440\u043e\u043a\u043e\u0432 "

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", \u043f\u0435\u0440\u0435\u0441\u044b\u043b\u043a\u0430 "

    invoke-virtual {v9, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 887
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 891
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 892
    invoke-virtual {v1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v3, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    .line 893
    iput-object v0, p0, Lru/stalker/anomaly/MpLobby;->searchRoom:Ljava/lang/String;

    .line 894
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->stopSearchUi()V

    .line 895
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->hub:Landroid/widget/FrameLayout;

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->show(Landroid/widget/FrameLayout;)V

    .line 896
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->host:Lru/stalker/anomaly/MpLobby$Host;

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "nick"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Lru/stalker/anomaly/MpLobby$Host;->startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_8

    if-eqz p2, :cond_6

    .line 898
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " \u2014 \u0440\u0430\u0441\u043f\u0443\u0441\u043a\u0430\u044e \u0441\u0432\u043e\u0439 \u0431\u043e\u0439 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_6
    const-string v1, ""

    :goto_1
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0437\u0430\u043f\u0443\u0441\u043a \u043d\u0435 \u043d\u0430\u0447\u0430\u043b\u0441\u044f: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 899
    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->say(Ljava/lang/String;)V

    if-eqz p2, :cond_7

    .line 900
    const-string p2, "leave"

    const-string v0, "room"

    const-string v1, "action"

    filled-new-array {v1, p2, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    new-instance p2, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda37;

    invoke-direct {p2}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda37;-><init>()V

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/MpLobby;->post(Lorg/json/JSONObject;Lru/stalker/anomaly/MpLobby$Done;)V

    .line 901
    :cond_7
    const-string p1, "\u043e\u0448\u0438\u0431\u043a\u0430 \u0437\u0430\u043f\u0443\u0441\u043a\u0430"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->flushLog(Ljava/lang/String;)V

    return-void

    .line 904
    :cond_8
    const-string p1, "\u0437\u0430\u043f\u0443\u0441\u043a \u0431\u043e\u044f"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->flushLog(Ljava/lang/String;)V

    :cond_9
    :goto_2
    return-void
.end method

.method synthetic lambda$launchMine$39$ru-stalker-anomaly-MpLobby(I)V
    .locals 4

    .line 0
    const-string v0, "coop?me="

    const/4 v1, 0x0

    .line 869
    :try_start_0
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&g=anomaly"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0

    .line 870
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 873
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, p1, v1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda16;-><init>(Lru/stalker/anomaly/MpLobby;ILorg/json/JSONObject;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$measurePing$3$ru-stalker-anomaly-MpLobby(J)V
    .locals 2

    .line 0
    const-wide v0, 0x7fffffffffffffffL

    cmp-long v0, p1, v0

    if-nez v0, :cond_0

    const/4 p1, -0x1

    goto :goto_0

    :cond_0
    long-to-int p1, p1

    .line 267
    :goto_0
    iput p1, p0, Lru/stalker/anomaly/MpLobby;->ping:I

    if-gez p1, :cond_1

    .line 268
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

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 269
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->bindServer()V

    return-void
.end method

.method synthetic lambda$measurePing$4$ru-stalker-anomaly-MpLobby()V
    .locals 9

    .line 0
    const-wide v0, 0x7fffffffffffffffL

    const/4 v2, 0x0

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_0

    .line 259
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    .line 260
    :try_start_0
    new-instance v5, Ljava/net/Socket;

    invoke-direct {v5}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 261
    :try_start_1
    new-instance v6, Ljava/net/InetSocketAddress;

    const-string v7, "5.181.108.174"

    const/16 v8, 0x154a

    invoke-direct {v6, v7, v8}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v7, 0x9c4

    invoke-virtual {v5, v6, v7}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    .line 262
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    sub-long/2addr v6, v3

    invoke-static {v0, v1, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 263
    :try_start_2
    invoke-virtual {v5}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catchall_0
    move-exception v3

    .line 260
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

    .line 266
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v3, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda30;

    invoke-direct {v3, p0, v0, v1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda30;-><init>(Lru/stalker/anomaly/MpLobby;J)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$openSection$0$ru-stalker-anomaly-MpLobby(I)V
    .locals 0

    .line 194
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->selectTab(I)V

    return-void
.end method

.method synthetic lambda$pickMap$23$ru-stalker-anomaly-MpLobby(Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 3

    .line 626
    iget-object p3, p0, Lru/stalker/anomaly/MpLobby;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mp_map_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p3, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 627
    iget-object p1, p0, Lru/stalker/anomaly/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 628
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->bindData()V

    return-void
.end method

.method synthetic lambda$pickMap$24$ru-stalker-anomaly-MpLobby(Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 0

    .line 634
    iget-object p2, p0, Lru/stalker/anomaly/MpLobby;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$post$43$ru-stalker-anomaly-MpLobby(Lorg/json/JSONObject;Lru/stalker/anomaly/MpLobby$Done;)V
    .locals 2

    .line 964
    :try_start_0
    const-string v0, "coop"

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 966
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda24;

    invoke-direct {v1, p2, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda24;-><init>(Lru/stalker/anomaly/MpLobby$Done;Lru/stalker/anomaly/ShopApi$Reply;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$refresh$1$ru-stalker-anomaly-MpLobby(Lorg/json/JSONObject;Lorg/json/JSONObject;JI)V
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    .line 246
    iput-object p1, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    :cond_0
    if-eqz p2, :cond_1

    .line 247
    iput-object p2, p0, Lru/stalker/anomaly/MpLobby;->coop:Lorg/json/JSONObject;

    :cond_1
    const-wide/16 p1, 0x0

    cmp-long p1, p3, p1

    if-ltz p1, :cond_2

    .line 248
    iput-wide p3, p0, Lru/stalker/anomaly/MpLobby;->balance:J

    :cond_2
    if-ltz p5, :cond_3

    .line 249
    iput p5, p0, Lru/stalker/anomaly/MpLobby;->online:I

    .line 250
    :cond_3
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->bindData()V

    return-void
.end method

.method synthetic lambda$refresh$2$ru-stalker-anomaly-MpLobby()V
    .locals 15

    .line 0
    const-string v0, "coop?me="

    const-string v1, "wallet?w="

    const-string v2, "me?id="

    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    const/4 v6, -0x1

    .line 227
    :try_start_0
    iget-object v7, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v7}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v2

    .line 228
    iget-object v7, v2, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    if-eqz v7, :cond_2

    .line 229
    invoke-virtual {v2}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v7

    if-eqz v7, :cond_0

    iget-object v7, v2, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v8, "profile"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_0

    :cond_0
    move-object v7, v3

    .line 230
    :goto_0
    :try_start_1
    iget-object v8, v2, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v9, "counters"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 231
    const-string v9, "online"

    if-eqz v8, :cond_1

    :try_start_2
    invoke-virtual {v8, v9, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    goto :goto_1

    :cond_1
    iget-object v2, v2, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v2, v9, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    :goto_1
    move v6, v2

    goto :goto_2

    :cond_2
    move-object v7, v3

    .line 233
    :goto_2
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->host:Lru/stalker/anomaly/MpLobby$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/MpLobby$Host;->shopDir()Ljava/io/File;

    move-result-object v2

    iget-object v8, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    invoke-static {v8}, Lru/stalker/anomaly/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Lru/stalker/anomaly/ShopApi;->get(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v1

    .line 234
    invoke-virtual {v1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v1, v1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "balance"

    invoke-virtual {v1, v2, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    :cond_3
    if-eqz v7, :cond_4

    .line 236
    const-string v1, "id"

    invoke-virtual {v7, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&g=anomaly"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0

    .line 237
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v0, v0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object v3, v0

    goto :goto_4

    :catch_0
    move-exception v0

    goto :goto_3

    :catch_1
    move-exception v0

    move-object v7, v3

    .line 240
    :goto_3
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    :cond_4
    :goto_4
    move-object v11, v3

    move-wide v12, v4

    move v14, v6

    move-object v10, v7

    .line 245
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v8, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda31;

    move-object v9, p0

    invoke-direct/range {v8 .. v14}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda31;-><init>(Lru/stalker/anomaly/MpLobby;Lorg/json/JSONObject;Lorg/json/JSONObject;JI)V

    invoke-virtual {v0, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$savePortrait$16$ru-stalker-anomaly-MpLobby(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_0

    .line 516
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "profile"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 517
    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    .line 518
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->bindData()V

    .line 519
    const-string p1, "\u041e\u0431\u043b\u0438\u043a \u0431\u043e\u0439\u0446\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->say(Ljava/lang/String;)V

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 520
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MpLobby;->say(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$savePortrait$17$ru-stalker-anomaly-MpLobby(Lorg/json/JSONObject;)V
    .locals 2

    .line 513
    :try_start_0
    const-string v0, "me"

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 515
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda28;-><init>(Lru/stalker/anomaly/MpLobby;Lru/stalker/anomaly/ShopApi$Reply;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method onHide()V
    .locals 3

    const/4 v0, 0x0

    .line 198
    iput-boolean v0, p0, Lru/stalker/anomaly/MpLobby;->visible:Z

    .line 199
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->poll:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 200
    iget-boolean v1, p0, Lru/stalker/anomaly/MpLobby;->searching:Z

    if-eqz v1, :cond_0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->cancelSearch(Z)V

    .line 201
    :cond_0
    const-string v0, "\u043b\u043e\u0431\u0431\u0438 \u0437\u0430\u043a\u0440\u044b\u0442\u043e"

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 202
    const-string v0, "\u0432\u044b\u0445\u043e\u0434 \u0438\u0437 \u043b\u043e\u0431\u0431\u0438"

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->flushLog(Ljava/lang/String;)V

    return-void
.end method

.method onShow()V
    .locals 7

    const/4 v0, 0x1

    .line 181
    iput-boolean v0, p0, Lru/stalker/anomaly/MpLobby;->visible:Z

    .line 182
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ctx:Landroid/content/Context;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->host:Lru/stalker/anomaly/MpLobby$Host;

    invoke-interface {v1}, Lru/stalker/anomaly/MpLobby$Host;->shopDir()Ljava/io/File;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 183
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->me:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    const-string v1, "nick"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u043f\u043e\u043a\u0430 \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d"

    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->host:Lru/stalker/anomaly/MpLobby$Host;

    invoke-interface {v1}, Lru/stalker/anomaly/MpLobby$Host;->gameDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_1

    const-string v1, "\u0435\u0441\u0442\u044c"

    goto :goto_1

    :cond_1
    const-string v1, "\u041d\u0415\u0422"

    :goto_1
    iget-object v2, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    .line 184
    invoke-direct {p0, v2}, Lru/stalker/anomaly/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lru/stalker/anomaly/MpLobby;->type:Ljava/lang/String;

    invoke-direct {p0, v4}, Lru/stalker/anomaly/MpLobby;->map(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lru/stalker/anomaly/MpLobby;->have(Ljava/lang/String;)Z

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

    .line 183
    invoke-direct {p0, v0}, Lru/stalker/anomaly/MpLobby;->log(Ljava/lang/String;)V

    .line 185
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->refresh()V

    .line 186
    invoke-direct {p0}, Lru/stalker/anomaly/MpLobby;->measurePing()V

    .line 187
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 188
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/MpLobby;->poll:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3a98

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method openSection(Ljava/lang/String;)V
    .locals 5

    .line 193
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

    .line 194
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/MpLobby$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/MpLobby;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method view()Landroid/view/View;
    .locals 1

    .line 176
    iget-object v0, p0, Lru/stalker/anomaly/MpLobby;->root:Landroid/widget/FrameLayout;

    return-object v0
.end method
