.class final Lru/stalker/anomaly/ModsPage;
.super Ljava/lang/Object;
.source "ModsPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModsPage$Host;,
        Lru/stalker/anomaly/ModsPage$Aspect;,
        Lru/stalker/anomaly/ModsPage$ProgressLine;,
        Lru/stalker/anomaly/ModsPage$Stars;
    }
.end annotation


# static fields
.field private static final FREE:I = -0x7034a6

.field private static final PREF_PARTS:Ljava/lang/String; = "mod_parts_"

.field private static final RU:Ljava/util/Locale;

.field private static final STAR:I = -0xd4ac6

.field private static final STAR_OFF:I = -0xc5c9d7

.field private static final WARN:I = -0x1f85a6


# instance fields
.field private final backBtn:Landroid/widget/TextView;

.field private final ctx:Landroid/content/Context;

.field private current:Lru/stalker/anomaly/ModDownload$Mod;

.field private error:Ljava/lang/String;

.field private final host:Lru/stalker/anomaly/ModsPage$Host;

.field private installedOnly:Z

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private loading:Z

.field private final manager:Lru/stalker/anomaly/ModManager;

.field private mode:Ljava/lang/String;

.field private mods:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModDownload$Mod;",
            ">;"
        }
    .end annotation
.end field

.field private final navAdd:Landroid/widget/TextView;

.field private final navBuilds:Landroid/widget/TextView;

.field private final navIcon:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Landroid/widget/TextView;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final navInstalled:Landroid/widget/TextView;

.field private final navShop:Landroid/widget/TextView;

.field private final prefs:Landroid/content/SharedPreferences;

.field private railCount:Landroid/widget/TextView;

.field private railNote:Landroid/widget/TextView;

.field private railState:Landroid/widget/TextView;

.field private rating:Z

.field private final refreshers:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Runnable;",
            ">;"
        }
    .end annotation
.end field

.field private final root:Landroid/view/View;

.field private final screen:Landroid/widget/FrameLayout;

.field private searchQuery:Ljava/lang/String;

.field private shot:I

.field private shown:Z

.field private stats:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/ModApi$Stat;",
            ">;"
        }
    .end annotation
.end field

.field private final tick:Ljava/lang/Runnable;

.field private final ui:Landroid/os/Handler;

.field private wasRunning:Z


# direct methods
.method static bridge synthetic -$$Nest$fgetcurrent(Lru/stalker/anomaly/ModsPage;)Lru/stalker/anomaly/ModDownload$Mod;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmanager(Lru/stalker/anomaly/ModsPage;)Lru/stalker/anomaly/ModManager;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmode(Lru/stalker/anomaly/ModsPage;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrefreshers(Lru/stalker/anomaly/ModsPage;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ModsPage;->refreshers:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshot(Lru/stalker/anomaly/ModsPage;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lru/stalker/anomaly/ModsPage;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/ModsPage;->shown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/anomaly/ModsPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ModsPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwasRunning(Lru/stalker/anomaly/ModsPage;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/ModsPage;->wasRunning:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputsearchQuery(Lru/stalker/anomaly/ModsPage;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/anomaly/ModsPage;->searchQuery:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputshot(Lru/stalker/anomaly/ModsPage;I)V
    .locals 0

    iput p1, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwasRunning(Lru/stalker/anomaly/ModsPage;Z)V
    .locals 0

    iput-boolean p1, p0, Lru/stalker/anomaly/ModsPage;->wasRunning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mfillCatalog(Lru/stalker/anomaly/ModsPage;Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/ModsPage;->fillCatalog(Landroid/widget/LinearLayout;Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfullscreen(Lru/stalker/anomaly/ModsPage;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->fullscreen(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadStats(Lru/stalker/anomaly/ModsPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->loadStats()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenMode(Lru/stalker/anomaly/ModsPage;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->openMode(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrender(Lru/stalker/anomaly/ModsPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 65
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ru"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lru/stalker/anomaly/ModsPage;->RU:Ljava/util/Locale;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/ModsPage$Host;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 89
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 71
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    .line 72
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->ui:Landroid/os/Handler;

    .line 78
    const-string v3, "shop"

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    .line 80
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->stats:Ljava/util/Map;

    .line 87
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->refreshers:Ljava/util/List;

    .line 282
    new-instance v3, Lru/stalker/anomaly/ModsPage$2;

    invoke-direct {v3, v0}, Lru/stalker/anomaly/ModsPage$2;-><init>(Lru/stalker/anomaly/ModsPage;)V

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->tick:Ljava/lang/Runnable;

    .line 513
    const-string v3, ""

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->searchQuery:Ljava/lang/String;

    .line 1497
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    iput-object v4, v0, Lru/stalker/anomaly/ModsPage;->navIcon:Ljava/util/Map;

    .line 90
    iput-object v1, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    .line 91
    iput-object v2, v0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    .line 92
    invoke-interface {v2}, Lru/stalker/anomaly/ModsPage$Host;->prefs()Landroid/content/SharedPreferences;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/ModsPage;->prefs:Landroid/content/SharedPreferences;

    .line 94
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 95
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 96
    new-instance v7, Landroid/view/View;

    invoke-direct {v7, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 97
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, -0x3ff4f4f8

    const v11, -0xff4f4f8

    const v12, 0xb0b08

    filled-new-array {v12, v10, v11}, [I

    move-result-object v10

    invoke-direct {v8, v9, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 98
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41d00000    # 26.0f

    invoke-virtual {v0, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    const/4 v11, -0x1

    invoke-direct {v8, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 100
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 101
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 102
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    sget-object v10, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v12, -0x29f2f3f7

    const v13, -0x19f7f7fa

    filled-new-array {v12, v13}, [I

    move-result-object v12

    invoke-direct {v8, v10, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 103
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v8, v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 107
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 108
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x41100000    # 9.0f

    .line 109
    invoke-virtual {v0, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    const/high16 v15, 0x41a00000    # 20.0f

    invoke-virtual {v0, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    const/high16 v10, 0x41500000    # 13.0f

    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    const/high16 v6, 0x41800000    # 16.0f

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v8, v14, v15, v10, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v6, 0x3dcccccd    # 0.1f

    const v10, -0xf3f4f0

    .line 110
    const-string v14, "rail_bg"

    invoke-static {v1, v14, v6, v9, v10}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 111
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 112
    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 113
    const-string v10, "rail_head"

    invoke-static {v1, v10}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 114
    sget-object v10, Landroid/widget/ImageView$ScaleType;->FIT_XY:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v10}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 115
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 117
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    .line 118
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 119
    const-string v10, "\u041c\u041e\u0414\u042b"

    const/high16 v14, 0x41980000    # 19.0f

    const v15, -0x161d13

    invoke-virtual {v0, v10, v14, v15, v12}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const v14, 0x3e4ccccd    # 0.2f

    .line 120
    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v14, 0x41000000    # 8.0f

    .line 121
    invoke-virtual {v0, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    int-to-float v14, v14

    const v15, -0x331361a2

    const/4 v13, 0x0

    invoke-virtual {v10, v14, v13, v13, v15}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 122
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v10, 0x41080000    # 8.5f

    const v14, -0x36402d

    .line 123
    invoke-virtual {v0, v3, v10, v14, v12}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lru/stalker/anomaly/ModsPage;->railCount:Landroid/widget/TextView;

    const v15, 0x3df5c28f    # 0.12f

    .line 124
    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 125
    iget-object v10, v0, Lru/stalker/anomaly/ModsPage;->railCount:Landroid/widget/TextView;

    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v9, v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x42680000    # 58.0f

    .line 127
    invoke-virtual {v0, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    iput v15, v10, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 128
    invoke-virtual {v6, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42480000    # 50.0f

    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 130
    const-string v6, "\u0412\u0438\u0442\u0440\u0438\u043d\u0430"

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->navItem(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/anomaly/ModsPage;->navShop:Landroid/widget/TextView;

    .line 131
    new-instance v9, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda29;

    invoke-direct {v9, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda29;-><init>(Lru/stalker/anomaly/ModsPage;)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    const-string v9, "\u041c\u043e\u0438 \u043c\u043e\u0434\u044b"

    invoke-virtual {v0, v9}, Lru/stalker/anomaly/ModsPage;->navItem(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/anomaly/ModsPage;->navInstalled:Landroid/widget/TextView;

    .line 133
    new-instance v10, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda30;

    invoke-direct {v10, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda30;-><init>(Lru/stalker/anomaly/ModsPage;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    const-string v10, "\u0421\u0431\u043e\u0440\u043a\u0438"

    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->navItem(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    iput-object v10, v0, Lru/stalker/anomaly/ModsPage;->navBuilds:Landroid/widget/TextView;

    .line 135
    new-instance v15, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda31;

    invoke-direct {v15, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda31;-><init>(Lru/stalker/anomaly/ModsPage;)V

    invoke-virtual {v10, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    const-string v15, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043c\u043e\u0434"

    invoke-virtual {v0, v15}, Lru/stalker/anomaly/ModsPage;->navItem(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v15

    iput-object v15, v0, Lru/stalker/anomaly/ModsPage;->navAdd:Landroid/widget/TextView;

    .line 137
    new-instance v14, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda32;

    invoke-direct {v14, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda32;-><init>(Lru/stalker/anomaly/ModsPage;)V

    invoke-virtual {v15, v14}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 138
    const-string v14, "nav_shop"

    invoke-interface {v4, v6, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 139
    const-string v14, "nav_mine"

    invoke-interface {v4, v9, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 140
    const-string v14, "nav_builds"

    invoke-interface {v4, v10, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 141
    const-string v14, "nav_add"

    invoke-interface {v4, v15, v14}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 142
    invoke-direct {v0}, Lru/stalker/anomaly/ModsPage;->navLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    const/high16 v14, 0x41400000    # 12.0f

    .line 143
    invoke-virtual {v0, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    iput v13, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 144
    invoke-virtual {v8, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    invoke-direct {v0}, Lru/stalker/anomaly/ModsPage;->navLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v8, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    invoke-direct {v0}, Lru/stalker/anomaly/ModsPage;->navLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v8, v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    invoke-direct {v0}, Lru/stalker/anomaly/ModsPage;->navLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v8, v15, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 149
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 150
    new-instance v6, Lru/stalker/anomaly/ModArt$CoverView;

    const-string v9, "rail_art"

    invoke-static {v1, v9}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-direct {v6, v1, v9}, Lru/stalker/anomaly/ModArt$CoverView;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    const v9, -0xf4f5f0

    .line 151
    iput v9, v6, Lru/stalker/anomaly/ModArt$CoverView;->bg:I

    const/high16 v9, 0x41100000    # 9.0f

    .line 152
    invoke-virtual {v0, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    int-to-float v9, v9

    iput v9, v6, Lru/stalker/anomaly/ModArt$CoverView;->radius:F

    const/4 v9, 0x2

    .line 153
    iput v9, v6, Lru/stalker/anomaly/ModArt$CoverView;->fade:I

    .line 154
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v10, 0x3e051eb8    # 0.13f

    const/high16 v13, 0x41600000    # 14.0f

    .line 156
    const-string v15, "frame_panel_o"

    const/4 v14, 0x0

    invoke-static {v1, v15, v10, v13, v14}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 157
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v10, v11, v11}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 159
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v10, 0x41300000    # 11.0f

    .line 160
    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    const/high16 v14, 0x41200000    # 10.0f

    invoke-virtual {v0, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    invoke-virtual {v0, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    const/4 v9, 0x0

    invoke-virtual {v6, v13, v9, v15, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v9, -0x161d13

    .line 161
    invoke-virtual {v0, v3, v10, v9, v12}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/anomaly/ModsPage;->railState:Landroid/widget/TextView;

    const v10, 0x3da3d70a    # 0.08f

    .line 162
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 163
    iget-object v9, v0, Lru/stalker/anomaly/ModsPage;->railState:Landroid/widget/TextView;

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    int-to-float v11, v11

    const/high16 v12, -0x12000000

    const/4 v13, 0x0

    invoke-virtual {v9, v11, v13, v13, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 164
    iget-object v9, v0, Lru/stalker/anomaly/ModsPage;->railState:Landroid/widget/TextView;

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v9, 0x0

    const v11, -0x36402d

    .line 165
    invoke-virtual {v0, v3, v14, v11, v9}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->railNote:Landroid/widget/TextView;

    .line 166
    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v3, v9, v13, v13, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 167
    iget-object v3, v0, Lru/stalker/anomaly/ModsPage;->railNote:Landroid/widget/TextView;

    const v9, 0x3f8a3d71    # 1.08f

    invoke-virtual {v3, v13, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 168
    iget-object v3, v0, Lru/stalker/anomaly/ModsPage;->railNote:Landroid/widget/TextView;

    const/4 v9, 0x2

    invoke-virtual {v0, v9}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v6, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v9, 0x50

    const/4 v10, -0x2

    const/4 v11, -0x1

    invoke-direct {v3, v11, v10, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v6, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    invoke-direct {v3, v11, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40000000    # 2.0f

    .line 171
    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    invoke-virtual {v3, v11, v12, v13, v9}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 172
    invoke-virtual {v8, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    const-string v3, "\u041d\u0430\u0437\u0430\u0434"

    const/high16 v4, 0x42200000    # 40.0f

    invoke-interface {v2, v3, v9, v4}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->backBtn:Landroid/widget/TextView;

    const/high16 v4, 0x41700000    # 15.0f

    .line 174
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 175
    new-instance v4, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda33;

    invoke-direct {v4, v0, v2}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda33;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModsPage$Host;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v4, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 177
    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v0, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    const/4 v14, 0x0

    invoke-virtual {v4, v9, v10, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 178
    invoke-virtual {v8, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x433e0000    # 190.0f

    invoke-virtual {v0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-direct {v3, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, -0xdbdde6

    .line 181
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 182
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-direct {v4, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->screen:Landroid/widget/FrameLayout;

    .line 185
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, 0x0

    invoke-direct {v4, v9, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 186
    iput-object v5, v0, Lru/stalker/anomaly/ModsPage;->root:Landroid/view/View;

    .line 187
    new-instance v3, Lru/stalker/anomaly/ModManager;

    new-instance v4, Lru/stalker/anomaly/ModsPage$1;

    invoke-direct {v4, v0, v2}, Lru/stalker/anomaly/ModsPage$1;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModsPage$Host;)V

    invoke-direct {v3, v1, v0, v2, v4}, Lru/stalker/anomaly/ModManager;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModsPage$Host;Lru/stalker/anomaly/ModManager$Host;)V

    iput-object v3, v0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    .line 197
    invoke-direct {v0}, Lru/stalker/anomaly/ModsPage;->markNav()V

    return-void
.end method

.method private arrow(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const/high16 v0, 0x41a00000    # 20.0f

    const v1, -0x161d13

    const/4 v2, 0x1

    .line 1523
    invoke-virtual {p0, p1, v0, v1, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 1524
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x40400000    # 3.0f

    .line 1525
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1526
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1527
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v1, -0x70000000

    .line 1528
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1529
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    const v2, 0x60e07f30

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1530
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private barDrawable()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 1516
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0x267fc9

    .line 1517
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x40400000    # 3.0f

    .line 1518
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    return-object v0
.end method

.method private card(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;
    .locals 9

    .line 635
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 636
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 637
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const-string v3, "frame_panel"

    const v4, 0x3e051eb8    # 0.13f

    const/high16 v5, 0x41600000    # 14.0f

    const v6, -0xeaebf1

    invoke-static {v2, v3, v4, v5, v6}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41100000    # 9.0f

    .line 638
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 639
    new-instance v2, Lru/stalker/anomaly/ModsPage$Aspect;

    iget-object v3, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const/high16 v4, 0x3f100000    # 0.5625f

    invoke-direct {v2, v3, v4}, Lru/stalker/anomaly/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 640
    invoke-virtual {p0, v2, v3, v6}, Lru/stalker/anomaly/ModsPage;->rounded(Landroid/view/View;FI)V

    const/16 v4, 0x258

    .line 641
    invoke-direct {p0, p1, v4}, Lru/stalker/anomaly/ModsPage;->cover(Lru/stalker/anomaly/ModDownload$Mod;I)Landroid/widget/ImageView;

    move-result-object v4

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v5}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 642
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->stateLabel(Lru/stalker/anomaly/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    .line 643
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->stateLabel(Lru/stalker/anomaly/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->stateColor(Lru/stalker/anomaly/ModDownload$Mod;)I

    move-result v6

    invoke-virtual {p0, v4, v6}, Lru/stalker/anomaly/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    .line 644
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v7, 0x800035

    const/4 v8, -0x2

    invoke-direct {v6, v8, v8, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 646
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-virtual {v6, v5, v7, v8, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 647
    invoke-virtual {v2, v4, v6}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 649
    :cond_0
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 650
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 651
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 652
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v2, v4, v5, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 653
    iget-object v3, p1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    const/high16 v4, 0x41800000    # 16.0f

    const v6, -0x161d13

    invoke-virtual {p0, v3, v4, v6, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 654
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v1, 0x7

    .line 655
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 656
    iget-object v3, p1, Lru/stalker/anomaly/ModDownload$Mod;->tagline:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object v3, p1, Lru/stalker/anomaly/ModDownload$Mod;->about:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v3, p1, Lru/stalker/anomaly/ModDownload$Mod;->tagline:Ljava/lang/String;

    :goto_0
    const v4, -0x72655f

    const/high16 v6, 0x41380000    # 11.5f

    invoke-virtual {p0, v3, v6, v4, v5}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x2

    .line 657
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 658
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v4, 0x3

    .line 659
    invoke-virtual {p0, v4}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 660
    invoke-direct {p0, p1, v6}, Lru/stalker/anomaly/ModsPage;->statsLine(Lru/stalker/anomaly/ModDownload$Mod;F)Landroid/view/View;

    move-result-object v3

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 661
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 662
    new-instance v1, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda26;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda26;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private catalog()Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    .line 411
    new-instance v1, Landroid/widget/ScrollView;

    iget-object v2, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 412
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 413
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 414
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41800000    # 16.0f

    .line 415
    invoke-virtual {v0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    const/high16 v8, 0x41900000    # 18.0f

    invoke-virtual {v0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v3, v5, v7, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 416
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 419
    new-instance v5, Landroid/widget/FrameLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 420
    iget-object v7, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const-string v9, "banner_shop"

    invoke-static {v7, v9}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v7

    .line 421
    new-instance v9, Lru/stalker/anomaly/ModArt$CoverView;

    iget-object v10, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    if-eqz v7, :cond_0

    goto :goto_0

    :cond_0
    const-string v7, "banner_add"

    invoke-static {v10, v7}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v7

    :goto_0
    invoke-direct {v9, v10, v7}, Lru/stalker/anomaly/ModArt$CoverView;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    .line 422
    iput v2, v9, Lru/stalker/anomaly/ModArt$CoverView;->fade:I

    const/high16 v7, 0x3f800000    # 1.0f

    .line 423
    iput v7, v9, Lru/stalker/anomaly/ModArt$CoverView;->focusX:F

    .line 424
    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    int-to-float v7, v7

    iput v7, v9, Lru/stalker/anomaly/ModArt$CoverView;->radius:F

    .line 425
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v7, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v9, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 426
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 427
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 428
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 429
    invoke-virtual {v0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    invoke-virtual {v0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    invoke-virtual {v7, v9, v11, v8, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 430
    const-string v8, "\u0412\u0418\u0422\u0420\u0418\u041d\u0410 \u041c\u041e\u0414\u041e\u0412"

    const/high16 v9, 0x41d80000    # 27.0f

    const v11, -0x161d13

    invoke-virtual {v0, v8, v9, v11, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    const v9, 0x3db851ec    # 0.09f

    .line 431
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 432
    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    int-to-float v6, v6

    const/4 v9, 0x0

    const/high16 v12, -0x34000000    # -3.3554432E7f

    invoke-virtual {v8, v6, v9, v9, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 433
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v6, 0x41300000    # 11.0f

    const v8, -0x36402d

    .line 434
    const-string v13, ""

    invoke-virtual {v0, v13, v6, v8, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const v8, 0x3df5c28f    # 0.12f

    .line 435
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v8, 0x40c00000    # 6.0f

    .line 436
    invoke-virtual {v0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v6, v13, v9, v9, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/4 v13, 0x3

    .line 437
    invoke-virtual {v0, v13}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v7, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v14, 0x41400000    # 12.0f

    const v15, -0x272f22

    .line 438
    const-string v13, "\u041f\u0435\u0440\u0435\u043d\u0435\u0441\u0435\u043d\u044b \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u044b \u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u044b \u043d\u0430\u043c\u0438. \u0421\u0432\u043e\u0439 \u043c\u043e\u0434 \u0438\u0437 \u0430\u0440\u0445\u0438\u0432\u0430 \u2014 \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043c\u043e\u0434\u00bb."

    const/4 v11, 0x0

    invoke-virtual {v0, v13, v14, v15, v11}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    .line 439
    invoke-virtual {v0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v13, v8, v9, v9, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/4 v8, 0x6

    .line 440
    invoke-virtual {v0, v8}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v9, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 442
    new-instance v7, Landroid/view/View;

    iget-object v9, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 443
    iget-object v9, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const-string v12, "frame_panel_o"

    const v13, 0x3e051eb8    # 0.13f

    invoke-static {v9, v12, v13, v4, v11}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 444
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 445
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42ec0000    # 118.0f

    invoke-virtual {v0, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-direct {v4, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 447
    iget-object v4, v0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v4}, Lru/stalker/anomaly/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v4

    const/4 v5, 0x0

    const/16 v7, 0xa

    if-nez v4, :cond_1

    .line 448
    const-string v2, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b"

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 449
    const-string v2, "\u041c\u043e\u0434\u044b \u0441\u0442\u0430\u0432\u044f\u0442\u0441\u044f \u0440\u044f\u0434\u043e\u043c \u0441 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b. \u0423\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u2014 \u0438 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0430\u0439\u0442\u0435\u0441\u044c \u0441\u044e\u0434\u0430."

    invoke-direct {v0, v2, v5}, Lru/stalker/anomaly/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 450
    invoke-virtual {v0, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 449
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1

    .line 455
    :cond_1
    iget-boolean v4, v0, Lru/stalker/anomaly/ModsPage;->installedOnly:Z

    const/4 v9, -0x2

    const/high16 v12, 0x41000000    # 8.0f

    const/high16 v13, 0x41600000    # 14.0f

    if-nez v4, :cond_2

    .line 456
    iget-object v4, v0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v14, "\uff0b \u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0441\u0432\u043e\u0439 \u043c\u043e\u0434 \u0438\u0437 \u0430\u0440\u0445\u0438\u0432\u0430 (zip, 7z, rar)"

    const/high16 v15, 0x42280000    # 42.0f

    invoke-interface {v4, v14, v11, v15}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    .line 457
    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setTextSize(F)V

    .line 458
    new-instance v11, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda13;

    invoke-direct {v11, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda13;-><init>(Lru/stalker/anomaly/ModsPage;)V

    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 459
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v11, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    invoke-virtual {v4}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iput v11, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 462
    :cond_2
    iget-boolean v4, v0, Lru/stalker/anomaly/ModsPage;->loading:Z

    if-eqz v4, :cond_3

    .line 463
    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0432\u0438\u0442\u0440\u0438\u043d\u0443\u2026"

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 464
    const-string v2, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432 \u0441 \u0441\u0430\u0439\u0442\u0430\u2026"

    invoke-direct {v0, v2, v5}, Lru/stalker/anomaly/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1

    .line 467
    :cond_3
    iget-object v4, v0, Lru/stalker/anomaly/ModsPage;->error:Ljava/lang/String;

    if-nez v4, :cond_c

    iget-object v4, v0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    if-nez v4, :cond_4

    goto/16 :goto_4

    .line 472
    :cond_4
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 473
    iget-object v11, v0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_1
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_7

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lru/stalker/anomaly/ModDownload$Mod;

    .line 474
    iget-boolean v15, v0, Lru/stalker/anomaly/ModsPage;->installedOnly:Z

    if-eqz v15, :cond_5

    iget-object v15, v0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v15}, Lru/stalker/anomaly/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v15

    iget-object v5, v14, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v15, v5}, Lru/stalker/anomaly/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;

    move-result-object v5

    if-eqz v5, :cond_6

    :cond_5
    invoke-interface {v4, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_6
    const/4 v5, 0x0

    goto :goto_1

    .line 475
    :cond_7
    iget-object v5, v0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    int-to-long v14, v5

    .line 476
    const-string v11, "\u043c\u043e\u0434\u0430"

    const-string v9, "\u043c\u043e\u0434\u043e\u0432"

    const-string v10, "\u043c\u043e\u0434"

    invoke-static {v14, v15, v10, v11, v9}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u00b7 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u0432 \u043e\u0434\u043d\u043e \u043a\u0430\u0441\u0430\u043d\u0438\u0435"

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    sget-object v9, Lru/stalker/anomaly/ModsPage;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_a

    .line 478
    iget-boolean v2, v0, Lru/stalker/anomaly/ModsPage;->installedOnly:Z

    if-eqz v2, :cond_8

    const-string v4, "\u041f\u043e\u043a\u0430 \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e. \u0417\u0430\u0433\u043b\u044f\u043d\u0438\u0442\u0435 \u043d\u0430 \u0432\u0438\u0442\u0440\u0438\u043d\u0443."

    goto :goto_2

    .line 479
    :cond_8
    const-string v4, "\u041d\u0430 \u0441\u0430\u0439\u0442\u0435 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u043c\u043e\u0434\u043e\u0432 \u0434\u043b\u044f \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb."

    :goto_2
    if-eqz v2, :cond_9

    const/4 v5, 0x0

    goto :goto_3

    :cond_9
    const-string v5, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u043f\u0438\u0441\u043e\u043a"

    .line 478
    :goto_3
    invoke-direct {v0, v4, v5}, Lru/stalker/anomaly/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 479
    invoke-virtual {v0, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 478
    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1

    .line 484
    :cond_a
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 485
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 486
    iget-boolean v6, v0, Lru/stalker/anomaly/ModsPage;->installedOnly:Z

    if-nez v6, :cond_b

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-le v6, v8, :cond_b

    .line 487
    new-instance v6, Landroid/widget/EditText;

    iget-object v8, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 488
    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 489
    const-string v2, "\u041f\u043e\u0438\u0441\u043a \u043c\u043e\u0434\u0430: \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u0435, \u0430\u0432\u0442\u043e\u0440, \u0440\u0430\u0437\u0434\u0435\u043b\u2026"

    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v2, -0x72655f

    .line 490
    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    const v2, -0x161d13

    .line 491
    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setTextColor(I)V

    .line 492
    invoke-virtual {v6, v13}, Landroid/widget/EditText;->setTextSize(F)V

    .line 493
    iget-object v2, v0, Lru/stalker/anomaly/ModsPage;->searchQuery:Ljava/lang/String;

    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 v2, 0x3

    .line 494
    invoke-virtual {v6, v2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 495
    invoke-virtual {v0, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-virtual {v0, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v6, v2, v8, v9, v10}, Landroid/widget/EditText;->setPadding(IIII)V

    const v2, -0xe5e7ed

    .line 496
    invoke-virtual {v0, v6, v12, v2}, Lru/stalker/anomaly/ModsPage;->rounded(Landroid/view/View;FI)V

    .line 497
    new-instance v2, Lru/stalker/anomaly/ModsPage$3;

    invoke-direct {v2, v0, v5, v4}, Lru/stalker/anomaly/ModsPage$3;-><init>(Lru/stalker/anomaly/ModsPage;Landroid/widget/LinearLayout;Ljava/util/List;)V

    invoke-virtual {v6, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 506
    invoke-virtual {v0, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 508
    :cond_b
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/4 v7, -0x1

    invoke-direct {v2, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 509
    invoke-direct {v0, v5, v4}, Lru/stalker/anomaly/ModsPage;->fillCatalog(Landroid/widget/LinearLayout;Ljava/util/List;)V

    return-object v1

    .line 468
    :cond_c
    :goto_4
    const-string v2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0430\u0439\u0442\u043e\u043c"

    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 469
    iget-object v2, v0, Lru/stalker/anomaly/ModsPage;->error:Ljava/lang/String;

    if-eqz v2, :cond_d

    goto :goto_5

    :cond_d
    const-string v2, "\u0421\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432 \u043f\u0443\u0441\u0442."

    :goto_5
    const-string v4, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c"

    invoke-direct {v0, v2, v4}, Lru/stalker/anomaly/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private catalogBox(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;
    .locals 14

    .line 1020
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1021
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1022
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const v3, -0xe0e7ed

    const-string v4, "frame_card"

    const v5, 0x3de147ae    # 0.11f

    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {v2, v4, v5, v6, v3}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1023
    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {p0, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-virtual {v0, v2, v4, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1024
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    .line 1025
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1026
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1027
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1028
    iget-object v5, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    invoke-virtual {v5, p1}, Lru/stalker/anomaly/ModManager;->catalogInstalled(Lru/stalker/anomaly/ModDownload$Mod;)Z

    move-result v5

    .line 1029
    iget-object v7, p1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    if-eqz v5, :cond_0

    const-string v9, "\u00ab"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    goto :goto_0

    :cond_0
    const-string v9, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u00ab"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u00bb"

    :goto_0
    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const v8, -0x161d13

    invoke-virtual {p0, v7, v6, v8, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1030
    iget-object v6, p1, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    const-string v7, ""

    if-nez v6, :cond_1

    move-object v6, v7

    goto :goto_1

    :cond_1
    iget-object v6, p1, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    const-string v8, "github"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    const-string v6, "\u0441 \u0413\u0438\u0442\u0445\u0430\u0431\u0430 \u0430\u0432\u0442\u043e\u0440\u0430"

    goto :goto_1

    :cond_2
    iget-object v6, p1, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    const-string v8, "moddb"

    invoke-virtual {v6, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v6, "\u0441 ModDB"

    goto :goto_1

    :cond_3
    const-string v6, "\u0441\u043e \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u044b \u0430\u0432\u0442\u043e\u0440\u0430"

    .line 1031
    :goto_1
    invoke-static {p1}, Lru/stalker/anomaly/ModCatalog;->browserOnly(Lru/stalker/anomaly/ModDownload$Mod;)Z

    move-result v8

    if-eqz v8, :cond_4

    .line 1032
    const-string v6, "ModDB \u043e\u0442\u0434\u0430\u0451\u0442 \u0444\u0430\u0439\u043b\u044b \u0442\u043e\u043b\u044c\u043a\u043e \u0447\u0435\u0440\u0435\u0437 \u0431\u0440\u0430\u0443\u0437\u0435\u0440: \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0430\u0440\u0445\u0438\u0432, \u0437\u0430\u0442\u0435\u043c \u00ab\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u044b\u0439\u00bb"

    goto :goto_2

    :cond_4
    if-eqz v5, :cond_5

    .line 1033
    const-string v6, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u0442\u043e\u0439 \u0436\u0435 \u043a\u043d\u043e\u043f\u043a\u043e\u0439"

    goto :goto_2

    :cond_5
    const-string v8, "\u0410\u0440\u0445\u0438\u0432 \u043a\u0430\u0447\u0430\u0435\u0442\u0441\u044f "

    invoke-virtual {v8, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 1034
    :goto_2
    iget-wide v8, p1, Lru/stalker/anomaly/ModDownload$Mod;->size:J

    const-wide/16 v10, 0x0

    cmp-long v8, v8, v10

    if-lez v8, :cond_6

    iget-wide v7, p1, Lru/stalker/anomaly/ModDownload$Mod;->size:J

    invoke-static {v7, v8}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, " \u00b7 \u043e\u043a\u043e\u043b\u043e "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :cond_6
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const v7, -0x1361a2

    const/high16 v8, 0x41400000    # 12.0f

    .line 1032
    invoke-virtual {p0, v6, v8, v7, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v7, 0x3

    .line 1034
    invoke-virtual {p0, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 1032
    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1035
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v9, 0x0

    const/4 v10, -0x2

    invoke-direct {v6, v9, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1036
    invoke-static {p1}, Lru/stalker/anomaly/ModCatalog;->browserOnly(Lru/stalker/anomaly/ModDownload$Mod;)Z

    move-result v4

    .line 1037
    iget-object v6, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    if-eqz v4, :cond_7

    const-string v7, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u043d\u0430 ModDB"

    goto :goto_3

    :cond_7
    if-eqz v5, :cond_8

    const-string v7, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c"

    goto :goto_3

    :cond_8
    const-string v7, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    :goto_3
    const/high16 v11, 0x42280000    # 42.0f

    invoke-interface {v6, v7, v1, v11}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v6

    const/high16 v7, 0x41580000    # 13.5f

    if-eqz v4, :cond_9

    move v12, v7

    goto :goto_4

    :cond_9
    const/high16 v12, 0x41700000    # 15.0f

    .line 1038
    :goto_4
    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1039
    new-instance v12, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda1;

    invoke-direct {v12, p0, v4, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ModsPage;ZLru/stalker/anomaly/ModDownload$Mod;)V

    invoke-virtual {v6, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1043
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v4, :cond_a

    const/high16 v13, 0x43520000    # 210.0f

    goto :goto_5

    :cond_a
    const/high16 v13, 0x43300000    # 176.0f

    :goto_5
    invoke-virtual {p0, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    invoke-direct {v12, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v13, 0xa

    invoke-virtual {p0, v12, v13}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v2, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v6, 0x8

    if-eqz v4, :cond_c

    .line 1045
    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    if-eqz v5, :cond_b

    const-string v12, "\u041f\u0435\u0440\u0435\u0441\u0442\u0430\u0432\u0438\u0442\u044c"

    goto :goto_6

    :cond_b
    const-string v12, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u044b\u0439"

    :goto_6
    invoke-interface {v4, v12, v9, v11}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    .line 1046
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1047
    new-instance v3, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1048
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x435c0000    # 220.0f

    invoke-virtual {p0, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    invoke-direct {v3, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v3, v6}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_c
    if-eqz v5, :cond_d

    .line 1051
    iget-object v3, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v4, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-interface {v3, v4, v9, v11}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v3

    .line 1052
    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1053
    new-instance v4, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda3;

    invoke-direct {v4, p0, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1058
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x43040000    # 132.0f

    invoke-virtual {p0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p1, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p1, v6}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v2, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1060
    :cond_d
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1061
    const-string p1, "\u2713 \u041f\u0440\u043e\u0432\u0435\u0440\u0435\u043d \u043d\u0430 \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u044c \u0441 \u043d\u0430\u0448\u0438\u043c \u043f\u043e\u0440\u0442\u043e\u043c: \u0431\u0435\u0437 \u0448\u0435\u0439\u0434\u0435\u0440\u043e\u0432 \u0438 \u0434\u0432\u0438\u0436\u043a\u0430 \u0434\u043b\u044f \u041f\u041a."

    const v2, -0x7034a6

    invoke-virtual {p0, p1, v8, v2, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v1, 0x9

    .line 1062
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x41380000    # 11.5f

    const v1, -0x72655f

    .line 1063
    const-string v2, "\u041f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442 \u043c\u043e\u0434 \u0438 \u043f\u043e\u043a\u0430\u0436\u0435\u0442 \u0440\u0435\u0437\u0443\u043b\u044c\u0442\u0430\u0442. \u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c, \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0438 \u043f\u043e\u043c\u0435\u043d\u044f\u0442\u044c \u043f\u043e\u0440\u044f\u0434\u043e\u043a \u2014 \u0432 \u00ab\u041c\u043e\u0438\u0445 \u043c\u043e\u0434\u0430\u0445\u00bb."

    invoke-virtual {p0, v2, p1, v1, v9}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v1, 0x6

    .line 1064
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private chosenParts(Lru/stalker/anomaly/ModDownload$Mod;Lru/stalker/anomaly/ModDownload$Installed;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/anomaly/ModDownload$Mod;",
            "Lru/stalker/anomaly/ModDownload$Installed;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1310
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1311
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->prefs:Landroid/content/SharedPreferences;

    iget-object v2, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mod_parts_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1313
    const-string p2, ","

    invoke-virtual {v1, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length v1, p2

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_4

    aget-object v3, p2, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    if-eqz p2, :cond_2

    .line 1314
    iget-boolean v1, p2, Lru/stalker/anomaly/ModDownload$Installed;->manual:Z

    if-nez v1, :cond_2

    .line 1315
    iget-object p2, p2, Lru/stalker/anomaly/ModDownload$Installed;->parts:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 1317
    :cond_2
    iget-object p2, p1, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModDownload$Part;

    iget-boolean v2, v1, Lru/stalker/anomaly/ModDownload$Part;->def:Z

    if-eqz v2, :cond_3

    iget-object v1, v1, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1319
    :cond_4
    :goto_2
    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/anomaly/ModDownload$Part;

    iget-boolean v1, p2, Lru/stalker/anomaly/ModDownload$Part;->required:Z

    if-eqz v1, :cond_5

    iget-object p2, p2, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    return-object v0
.end method

.method private static count(I)Ljava/lang/String;
    .locals 2

    .line 1720
    sget-object v0, Lru/stalker/anomaly/ModsPage;->RU:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%,d"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2c

    const/16 v1, 0xa0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private cover(Lru/stalker/anomaly/ModDownload$Mod;I)Landroid/widget/ImageView;
    .locals 4

    .line 1384
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1385
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1387
    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->tags:Ljava/util/List;

    const-string v2, "\u041e\u0440\u0443\u0436\u0438\u0435"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "cover_weapons"

    goto :goto_1

    :cond_0
    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->tags:Ljava/util/List;

    const-string v2, "\u0417\u0432\u0443\u043a"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "cover_sound"

    goto :goto_1

    .line 1388
    :cond_1
    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->tags:Ljava/util/List;

    const-string v2, "\u0413\u0440\u0430\u0444\u0438\u043a\u0430"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->tags:Ljava/util/List;

    const-string v2, "\u0422\u0435\u043a\u0441\u0442\u0443\u0440\u044b"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_0

    :cond_2
    const-string v1, "cover_generic"

    goto :goto_1

    :cond_3
    :goto_0
    const-string v1, "cover_graphics"

    .line 1389
    :goto_1
    iget-object v2, p1, Lru/stalker/anomaly/ModDownload$Mod;->coverAsset:Ljava/lang/String;

    if-eqz v2, :cond_4

    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    iget-object v3, p1, Lru/stalker/anomaly/ModDownload$Mod;->coverAsset:Ljava/lang/String;

    invoke-static {v2, v3}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_2
    if-nez v2, :cond_5

    .line 1390
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v2, v1}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    :cond_5
    if-eqz v2, :cond_6

    .line 1391
    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1392
    :cond_6
    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->cover:Ljava/lang/String;

    if-eqz v1, :cond_7

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->cover:Ljava/lang/String;

    invoke-static {v1, p1, v0, p2}, Lru/stalker/anomaly/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    :cond_7
    return-object v0
.end method

.method private detail(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 692
    iget-object v2, v0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v2

    .line 693
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v4, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 694
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 695
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 696
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41800000    # 16.0f

    .line 697
    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {v0, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {v0, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v0, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v5, v6, v8, v10, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 698
    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 701
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u2039  \u0412\u0438\u0442\u0440\u0438\u043d\u0430  /  "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v8, 0x41400000    # 12.0f

    const v9, -0x72655f

    invoke-virtual {v0, v6, v8, v9, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 702
    new-instance v10, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda24;

    invoke-direct {v10, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda24;-><init>(Lru/stalker/anomaly/ModsPage;)V

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v10, 0x40000000    # 2.0f

    .line 703
    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    const/high16 v12, 0x40800000    # 4.0f

    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v6, v13, v11, v13, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 704
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 705
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v11, 0x10

    .line 706
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 707
    iget-object v12, v1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    sget-object v14, Lru/stalker/anomaly/ModsPage;->RU:Ljava/util/Locale;

    invoke-virtual {v12, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    const/high16 v14, 0x41c00000    # 24.0f

    const v15, -0x161d13

    invoke-virtual {v0, v12, v14, v15, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    const v14, 0x3dcccccd    # 0.1f

    .line 708
    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 709
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 710
    iget-object v12, v1, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\u0412\u0415\u0420\u0421\u0418\u042f "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const v14, -0x267fc9

    invoke-virtual {v0, v12, v14}, Lru/stalker/anomaly/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v12

    .line 711
    invoke-virtual {v0}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    const/16 v15, 0xa

    invoke-virtual {v0, v14, v15}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v6, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 712
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 715
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 716
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x8

    .line 717
    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v5, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 718
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/ModsPage;->gallery(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;

    move-result-object v14

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const v7, 0x3fcccccd    # 1.6f

    invoke-direct {v10, v13, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 719
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v14, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v10, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 720
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 721
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v14, v13, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 722
    invoke-virtual {v0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iput v11, v14, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 723
    invoke-virtual {v6, v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 724
    new-instance v6, Lru/stalker/anomaly/ModsPage$Aspect;

    iget-object v11, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const v14, 0x3ef0a3d7    # 0.47f

    invoke-direct {v6, v11, v14}, Lru/stalker/anomaly/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const v11, -0xeaebf1

    const/high16 v14, 0x40c00000    # 6.0f

    .line 725
    invoke-virtual {v0, v6, v14, v11}, Lru/stalker/anomaly/ModsPage;->rounded(Landroid/view/View;FI)V

    const/16 v11, 0x2bc

    .line 726
    invoke-direct {v0, v1, v11}, Lru/stalker/anomaly/ModsPage;->cover(Lru/stalker/anomaly/ModDownload$Mod;I)Landroid/widget/ImageView;

    move-result-object v11

    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v14, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v11, v14}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 727
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 728
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->about:Ljava/lang/String;

    const v11, -0x231b19

    invoke-virtual {v0, v6, v8, v11, v13}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const v14, 0x3f8f5c29    # 1.12f

    const/4 v7, 0x0

    .line 729
    invoke-virtual {v6, v7, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v14, 0x7

    .line 730
    invoke-virtual {v0, v14}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v10, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 731
    iget-object v6, v0, Lru/stalker/anomaly/ModsPage;->stats:Ljava/util/Map;

    iget-object v7, v1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/anomaly/ModApi$Stat;

    .line 732
    iget-boolean v7, v1, Lru/stalker/anomaly/ModDownload$Mod;->external:Z

    const-string v16, "\u2014"

    const/4 v14, 0x3

    if-eqz v7, :cond_2

    .line 733
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    if-eqz v6, :cond_0

    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    const-string v7, "moddb"

    invoke-virtual {v6, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_0

    const-string v6, "ModDB"

    goto :goto_0

    :cond_0
    const-string v6, "\u0413\u0438\u0442\u0445\u0430\u0431"

    :goto_0
    const-string v7, "\u0418\u0421\u0422\u041e\u0427\u041d\u0418\u041a"

    invoke-direct {v0, v7, v6, v11}, Lru/stalker/anomaly/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v10, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 734
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    const-string v6, "\u043f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f"

    goto :goto_1

    :cond_1
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    :goto_1
    const-string v7, "\u0412\u0415\u0420\u0421\u0418\u042f"

    invoke-direct {v0, v7, v6, v11}, Lru/stalker/anomaly/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v14}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v10, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 736
    :cond_2
    invoke-static {v6}, Lru/stalker/anomaly/ModsPage;->reviewWord(Lru/stalker/anomaly/ModApi$Stat;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6}, Lru/stalker/anomaly/ModsPage;->reviewColor(Lru/stalker/anomaly/ModApi$Stat;)I

    move-result v8

    const-string v9, "\u041e\u0426\u0415\u041d\u041a\u0418"

    invoke-direct {v0, v9, v7, v8}, Lru/stalker/anomaly/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v10, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v6, :cond_3

    move-object/from16 v6, v16

    goto :goto_2

    .line 737
    :cond_3
    iget v6, v6, Lru/stalker/anomaly/ModApi$Stat;->downloads:I

    invoke-static {v6}, Lru/stalker/anomaly/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v6

    :goto_2
    const-string v7, "\u0421\u041a\u0410\u0427\u0418\u0412\u0410\u041d\u0418\u0419"

    invoke-direct {v0, v7, v6, v11}, Lru/stalker/anomaly/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v14}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v10, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 739
    :goto_3
    iget-wide v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->size:J

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-lez v6, :cond_4

    iget-wide v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->size:J

    invoke-static {v6, v7}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v16

    :cond_4
    move-object/from16 v6, v16

    const-string v7, "\u0420\u0410\u0417\u041c\u0415\u0420"

    invoke-direct {v0, v7, v6, v11}, Lru/stalker/anomaly/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v14}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v10, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 740
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    const-string v7, "\u0410\u0412\u0422\u041e\u0420\u042b"

    if-nez v6, :cond_5

    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-direct {v0, v7, v6, v11}, Lru/stalker/anomaly/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v14}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v10, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    :cond_5
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->tags:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_6

    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->tags:Ljava/util/List;

    invoke-direct {v0, v6}, Lru/stalker/anomaly/ModsPage;->tags(Ljava/util/List;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v10, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 744
    :cond_6
    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/ModsPage;->installBox(Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;

    move-result-object v6

    const/16 v8, 0xc

    invoke-virtual {v0, v8}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 745
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/ModsPage;->warningBox(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v0, v15}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 748
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 749
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0xe

    .line 750
    invoke-virtual {v0, v8}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v5, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 751
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 752
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 753
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const v10, 0x3fcccccd    # 1.6f

    invoke-direct {v8, v13, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 754
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v8, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 755
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 756
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v10, v13, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v9, 0x41400000    # 12.0f

    .line 757
    invoke-virtual {v0, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    iput v15, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 758
    invoke-virtual {v6, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 760
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->description:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_7

    .line 761
    const-string v6, "\u041e\u0411 \u042d\u0422\u041e\u041c \u041c\u041e\u0414\u0415"

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 762
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->description:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_4
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    const/high16 v10, 0x41500000    # 13.0f

    .line 763
    invoke-virtual {v0, v9, v10, v11, v13}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const v10, 0x3f970a3d    # 1.18f

    const/4 v15, 0x0

    .line 764
    invoke-virtual {v9, v15, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v10, 0x7

    .line 765
    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v5, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    .line 768
    :cond_7
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->features:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_b

    .line 769
    const-string v6, "\u041e\u0421\u041e\u0411\u0415\u041d\u041d\u041e\u0421\u0422\u0418"

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    const/16 v9, 0x10

    invoke-virtual {v0, v9}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 772
    iget-object v6, v1, Lru/stalker/anomaly/ModDownload$Mod;->features:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    const/4 v9, 0x0

    move v10, v13

    :goto_5
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_a

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, [Ljava/lang/String;

    if-nez v10, :cond_8

    .line 774
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v9, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 775
    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v11, 0x7

    .line 776
    invoke-virtual {v0, v11}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v5, v9, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    :cond_8
    const/4 v11, 0x7

    .line 778
    :goto_6
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    invoke-direct {v14, v13, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x41000000    # 8.0f

    if-ne v10, v4, :cond_9

    .line 779
    invoke-virtual {v0, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iput v12, v14, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 780
    :cond_9
    aget-object v12, v15, v13

    aget-object v15, v15, v4

    invoke-direct {v0, v12, v15}, Lru/stalker/anomaly/ModsPage;->feature(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v9, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    .line 781
    rem-int/lit8 v10, v10, 0x2

    const v11, -0x231b19

    const/16 v12, 0x8

    const/4 v14, 0x3

    goto :goto_5

    :cond_a
    if-ne v10, v4, :cond_b

    .line 783
    new-instance v6, Landroid/view/View;

    iget-object v10, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v10, v13, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v11, 0x8

    invoke-virtual {v0, v10, v11}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v9, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 785
    :cond_b
    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/ModsPage;->partsList(Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;

    move-result-object v6

    const/high16 v9, 0x41380000    # 11.5f

    if-eqz v6, :cond_c

    .line 787
    const-string v10, "\u0414\u041e\u041f\u041e\u041b\u041d\u0415\u041d\u0418\u042f"

    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    const/16 v11, 0x10

    invoke-virtual {v0, v11}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 788
    const-string v10, "\u0421\u0442\u0430\u0432\u044f\u0442\u0441\u044f \u0432\u043c\u0435\u0441\u0442\u0435 \u0441 \u043c\u043e\u0434\u043e\u043c; \u0432\u044b\u0431\u043e\u0440 \u043c\u043e\u0436\u043d\u043e \u043f\u043e\u043c\u0435\u043d\u044f\u0442\u044c \u0438 \u043d\u0430\u0436\u0430\u0442\u044c \u00ab\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c\u00bb."

    const v11, -0x72655f

    invoke-virtual {v0, v10, v9, v11, v13}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const/4 v11, 0x3

    .line 789
    invoke-virtual {v0, v11}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v10, 0x6

    .line 790
    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 793
    :cond_c
    iget-boolean v5, v1, Lru/stalker/anomaly/ModDownload$Mod;->external:Z

    if-nez v5, :cond_d

    .line 794
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/ModsPage;->reviewsBox(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 795
    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/ModsPage;->myRatingBox(Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;

    move-result-object v2

    const/16 v5, 0xa

    invoke-virtual {v0, v5}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v8, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 797
    :cond_d
    iget-object v2, v1, Lru/stalker/anomaly/ModDownload$Mod;->requirements:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_f

    .line 798
    const-string v2, "\u0422\u0420\u0415\u0411\u041e\u0412\u0410\u041d\u0418\u042f"

    invoke-virtual {v0, v2}, Lru/stalker/anomaly/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 799
    iget-object v5, v1, Lru/stalker/anomaly/ModDownload$Mod;->requirements:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->bullet(Ljava/lang/String;)Landroid/view/View;

    move-result-object v6

    const/4 v10, 0x5

    invoke-virtual {v0, v10}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v2, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7

    :cond_e
    const/16 v6, 0xa

    .line 800
    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 802
    :cond_f
    invoke-virtual {v0, v7}, Lru/stalker/anomaly/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 803
    iget-object v5, v1, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_10

    iget-object v5, v1, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    const/high16 v6, 0x41400000    # 12.0f

    const v7, -0x231b19

    invoke-virtual {v0, v5, v6, v7, v13}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x5

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 804
    :cond_10
    iget-object v5, v1, Lru/stalker/anomaly/ModDownload$Mod;->port:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_11

    iget-object v5, v1, Lru/stalker/anomaly/ModDownload$Mod;->port:Ljava/lang/String;

    const v11, -0x72655f

    invoke-virtual {v0, v5, v9, v11, v13}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x4

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 805
    :cond_11
    iget-object v5, v1, Lru/stalker/anomaly/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_12

    .line 806
    iget-object v5, v1, Lru/stalker/anomaly/ModDownload$Mod;->sourceTitle:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  \u203a"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v6, -0x1361a2

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v0, v5, v9, v6, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x40c00000    # 6.0f

    .line 807
    invoke-virtual {v0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v4, v13, v5, v13, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 808
    new-instance v5, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda25;

    invoke-direct {v5, v0, v1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda25;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x2

    .line 809
    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_12
    const/16 v5, 0xa

    .line 811
    invoke-virtual {v0, v5}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v8, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3
.end method

.method private fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 5

    .line 1397
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1398
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41200000    # 10.0f

    const v3, -0x72655f

    const/4 v4, 0x1

    .line 1399
    invoke-virtual {p0, p1, v2, v3, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v2, 0x3dcccccd    # 0.1f

    .line 1400
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v2, 0x42b80000    # 92.0f

    .line 1401
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1402
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    .line 1403
    invoke-virtual {p0, p2, p1, p3, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    .line 1404
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1405
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1406
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private feature(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 7

    .line 1435
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1436
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1437
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 1438
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x22000000

    .line 1439
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 1440
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const v5, 0x26e07f30

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1441
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1442
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    const/high16 v6, 0x41100000    # 9.0f

    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v0, v4, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1443
    new-instance v2, Landroid/view/View;

    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1444
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v5, 0x40000000    # 2.0f

    .line 1445
    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v5, -0x267fc9

    .line 1446
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1447
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1448
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1449
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1450
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41580000    # 13.5f

    const v6, -0x161d13

    .line 1451
    invoke-virtual {p0, p1, v5, v6, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    const v4, -0x72655f

    .line 1452
    invoke-virtual {p0, p2, p1, v4, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x0

    const v4, 0x3f8ccccd    # 1.1f

    .line 1453
    invoke-virtual {p1, p2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 p2, 0x3

    .line 1454
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1455
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 p2, 0x9

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private fillCatalog(Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModDownload$Mod;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 525
    iget-object v2, v0, Lru/stalker/anomaly/ModsPage;->searchQuery:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    const/16 v4, 0xa

    if-nez v2, :cond_2

    .line 527
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 528
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_0
    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v8, v0, Lru/stalker/anomaly/ModsPage;->searchQuery:Ljava/lang/String;

    invoke-static {v7, v8}, Lru/stalker/anomaly/ModsPage;->matches(Lru/stalker/anomaly/ModDownload$Mod;Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-interface {v5, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 529
    :cond_1
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_3

    .line 530
    iget-object v2, v0, Lru/stalker/anomaly/ModsPage;->searchQuery:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u041f\u043e \u0437\u0430\u043f\u0440\u043e\u0441\u0443 \u00ab"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb \u043c\u043e\u0434\u043e\u0432 \u043d\u0435\u0442."

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2, v3}, Lru/stalker/anomaly/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v4}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_2
    move-object/from16 v5, p2

    .line 534
    :cond_3
    iget-boolean v6, v0, Lru/stalker/anomaly/ModsPage;->installedOnly:Z

    const/4 v7, 0x0

    if-nez v6, :cond_4

    if-eqz v2, :cond_4

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModDownload$Mod;

    invoke-direct {v0, v2}, Lru/stalker/anomaly/ModsPage;->hero(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, v4}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 536
    :cond_4
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    .line 537
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_8

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/anomaly/ModDownload$Mod;

    .line 538
    iget-boolean v8, v6, Lru/stalker/anomaly/ModDownload$Mod;->external:Z

    if-eqz v8, :cond_6

    iget-object v8, v6, Lru/stalker/anomaly/ModDownload$Mod;->category:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_5

    const-string v8, "\u0420\u0430\u0437\u043d\u043e\u0435"

    goto :goto_2

    :cond_5
    iget-object v8, v6, Lru/stalker/anomaly/ModDownload$Mod;->category:Ljava/lang/String;

    goto :goto_2

    :cond_6
    const-string v8, "\u041f\u0435\u0440\u0435\u043d\u0435\u0441\u0435\u043d\u044b \u043d\u0430\u043c\u0438"

    .line 539
    :goto_2
    invoke-virtual {v2, v8}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/util/List;

    if-nez v9, :cond_7

    .line 540
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2, v8, v9}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 541
    :cond_7
    invoke-interface {v9, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 543
    :cond_8
    const-string v18, "\u0411\u0438\u0431\u043b\u0438\u043e\u0442\u0435\u043a\u0438"

    const-string v19, "\u0420\u0430\u0437\u043d\u043e\u0435"

    const-string v10, "\u041f\u0435\u0440\u0435\u043d\u0435\u0441\u0435\u043d\u044b \u043d\u0430\u043c\u0438"

    const-string v11, "\u0413\u0440\u0430\u0444\u0438\u043a\u0430"

    const-string v12, "\u041e\u0440\u0443\u0436\u0438\u0435"

    const-string v13, "\u0413\u0435\u0439\u043c\u043f\u043b\u0435\u0439"

    const-string v14, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    const-string v15, "\u0417\u0432\u0443\u043a"

    const-string v16, "\u0421\u044e\u0436\u0435\u0442"

    const-string v17, "\u0418\u0441\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f"

    filled-new-array/range {v10 .. v19}, [Ljava/lang/String;

    move-result-object v5

    .line 544
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    move v8, v7

    :goto_3
    if-ge v8, v4, :cond_a

    .line 545
    aget-object v9, v5, v8

    invoke-virtual {v2, v9}, Ljava/util/LinkedHashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_9
    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    .line 546
    :cond_a
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_b
    :goto_4
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_c

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface {v6, v8}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 547
    :cond_c
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_12

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 548
    invoke-virtual {v2, v6}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    .line 549
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v10, 0x10

    .line 550
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v10, 0x41500000    # 13.0f

    const v11, -0x1361a2

    .line 551
    const-string v12, "\u2044\u2044\u2044"

    const/4 v13, 0x1

    invoke-virtual {v0, v12, v10, v11, v13}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 552
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 553
    sget-object v10, Lru/stalker/anomaly/ModsPage;->RU:Ljava/util/Locale;

    invoke-virtual {v6, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const/high16 v10, 0x41600000    # 14.0f

    const v11, -0x161d13

    invoke-virtual {v0, v6, v10, v11, v13}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const v10, 0x3e23d70a    # 0.16f

    .line 554
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 555
    invoke-virtual {v0}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    const/16 v11, 0x8

    invoke-virtual {v0, v10, v11}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v9, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 556
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const/high16 v10, 0x41300000    # 11.0f

    const v12, -0x72655f

    invoke-virtual {v0, v6, v10, v12, v13}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 557
    invoke-virtual {v0}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v0, v10, v11}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v9, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/16 v6, 0x12

    .line 558
    invoke-virtual {v0, v6}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 562
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lru/stalker/anomaly/ModDownload$Mod;

    invoke-direct {v0, v9}, Lru/stalker/anomaly/ModsPage;->card(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;

    move-result-object v9

    invoke-interface {v6, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 563
    :cond_e
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move-object v9, v3

    move v8, v7

    :goto_6
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, -0x1

    const/4 v14, 0x3

    if-eqz v10, :cond_11

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/view/View;

    if-nez v8, :cond_f

    .line 565
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v15, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v9, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 566
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 567
    invoke-virtual {v0, v11}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v1, v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 569
    :cond_f
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v15, v7, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v8, :cond_10

    const/high16 v12, 0x41200000    # 10.0f

    .line 570
    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iput v12, v15, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 571
    :cond_10
    invoke-virtual {v9, v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    .line 572
    rem-int/2addr v8, v14

    goto :goto_6

    :cond_11
    :goto_7
    if-eqz v8, :cond_d

    if-ge v8, v14, :cond_d

    .line 575
    new-instance v6, Landroid/view/View;

    iget-object v10, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v10, v4}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v9, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_7

    :cond_12
    return-void
.end method

.method private fullscreen(Ljava/util/List;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModDownload$Shot;",
            ">;)V"
        }
    .end annotation

    .line 934
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 935
    :cond_0
    new-instance v5, Landroid/app/Dialog;

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const v1, 0x103000a

    invoke-direct {v5, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 936
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, -0x1000000

    .line 937
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 938
    new-instance v3, Landroid/widget/ImageView;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 939
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 940
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 941
    const-string v1, ""

    const/high16 v4, 0x41600000    # 14.0f

    const v6, -0x161d13

    const/4 v7, 0x1

    invoke-virtual {p0, v1, v4, v6, v7}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    const/16 v1, 0x11

    .line 942
    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 943
    invoke-virtual {p0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-virtual {p0, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    invoke-virtual {p0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    invoke-virtual {p0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v11, v9, v12, v13, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 944
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v12, -0x30000000

    const/4 v13, 0x0

    filled-new-array {v12, v13}, [I

    move-result-object v12

    invoke-direct {v4, v9, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 945
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x2

    const/16 v12, 0x50

    invoke-direct {v4, v2, v9, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v11, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 946
    const-string v2, "\u2715"

    invoke-virtual {p0, v2, v8, v6, v7}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 947
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 948
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-virtual {p0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {p0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const v7, 0x800035

    invoke-direct {v1, v6, v4, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 949
    invoke-virtual {p0, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {p0, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v1, v13, v4, v6, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 950
    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 951
    new-instance v1, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda15;

    invoke-direct {v1, v5}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda15;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 952
    iget v1, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    filled-new-array {v1}, [I

    move-result-object v4

    .line 953
    new-instance v6, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda16;

    move-object v7, p0

    move-object v9, p1

    move-object v10, v3

    move-object v8, v4

    invoke-direct/range {v6 .. v11}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda16;-><init>(Lru/stalker/anomaly/ModsPage;[ILjava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    move-object v2, v7

    .line 960
    new-instance p1, Landroid/view/GestureDetector;

    iget-object v7, v2, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    new-instance v1, Lru/stalker/anomaly/ModsPage$5;

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/ModsPage$5;-><init>(Lru/stalker/anomaly/ModsPage;Landroid/widget/ImageView;[ILandroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-direct {p1, v7, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 982
    new-instance v1, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda17;

    invoke-direct {v1, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda17;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 983
    invoke-virtual {v5, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 984
    invoke-static {v0}, Lru/stalker/anomaly/Lang;->watch(Landroid/view/View;)V

    .line 985
    new-instance p1, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda18;

    invoke-direct {p1, p0, v4}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda18;-><init>(Lru/stalker/anomaly/ModsPage;[I)V

    invoke-virtual {v5, p1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 989
    invoke-interface {v6}, Ljava/lang/Runnable;->run()V

    .line 990
    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private gallery(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 817
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v10, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 818
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 819
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, v0, Lru/stalker/anomaly/ModDownload$Mod;->gallery:Ljava/util/List;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 820
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v0, Lru/stalker/anomaly/ModDownload$Mod;->cover:Ljava/lang/String;

    if-eqz v4, :cond_0

    .line 821
    new-instance v4, Lru/stalker/anomaly/ModDownload$Shot;

    invoke-direct {v4}, Lru/stalker/anomaly/ModDownload$Shot;-><init>()V

    .line 822
    iget-object v5, v0, Lru/stalker/anomaly/ModDownload$Mod;->cover:Ljava/lang/String;

    iput-object v5, v4, Lru/stalker/anomaly/ModDownload$Shot;->url:Ljava/lang/String;

    .line 823
    iget-object v5, v0, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    iput-object v5, v4, Lru/stalker/anomaly/ModDownload$Shot;->caption:Ljava/lang/String;

    .line 824
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 826
    :cond_0
    new-instance v4, Lru/stalker/anomaly/ModsPage$Aspect;

    iget-object v5, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const/high16 v11, 0x3f100000    # 0.5625f

    invoke-direct {v4, v5, v11}, Lru/stalker/anomaly/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const/high16 v5, 0x41000000    # 8.0f

    const v12, -0xeaebf1

    .line 827
    invoke-virtual {v1, v4, v5, v12}, Lru/stalker/anomaly/ModsPage;->rounded(Landroid/view/View;FI)V

    move-object v6, v3

    .line 828
    new-instance v3, Landroid/widget/ImageView;

    iget-object v7, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 829
    sget-object v7, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 830
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v7, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v7}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 831
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_3

    .line 833
    iget-object v7, v0, Lru/stalker/anomaly/ModDownload$Mod;->coverAsset:Ljava/lang/String;

    if-eqz v7, :cond_1

    iget-object v7, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    iget-object v0, v0, Lru/stalker/anomaly/ModDownload$Mod;->coverAsset:Ljava/lang/String;

    invoke-static {v7, v0}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_2

    .line 834
    iget-object v0, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const-string v7, "cover_generic"

    invoke-static {v0, v7}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_2
    if-eqz v0, :cond_3

    .line 835
    invoke-virtual {v3, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 837
    :cond_3
    new-instance v0, Landroid/view/View;

    iget-object v7, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 838
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, -0x1ff7f7fa

    const v14, 0x80806

    filled-new-array {v9, v14}, [I

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v0, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 839
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x42580000    # 54.0f

    invoke-virtual {v1, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    const/16 v9, 0x50

    invoke-direct {v7, v13, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v0, v7}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 840
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v7, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x10

    .line 841
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 842
    invoke-virtual {v1, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-virtual {v1, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    const/high16 v14, 0x41100000    # 9.0f

    invoke-virtual {v1, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    const/4 v15, 0x0

    invoke-virtual {v0, v8, v15, v7, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v7, 0x41480000    # 12.5f

    const v8, -0x161d13

    .line 843
    const-string v14, ""

    invoke-virtual {v1, v14, v7, v8, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 844
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 845
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 846
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    invoke-direct {v8, v15, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 847
    const-string v8, "\u0418\u041b\u041b\u042e\u0421\u0422\u0420\u0410\u0426\u0418\u042f"

    const v12, -0x72655f

    invoke-virtual {v1, v8, v12}, Lru/stalker/anomaly/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v8

    const/16 v15, 0x8

    .line 848
    invoke-virtual {v8, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 849
    invoke-virtual {v1}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v5, v15}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v0, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v5, 0x41300000    # 11.0f

    .line 850
    invoke-virtual {v1, v14, v5, v12, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 851
    invoke-virtual {v1}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v1, v12, v15}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v0, v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 852
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v13, v11, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v4, v0, v12}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 853
    const-string v0, "\u2039"

    invoke-direct {v1, v0}, Lru/stalker/anomaly/ModsPage;->arrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    .line 854
    const-string v9, "\u203a"

    invoke-direct {v1, v9}, Lru/stalker/anomaly/ModsPage;->arrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    .line 855
    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 856
    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 857
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x41f00000    # 30.0f

    invoke-virtual {v1, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    invoke-virtual {v1, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    const v13, 0x800013

    invoke-direct {v12, v15, v11, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 858
    invoke-virtual {v1, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    iput v13, v12, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 859
    invoke-virtual {v4, v0, v12}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 860
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v1, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    invoke-virtual {v1, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    const v15, 0x800015

    invoke-direct {v12, v13, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 861
    invoke-virtual {v1, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iput v11, v12, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 862
    invoke-virtual {v4, v9, v12}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 863
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 865
    new-instance v4, Landroid/widget/HorizontalScrollView;

    iget-object v11, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v11}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    .line 866
    invoke-virtual {v4, v11}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    move-object v12, v7

    .line 867
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 868
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 869
    invoke-virtual {v4, v7}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    const/4 v13, 0x7

    .line 870
    invoke-virtual {v1, v13}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v10, v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 872
    new-array v13, v2, [Ljava/lang/Runnable;

    move-object v2, v6

    move-object v6, v5

    move-object v5, v8

    move-object v8, v0

    .line 873
    new-instance v0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda5;

    move-object v4, v12

    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/ModsPage;Ljava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V

    aput-object v0, v13, v11

    const/4 v11, 0x0

    .line 890
    :goto_1
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v11, v0, :cond_5

    .line 892
    new-instance v0, Lru/stalker/anomaly/ModsPage$Aspect;

    iget-object v4, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const/high16 v5, 0x3f100000    # 0.5625f

    invoke-direct {v0, v4, v5}, Lru/stalker/anomaly/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const/high16 v4, 0x40800000    # 4.0f

    const v6, -0xeaebf1

    .line 893
    invoke-virtual {v1, v0, v4, v6}, Lru/stalker/anomaly/ModsPage;->rounded(Landroid/view/View;FI)V

    .line 894
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 895
    invoke-virtual {v1, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v12, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v4, 0x0

    .line 896
    invoke-virtual {v12, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 897
    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage$Aspect;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 898
    new-instance v4, Landroid/widget/ImageView;

    iget-object v12, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 899
    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 900
    iget-object v12, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lru/stalker/anomaly/ModDownload$Shot;

    iget-object v14, v14, Lru/stalker/anomaly/ModDownload$Shot;->url:Ljava/lang/String;

    const/16 v15, 0xf0

    invoke-static {v12, v14, v4, v15}, Lru/stalker/anomaly/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    .line 901
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v12, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v12}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 902
    new-instance v4, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda6;

    invoke-direct {v4, v1, v11, v13}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/ModsPage;I[Ljava/lang/Runnable;)V

    invoke-virtual {v0, v4}, Lru/stalker/anomaly/ModsPage$Aspect;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 906
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42b00000    # 88.0f

    invoke-virtual {v1, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    const/4 v15, -0x2

    invoke-direct {v4, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v11, :cond_4

    const/high16 v12, 0x40c00000    # 6.0f

    .line 907
    invoke-virtual {v1, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 908
    :cond_4
    invoke-virtual {v7, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 910
    :cond_5
    new-instance v0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda7;

    invoke-direct {v0, v1, v13}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/ModsPage;[Ljava/lang/Runnable;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 911
    new-instance v0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda8;

    invoke-direct {v0, v1, v13}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/ModsPage;[Ljava/lang/Runnable;)V

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 912
    new-instance v0, Landroid/view/GestureDetector;

    iget-object v4, v1, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    new-instance v5, Lru/stalker/anomaly/ModsPage$4;

    invoke-direct {v5, v1, v2, v13}, Lru/stalker/anomaly/ModsPage$4;-><init>(Lru/stalker/anomaly/ModsPage;Ljava/util/List;[Ljava/lang/Runnable;)V

    invoke-direct {v0, v4, v5}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 927
    new-instance v2, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda9;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda9;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const/4 v4, 0x0

    .line 928
    aget-object v0, v13, v4

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-object v10
.end method

.method private gameDirOrDefault()Ljava/io/File;
    .locals 1

    .line 367
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 368
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ModsPage$Host;->downloadDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private hero(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;
    .locals 11

    .line 583
    new-instance v0, Lru/stalker/anomaly/ModsPage$Aspect;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const v2, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const/high16 v1, 0x41200000    # 10.0f

    const v2, -0xeaebf1

    .line 584
    invoke-virtual {p0, v0, v1, v2}, Lru/stalker/anomaly/ModsPage;->rounded(Landroid/view/View;FI)V

    const/16 v1, 0x578

    .line 585
    invoke-direct {p0, p1, v1}, Lru/stalker/anomaly/ModsPage;->cover(Lru/stalker/anomaly/ModDownload$Mod;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 586
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 587
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 588
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0x3ff7f7fa

    const v6, 0x10080806

    const v7, -0xdf7f7fa

    filled-new-array {v7, v5, v6}, [I

    move-result-object v5

    invoke-direct {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 590
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 592
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 593
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 594
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41900000    # 18.0f

    .line 595
    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v1, v5, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v5, 0x41280000    # 10.5f

    const v7, -0x1361a2

    .line 596
    const-string v8, "\u0413\u041b\u0410\u0412\u041d\u041e\u0415 \u041d\u0410 \u0412\u0418\u0422\u0420\u0418\u041d\u0415"

    invoke-virtual {p0, v8, v5, v7, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v7, 0x3e0f5c29    # 0.14f

    .line 597
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 598
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 599
    iget-object v5, p1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    sget-object v7, Lru/stalker/anomaly/ModsPage;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const/high16 v7, 0x41e00000    # 28.0f

    const v8, -0x161d13

    invoke-virtual {p0, v5, v7, v8, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v7, 0x3dcccccd    # 0.1f

    .line 600
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 v7, 0x2

    .line 601
    invoke-virtual {p0, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 602
    iget-object v5, p1, Lru/stalker/anomaly/ModDownload$Mod;->tagline:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    iget-object v5, p1, Lru/stalker/anomaly/ModDownload$Mod;->about:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v5, p1, Lru/stalker/anomaly/ModDownload$Mod;->tagline:Ljava/lang/String;

    :goto_0
    const v8, -0x231b19

    const/high16 v9, 0x41500000    # 13.0f

    const/4 v10, 0x0

    invoke-virtual {p0, v5, v9, v8, v10}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 603
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 604
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v7, 0x0

    const v8, 0x3f8ccccd    # 1.1f

    .line 605
    invoke-virtual {v5, v7, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v7, 0x5

    .line 606
    invoke-virtual {p0, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 607
    invoke-direct {p0, p1, v9}, Lru/stalker/anomaly/ModsPage;->statsLine(Lru/stalker/anomaly/ModDownload$Mod;F)Landroid/view/View;

    move-result-object v5

    const/16 v7, 0x8

    invoke-virtual {p0, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 608
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 609
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 610
    iget-object v7, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v8, "\u041f\u043e\u0434\u0440\u043e\u0431\u043d\u0435\u0435"

    const/high16 v9, 0x42200000    # 40.0f

    invoke-interface {v7, v8, v2, v9}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v7, 0x41600000    # 14.0f

    .line 611
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 612
    new-instance v7, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda40;

    invoke-direct {v7, p0, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda40;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 613
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x43200000    # 160.0f

    invoke-virtual {p0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 614
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->stateLabel(Lru/stalker/anomaly/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_1

    .line 615
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->stateLabel(Lru/stalker/anomaly/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->stateColor(Lru/stalker/anomaly/ModDownload$Mod;)I

    move-result v7

    invoke-virtual {p0, v2, v7}, Lru/stalker/anomaly/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 616
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 617
    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 618
    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 619
    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    const/16 v2, 0xa

    .line 621
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 622
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x435c0000    # 220.0f

    .line 623
    invoke-virtual {p0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iput v4, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 624
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 626
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 627
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const v4, 0x3de147ae    # 0.11f

    const/high16 v5, 0x41800000    # 16.0f

    const-string v6, "frame_card_o"

    invoke-static {v2, v6, v4, v5, v10}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 628
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 629
    new-instance v1, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda41;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda41;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ModsPage$Aspect;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private installBox(Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;
    .locals 14

    .line 1069
    iget-boolean v0, p1, Lru/stalker/anomaly/ModDownload$Mod;->external:Z

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/ModsPage;->catalogBox(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;

    move-result-object v0

    return-object v0

    .line 1070
    :cond_0
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 1071
    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1072
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, -0xe0e7ed

    const v5, -0xeaebf1

    filled-new-array {v4, v5}, [I

    move-result-object v4

    invoke-direct {v1, v2, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 1073
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 1074
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const v5, 0x55e07f30

    invoke-virtual {v1, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1075
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 1076
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x41300000    # 11.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-virtual {v11, v4, v5, v1, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1078
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 1079
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 1080
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1081
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1082
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1083
    iget-object v7, p1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u00ab"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u00bb"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41800000    # 16.0f

    const v9, -0x161d13

    invoke-virtual {p0, v7, v8, v9, v0}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 1084
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v8, 0x41480000    # 12.5f

    const v9, -0x1361a2

    .line 1085
    const-string v10, ""

    invoke-virtual {p0, v10, v8, v9, v0}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    const/4 v9, 0x3

    .line 1086
    invoke-virtual {p0, v9}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1087
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v9, v4, v12, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1088
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v5, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    const/high16 v9, 0x42280000    # 42.0f

    invoke-interface {v2, v5, v0, v9}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v2, 0x41700000    # 15.0f

    .line 1089
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1090
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x43300000    # 176.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-direct {v2, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0xa

    invoke-virtual {p0, v2, v5}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1091
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v5, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-interface {v2, v5, v4, v9}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v9

    const/high16 v2, 0x41580000    # 13.5f

    .line 1092
    invoke-virtual {v9, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1093
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x43040000    # 132.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-direct {v2, v5, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x8

    invoke-virtual {p0, v2, v5}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1094
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1096
    new-instance v1, Lru/stalker/anomaly/ModsPage$ProgressLine;

    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/anomaly/ModsPage$ProgressLine;-><init>(Landroid/content/Context;)V

    .line 1097
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x40e00000    # 7.0f

    invoke-virtual {p0, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    const/4 v13, -0x1

    invoke-direct {v2, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41100000    # 9.0f

    .line 1098
    invoke-virtual {p0, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iput v12, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1099
    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41380000    # 11.5f

    const v12, -0x72655f

    .line 1100
    invoke-virtual {p0, v10, v2, v12, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v13, 0x2

    .line 1101
    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v13, 0x5

    .line 1102
    invoke-virtual {p0, v13}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v11, v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1104
    invoke-virtual {p0, v10, v6, v12, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const/4 v4, 0x0

    const v6, 0x3f8ccccd    # 1.1f

    .line 1105
    invoke-virtual {v10, v4, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1106
    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v11, v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v5, v8

    move-object v8, v0

    .line 1108
    new-instance v0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda37;

    move-object v3, p1

    move-object v6, v1

    move-object v4, v7

    move-object v1, p0

    move-object v7, v2

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v10}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda37;-><init>(Lru/stalker/anomaly/ModsPage;Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/anomaly/ModsPage$ProgressLine;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 1159
    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->refreshers:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1160
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1162
    new-instance v4, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda38;

    invoke-direct {v4, p0, p1, v2, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda38;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1173
    new-instance v0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda39;

    invoke-direct {v0, p0, p1, v2}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda39;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;)V

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v11
.end method

.method static synthetic lambda$fullscreen$21(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 951
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$fullscreen$23(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 982
    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$gallery$20(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 927
    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$partsList$36(Lru/stalker/anomaly/ModDownload$Mod;Ljava/util/List;)V
    .locals 3

    .line 1219
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    .line 1220
    iget-boolean v1, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object p0, p0, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v0, v0, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 1221
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    xor-int/lit8 v1, p0, 0x1

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setEnabled(Z)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method static synthetic lambda$render$9(Landroid/view/View;I)V
    .locals 1

    const/4 v0, 0x0

    .line 388
    invoke-virtual {p0, v0, p1}, Landroid/view/View;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$switchRow$41(Lru/stalker/anomaly/SettingsWidgets$SwitchView;Landroid/view/View;)V
    .locals 0

    .line 1569
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->performClick()Z

    :cond_0
    return-void
.end method

.method private load()V
    .locals 3

    const/4 v0, 0x1

    .line 297
    iput-boolean v0, p0, Lru/stalker/anomaly/ModsPage;->loading:Z

    const/4 v0, 0x0

    .line 298
    iput-object v0, p0, Lru/stalker/anomaly/ModsPage;->error:Ljava/lang/String;

    .line 299
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    .line 300
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->gameDirOrDefault()Ljava/io/File;

    move-result-object v0

    .line 301
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/ModsPage;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadStats()V
    .locals 5

    .line 336
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 337
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 338
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v1}, Lru/stalker/anomaly/ModsPage$Host;->shopDir()Ljava/io/File;

    move-result-object v1

    .line 339
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v2

    .line 340
    iget-object v3, p0, Lru/stalker/anomaly/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda28;

    invoke-direct {v4, p0, v1, v0, v2}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda28;-><init>(Lru/stalker/anomaly/ModsPage;Ljava/io/File;Ljava/util/List;Ljava/io/File;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private markNav()V
    .locals 5

    .line 403
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->railInfo()V

    .line 404
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->navShop:Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-nez v1, :cond_1

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const-string v4, "shop"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    move v1, v2

    goto :goto_1

    :cond_1
    :goto_0
    move v1, v3

    :goto_1
    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/ModsPage;->styleNav(Landroid/widget/TextView;Z)V

    .line 405
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->navInstalled:Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-nez v1, :cond_2

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const-string v4, "mine"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    move v1, v3

    goto :goto_2

    :cond_2
    move v1, v2

    :goto_2
    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/ModsPage;->styleNav(Landroid/widget/TextView;Z)V

    .line 406
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->navBuilds:Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-nez v1, :cond_3

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const-string v4, "builds"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v3

    goto :goto_3

    :cond_3
    move v1, v2

    :goto_3
    invoke-virtual {p0, v0, v1}, Lru/stalker/anomaly/ModsPage;->styleNav(Landroid/widget/TextView;Z)V

    .line 407
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->navAdd:Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-nez v1, :cond_4

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const-string v4, "add"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    move v2, v3

    :cond_4
    invoke-virtual {p0, v0, v2}, Lru/stalker/anomaly/ModsPage;->styleNav(Landroid/widget/TextView;Z)V

    return-void
.end method

.method private static matches(Lru/stalker/anomaly/ModDownload$Mod;Ljava/lang/String;)Z
    .locals 6

    .line 516
    iget-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/ModDownload$Mod;->category:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/ModDownload$Mod;->tagline:Ljava/lang/String;

    iget-object p0, p0, Lru/stalker/anomaly/ModDownload$Mod;->tags:Ljava/util/List;

    const-string v4, " "

    invoke-static {v4, p0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lru/stalker/anomaly/ModsPage;->RU:Ljava/util/Locale;

    .line 517
    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 518
    invoke-virtual {p1, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const-string v0, "\\s+"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_1

    aget-object v3, p1, v2

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {p0, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_0

    return v1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method static mb(J)Ljava/lang/String;
    .locals 2

    const-wide/32 v0, 0x3b9aca00

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    .line 1724
    invoke-static {p0, p1}, Lru/stalker/anomaly/ModDownload;->gb(J)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u0413\u0411"

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const-wide/32 v0, 0xf4240

    cmp-long v0, p0, v0

    if-ltz v0, :cond_1

    long-to-double p0, p0

    const-wide v0, 0x412e848000000000L    # 1000000.0

    div-double/2addr p0, v0

    .line 1725
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u041c\u0411"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    long-to-double p0, p0

    const-wide v0, 0x408f400000000000L    # 1000.0

    div-double/2addr p0, v0

    .line 1726
    invoke-static {p0, p1}, Ljava/lang/Math;->round(D)J

    move-result-wide p0

    const-wide/16 v0, 0x1

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u041a\u0411"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 1535
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, -0x231b19

    const/4 v2, 0x0

    const/high16 v3, 0x41580000    # 13.5f

    .line 1536
    invoke-virtual {p0, p1, v3, v1, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    .line 1537
    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1538
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p2, :cond_0

    .line 1540
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    const/4 v1, 0x1

    const/high16 v2, 0x42200000    # 40.0f

    invoke-interface {p1, p2, v1, v2}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    const/high16 p2, 0x41600000    # 14.0f

    .line 1541
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1542
    new-instance p2, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda35;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda35;-><init>(Lru/stalker/anomaly/ModsPage;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1543
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x435c0000    # 220.0f

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1544
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1545
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-object v0
.end method

.method private myRatingBox(Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;
    .locals 7

    .line 1269
    const-string v0, "\u0412\u0410\u0428\u0410 \u041e\u0426\u0415\u041d\u041a\u0410"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1270
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->stats:Ljava/util/Map;

    iget-object v2, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModApi$Stat;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 1271
    :cond_0
    iget-object v2, p1, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p2, v2}, Lru/stalker/anomaly/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;

    move-result-object p2

    .line 1272
    :goto_0
    new-instance v2, Lru/stalker/anomaly/ModsPage$Stars;

    iget-object v3, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const/4 v4, 0x0

    if-eqz p2, :cond_1

    iget-boolean v5, p0, Lru/stalker/anomaly/ModsPage;->rating:Z

    if-nez v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    invoke-direct {v2, v3, v5}, Lru/stalker/anomaly/ModsPage$Stars;-><init>(Landroid/content/Context;Z)V

    if-nez v1, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    .line 1273
    :cond_2
    iget v3, v1, Lru/stalker/anomaly/ModApi$Stat;->mine:I

    int-to-float v3, v3

    :goto_2
    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage$Stars;->set(F)V

    .line 1274
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x433e0000    # 190.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x42080000    # 34.0f

    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x6

    invoke-virtual {p0, v3, v5}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p2, :cond_3

    .line 1275
    const-string v1, "\u041e\u0446\u0435\u043d\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u043f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043c\u043e\u0434\u0430"

    goto :goto_3

    .line 1276
    :cond_3
    iget-boolean v3, p0, Lru/stalker/anomaly/ModsPage;->rating:Z

    if-eqz v3, :cond_4

    const-string v1, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u2026"

    goto :goto_3

    :cond_4
    if-eqz v1, :cond_5

    .line 1277
    iget v1, v1, Lru/stalker/anomaly/ModApi$Stat;->mine:I

    if-lez v1, :cond_5

    const-string v1, "\u0421\u043f\u0430\u0441\u0438\u0431\u043e! \u041c\u043e\u0436\u043d\u043e \u043f\u043e\u043c\u0435\u043d\u044f\u0442\u044c \u2014 \u043a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u0434\u0440\u0443\u0433\u043e\u0439 \u0437\u0432\u0435\u0437\u0434\u044b"

    goto :goto_3

    .line 1278
    :cond_5
    const-string v1, "\u041a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u0437\u0432\u0435\u0437\u0434\u044b \u2014 \u043e\u0446\u0435\u043d\u043a\u0430 \u0443\u0439\u0434\u0451\u0442 \u043d\u0430 \u0441\u0430\u0439\u0442"

    :goto_3
    const/high16 v3, 0x41380000    # 11.5f

    const v5, -0x72655f

    .line 1275
    invoke-virtual {p0, v1, v3, v5, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v3, 0x5

    .line 1279
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1280
    new-instance v3, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;

    invoke-direct {v3, p0, v1, p2, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda19;-><init>(Lru/stalker/anomaly/ModsPage;Landroid/widget/TextView;Lru/stalker/anomaly/ModDownload$Installed;Lru/stalker/anomaly/ModDownload$Mod;)V

    iput-object v3, v2, Lru/stalker/anomaly/ModsPage$Stars;->listener:Lru/stalker/anomaly/ModsPage$Stars$OnRate;

    return-object v0
.end method

.method private navLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 5

    .line 1483
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42380000    # 46.0f

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    const/4 v2, -0x1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 1484
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    return-object v0
.end method

.method private openCatalog(Z)V
    .locals 0

    if-eqz p1, :cond_0

    .line 268
    const-string p1, "mine"

    goto :goto_0

    :cond_0
    const-string p1, "shop"

    :goto_0
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const/4 p1, 0x0

    .line 269
    iput-boolean p1, p0, Lru/stalker/anomaly/ModsPage;->installedOnly:Z

    const/4 p1, 0x0

    .line 270
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    .line 271
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    return-void
.end method

.method private openMod(Lru/stalker/anomaly/ModDownload$Mod;)V
    .locals 0

    .line 275
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    const/4 p1, 0x0

    .line 276
    iput p1, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    .line 277
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    return-void
.end method

.method private openMode(Ljava/lang/String;)V
    .locals 0

    .line 229
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const/4 p1, 0x0

    .line 230
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    const/4 p1, 0x0

    .line 231
    iput-boolean p1, p0, Lru/stalker/anomaly/ModsPage;->installedOnly:Z

    .line 232
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    return-void
.end method

.method private partsList(Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 1191
    iget-object v3, v1, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    move v5, v4

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const/4 v7, 0x1

    if-eqz v6, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/anomaly/ModDownload$Part;

    iget-boolean v6, v6, Lru/stalker/anomaly/ModDownload$Part;->required:Z

    if-nez v6, :cond_0

    move v5, v7

    goto :goto_0

    :cond_1
    if-nez v5, :cond_2

    const/4 v1, 0x0

    return-object v1

    .line 1193
    :cond_2
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1194
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1195
    iget-object v5, v1, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v2, v5}, Lru/stalker/anomaly/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;

    move-result-object v5

    invoke-direct {v0, v1, v5}, Lru/stalker/anomaly/ModsPage;->chosenParts(Lru/stalker/anomaly/ModDownload$Mod;Lru/stalker/anomaly/ModDownload$Installed;)Ljava/util/Set;

    move-result-object v5

    .line 1196
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 1198
    iget-object v8, v1, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v7

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/anomaly/ModDownload$Part;

    .line 1199
    iget-boolean v11, v10, Lru/stalker/anomaly/ModDownload$Part;->required:Z

    if-eqz v11, :cond_3

    goto :goto_1

    .line 1201
    :cond_3
    iget-object v11, v10, Lru/stalker/anomaly/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const-wide/16 v14, 0x0

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_4

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    const-wide/16 v17, 0x0

    move-object/from16 v12, v16

    check-cast v12, Lru/stalker/anomaly/ModDownload$FileEntry;

    iget-wide v12, v12, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    add-long/2addr v14, v12

    goto :goto_2

    :cond_4
    const-wide/16 v17, 0x0

    .line 1202
    new-instance v11, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v12, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v11, v12}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 1203
    iget-object v12, v10, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v5, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual {v11, v12, v4}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 1204
    iget-object v12, v10, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    .line 1205
    new-instance v13, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda10;

    invoke-direct {v13, v0, v1, v2, v12}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 1211
    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1212
    iget-object v12, v10, Lru/stalker/anomaly/ModDownload$Part;->title:Ljava/lang/String;

    iget-object v10, v10, Lru/stalker/anomaly/ModDownload$Part;->about:Ljava/lang/String;

    invoke-virtual {v0, v12, v10, v11}, Lru/stalker/anomaly/ModsPage;->switchRow(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v10

    cmp-long v11, v14, v17

    if-lez v11, :cond_5

    .line 1213
    invoke-static {v14, v15}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v11

    goto :goto_3

    :cond_5
    const-string v11, ""

    :goto_3
    const/high16 v12, 0x41300000    # 11.0f

    const v13, -0x72655f

    invoke-virtual {v0, v11, v12, v13, v7}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 1214
    move-object v12, v10

    check-cast v12, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    const/4 v14, 0x6

    invoke-virtual {v0, v13, v14}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v12, v11, v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    if-eqz v9, :cond_6

    move v9, v4

    goto :goto_4

    :cond_6
    const/4 v9, 0x5

    .line 1215
    :goto_4
    invoke-virtual {v0, v9}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v3, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v9, v4

    goto/16 :goto_1

    .line 1218
    :cond_7
    iget-object v2, v0, Lru/stalker/anomaly/ModsPage;->refreshers:Ljava/util/List;

    new-instance v4, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda11;

    invoke-direct {v4, v1, v6}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda11;-><init>(Lru/stalker/anomaly/ModDownload$Mod;Ljava/util/List;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v3
.end method

.method private railInfo()V
    .locals 8

    .line 394
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->railCount:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 395
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    move v0, v1

    goto :goto_0

    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 396
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->railCount:Landroid/widget/TextView;

    if-lez v0, :cond_2

    int-to-long v3, v0

    const-string v5, "\u041c\u041e\u0414\u0410"

    const-string v6, "\u041c\u041e\u0414\u041e\u0412"

    const-string v7, "\u041c\u041e\u0414"

    invoke-static {v3, v4, v7, v5, v6}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u041d\u0410 \u0412\u0418\u0422\u0420\u0418\u041d\u0415"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, "\u0410\u041d\u041e\u041c\u0410\u041b\u0418\u042f 1.5.3"

    :goto_1
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 397
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    invoke-virtual {v0}, Lru/stalker/anomaly/ModManager;->railSummary()[Ljava/lang/String;

    move-result-object v0

    .line 398
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->railState:Landroid/widget/TextView;

    aget-object v1, v0, v1

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 399
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->railNote:Landroid/widget/TextView;

    const/4 v2, 0x1

    aget-object v0, v0, v2

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private render()V
    .locals 4

    .line 375
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mod:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    .line 377
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_1

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 378
    :goto_1
    instance-of v3, v1, Landroid/widget/ScrollView;

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getScrollY()I

    move-result v2

    .line 379
    :cond_2
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->refreshers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 380
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 381
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->markNav()V

    .line 382
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-eqz v1, :cond_3

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ModsPage;->detail(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;

    move-result-object v1

    goto :goto_2

    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const-string v3, "mine"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    invoke-virtual {v1}, Lru/stalker/anomaly/ModManager;->mine()Landroid/view/View;

    move-result-object v1

    goto :goto_2

    .line 383
    :cond_4
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const-string v3, "builds"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    invoke-virtual {v1}, Lru/stalker/anomaly/ModManager;->builds()Landroid/view/View;

    move-result-object v1

    goto :goto_2

    :cond_5
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const-string v3, "add"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    invoke-virtual {v1}, Lru/stalker/anomaly/ModManager;->add()Landroid/view/View;

    move-result-object v1

    goto :goto_2

    :cond_6
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->catalog()Landroid/view/View;

    move-result-object v1

    .line 384
    :goto_2
    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 385
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    if-lez v2, :cond_7

    .line 388
    new-instance v0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda36;

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda36;-><init>(Landroid/view/View;I)V

    invoke-virtual {v1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_7
    return-void
.end method

.method private static reviewColor(Lru/stalker/anomaly/ModApi$Stat;)I
    .locals 4

    if-eqz p0, :cond_3

    .line 1379
    iget v0, p0, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    if-nez v0, :cond_0

    goto :goto_0

    .line 1380
    :cond_0
    iget-wide v0, p0, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    const-wide v2, 0x400e666666666666L    # 3.8

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_1

    const p0, -0x7034a6

    return p0

    :cond_1
    iget-wide v0, p0, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    cmpl-double p0, v0, v2

    if-ltz p0, :cond_2

    const p0, -0x1361a2

    return p0

    :cond_2
    const p0, -0x2798b6

    return p0

    :cond_3
    :goto_0
    const p0, -0x72655f

    return p0
.end method

.method private static reviewWord(Lru/stalker/anomaly/ModApi$Stat;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    .line 1371
    const-string p0, "\u2014"

    return-object p0

    .line 1372
    :cond_0
    iget v0, p0, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    if-nez v0, :cond_1

    const-string p0, "\u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u043e\u0446\u0435\u043d\u043e\u043a"

    return-object p0

    .line 1373
    :cond_1
    iget-wide v0, p0, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4012000000000000L    # 4.5

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_2

    const-string v0, "\u041e\u0447\u0435\u043d\u044c \u043f\u043e\u043b\u043e\u0436\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    goto :goto_0

    :cond_2
    iget-wide v0, p0, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    const-wide v2, 0x400e666666666666L    # 3.8

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_3

    const-string v0, "\u041f\u043e\u043b\u043e\u0436\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    goto :goto_0

    .line 1374
    :cond_3
    iget-wide v0, p0, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_4

    const-string v0, "\u0421\u043c\u0435\u0448\u0430\u043d\u043d\u044b\u0435"

    goto :goto_0

    :cond_4
    iget-wide v0, p0, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_5

    const-string v0, "\u041e\u0442\u0440\u0438\u0446\u0430\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    goto :goto_0

    :cond_5
    const-string v0, "\u041e\u0447\u0435\u043d\u044c \u043e\u0442\u0440\u0438\u0446\u0430\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    .line 1375
    :goto_0
    sget-object v1, Lru/stalker/anomaly/ModsPage;->RU:Ljava/util/Locale;

    iget-wide v2, p0, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.1f"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget p0, p0, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    invoke-static {p0}, Lru/stalker/anomaly/ModsPage;->count(I)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private reviewsBox(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    .line 1228
    const-string v1, "\u041e\u0426\u0415\u041d\u041a\u0418 \u0418\u0413\u0420\u041e\u041a\u041e\u0412"

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1229
    iget-object v2, v0, Lru/stalker/anomaly/ModsPage;->stats:Ljava/util/Map;

    move-object/from16 v3, p1

    iget-object v3, v3, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModApi$Stat;

    .line 1230
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    .line 1231
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz v2, :cond_1

    .line 1232
    iget v5, v2, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    sget-object v5, Lru/stalker/anomaly/ModsPage;->RU:Ljava/util/Locale;

    iget-wide v6, v2, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    invoke-static {v6, v7}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v6

    filled-new-array {v6}, [Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%.1f"

    invoke-static {v5, v7, v6}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    :goto_0
    const-string v5, "\u2014"

    :goto_1
    const v6, -0x161d13

    const/high16 v7, 0x41f00000    # 30.0f

    const/4 v8, 0x1

    invoke-virtual {v0, v5, v7, v6, v8}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1233
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1234
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1235
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1236
    new-instance v6, Lru/stalker/anomaly/ModsPage$Stars;

    iget-object v9, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const/4 v10, 0x0

    invoke-direct {v6, v9, v10}, Lru/stalker/anomaly/ModsPage$Stars;-><init>(Landroid/content/Context;Z)V

    const/4 v9, 0x0

    if-nez v2, :cond_2

    move v11, v9

    goto :goto_2

    .line 1237
    :cond_2
    iget-wide v11, v2, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    double-to-float v11, v11

    :goto_2
    invoke-virtual {v6, v11}, Lru/stalker/anomaly/ModsPage$Stars;->set(F)V

    .line 1238
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42b40000    # 90.0f

    invoke-virtual {v0, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    const/high16 v13, 0x41800000    # 16.0f

    invoke-virtual {v0, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v2, :cond_3

    .line 1239
    const-string v6, "\u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0430\u0439\u0442\u043e\u043c"

    goto :goto_3

    :cond_3
    iget v6, v2, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    if-nez v6, :cond_4

    const-string v6, "\u043e\u0446\u0435\u043d\u043e\u043a \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u2014 \u0431\u0443\u0434\u044c\u0442\u0435 \u043f\u0435\u0440\u0432\u044b\u043c"

    goto :goto_3

    .line 1240
    :cond_4
    iget v6, v2, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    invoke-static {v6}, Lru/stalker/anomaly/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v6

    iget v11, v2, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    int-to-long v11, v11

    const-string v13, "\u043e\u0446\u0435\u043d\u043a\u0438"

    const-string v14, "\u043e\u0446\u0435\u043d\u043e\u043a"

    const-string v15, "\u043e\u0446\u0435\u043d\u043a\u0430"

    invoke-static {v11, v12, v15, v13, v14}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    :goto_3
    const/high16 v11, 0x41300000    # 11.0f

    const v12, -0x72655f

    .line 1239
    invoke-virtual {v0, v6, v11, v12, v10}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v13, 0x2

    .line 1241
    invoke-virtual {v0, v13}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v5, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1242
    invoke-virtual {v0}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    const/16 v13, 0xa

    invoke-virtual {v0, v6, v13}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x5

    .line 1243
    invoke-virtual {v0, v5}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v2, :cond_7

    .line 1246
    iget-object v3, v2, Lru/stalker/anomaly/ModApi$Stat;->dist:[I

    array-length v5, v3

    move v13, v8

    move v6, v10

    :goto_4
    if-ge v6, v5, :cond_5

    aget v14, v3, v6

    invoke-static {v13, v14}, Ljava/lang/Math;->max(II)I

    move-result v13

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_5
    const/4 v3, 0x4

    move v5, v3

    :goto_5
    if-ltz v5, :cond_7

    .line 1248
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v14, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1249
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    add-int/lit8 v14, v5, 0x1

    .line 1250
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " \u2605"

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v0, v14, v11, v12, v8}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v14

    const/high16 v15, 0x41d00000    # 26.0f

    .line 1251
    invoke-virtual {v0, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1252
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1253
    new-instance v14, Lru/stalker/anomaly/ModsPage$ProgressLine;

    iget-object v15, v0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v14, v15}, Lru/stalker/anomaly/ModsPage$ProgressLine;-><init>(Landroid/content/Context;)V

    const v15, -0xd4ac6

    .line 1254
    iput v15, v14, Lru/stalker/anomaly/ModsPage$ProgressLine;->color:I

    .line 1255
    iget-object v15, v2, Lru/stalker/anomaly/ModApi$Stat;->dist:[I

    aget v15, v15, v5

    if-nez v15, :cond_6

    move v4, v9

    goto :goto_6

    :cond_6
    iget-object v15, v2, Lru/stalker/anomaly/ModApi$Stat;->dist:[I

    aget v15, v15, v5

    int-to-float v15, v15

    int-to-float v4, v13

    div-float/2addr v15, v4

    const v4, 0x3ca3d70a    # 0.02f

    invoke-static {v4, v15}, Ljava/lang/Math;->max(FF)F

    move-result v4

    :goto_6
    invoke-virtual {v14, v4}, Lru/stalker/anomaly/ModsPage$ProgressLine;->set(F)V

    .line 1256
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-virtual {v0, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v10, v15, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v8, 0x6

    invoke-virtual {v0, v4, v8}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v14, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1257
    iget-object v4, v2, Lru/stalker/anomaly/ModApi$Stat;->dist:[I

    aget v4, v4, v5

    invoke-static {v4}, Lru/stalker/anomaly/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4, v11, v12, v10}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1258
    invoke-virtual {v0, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setMinWidth(I)V

    const v14, 0x800005

    .line 1259
    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1260
    invoke-virtual {v0}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v0, v14, v8}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1261
    invoke-virtual {v0, v3}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, -0x1

    const/16 v4, 0x10

    const/4 v8, 0x1

    goto/16 :goto_5

    :cond_7
    return-object v1
.end method

.method private soonCard()Landroid/view/View;
    .locals 8

    .line 667
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 668
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    .line 669
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 670
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v4, 0x41000000    # 8.0f

    .line 671
    invoke-virtual {p0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v4, 0x14e07f30

    .line 672
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 673
    invoke-virtual {p0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    int-to-float v6, v6

    const v7, 0x40e07f30

    invoke-virtual {v3, v4, v7, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 674
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 675
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 676
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v4, 0x7f010076

    .line 677
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    const v4, 0x3f0ccccd    # 0.55f

    .line 678
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 679
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0x161d13

    .line 680
    const-string v5, "\u0421\u043a\u043e\u0440\u043e \u043d\u043e\u0432\u044b\u0435 \u043c\u043e\u0434\u044b"

    invoke-virtual {p0, v5, v3, v4, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 681
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v3, 0x8

    .line 682
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v1, -0x72655f

    const/4 v3, 0x0

    .line 683
    const-string v4, "\u041e\u043d\u0438 \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c \u2014 \u0441 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u043e\u0439 \u0432 \u043e\u0434\u043d\u043e \u043a\u0430\u0441\u0430\u043d\u0438\u0435"

    const/high16 v5, 0x41380000    # 11.5f

    invoke-virtual {p0, v4, v5, v1, v3}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 684
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v2, 0x3

    .line 685
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private stateColor(Lru/stalker/anomaly/ModDownload$Mod;)I
    .locals 1

    .line 1334
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->stateLabel(Lru/stalker/anomaly/ModDownload$Mod;)Ljava/lang/String;

    move-result-object p1

    .line 1335
    const-string v0, "\u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041b\u0415\u041d"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, -0x267fc9

    return p1

    :cond_0
    const p1, -0x1361a2

    return p1
.end method

.method private stateLabel(Lru/stalker/anomaly/ModDownload$Mod;)Ljava/lang/String;
    .locals 4

    .line 1324
    iget-boolean v0, p1, Lru/stalker/anomaly/ModDownload$Mod;->external:Z

    const-string v1, "\u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041b\u0415\u041d"

    const-string v2, ""

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/ModManager;->catalogInstalled(Lru/stalker/anomaly/ModDownload$Mod;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-object v1

    :cond_0
    return-object v2

    .line 1325
    :cond_1
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    .line 1326
    iget-boolean v3, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v3, :cond_2

    iget-object v3, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v0, v0, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string p1, "\u041a\u0410\u0427\u0410\u0415\u0422\u0421\u042f"

    return-object p1

    .line 1327
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_3

    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    iget-object v3, p1, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v0, v3}, Lru/stalker/anomaly/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_4

    return-object v2

    .line 1329
    :cond_4
    iget-boolean v2, v0, Lru/stalker/anomaly/ModDownload$Installed;->manual:Z

    if-nez v2, :cond_5

    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    iget-object v0, v0, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    const-string p1, "\u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u0415"

    return-object p1

    :cond_5
    return-object v1
.end method

.method private statsLine(Lru/stalker/anomaly/ModDownload$Mod;F)Landroid/view/View;
    .locals 13

    .line 1340
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 1341
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1342
    iget-boolean v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->external:Z

    const v2, -0x72655f

    const-string v3, " \u00b7 "

    const/4 v4, 0x1

    if-eqz v1, :cond_3

    .line 1344
    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    const-string v5, "github"

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "\u0413\u0438\u0442\u0445\u0430\u0431"

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    const-string v5, "moddb"

    invoke-virtual {v1, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "ModDB"

    goto :goto_0

    :cond_1
    const-string v1, "\u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430 \u0430\u0432\u0442\u043e\u0440\u0430"

    .line 1345
    :goto_0
    iget-object v5, p1, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    const-string p1, ""

    goto :goto_1

    :cond_2
    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const v1, 0x3f733333    # 0.95f

    mul-float/2addr p2, v1

    invoke-virtual {p0, p1, p2, v2, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 1346
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1347
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1348
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0

    .line 1351
    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->stats:Ljava/util/Map;

    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/ModApi$Stat;

    .line 1352
    new-instance v1, Lru/stalker/anomaly/ModsPage$Stars;

    iget-object v5, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const/4 v6, 0x0

    invoke-direct {v1, v5, v6}, Lru/stalker/anomaly/ModsPage$Stars;-><init>(Landroid/content/Context;Z)V

    if-nez p1, :cond_4

    const/4 v5, 0x0

    goto :goto_2

    .line 1353
    :cond_4
    iget-wide v7, p1, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    double-to-float v5, v7

    :goto_2
    invoke-virtual {v1, v5}, Lru/stalker/anomaly/ModsPage$Stars;->set(F)V

    .line 1354
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v7, 0x40b33333    # 5.6f

    mul-float/2addr v7, p2

    invoke-virtual {p0, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    const v8, 0x3f8ccccd    # 1.1f

    mul-float/2addr v8, p2

    invoke-virtual {p0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-direct {v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p1, :cond_5

    .line 1356
    const-string p1, "\u043e\u0446\u0435\u043d\u043a\u0438 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u044e\u0442\u0441\u044f"

    goto :goto_4

    .line 1358
    :cond_5
    iget v1, p1, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    const-string v5, " "

    if-lez v1, :cond_6

    .line 1359
    sget-object v1, Lru/stalker/anomaly/ModsPage;->RU:Ljava/util/Locale;

    iget-wide v7, p1, Lru/stalker/anomaly/ModApi$Stat;->rating:D

    .line 1358
    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%.1f"

    invoke-static {v1, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget v7, p1, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    invoke-static {v7}, Lru/stalker/anomaly/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v7

    iget v8, p1, Lru/stalker/anomaly/ModApi$Stat;->votes:I

    int-to-long v8, v8

    const-string v10, "\u043e\u0446\u0435\u043d\u043a\u0438"

    const-string v11, "\u043e\u0446\u0435\u043d\u043e\u043a"

    .line 1359
    const-string v12, "\u043e\u0446\u0435\u043d\u043a\u0430"

    invoke-static {v8, v9, v12, v10, v11}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_6
    const-string v1, "\u043d\u0435\u0442 \u043e\u0446\u0435\u043d\u043e\u043a"

    :goto_3
    iget v7, p1, Lru/stalker/anomaly/ModApi$Stat;->downloads:I

    .line 1360
    invoke-static {v7}, Lru/stalker/anomaly/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v7

    iget p1, p1, Lru/stalker/anomaly/ModApi$Stat;->downloads:I

    int-to-long v8, p1

    const-string p1, "\u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f"

    const-string v10, "\u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0439"

    const-string v11, "\u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435"

    invoke-static {v8, v9, v11, p1, v10}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_4
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr p2, v1

    .line 1362
    invoke-virtual {p0, p1, p2, v2, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 1363
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1364
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1365
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p2, v6, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v1, 0x6

    invoke-virtual {p0, p2, v1}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private tags(Ljava/util/List;)Landroid/view/View;
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 1411
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1412
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1413
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1414
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1416
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    const/4 v6, 0x3

    const/4 v7, 0x4

    if-ne v4, v6, :cond_0

    .line 1418
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1419
    invoke-virtual {p0, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v4, v3

    :cond_0
    const/high16 v6, 0x41280000    # 10.5f

    const v8, -0x231b19

    .line 1422
    invoke-virtual {p0, v5, v6, v8, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1423
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v8, 0x40800000    # 4.0f

    .line 1424
    invoke-virtual {p0, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v8, 0x26ffffff

    .line 1425
    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1426
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x40e00000    # 7.0f

    .line 1427
    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    const/high16 v9, 0x40400000    # 3.0f

    invoke-virtual {p0, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {p0, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v5, v8, v10, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1428
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v6, v7}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    :goto_1
    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private warningBox(Lru/stalker/anomaly/ModDownload$Mod;)Landroid/view/View;
    .locals 8

    .line 995
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 996
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 997
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 998
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v3, 0x26d8674a

    .line 999
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 1000
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const v5, -0x7f2798b6

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1001
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 1002
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x41100000    # 9.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {p0, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v0, v4, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1003
    const-string v2, "!"

    const/high16 v4, 0x41900000    # 18.0f

    const v5, -0x1f85a6

    const/4 v6, 0x1

    invoke-virtual {p0, v2, v4, v5, v6}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1004
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1005
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1006
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1007
    const-string v4, "\u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u042f"

    const/high16 v7, 0x41300000    # 11.0f

    invoke-virtual {p0, v4, v7, v5, v6}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const v5, 0x3e4ccccd    # 0.2f

    .line 1008
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1009
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1010
    invoke-virtual {p1}, Lru/stalker/anomaly/ModDownload$Mod;->warningText()Ljava/lang/String;

    move-result-object p1

    const/high16 v4, 0x41480000    # 12.5f

    const v5, -0x231b19

    invoke-virtual {p0, p1, v4, v5, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v4, 0x0

    const v5, 0x3f8f5c29    # 1.12f

    .line 1011
    invoke-virtual {p1, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v4, 0x3

    .line 1012
    invoke-virtual {p0, v4}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1013
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {p1, v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v1, 0xa

    invoke-virtual {p0, p1, v1}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method


# virtual methods
.method back()Z
    .locals 3

    .line 255
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const-string v1, "shop"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    invoke-virtual {v0}, Lru/stalker/anomaly/ModManager;->back()Z

    move-result v0

    if-eqz v0, :cond_0

    return v2

    .line 256
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-nez v0, :cond_1

    .line 257
    iput-object v1, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    .line 258
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    return v2

    .line 261
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-nez v0, :cond_2

    const/4 v0, 0x0

    return v0

    :cond_2
    const/4 v0, 0x0

    .line 262
    iput-object v0, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    .line 263
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    return v2
.end method

.method box(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 5

    .line 1470
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41800000    # 16.0f

    .line 1471
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    const/high16 v4, 0x41700000    # 15.0f

    invoke-virtual {p0, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1472
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method bullet(Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 1460
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v1, -0x267fc9

    const/4 v2, 0x1

    .line 1461
    const-string v3, "\u2022"

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {p0, v3, v4, v1, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1462
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v1, -0x231b19

    const/4 v2, 0x0

    .line 1463
    invoke-virtual {p0, p1, v4, v1, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v1, 0x0

    const v3, 0x3f8a3d71    # 1.08f

    .line 1464
    invoke-virtual {p1, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1465
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v2, 0x6

    invoke-virtual {p0, v1, v2}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method chip(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    const/high16 v0, 0x41280000    # 10.5f

    const/4 v1, 0x1

    .line 1574
    invoke-virtual {p0, p1, v0, p2, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3df5c28f    # 0.12f

    .line 1575
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1576
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1577
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1578
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    const v2, 0x3f333333    # 0.7f

    invoke-static {p2, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result p2

    invoke-virtual {v0, v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const p2, -0x4feff0f5

    .line 1579
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1580
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x41100000    # 9.0f

    .line 1581
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {p0, p2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result p2

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    invoke-virtual {p1, v0, v2, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method importArchive(Landroid/net/Uri;)V
    .locals 1

    .line 202
    const-string v0, "add"

    iput-object v0, p0, Lru/stalker/anomaly/ModsPage;->mode:Ljava/lang/String;

    const/4 v0, 0x0

    .line 203
    iput-object v0, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    .line 204
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/ModManager;->importUri(Landroid/net/Uri;)V

    .line 205
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    return-void
.end method

.method synthetic lambda$card$13$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 662
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->openMod(Lru/stalker/anomaly/ModDownload$Mod;)V

    return-void
.end method

.method synthetic lambda$catalog$10$ru-stalker-anomaly-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 458
    const-string p1, "add"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->openMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$catalogBox$25$ru-stalker-anomaly-ModsPage(ZLru/stalker/anomaly/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    .line 1040
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    iget-object p2, p2, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    invoke-interface {p1, p2}, Lru/stalker/anomaly/ModsPage$Host;->openUrl(Ljava/lang/String;)V

    return-void

    .line 1041
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    iget-object p3, p0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    invoke-virtual {p1, p2, p3}, Lru/stalker/anomaly/ModManager;->downloadCatalog(Lru/stalker/anomaly/ModDownload$Mod;Ljava/util/List;)V

    return-void
.end method

.method synthetic lambda$catalogBox$26$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Landroid/net/Uri;)V
    .locals 1

    .line 0
    if-eqz p2, :cond_0

    .line 1047
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    invoke-virtual {v0, p1, p2}, Lru/stalker/anomaly/ModManager;->importForCatalog(Lru/stalker/anomaly/ModDownload$Mod;Landroid/net/Uri;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$catalogBox$27$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Landroid/view/View;)V
    .locals 1

    .line 1047
    iget-object p2, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    new-instance v0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda20;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModDownload$Mod;)V

    invoke-interface {p2, v0}, Lru/stalker/anomaly/ModsPage$Host;->pickArchive(Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$catalogBox$28$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Landroid/view/View;)V
    .locals 2

    .line 1054
    iget-object p2, p0, Lru/stalker/anomaly/ModsPage;->manager:Lru/stalker/anomaly/ModManager;

    invoke-virtual {p2, p1}, Lru/stalker/anomaly/ModManager;->removeCatalog(Lru/stalker/anomaly/ModDownload$Mod;)Z

    .line 1055
    iget-object p2, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u00ab"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u00bb \u0443\u0434\u0430\u043b\u0451\u043d"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 1056
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    return-void
.end method

.method synthetic lambda$detail$14$ru-stalker-anomaly-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 702
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage;->back()Z

    return-void
.end method

.method synthetic lambda$detail$15$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 808
    iget-object p2, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ModsPage$Host;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$fullscreen$22$ru-stalker-anomaly-ModsPage([ILjava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 5

    .line 0
    const/4 v0, 0x0

    .line 954
    aget v1, p1, v0

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    add-int/2addr v1, v2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2

    aput v1, p1, v0

    .line 955
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModDownload$Shot;

    .line 956
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    iget-object v3, v1, Lru/stalker/anomaly/ModDownload$Shot;->url:Ljava/lang/String;

    const/16 v4, 0x640

    invoke-static {v2, v3, p3, v4}, Lru/stalker/anomaly/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    .line 957
    iget-object p3, v1, Lru/stalker/anomaly/ModDownload$Shot;->caption:Ljava/lang/String;

    const-string v2, ""

    if-nez p3, :cond_0

    move-object p3, v2

    goto :goto_0

    :cond_0
    iget-object p3, v1, Lru/stalker/anomaly/ModDownload$Shot;->caption:Ljava/lang/String;

    :goto_0
    aget p1, p1, v0

    add-int/lit8 p1, p1, 0x1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    .line 958
    iget-boolean v0, v1, Lru/stalker/anomaly/ModDownload$Shot;->art:Z

    if-eqz v0, :cond_1

    const-string v2, "   \u00b7   \u0438\u043b\u043b\u044e\u0441\u0442\u0440\u0430\u0446\u0438\u044f"

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "   \u00b7   "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " / "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 957
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$fullscreen$24$ru-stalker-anomaly-ModsPage([ILandroid/content/DialogInterface;)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 986
    aget p1, p1, p2

    iput p1, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    .line 987
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    :cond_0
    return-void
.end method

.method synthetic lambda$gallery$16$ru-stalker-anomaly-ModsPage(Ljava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 4

    .line 874
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 875
    :cond_0
    iget v0, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    iput v0, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    .line 876
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModDownload$Shot;

    const/4 v1, 0x0

    .line 877
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 878
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    iget-object v2, v0, Lru/stalker/anomaly/ModDownload$Shot;->url:Ljava/lang/String;

    const/16 v3, 0x4b0

    invoke-static {v1, v2, p2, v3}, Lru/stalker/anomaly/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    .line 879
    iget-object p2, v0, Lru/stalker/anomaly/ModDownload$Shot;->caption:Ljava/lang/String;

    if-nez p2, :cond_1

    const-string p2, ""

    goto :goto_0

    :cond_1
    iget-object p2, v0, Lru/stalker/anomaly/ModDownload$Shot;->caption:Ljava/lang/String;

    :goto_0
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 880
    iget-boolean p2, v0, Lru/stalker/anomaly/ModDownload$Shot;->art:Z

    const/16 p3, 0x8

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    move p2, v0

    goto :goto_1

    :cond_2
    move p2, p3

    :goto_1
    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 881
    iget p2, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    const/4 p4, 0x1

    add-int/2addr p2, p4

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " / "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move p2, v0

    .line 882
    :goto_2
    invoke-virtual {p6}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p5

    if-ge p2, p5, :cond_5

    .line 883
    invoke-virtual {p6, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 884
    invoke-virtual {p5}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    iget v3, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    if-ne p2, v3, :cond_3

    const v3, -0x267fc9

    goto :goto_3

    :cond_3
    move v3, v0

    :goto_3
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 885
    iget v1, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    if-ne p2, v1, :cond_4

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_4
    const v1, 0x3f1eb852    # 0.62f

    :goto_4
    invoke-virtual {p5, v1}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 887
    :cond_5
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    if-le p2, p4, :cond_6

    move p2, v0

    goto :goto_5

    :cond_6
    move p2, p3

    :goto_5
    invoke-virtual {p7, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 888
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, p4, :cond_7

    move p3, v0

    :cond_7
    invoke-virtual {p8, p3}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$gallery$17$ru-stalker-anomaly-ModsPage(I[Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 903
    iput p1, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    const/4 p1, 0x0

    .line 904
    aget-object p1, p2, p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$gallery$18$ru-stalker-anomaly-ModsPage([Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 910
    iget p2, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$gallery$19$ru-stalker-anomaly-ModsPage([Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 911
    iget p2, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lru/stalker/anomaly/ModsPage;->shot:I

    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$hero$11$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 612
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->openMod(Lru/stalker/anomaly/ModDownload$Mod;)V

    return-void
.end method

.method synthetic lambda$hero$12$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 629
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->openMod(Lru/stalker/anomaly/ModDownload$Mod;)V

    return-void
.end method

.method synthetic lambda$installBox$29$ru-stalker-anomaly-ModsPage(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/anomaly/ModsPage$ProgressLine;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 21

    .line 0
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    .line 1109
    iget-object v7, v1, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v0, v7}, Lru/stalker/anomaly/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;

    move-result-object v7

    move-object/from16 v8, p0

    .line 1110
    invoke-direct {v8, v1, v7}, Lru/stalker/anomaly/ModsPage;->chosenParts(Lru/stalker/anomaly/ModDownload$Mod;Lru/stalker/anomaly/ModDownload$Installed;)Ljava/util/Set;

    move-result-object v9

    .line 1111
    sget-object v10, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    .line 1112
    iget-boolean v11, v10, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v11, :cond_0

    iget-object v11, v1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v14, v10, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_0

    const/4 v11, 0x1

    goto :goto_0

    :cond_0
    const/4 v11, 0x0

    .line 1113
    :goto_0
    iget-boolean v14, v10, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v14, :cond_1

    if-nez v11, :cond_1

    const/4 v14, 0x1

    goto :goto_1

    :cond_1
    const/4 v14, 0x0

    :goto_1
    if-eqz v7, :cond_2

    const/4 v15, 0x1

    goto :goto_2

    :cond_2
    const/4 v15, 0x0

    :goto_2
    if-eqz v15, :cond_3

    .line 1115
    iget-boolean v12, v7, Lru/stalker/anomaly/ModDownload$Installed;->manual:Z

    if-nez v12, :cond_3

    iget-object v12, v1, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    iget-object v13, v7, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    iget-object v12, v7, Lru/stalker/anomaly/ModDownload$Installed;->parts:Ljava/util/Set;

    invoke-interface {v12, v9}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_3

    const/4 v12, 0x1

    goto :goto_3

    :cond_3
    const/4 v12, 0x0

    .line 1116
    :goto_3
    invoke-static {v0, v1, v9}, Lru/stalker/anomaly/ModDownload;->bytesToGet(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;Ljava/util/Set;)J

    move-result-wide v16

    .line 1117
    const-string v13, ""

    const-string v9, "\u00bb"

    const-wide/16 v18, 0x0

    if-eqz v11, :cond_8

    .line 1118
    iget-object v0, v1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v7, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u00ab"

    invoke-direct {v1, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1119
    iget-object v0, v10, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    if-eqz v0, :cond_5

    iget-object v0, v10, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_4

    :cond_4
    iget-object v0, v10, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    goto :goto_5

    :cond_5
    :goto_4
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    :goto_5
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1120
    iget-wide v0, v10, Lru/stalker/anomaly/DownloadService$State;->total:J

    cmp-long v0, v0, v18

    if-lez v0, :cond_6

    iget-wide v0, v10, Lru/stalker/anomaly/DownloadService$State;->done:J

    long-to-float v0, v0

    iget-wide v1, v10, Lru/stalker/anomaly/DownloadService$State;->total:J

    long-to-float v1, v1

    div-float/2addr v0, v1

    goto :goto_6

    :cond_6
    const/high16 v0, -0x40800000    # -1.0f

    :goto_6
    invoke-virtual {v4, v0}, Lru/stalker/anomaly/ModsPage$ProgressLine;->set(F)V

    .line 1121
    iget-wide v0, v10, Lru/stalker/anomaly/DownloadService$State;->total:J

    cmp-long v0, v0, v18

    if-lez v0, :cond_7

    invoke-static {v10}, Lru/stalker/anomaly/DownloadService;->describe(Lru/stalker/anomaly/DownloadService$State;)Ljava/lang/String;

    move-result-object v13

    :cond_7
    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1122
    const-string v0, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_c

    :cond_8
    if-eqz v15, :cond_9

    if-eqz v12, :cond_9

    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_7

    :cond_9
    const/16 v20, 0x0

    move/from16 v0, v20

    .line 1124
    :goto_7
    invoke-virtual {v4, v0}, Lru/stalker/anomaly/ModsPage$ProgressLine;->set(F)V

    if-nez v15, :cond_a

    .line 1126
    iget-object v0, v1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u00ab"

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1127
    const-string v0, "\u041d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1128
    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_8

    .line 1129
    :cond_a
    iget-boolean v0, v7, Lru/stalker/anomaly/ModDownload$Installed;->manual:Z

    const-string v4, "\u00ab"

    if-eqz v0, :cond_b

    .line 1130
    iget-object v0, v1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb \u0432 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1131
    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d \u0432\u0440\u0443\u0447\u043d\u0443\u044e"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1132
    const-string v0, "\u0414\u043e\u043a\u0430\u0447\u0430\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_8

    .line 1133
    :cond_b
    iget-object v0, v1, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    iget-object v8, v7, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {v0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c

    .line 1134
    iget-object v0, v1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u00ab"

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1135
    iget-object v0, v7, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 \u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2014 \u0432\u044b\u0448\u043b\u0430 \u043d\u043e\u0432\u0430\u044f"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1136
    const-string v0, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 1137
    :cond_c
    const-string v0, "\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    if-nez v12, :cond_d

    .line 1138
    iget-object v7, v1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1139
    const-string v0, "\u0412\u044b\u0431\u043e\u0440 \u0434\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u0439 \u0438\u0437\u043c\u0435\u043d\u0451\u043d"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1140
    const-string v0, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_8

    .line 1142
    :cond_d
    iget-object v8, v1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1143
    iget-object v0, v7, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0412\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u0432\u0441\u0451 \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1144
    const-string v0, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_8
    if-nez p1, :cond_e

    move-wide/from16 v2, v18

    goto :goto_9

    .line 1146
    :cond_e
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    .line 1147
    :goto_9
    iget-object v0, v10, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    if-eqz v0, :cond_f

    iget-object v0, v1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v1, v10, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    iget-boolean v0, v10, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-nez v0, :cond_f

    iget-object v0, v10, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_a

    :cond_f
    move-object v0, v13

    :goto_a
    cmp-long v1, v16, v18

    if-lez v1, :cond_10

    .line 1149
    invoke-static/range {v16 .. v17}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v3}, Lru/stalker/anomaly/ModDownload;->gb(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041e\u0441\u0442\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (\u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0413\u0411)"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_b

    :cond_10
    if-eqz v15, :cond_11

    .line 1150
    const-string v13, "\u0412\u0441\u0435 \u0444\u0430\u0439\u043b\u044b \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"

    :cond_11
    :goto_b
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1149
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_c
    xor-int/lit8 v0, v14, 0x1

    .line 1152
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    if-eqz v14, :cond_12

    const v9, 0x3ecccccd    # 0.4f

    goto :goto_d

    :cond_12
    const/high16 v9, 0x3f800000    # 1.0f

    .line 1153
    :goto_d
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setAlpha(F)V

    if-eqz v15, :cond_13

    if-nez v11, :cond_13

    const/4 v13, 0x0

    goto :goto_e

    :cond_13
    const/16 v13, 0x8

    :goto_e
    move-object/from16 v0, p8

    .line 1154
    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v11, :cond_14

    .line 1155
    const-string v0, "\u041c\u043e\u0434 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0441\u044f, \u043a\u043e\u0433\u0434\u0430 \u0441\u043a\u0430\u0447\u0430\u0435\u0442\u0441\u044f \u0446\u0435\u043b\u0438\u043a\u043e\u043c \u2014 \u0434\u043e \u044d\u0442\u043e\u0433\u043e \u0438\u0433\u0440\u0430 \u0438\u0434\u0451\u0442 \u0431\u0435\u0437 \u043d\u0435\u0433\u043e."

    :goto_f
    move-object/from16 v1, p9

    goto :goto_10

    :cond_14
    if-eqz v15, :cond_15

    .line 1156
    const-string v0, "\u041c\u043e\u0434 \u0432\u043a\u043b\u044e\u0447\u0451\u043d \u2014 \u0438\u0433\u0440\u0430 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u0442 \u0435\u0433\u043e \u043f\u0440\u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435. \u0427\u0442\u043e\u0431\u044b \u0438\u0433\u0440\u0430\u0442\u044c \u0431\u0435\u0437 \u043c\u043e\u0434\u0430, \u0443\u0434\u0430\u043b\u0438\u0442\u0435 \u0435\u0433\u043e."

    goto :goto_f

    .line 1157
    :cond_15
    const-string v0, "\u041f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043c\u043e\u0434 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0441\u044f \u0441\u0430\u043c. \u0427\u0442\u043e\u0431\u044b \u0438\u0433\u0440\u0430\u0442\u044c \u0431\u0435\u0437 \u043c\u043e\u0434\u0430, \u0435\u0433\u043e \u043c\u043e\u0436\u043d\u043e \u0443\u0434\u0430\u043b\u0438\u0442\u044c."

    goto :goto_f

    .line 1155
    :goto_10
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$installBox$30$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 2

    .line 1163
    sget-object p4, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    .line 1164
    iget-boolean v0, p4, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v1, p4, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1165
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModsPage$Host;->stopDownload()V

    return-void

    .line 1168
    :cond_0
    iget-boolean p4, p4, Lru/stalker/anomaly/DownloadService$State;->running:Z

    if-eqz p4, :cond_1

    return-void

    .line 1169
    :cond_1
    iget-object p4, p1, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p2, p4}, Lru/stalker/anomaly/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/ModsPage;->chosenParts(Lru/stalker/anomaly/ModDownload$Mod;Lru/stalker/anomaly/ModDownload$Installed;)Ljava/util/Set;

    move-result-object p2

    .line 1170
    iget-object p4, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    const-string v0, ","

    invoke-static {v0, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p4, p1, p2}, Lru/stalker/anomaly/ModsPage$Host;->startModDownload(Ljava/lang/String;Ljava/lang/String;)V

    .line 1171
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->ui:Landroid/os/Handler;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$installBox$31$ru-stalker-anomaly-ModsPage(Z)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    .line 1179
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v0, "\u041d\u0435 \u0432\u0441\u0435 \u0444\u0430\u0439\u043b\u044b \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-interface {p1, v0}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 1180
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    return-void
.end method

.method synthetic lambda$installBox$32$ru-stalker-anomaly-ModsPage(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)V
    .locals 1

    .line 1177
    iget-object v0, p2, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    iget-object p2, p2, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-static {p1, v0, p2}, Lru/stalker/anomaly/ModDownload;->remove(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    .line 1178
    iget-object p2, p0, Lru/stalker/anomaly/ModsPage;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda22;

    invoke-direct {v0, p0, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda22;-><init>(Lru/stalker/anomaly/ModsPage;Z)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$installBox$33$ru-stalker-anomaly-ModsPage(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1176
    iget-object p3, p0, Lru/stalker/anomaly/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p4, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda23;

    invoke-direct {p4, p0, p1, p2}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda23;-><init>(Lru/stalker/anomaly/ModsPage;Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)V

    invoke-interface {p3, p4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$installBox$34$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;Landroid/view/View;)V
    .locals 3

    .line 1173
    new-instance p3, Lru/stalker/anomaly/Lang$Builder;

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const v1, 0x10302d1

    invoke-direct {p3, v0, v1}, Lru/stalker/anomaly/Lang$Builder;-><init>(Landroid/content/Context;I)V

    iget-object v0, p1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u043c\u043e\u0434 \u00ab"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1174
    invoke-virtual {p3, v0}, Lru/stalker/anomaly/Lang$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    .line 1175
    invoke-virtual {p1}, Lru/stalker/anomaly/ModDownload$Mod;->warningText()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0424\u0430\u0439\u043b\u044b \u043c\u043e\u0434\u0430 \u0443\u0434\u0430\u043b\u044f\u0442\u0441\u044f \u0438\u0437 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b, \u0438 \u0438\u0433\u0440\u0430 \u043f\u043e\u0439\u0434\u0451\u0442 \u0431\u0435\u0437 \u043d\u0435\u0433\u043e. "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda14;

    invoke-direct {v0, p0, p2, p1}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda14;-><init>(Lru/stalker/anomaly/ModsPage;Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)V

    .line 1176
    const-string p1, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-virtual {p3, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 p3, 0x0

    .line 1183
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1184
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$load$5$ru-stalker-anomaly-ModsPage(Ljava/util/List;Ljava/lang/String;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 320
    iput-boolean v0, p0, Lru/stalker/anomaly/ModsPage;->loading:Z

    .line 321
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    .line 322
    iput-object p2, p0, Lru/stalker/anomaly/ModsPage;->error:Ljava/lang/String;

    .line 323
    iget-object p2, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    .line 325
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v1, v0, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object p2, v0

    goto :goto_0

    .line 326
    :cond_1
    iput-object p2, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    .line 328
    :cond_2
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    .line 329
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->loadStats()V

    return-void
.end method

.method synthetic lambda$load$6$ru-stalker-anomaly-ModsPage(Ljava/io/File;)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 305
    :try_start_0
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v1, p1}, Lru/stalker/anomaly/ModDownload;->fetch(Landroid/content/Context;Ljava/io/File;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 307
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u043b\u0443\u0447\u0438\u0442\u044c \u0441\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    move-object v1, p1

    move-object p1, v0

    .line 311
    :goto_1
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lru/stalker/anomaly/ModCatalog;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object v2

    .line 312
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_2

    if-nez p1, :cond_1

    .line 313
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 314
    :cond_1
    invoke-interface {p1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    :cond_2
    move-object v0, v1

    .line 319
    :goto_2
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, p1, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/ModsPage;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$loadStats$7$ru-stalker-anomaly-ModsPage(Ljava/util/Map;)V
    .locals 0

    .line 359
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage;->stats:Ljava/util/Map;

    .line 361
    iget-boolean p1, p0, Lru/stalker/anomaly/ModsPage;->shown:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-nez p1, :cond_0

    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    :cond_0
    return-void
.end method

.method synthetic lambda$loadStats$8$ru-stalker-anomaly-ModsPage(Ljava/io/File;Ljava/util/List;Ljava/io/File;)V
    .locals 6

    .line 343
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/anomaly/ModApi;->stats(Landroid/content/Context;Ljava/io/File;)Ljava/util/Map;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 347
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :catch_0
    :cond_0
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModDownload$Mod;

    .line 348
    iget-object v2, v1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModApi$Stat;

    if-nez p3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    .line 349
    :cond_1
    iget-object v3, v1, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p3, v3}, Lru/stalker/anomaly/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;

    move-result-object v3

    :goto_1
    if-eqz v2, :cond_0

    .line 350
    iget-boolean v2, v2, Lru/stalker/anomaly/ModApi$Stat;->installed:Z

    if-nez v2, :cond_0

    if-eqz v3, :cond_0

    .line 352
    :try_start_1
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    iget-object v4, v1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v5, v3, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    if-nez v5, :cond_2

    const-string v3, ""

    goto :goto_2

    :cond_2
    iget-object v3, v3, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    :goto_2
    invoke-static {v2, p1, v4, v3}, Lru/stalker/anomaly/ModApi;->installed(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/ModApi$Stat;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 353
    iget-object v1, v1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 358
    :cond_3
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->ui:Landroid/os/Handler;

    new-instance p2, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda34;

    invoke-direct {p2, p0, v0}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda34;-><init>(Lru/stalker/anomaly/ModsPage;Ljava/util/Map;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :catch_1
    return-void
.end method

.method synthetic lambda$message$40$ru-stalker-anomaly-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 1542
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->load()V

    return-void
.end method

.method synthetic lambda$myRatingBox$37$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModApi$Stat;Lru/stalker/anomaly/ModDownload$Mod;Ljava/lang/String;I)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1297
    iput-boolean v0, p0, Lru/stalker/anomaly/ModsPage;->rating:Z

    if-eqz p1, :cond_0

    .line 1298
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->stats:Ljava/util/Map;

    iget-object p2, p2, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1299
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    new-instance p2, Ljava/lang/StringBuilder;

    if-eqz p3, :cond_1

    const-string p4, "\u041e\u0446\u0435\u043d\u043a\u0430 \u043d\u0435 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0430: "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    const-string p3, "\u0421\u043f\u0430\u0441\u0438\u0431\u043e! \u0412\u0430\u0448\u0430 \u043e\u0446\u0435\u043d\u043a\u0430: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, " \u0438\u0437 5"

    :goto_0
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 1300
    iget-boolean p1, p0, Lru/stalker/anomaly/ModsPage;->shown:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->current:Lru/stalker/anomaly/ModDownload$Mod;

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    :cond_2
    return-void
.end method

.method synthetic lambda$myRatingBox$38$ru-stalker-anomaly-ModsPage(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;Ljava/lang/String;I)V
    .locals 8

    .line 0
    const/4 v1, 0x0

    .line 1290
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    iget-object v2, p2, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-static {v0, p1, v2, p3, p4}, Lru/stalker/anomaly/ModApi;->rate(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;I)Lru/stalker/anomaly/ModApi$Stat;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, p1

    move-object v6, v1

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 1292
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_0

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    move-object v6, p1

    move-object v4, v1

    .line 1296
    :goto_1
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda0;

    move-object v3, p0

    move-object v5, p2

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModApi$Stat;Lru/stalker/anomaly/ModDownload$Mod;Ljava/lang/String;I)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$myRatingBox$39$ru-stalker-anomaly-ModsPage(Landroid/widget/TextView;Lru/stalker/anomaly/ModDownload$Installed;Lru/stalker/anomaly/ModDownload$Mod;I)V
    .locals 6

    .line 1281
    iget-boolean v0, p0, Lru/stalker/anomaly/ModsPage;->rating:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1282
    iput-boolean v0, p0, Lru/stalker/anomaly/ModsPage;->rating:Z

    .line 1283
    const-string v0, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1284
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModsPage$Host;->shopDir()Ljava/io/File;

    move-result-object v2

    if-eqz p2, :cond_2

    .line 1285
    iget-object p1, p2, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p2, Lru/stalker/anomaly/ModDownload$Installed;->version:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    iget-object p1, p3, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    :goto_1
    move-object v4, p1

    .line 1286
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda27;

    move-object v1, p0

    move-object v3, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda27;-><init>(Lru/stalker/anomaly/ModsPage;Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;Ljava/lang/String;I)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 131
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->openCatalog(Z)V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-anomaly-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 133
    const-string p1, "mine"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->openMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$2$ru-stalker-anomaly-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 135
    const-string p1, "builds"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->openMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$3$ru-stalker-anomaly-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 137
    const-string p1, "add"

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModsPage;->openMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$4$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModsPage$Host;Landroid/view/View;)V
    .locals 0

    .line 175
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage;->back()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-interface {p1}, Lru/stalker/anomaly/ModsPage$Host;->back()V

    :cond_0
    return-void
.end method

.method synthetic lambda$partsList$35$ru-stalker-anomaly-ModsPage(Lru/stalker/anomaly/ModDownload$Mod;Ljava/io/File;Ljava/lang/String;Z)V
    .locals 1

    .line 1206
    iget-object v0, p1, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p2, v0}, Lru/stalker/anomaly/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Installed;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/ModsPage;->chosenParts(Lru/stalker/anomaly/ModDownload$Mod;Lru/stalker/anomaly/ModDownload$Installed;)Ljava/util/Set;

    move-result-object p2

    if-eqz p4, :cond_0

    .line 1207
    invoke-interface {p2, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-interface {p2, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1208
    :goto_0
    iget-object p3, p0, Lru/stalker/anomaly/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    new-instance p4, Ljava/lang/StringBuilder;

    const-string v0, "mod_parts_"

    invoke-direct {p4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p4, ","

    invoke-static {p4, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1209
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage;->refreshers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Runnable;

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    goto :goto_1

    :cond_1
    return-void
.end method

.method mlp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1768
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 1769
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method navItem(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 1489
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ru"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x41480000    # 12.5f

    const v1, -0x231b19

    const/4 v2, 0x1

    invoke-virtual {p0, p1, v0, v1, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3d4ccccd    # 0.05f

    .line 1490
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1491
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/16 v0, 0x10

    .line 1492
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41600000    # 14.0f

    .line 1493
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v0

    const/high16 v1, 0x41000000    # 8.0f

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method onHide()V
    .locals 2

    const/4 v0, 0x0

    .line 249
    iput-boolean v0, p0, Lru/stalker/anomaly/ModsPage;->shown:Z

    .line 250
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method onShow()V
    .locals 2

    const/4 v0, 0x1

    .line 238
    iput-boolean v0, p0, Lru/stalker/anomaly/ModsPage;->shown:Z

    .line 239
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lru/stalker/anomaly/ModsPage;->loading:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->load()V

    goto :goto_0

    .line 241
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->render()V

    .line 242
    invoke-direct {p0}, Lru/stalker/anomaly/ModsPage;->loadStats()V

    .line 244
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 245
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method px(F)I
    .locals 1

    .line 1774
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/anomaly/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method rounded(Landroid/view/View;FI)V
    .locals 1

    .line 1586
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1587
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1588
    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1589
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x1

    .line 1590
    invoke-virtual {p1, p2}, Landroid/view/View;->setClipToOutline(Z)V

    return-void
.end method

.method section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const v0, -0x267fc9

    const/4 v1, 0x1

    const/high16 v2, 0x41300000    # 11.0f

    .line 1477
    invoke-virtual {p0, p1, v2, v0, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3e4ccccd    # 0.2f

    .line 1478
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    return-object p1
.end method

.method shopAbout(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 223
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 224
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v3, v2, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, v2, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object p1, v2, Lru/stalker/anomaly/ModDownload$Mod;->about:Ljava/lang/String;

    return-object p1

    :cond_2
    return-object v1
.end method

.method shopCover(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 217
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 218
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v3, v2, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, v2, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object p1, v2, Lru/stalker/anomaly/ModDownload$Mod;->cover:Ljava/lang/String;

    return-object p1

    :cond_2
    return-object v1
.end method

.method shopTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 210
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->mods:Ljava/util/List;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 211
    :cond_0
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v3, v2, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v3, v2, Lru/stalker/anomaly/ModDownload$Mod;->dir:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    iget-object p1, v2, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    return-object p1

    :cond_2
    return-object v1
.end method

.method styleNav(Landroid/widget/TextView;Z)V
    .locals 5

    .line 1501
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    if-eqz p2, :cond_0

    const-string v1, "nav_plate_on"

    goto :goto_0

    :cond_0
    const-string v1, "nav_plate"

    :goto_0
    if-eqz p2, :cond_1

    const v2, -0xc7daea

    goto :goto_1

    :cond_1
    const v2, -0xe8eae5

    :goto_1
    const v3, 0x3df5c28f    # 0.12f

    const/high16 v4, 0x41300000    # 11.0f

    invoke-static {v0, v1, v3, v4, v2}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p2, :cond_2

    const v0, -0x161d13

    goto :goto_2

    :cond_2
    const v0, -0x231b19

    .line 1502
    :goto_2
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1503
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->navIcon:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_3

    move-object v0, v1

    goto :goto_3

    .line 1504
    :cond_3
    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v2, v0}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_3
    if-eqz v0, :cond_5

    .line 1507
    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v3, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    const/high16 v0, 0x41b00000    # 22.0f

    .line 1508
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v0

    const/4 v4, 0x0

    invoke-virtual {v2, v4, v4, v3, v0}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    if-eqz p2, :cond_4

    const/16 p2, 0xff

    goto :goto_4

    :cond_4
    const/16 p2, 0xaa

    .line 1509
    :goto_4
    invoke-virtual {v2, p2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    goto :goto_5

    :cond_5
    move-object v2, v1

    .line 1511
    :goto_5
    invoke-virtual {p1, v2, v1, v1, v1}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x41200000    # 10.0f

    .line 1512
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    return-void
.end method

.method switchRow(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/SettingsWidgets$SwitchView;)Landroid/view/View;
    .locals 7

    .line 1551
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1552
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1553
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1554
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 1555
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x33000000

    .line 1556
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 1557
    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const v5, 0x33e07f30

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1558
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1559
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {v0, v4, v6, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1560
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1561
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41600000    # 14.0f

    const v6, -0x161d13

    .line 1562
    invoke-virtual {p0, p1, v5, v6, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41300000    # 11.0f

    const v5, -0x72655f

    .line 1563
    invoke-virtual {p0, p2, p1, v5, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    .line 1564
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1565
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1566
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1567
    invoke-virtual {p0}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    const/16 p2, 0x8

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1568
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1569
    new-instance p1, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda21;

    invoke-direct {p1, p3}, Lru/stalker/anomaly/ModsPage$$ExternalSyntheticLambda21;-><init>(Lru/stalker/anomaly/SettingsWidgets$SwitchView;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 1744
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1745
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1746
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1747
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 1748
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 1749
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method tile()Landroid/widget/LinearLayout;
    .locals 6

    .line 1730
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1731
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1733
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const-string v2, "frame_panel"

    invoke-static {v1, v2}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 1734
    iget-object v1, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    const v3, 0x3e051eb8    # 0.13f

    const/4 v4, 0x0

    const/high16 v5, 0x41800000    # 16.0f

    invoke-static {v1, v2, v3, v5, v4}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1735
    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    const/high16 v2, 0x41500000    # 13.0f

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {p0, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {p0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0

    .line 1737
    :cond_0
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$TileBg;

    iget-object v2, p0, Lru/stalker/anomaly/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/anomaly/SettingsWidgets$TileBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 1738
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41100000    # 9.0f

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    invoke-virtual {p0, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method view()Landroid/view/View;
    .locals 1

    .line 235
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage;->root:Landroid/view/View;

    return-object v0
.end method

.method withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    int-to-float p2, p2

    .line 1758
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    return-object p1
.end method

.method withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    int-to-float p2, p2

    .line 1763
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object p1
.end method

.method wrap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 1754
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method
