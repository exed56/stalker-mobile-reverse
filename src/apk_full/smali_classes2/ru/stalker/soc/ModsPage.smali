.class final Lru/stalker/soc/ModsPage;
.super Ljava/lang/Object;
.source "ModsPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/ModsPage$Host;,
        Lru/stalker/soc/ModsPage$Aspect;,
        Lru/stalker/soc/ModsPage$ProgressLine;,
        Lru/stalker/soc/ModsPage$Stars;
    }
.end annotation


# static fields
.field private static final FREE:I = -0x7034a6

.field private static final PREF_PARTS:Ljava/lang/String; = "mod_parts_"

.field private static final RU:Ljava/util/Locale;

.field private static final STAR:I = -0xd4ac6

.field private static final STAR_OFF:I = -0xc5c9d7


# instance fields
.field private final backBtn:Landroid/widget/TextView;

.field private final ctx:Landroid/content/Context;

.field private current:Lru/stalker/soc/ModDownload$Mod;

.field private error:Ljava/lang/String;

.field private final host:Lru/stalker/soc/ModsPage$Host;

.field private installedOnly:Z

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private loadedAt:J

.field private loading:Z

.field private mods:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ModDownload$Mod;",
            ">;"
        }
    .end annotation
.end field

.field private final navInstalled:Landroid/widget/TextView;

.field private final navShop:Landroid/widget/TextView;

.field private final prefs:Landroid/content/SharedPreferences;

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

.field private refreshing:Z

.field private final root:Landroid/view/View;

.field private final screen:Landroid/widget/FrameLayout;

.field private shot:I

.field private shown:Z

.field private stats:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/soc/ModApi$Stat;",
            ">;"
        }
    .end annotation
.end field

.field private final tick:Ljava/lang/Runnable;

.field private final ui:Landroid/os/Handler;

.field private wasRunning:Z


# direct methods
.method static bridge synthetic -$$Nest$fgethost(Lru/stalker/soc/ModsPage;)Lru/stalker/soc/ModsPage$Host;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrefreshers(Lru/stalker/soc/ModsPage;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ModsPage;->refreshers:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshot(Lru/stalker/soc/ModsPage;)I
    .locals 0

    iget p0, p0, Lru/stalker/soc/ModsPage;->shot:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lru/stalker/soc/ModsPage;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/ModsPage;->shown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/soc/ModsPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwasRunning(Lru/stalker/soc/ModsPage;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/ModsPage;->wasRunning:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputshot(Lru/stalker/soc/ModsPage;I)V
    .locals 0

    iput p1, p0, Lru/stalker/soc/ModsPage;->shot:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwasRunning(Lru/stalker/soc/ModsPage;Z)V
    .locals 0

    iput-boolean p1, p0, Lru/stalker/soc/ModsPage;->wasRunning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mfullscreen(Lru/stalker/soc/ModsPage;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->fullscreen(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadStats(Lru/stalker/soc/ModsPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->loadStats()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrender(Lru/stalker/soc/ModsPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 63
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ru"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lru/stalker/soc/ModsPage;->RU:Ljava/util/Locale;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/soc/ModsPage$Host;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 86
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 69
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/soc/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    .line 70
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, v0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    .line 75
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ModsPage;->stats:Ljava/util/Map;

    .line 84
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/soc/ModsPage;->refreshers:Ljava/util/List;

    .line 205
    new-instance v3, Lru/stalker/soc/ModsPage$1;

    invoke-direct {v3, v0}, Lru/stalker/soc/ModsPage$1;-><init>(Lru/stalker/soc/ModsPage;)V

    iput-object v3, v0, Lru/stalker/soc/ModsPage;->tick:Ljava/lang/Runnable;

    .line 87
    iput-object v1, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    .line 88
    iput-object v2, v0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    .line 89
    invoke-interface {v2}, Lru/stalker/soc/ModsPage$Host;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/soc/ModsPage;->prefs:Landroid/content/SharedPreferences;

    .line 91
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 92
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 93
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 94
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v8, -0x3ff4f4f8

    const v9, -0xff4f4f8

    const v10, 0xb0b08

    filled-new-array {v10, v8, v9}, [I

    move-result-object v8

    invoke-direct {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 95
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41d00000    # 26.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v7

    const/4 v8, -0x1

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 97
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 98
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 99
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, -0x29f2f3f7

    const v10, -0x19f7f7fa

    filled-new-array {v9, v10}, [I

    move-result-object v9

    invoke-direct {v6, v7, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 100
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 104
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v10, 0x41200000    # 10.0f

    .line 105
    invoke-direct {v0, v10}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v10}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    invoke-virtual {v6, v4, v11, v4, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 106
    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    sget-object v12, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v13, -0xf6f6f9

    const v14, -0xf1f2f6

    filled-new-array {v13, v14}, [I

    move-result-object v13

    invoke-direct {v11, v12, v13}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 107
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 108
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    .line 109
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v12, 0x41600000    # 14.0f

    .line 110
    invoke-direct {v0, v12}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v13

    invoke-direct {v0, v10}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v11, v13, v4, v10, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 111
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v13, 0x7f010fcb

    .line 112
    invoke-virtual {v10, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 113
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41f00000    # 30.0f

    invoke-direct {v0, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v15

    invoke-direct {v0, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v14

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 114
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 115
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x41800000    # 16.0f

    const v14, -0x131c38

    .line 116
    const-string v15, "\u041c\u041e\u0414\u042b"

    invoke-direct {v0, v15, v13, v14, v9}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const v13, 0x3e23d70a    # 0.16f

    .line 117
    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 118
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 119
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v9, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x41000000    # 8.0f

    .line 120
    invoke-direct {v0, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v15

    iput v15, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 121
    invoke-virtual {v11, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 122
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42280000    # 42.0f

    invoke-direct {v0, v10}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v10

    invoke-direct {v9, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 124
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    sget-object v11, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v15, 0x79e030

    const v13, -0x55861fd0

    filled-new-array {v15, v13, v15}, [I

    move-result-object v13

    invoke-direct {v10, v11, v13}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 125
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v10, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41400000    # 12.0f

    .line 126
    invoke-direct {v0, v11}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v13

    const/high16 v15, 0x40800000    # 4.0f

    invoke-direct {v0, v15}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    invoke-direct {v0, v11}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v15

    invoke-direct {v0, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v11

    invoke-virtual {v10, v13, v12, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 127
    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    const-string v9, "\u0412\u0438\u0442\u0440\u0438\u043d\u0430"

    invoke-direct {v0, v9}, Lru/stalker/soc/ModsPage;->navItem(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/soc/ModsPage;->navShop:Landroid/widget/TextView;

    .line 129
    new-instance v10, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda5;

    invoke-direct {v10, v0}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda5;-><init>(Lru/stalker/soc/ModsPage;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42180000    # 38.0f

    invoke-direct {v0, v11}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    invoke-direct {v10, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    const-string v9, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044b\u0435"

    invoke-direct {v0, v9}, Lru/stalker/soc/ModsPage;->navItem(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/soc/ModsPage;->navInstalled:Landroid/widget/TextView;

    .line 132
    new-instance v10, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda6;

    invoke-direct {v10, v0}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda6;-><init>(Lru/stalker/soc/ModsPage;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v10, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v9, 0x41300000    # 11.0f

    const v10, -0x65697c

    .line 134
    const-string v11, "\u041c\u043e\u0434\u044b \u043a\u0430\u0447\u0430\u044e\u0442\u0441\u044f \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0430\u0439\u0442\u0430 \u043f\u0440\u044f\u043c\u043e \u0432 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b. \u0421 \u043c\u043e\u0434\u043e\u043c \u2014 \u0441\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438: \u043e\u0431\u044b\u0447\u043d\u0430\u044f \u0438\u0433\u0440\u0430 \u043d\u0435 \u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f, \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c\u0441\u044f \u043c\u043e\u0436\u043d\u043e \u0432 \u043b\u044e\u0431\u043e\u0439 \u043c\u043e\u043c\u0435\u043d\u0442."

    invoke-direct {v0, v11, v9, v10, v4}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const/4 v10, 0x0

    const v11, 0x3f8f5c29    # 1.12f

    .line 136
    invoke-virtual {v9, v10, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/16 v10, 0x50

    .line 137
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 138
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v8, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x41600000    # 14.0f

    .line 139
    invoke-direct {v0, v11}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {v0, v13}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v14

    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {v0, v13}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v13

    invoke-virtual {v10, v11, v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 140
    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 141
    const-string v9, "\u041d\u0430\u0437\u0430\u0434"

    const/high16 v10, 0x42200000    # 40.0f

    invoke-interface {v2, v9, v4, v10}, Lru/stalker/soc/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/soc/ModsPage;->backBtn:Landroid/widget/TextView;

    const/high16 v10, 0x41700000    # 15.0f

    .line 142
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 143
    new-instance v10, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda7;

    invoke-direct {v10, v0, v2}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda7;-><init>(Lru/stalker/soc/ModsPage;Lru/stalker/soc/ModsPage$Host;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 144
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v2, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41400000    # 12.0f

    .line 145
    invoke-direct {v0, v13}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v10

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v0, v11}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v13}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    invoke-virtual {v2, v10, v11, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 146
    invoke-virtual {v6, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x43160000    # 150.0f

    invoke-direct {v0, v9}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v9

    invoke-direct {v2, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 148
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v6, -0xdbdde6

    .line 149
    invoke-virtual {v2, v6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 150
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v9

    invoke-direct {v6, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/soc/ModsPage;->screen:Landroid/widget/FrameLayout;

    .line 153
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    iput-object v3, v0, Lru/stalker/soc/ModsPage;->root:Landroid/view/View;

    .line 155
    invoke-direct {v0}, Lru/stalker/soc/ModsPage;->markNav()V

    return-void
.end method

.method private arrow(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const/high16 v0, 0x41a00000    # 20.0f

    const v1, -0x131c38

    const/4 v2, 0x1

    .line 1287
    invoke-direct {p0, p1, v0, v1, v2}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 1288
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x40400000    # 3.0f

    .line 1289
    invoke-direct {p0, v0}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1290
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1291
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v1, -0x70000000

    .line 1292
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1293
    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v1

    const v2, 0x6079e030

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1294
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private barDrawable()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 1280
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0x861fd0

    .line 1281
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x40400000    # 3.0f

    .line 1282
    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v1

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    return-object v0
.end method

.method private box(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 5

    .line 1251
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    .line 1252
    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v3

    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v1

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1253
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private bullet(Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 1241
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v1, -0x861fd0

    const/4 v2, 0x1

    .line 1242
    const-string v3, "\u2022"

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v3, v4, v1, v2}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1243
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v1, -0x171b28

    const/4 v2, 0x0

    .line 1244
    invoke-direct {p0, p1, v4, v1, v2}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v1, 0x0

    const v3, 0x3f8a3d71    # 1.08f

    .line 1245
    invoke-virtual {p1, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1246
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v2, 0x6

    invoke-direct {p0, v1, v2}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private card(Lru/stalker/soc/ModDownload$Mod;)Landroid/view/View;
    .locals 9

    .line 486
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 487
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 488
    new-instance v2, Lru/stalker/soc/SettingsWidgets$TileBg;

    iget-object v3, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/soc/SettingsWidgets$TileBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 489
    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41100000    # 9.0f

    invoke-direct {p0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 490
    new-instance v3, Lru/stalker/soc/ModsPage$Aspect;

    iget-object v4, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    const/high16 v5, 0x3f100000    # 0.5625f

    invoke-direct {v3, v4, v5}, Lru/stalker/soc/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const v4, -0xeaebf1

    .line 491
    invoke-direct {p0, v3, v2, v4}, Lru/stalker/soc/ModsPage;->rounded(Landroid/view/View;FI)V

    const/16 v4, 0x258

    .line 492
    invoke-direct {p0, p1, v4}, Lru/stalker/soc/ModsPage;->cover(Lru/stalker/soc/ModDownload$Mod;I)Landroid/widget/ImageView;

    move-result-object v4

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->stateLabel(Lru/stalker/soc/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    .line 494
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->stateLabel(Lru/stalker/soc/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->stateColor(Lru/stalker/soc/ModDownload$Mod;)I

    move-result v6

    invoke-direct {p0, v4, v6}, Lru/stalker/soc/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    .line 495
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v7, 0x800035

    const/4 v8, -0x2

    invoke-direct {v6, v8, v8, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 497
    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v7

    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v8

    invoke-virtual {v6, v5, v7, v8, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 498
    invoke-virtual {v3, v4, v6}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 500
    :cond_0
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 501
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 502
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 503
    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {v3, v4, v5, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 504
    iget-object v2, p1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    const/high16 v4, 0x41800000    # 16.0f

    const v6, -0x131c38

    invoke-direct {p0, v2, v4, v6, v1}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 505
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v1, 0x7

    .line 506
    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 507
    iget-object v2, p1, Lru/stalker/soc/ModDownload$Mod;->tagline:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p1, Lru/stalker/soc/ModDownload$Mod;->about:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v2, p1, Lru/stalker/soc/ModDownload$Mod;->tagline:Ljava/lang/String;

    :goto_0
    const v4, -0x65697c

    const/high16 v6, 0x41380000    # 11.5f

    invoke-direct {p0, v2, v6, v4, v5}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v4, 0x2

    .line 508
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 509
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v4, 0x3

    .line 510
    invoke-direct {p0, v4}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 511
    invoke-direct {p0, p1, v6}, Lru/stalker/soc/ModsPage;->statsLine(Lru/stalker/soc/ModDownload$Mod;F)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 512
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 513
    new-instance v1, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0, p1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda37;-><init>(Lru/stalker/soc/ModsPage;Lru/stalker/soc/ModDownload$Mod;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private catalog()Landroid/view/View;
    .locals 14

    .line 349
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 350
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 351
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 352
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 353
    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    const/high16 v7, 0x41900000    # 18.0f

    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v7

    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v2, v4, v6, v7, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 354
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 356
    iget-boolean v3, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-eqz v3, :cond_0

    const-string v3, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044b\u0435 \u043c\u043e\u0434\u044b"

    goto :goto_0

    :cond_0
    const-string v3, "\u041c\u043e\u0434\u044b \u0434\u043b\u044f \u00ab\u0422\u0435\u043d\u0438 \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb"

    :goto_0
    const/high16 v4, 0x41a80000    # 21.0f

    const v6, -0x131c38

    invoke-direct {p0, v3, v4, v6, v1}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v3, 0x3d23d70a    # 0.04f

    .line 357
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 358
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41400000    # 12.0f

    const v3, -0x65697c

    .line 359
    const-string v4, ""

    const/4 v6, 0x0

    invoke-direct {p0, v4, v1, v3, v6}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v3, 0x2

    .line 360
    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 362
    iget-object v3, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {v3}, Lru/stalker/soc/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v7, 0xa

    if-nez v3, :cond_1

    .line 363
    const-string v3, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 364
    const-string v1, "\u041c\u043e\u0434\u044b \u0441\u0442\u0430\u0432\u044f\u0442\u0441\u044f \u0440\u044f\u0434\u043e\u043c \u0441 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b. \u0423\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u00ab\u0422\u0435\u043d\u0438 \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u2014 \u0438 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0430\u0439\u0442\u0435\u0441\u044c \u0441\u044e\u0434\u0430."

    invoke-direct {p0, v1, v4}, Lru/stalker/soc/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 365
    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 364
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    .line 370
    :cond_1
    iget-object v3, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    const-string v8, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043c\u043e\u0434 \u0438\u0437 ZIP"

    const/high16 v9, 0x42280000    # 42.0f

    invoke-interface {v3, v8, v6, v9}, Lru/stalker/soc/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v3

    .line 371
    new-instance v8, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda4;

    invoke-direct {v8, p0}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda4;-><init>(Lru/stalker/soc/ModsPage;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 372
    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v2, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 374
    iget-boolean v3, p0, Lru/stalker/soc/ModsPage;->loading:Z

    if-eqz v3, :cond_2

    .line 375
    const-string v3, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0432\u0438\u0442\u0440\u0438\u043d\u0443\u2026"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    const-string v1, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432 \u0441 \u0441\u0430\u0439\u0442\u0430\u2026"

    invoke-direct {p0, v1, v4}, Lru/stalker/soc/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    .line 379
    :cond_2
    iget-object v3, p0, Lru/stalker/soc/ModsPage;->error:Ljava/lang/String;

    if-nez v3, :cond_14

    iget-object v3, p0, Lru/stalker/soc/ModsPage;->mods:Ljava/util/List;

    if-nez v3, :cond_3

    goto/16 :goto_9

    .line 384
    :cond_3
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 385
    iget-object v8, p0, Lru/stalker/soc/ModsPage;->mods:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_4
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lru/stalker/soc/ModDownload$Mod;

    .line 386
    iget-boolean v10, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-eqz v10, :cond_5

    iget-object v10, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {v10}, Lru/stalker/soc/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v10

    iget-object v11, v9, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v10, v11}, Lru/stalker/soc/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ModDownload$Installed;

    move-result-object v10

    if-eqz v10, :cond_4

    :cond_5
    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 387
    :cond_6
    iget-object v8, p0, Lru/stalker/soc/ModsPage;->mods:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    int-to-long v9, v8

    .line 388
    const-string v11, "\u043c\u043e\u0434\u0430"

    const-string v12, "\u043c\u043e\u0434\u043e\u0432"

    const-string v13, "\u043c\u043e\u0434"

    invoke-static {v9, v10, v13, v11, v12}, Lru/stalker/soc/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u00b7 \u043a\u0430\u0447\u0430\u044e\u0442\u0441\u044f \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0430\u0439\u0442\u0430"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 390
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/16 v8, 0x10

    if-eqz v1, :cond_a

    .line 391
    iget-boolean v1, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-eqz v1, :cond_7

    const-string v3, "\u041f\u043e\u043a\u0430 \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e. \u0417\u0430\u0433\u043b\u044f\u043d\u0438\u0442\u0435 \u043d\u0430 \u0432\u0438\u0442\u0440\u0438\u043d\u0443."

    goto :goto_2

    .line 392
    :cond_7
    const-string v3, "\u041d\u0430 \u0441\u0430\u0439\u0442\u0435 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u043c\u043e\u0434\u043e\u0432 \u0434\u043b\u044f \u00ab\u0422\u0435\u043d\u0438 \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb."

    :goto_2
    if-eqz v1, :cond_8

    goto :goto_3

    :cond_8
    const-string v4, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u043f\u0438\u0441\u043e\u043a"

    .line 391
    :goto_3
    invoke-direct {p0, v3, v4}, Lru/stalker/soc/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 392
    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 391
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 393
    iget-boolean v1, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-eqz v1, :cond_9

    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->ownModsNote()Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v8}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_9
    return-object v0

    .line 396
    :cond_a
    iget-boolean v1, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-nez v1, :cond_b

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/soc/ModDownload$Mod;

    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->hero(Lru/stalker/soc/ModDownload$Mod;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v2, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 397
    :cond_b
    iget-boolean v1, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-eqz v1, :cond_c

    const-string v1, "\u041d\u0410 \u042d\u0422\u041e\u041c \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415"

    goto :goto_4

    :cond_c
    const-string v1, "\u0412\u0421\u0415 \u041c\u041e\u0414\u042b"

    :goto_4
    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 398
    iget-boolean v9, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-eqz v9, :cond_d

    const/16 v9, 0xc

    goto :goto_5

    :cond_d
    move v9, v8

    :goto_5
    invoke-direct {p0, v9}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v2, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 401
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 402
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lru/stalker/soc/ModDownload$Mod;

    invoke-direct {p0, v9}, Lru/stalker/soc/ModsPage;->card(Lru/stalker/soc/ModDownload$Mod;)Landroid/view/View;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 403
    :cond_e
    iget-boolean v3, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-nez v3, :cond_f

    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->soonCard()Landroid/view/View;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 404
    :cond_f
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v3, v6

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, -0x1

    const/4 v12, 0x3

    if-eqz v9, :cond_12

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    if-nez v3, :cond_10

    .line 406
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v13, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 407
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x8

    .line 408
    invoke-direct {p0, v13}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v2, v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 410
    :cond_10
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v3, :cond_11

    .line 411
    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v10

    iput v10, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 412
    :cond_11
    invoke-virtual {v4, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    .line 413
    rem-int/2addr v3, v12

    goto :goto_7

    :cond_12
    :goto_8
    if-eqz v3, :cond_13

    if-ge v3, v12, :cond_13

    .line 416
    new-instance v1, Landroid/view/View;

    iget-object v5, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {p0, v5, v7}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 419
    :cond_13
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->ownModsNote()Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v8}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    .line 380
    :cond_14
    :goto_9
    const-string v3, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0430\u0439\u0442\u043e\u043c"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 381
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->error:Ljava/lang/String;

    if-eqz v1, :cond_15

    goto :goto_a

    :cond_15
    const-string v1, "\u0421\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432 \u043f\u0443\u0441\u0442."

    :goto_a
    const-string v3, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c"

    invoke-direct {p0, v1, v3}, Lru/stalker/soc/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private chip(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    const/high16 v0, 0x41280000    # 10.5f

    const/4 v1, 0x1

    .line 1338
    invoke-direct {p0, p1, v0, p2, v1}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3df5c28f    # 0.12f

    .line 1339
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1340
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1341
    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1342
    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v1

    const v2, 0x3f333333    # 0.7f

    invoke-static {p2, v2}, Lru/stalker/soc/SettingsWidgets;->alpha(IF)I

    move-result p2

    invoke-virtual {v0, v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const p2, -0x4feff0f5

    .line 1343
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1344
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x41100000    # 9.0f

    .line 1345
    invoke-direct {p0, p2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v2

    invoke-direct {p0, p2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result p2

    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v1

    invoke-virtual {p1, v0, v2, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private chosenParts(Lru/stalker/soc/ModDownload$Mod;Lru/stalker/soc/ModDownload$Installed;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/soc/ModDownload$Mod;",
            "Lru/stalker/soc/ModDownload$Installed;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1106
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1107
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->prefs:Landroid/content/SharedPreferences;

    iget-object v2, p1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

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

    .line 1109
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

    .line 1110
    iget-boolean v1, p2, Lru/stalker/soc/ModDownload$Installed;->manual:Z

    if-nez v1, :cond_2

    .line 1111
    iget-object p2, p2, Lru/stalker/soc/ModDownload$Installed;->parts:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 1113
    :cond_2
    iget-object p2, p1, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/soc/ModDownload$Part;

    iget-boolean v2, v1, Lru/stalker/soc/ModDownload$Part;->def:Z

    if-eqz v2, :cond_3

    iget-object v1, v1, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1115
    :cond_4
    :goto_2
    iget-object p1, p1, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/soc/ModDownload$Part;

    iget-boolean v1, p2, Lru/stalker/soc/ModDownload$Part;->required:Z

    if-eqz v1, :cond_5

    iget-object p2, p2, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    return-object v0
.end method

.method private static count(I)Ljava/lang/String;
    .locals 2

    .line 1484
    sget-object v0, Lru/stalker/soc/ModsPage;->RU:Ljava/util/Locale;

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

.method private cover(Lru/stalker/soc/ModDownload$Mod;I)Landroid/widget/ImageView;
    .locals 2

    .line 1171
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1172
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1173
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    iget-object p1, p1, Lru/stalker/soc/ModDownload$Mod;->cover:Ljava/lang/String;

    invoke-static {v1, p1, v0, p2}, Lru/stalker/soc/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    return-object v0
.end method

.method private detail(Lru/stalker/soc/ModDownload$Mod;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 543
    iget-object v2, v0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {v2}, Lru/stalker/soc/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v2

    .line 544
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v4, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 545
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 546
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 547
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41800000    # 16.0f

    .line 548
    invoke-direct {v0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v8

    const/high16 v9, 0x41900000    # 18.0f

    invoke-direct {v0, v9}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v10

    invoke-direct {v0, v9}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v5, v6, v8, v10, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 549
    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 552
    iget-object v6, v1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u2039  \u0412\u0438\u0442\u0440\u0438\u043d\u0430  /  "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v8, 0x41400000    # 12.0f

    const v9, -0x65697c

    invoke-direct {v0, v6, v8, v9, v4}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 553
    new-instance v10, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda8;

    invoke-direct {v10, v0}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda8;-><init>(Lru/stalker/soc/ModsPage;)V

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v10, 0x40000000    # 2.0f

    .line 554
    invoke-direct {v0, v10}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v11

    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v0, v12}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v6, v13, v11, v13, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 555
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 556
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v11, 0x10

    .line 557
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 558
    iget-object v12, v1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    sget-object v14, Lru/stalker/soc/ModsPage;->RU:Ljava/util/Locale;

    invoke-virtual {v12, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    const/high16 v14, 0x41c00000    # 24.0f

    const v15, -0x131c38

    invoke-direct {v0, v12, v14, v15, v4}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    const v14, 0x3dcccccd    # 0.1f

    .line 559
    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 560
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 561
    iget-object v12, v1, Lru/stalker/soc/ModDownload$Mod;->version:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\u0412\u0415\u0420\u0421\u0418\u042f "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const v14, -0x861fd0

    invoke-direct {v0, v12, v14}, Lru/stalker/soc/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v12

    .line 562
    invoke-direct {v0}, Lru/stalker/soc/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    const/16 v15, 0xa

    invoke-direct {v0, v14, v15}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v6, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 563
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 566
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 567
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x8

    .line 568
    invoke-direct {v0, v12}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v5, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 569
    invoke-direct/range {p0 .. p1}, Lru/stalker/soc/ModsPage;->gallery(Lru/stalker/soc/ModDownload$Mod;)Landroid/view/View;

    move-result-object v14

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const v9, 0x3fcccccd    # 1.6f

    invoke-direct {v10, v13, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 570
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v14, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v10, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 571
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 572
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v14, v13, v15, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 573
    invoke-direct {v0, v8}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v11

    iput v11, v14, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 574
    invoke-virtual {v6, v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 575
    new-instance v6, Lru/stalker/soc/ModsPage$Aspect;

    iget-object v11, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    const v14, 0x3ef0a3d7    # 0.47f

    invoke-direct {v6, v11, v14}, Lru/stalker/soc/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const v11, -0xeaebf1

    const/high16 v14, 0x40c00000    # 6.0f

    .line 576
    invoke-direct {v0, v6, v14, v11}, Lru/stalker/soc/ModsPage;->rounded(Landroid/view/View;FI)V

    const/16 v11, 0x2bc

    .line 577
    invoke-direct {v0, v1, v11}, Lru/stalker/soc/ModsPage;->cover(Lru/stalker/soc/ModDownload$Mod;I)Landroid/widget/ImageView;

    move-result-object v11

    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v14, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v11, v14}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 578
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 579
    iget-object v6, v1, Lru/stalker/soc/ModDownload$Mod;->about:Ljava/lang/String;

    const v11, -0x171b28

    invoke-direct {v0, v6, v8, v11, v13}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const v14, 0x3f8f5c29    # 1.12f

    const/4 v7, 0x0

    .line 580
    invoke-virtual {v6, v7, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v14, 0x7

    .line 581
    invoke-direct {v0, v14}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v10, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 582
    iget-object v6, v0, Lru/stalker/soc/ModsPage;->stats:Ljava/util/Map;

    iget-object v7, v1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/soc/ModApi$Stat;

    .line 583
    invoke-static {v6}, Lru/stalker/soc/ModsPage;->reviewWord(Lru/stalker/soc/ModApi$Stat;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6}, Lru/stalker/soc/ModsPage;->reviewColor(Lru/stalker/soc/ModApi$Stat;)I

    move-result v14

    const-string v8, "\u041e\u0426\u0415\u041d\u041a\u0418"

    invoke-direct {v0, v8, v7, v14}, Lru/stalker/soc/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v7

    invoke-direct {v0, v12}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v10, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 584
    const-string v7, "\u2014"

    if-nez v6, :cond_0

    move-object v6, v7

    goto :goto_0

    :cond_0
    iget v6, v6, Lru/stalker/soc/ModApi$Stat;->downloads:I

    invoke-static {v6}, Lru/stalker/soc/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v6

    :goto_0
    const-string v8, "\u0421\u041a\u0410\u0427\u0418\u0412\u0410\u041d\u0418\u0419"

    invoke-direct {v0, v8, v6, v11}, Lru/stalker/soc/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v6

    const/4 v8, 0x3

    invoke-direct {v0, v8}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v10, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 585
    iget-wide v13, v1, Lru/stalker/soc/ModDownload$Mod;->size:J

    const-wide/16 v16, 0x0

    cmp-long v13, v13, v16

    if-lez v13, :cond_1

    iget-wide v13, v1, Lru/stalker/soc/ModDownload$Mod;->size:J

    invoke-static {v13, v14}, Lru/stalker/soc/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v7

    :cond_1
    const-string v13, "\u0420\u0410\u0417\u041c\u0415\u0420"

    invoke-direct {v0, v13, v7, v11}, Lru/stalker/soc/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v7

    invoke-direct {v0, v8}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v10, v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 586
    iget-object v7, v1, Lru/stalker/soc/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    const-string v13, "\u0410\u0412\u0422\u041e\u0420\u042b"

    if-nez v7, :cond_2

    iget-object v7, v1, Lru/stalker/soc/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-direct {v0, v13, v7, v11}, Lru/stalker/soc/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v7

    invoke-direct {v0, v8}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v10, v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 587
    :cond_2
    iget-object v7, v1, Lru/stalker/soc/ModDownload$Mod;->tags:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v7, v1, Lru/stalker/soc/ModDownload$Mod;->tags:Ljava/util/List;

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->tags(Ljava/util/List;)Landroid/view/View;

    move-result-object v7

    invoke-direct {v0, v12}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v10, v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 590
    :cond_3
    invoke-direct {v0, v1, v2}, Lru/stalker/soc/ModsPage;->installBox(Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;

    move-result-object v7

    const/16 v10, 0xc

    invoke-direct {v0, v10}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 593
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 594
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0xe

    .line 595
    invoke-direct {v0, v10}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 596
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 597
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 598
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v6, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 599
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 600
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 601
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v10, v6, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 602
    invoke-direct {v0, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v15

    iput v15, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 603
    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 605
    iget-object v7, v1, Lru/stalker/soc/ModDownload$Mod;->description:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    .line 606
    const-string v7, "\u041e\u0411 \u042d\u0422\u041e\u041c \u041c\u041e\u0414\u0415"

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 607
    iget-object v7, v1, Lru/stalker/soc/ModDownload$Mod;->description:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_4

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    const/high16 v14, 0x41500000    # 13.0f

    const/4 v6, 0x0

    .line 608
    invoke-direct {v0, v10, v14, v11, v6}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const v14, 0x3f970a3d    # 1.18f

    const/4 v15, 0x0

    .line 609
    invoke-virtual {v10, v15, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v14, 0x7

    .line 610
    invoke-direct {v0, v14}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 613
    :cond_4
    iget-object v6, v1, Lru/stalker/soc/ModDownload$Mod;->features:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8

    .line 614
    const-string v6, "\u041e\u0421\u041e\u0411\u0415\u041d\u041d\u041e\u0421\u0422\u0418"

    invoke-direct {v0, v6}, Lru/stalker/soc/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x10

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 617
    iget-object v6, v1, Lru/stalker/soc/ModDownload$Mod;->features:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v6, 0x0

    move-object v14, v6

    const/4 v10, 0x0

    :goto_2
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v15, v6

    check-cast v15, [Ljava/lang/String;

    if-nez v10, :cond_5

    .line 619
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v14, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    .line 620
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v11, 0x7

    .line 621
    invoke-direct {v0, v11}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v5, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v14, v6

    :cond_5
    const/4 v6, 0x0

    .line 623
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    invoke-direct {v11, v6, v12, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v8, 0x41000000    # 8.0f

    if-ne v10, v4, :cond_6

    .line 624
    invoke-direct {v0, v8}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 625
    :cond_6
    aget-object v12, v15, v6

    aget-object v15, v15, v4

    invoke-direct {v0, v12, v15}, Lru/stalker/soc/ModsPage;->feature(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v14, v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    .line 626
    rem-int/lit8 v10, v10, 0x2

    const/4 v8, 0x3

    const v11, -0x171b28

    const/16 v12, 0x8

    goto :goto_2

    :cond_7
    if-ne v10, v4, :cond_8

    .line 628
    new-instance v7, Landroid/view/View;

    iget-object v8, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    invoke-direct {v8, v6, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v10, 0x8

    invoke-direct {v0, v8, v10}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v14, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 630
    :cond_8
    invoke-direct {v0, v1, v2}, Lru/stalker/soc/ModsPage;->partsList(Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;

    move-result-object v7

    const/high16 v8, 0x41380000    # 11.5f

    if-eqz v7, :cond_9

    .line 632
    const-string v10, "\u0414\u041e\u041f\u041e\u041b\u041d\u0415\u041d\u0418\u042f"

    invoke-direct {v0, v10}, Lru/stalker/soc/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    const/16 v11, 0x10

    invoke-direct {v0, v11}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 633
    const-string v10, "\u0421\u0442\u0430\u0432\u044f\u0442\u0441\u044f \u0432\u043c\u0435\u0441\u0442\u0435 \u0441 \u043c\u043e\u0434\u043e\u043c; \u0432\u044b\u0431\u043e\u0440 \u043c\u043e\u0436\u043d\u043e \u043f\u043e\u043c\u0435\u043d\u044f\u0442\u044c \u0438 \u043d\u0430\u0436\u0430\u0442\u044c \u00ab\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c\u00bb."

    const v6, -0x65697c

    const/4 v14, 0x0

    invoke-direct {v0, v10, v8, v6, v14}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const/4 v11, 0x3

    .line 634
    invoke-direct {v0, v11}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v10, 0x6

    .line 635
    invoke-direct {v0, v10}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 638
    :cond_9
    invoke-direct/range {p0 .. p1}, Lru/stalker/soc/ModsPage;->reviewsBox(Lru/stalker/soc/ModDownload$Mod;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 639
    invoke-direct {v0, v1, v2}, Lru/stalker/soc/ModsPage;->myRatingBox(Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;

    move-result-object v2

    const/16 v5, 0xa

    invoke-direct {v0, v5}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v9, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 640
    iget-object v2, v1, Lru/stalker/soc/ModDownload$Mod;->requirements:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    .line 641
    const-string v2, "\u0422\u0420\u0415\u0411\u041e\u0412\u0410\u041d\u0418\u042f"

    invoke-direct {v0, v2}, Lru/stalker/soc/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 642
    iget-object v5, v1, Lru/stalker/soc/ModDownload$Mod;->requirements:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->bullet(Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    const/4 v10, 0x5

    invoke-direct {v0, v10}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v2, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    :cond_a
    const/16 v7, 0xa

    .line 643
    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v9, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 645
    :cond_b
    invoke-direct {v0, v13}, Lru/stalker/soc/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 646
    iget-object v5, v1, Lru/stalker/soc/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_c

    iget-object v5, v1, Lru/stalker/soc/ModDownload$Mod;->authors:Ljava/lang/String;

    const/4 v6, 0x0

    const v7, -0x171b28

    const/high16 v14, 0x41400000    # 12.0f

    invoke-direct {v0, v5, v14, v7, v6}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v7, 0x5

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    :cond_c
    const/4 v6, 0x0

    .line 647
    :goto_4
    iget-object v5, v1, Lru/stalker/soc/ModDownload$Mod;->port:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_d

    iget-object v5, v1, Lru/stalker/soc/ModDownload$Mod;->port:Ljava/lang/String;

    const v7, -0x65697c

    invoke-direct {v0, v5, v8, v7, v6}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v7, 0x4

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 648
    :cond_d
    iget-object v5, v1, Lru/stalker/soc/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_e

    .line 649
    iget-object v5, v1, Lru/stalker/soc/ModDownload$Mod;->sourceTitle:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  \u203a"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v7, -0x670da8

    const/high16 v14, 0x41400000    # 12.0f

    invoke-direct {v0, v5, v14, v7, v4}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x40c00000    # 6.0f

    .line 650
    invoke-direct {v0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v7

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 651
    new-instance v5, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda9;

    invoke-direct {v5, v0, v1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda9;-><init>(Lru/stalker/soc/ModsPage;Lru/stalker/soc/ModDownload$Mod;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x2

    .line 652
    invoke-direct {v0, v1}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_e
    const/16 v5, 0xa

    .line 654
    invoke-direct {v0, v5}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3
.end method

.method private fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 5

    .line 1178
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1179
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41200000    # 10.0f

    const v3, -0x65697c

    const/4 v4, 0x1

    .line 1180
    invoke-direct {p0, p1, v2, v3, v4}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v2, 0x3dcccccd    # 0.1f

    .line 1181
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v2, 0x42b80000    # 92.0f

    .line 1182
    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1183
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    .line 1184
    invoke-direct {p0, p2, p1, p3, v4}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    .line 1185
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1186
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1187
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private feature(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 7

    .line 1216
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1217
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1218
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 1219
    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x22000000

    .line 1220
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 1221
    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    const v5, 0x2679e030

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1222
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1223
    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v2

    const/high16 v6, 0x41100000    # 9.0f

    invoke-direct {p0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v0, v4, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1224
    new-instance v2, Landroid/view/View;

    iget-object v4, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1225
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v5, 0x40000000    # 2.0f

    .line 1226
    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v5, -0x861fd0

    .line 1227
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1228
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1229
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1230
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1231
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41580000    # 13.5f

    const v6, -0x131c38

    .line 1232
    invoke-direct {p0, p1, v5, v6, v4}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    const v4, -0x65697c

    .line 1233
    invoke-direct {p0, p2, p1, v4, v1}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x0

    const v4, 0x3f8ccccd    # 1.1f

    .line 1234
    invoke-virtual {p1, p2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 p2, 0x3

    .line 1235
    invoke-direct {p0, p2}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1236
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 p2, 0x9

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private fullscreen(Ljava/util/List;)V
    .locals 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/soc/ModDownload$Shot;",
            ">;)V"
        }
    .end annotation

    .line 768
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 769
    :cond_0
    new-instance v5, Landroid/app/Dialog;

    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    const v1, 0x103000a

    invoke-direct {v5, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 770
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, -0x1000000

    .line 771
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 772
    new-instance v3, Landroid/widget/ImageView;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 773
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 774
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 775
    const-string v1, ""

    const/high16 v4, 0x41600000    # 14.0f

    const v6, -0x131c38

    const/4 v7, 0x1

    invoke-direct {p0, v1, v4, v6, v7}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    const/16 v1, 0x11

    .line 776
    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 777
    invoke-direct {p0, v8}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    invoke-direct {p0, v8}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v13

    invoke-direct {p0, v4}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v11, v9, v12, v13, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 778
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v12, -0x30000000

    const/4 v13, 0x0

    filled-new-array {v12, v13}, [I

    move-result-object v12

    invoke-direct {v4, v9, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 779
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x2

    const/16 v12, 0x50

    invoke-direct {v4, v2, v9, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v11, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 780
    const-string v2, "\u2715"

    invoke-direct {p0, v2, v8, v6, v7}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 781
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 782
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v4}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    const v7, 0x800035

    invoke-direct {v1, v6, v4, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 783
    invoke-direct {p0, v10}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v10}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v1, v13, v4, v6, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 784
    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 785
    new-instance v1, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda33;

    invoke-direct {v1, v5}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda33;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 786
    iget v1, p0, Lru/stalker/soc/ModsPage;->shot:I

    filled-new-array {v1}, [I

    move-result-object v4

    .line 787
    new-instance v6, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda34;

    move-object v7, p0

    move-object v9, p1

    move-object v10, v3

    move-object v8, v4

    invoke-direct/range {v6 .. v11}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda34;-><init>(Lru/stalker/soc/ModsPage;[ILjava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    move-object v2, v7

    .line 794
    new-instance p1, Landroid/view/GestureDetector;

    iget-object v7, v2, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    new-instance v1, Lru/stalker/soc/ModsPage$3;

    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/ModsPage$3;-><init>(Lru/stalker/soc/ModsPage;Landroid/widget/ImageView;[ILandroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-direct {p1, v7, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 816
    new-instance v1, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda35;

    invoke-direct {v1, p1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda35;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 817
    invoke-virtual {v5, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 818
    new-instance p1, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda36;

    invoke-direct {p1, p0, v4}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda36;-><init>(Lru/stalker/soc/ModsPage;[I)V

    invoke-virtual {v5, p1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 822
    invoke-interface {v6}, Ljava/lang/Runnable;->run()V

    .line 823
    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private gallery(Lru/stalker/soc/ModDownload$Mod;)Landroid/view/View;
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 660
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v10, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 661
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 662
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, v0, Lru/stalker/soc/ModDownload$Mod;->gallery:Ljava/util/List;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 663
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v0, Lru/stalker/soc/ModDownload$Mod;->cover:Ljava/lang/String;

    if-eqz v4, :cond_0

    .line 664
    new-instance v4, Lru/stalker/soc/ModDownload$Shot;

    invoke-direct {v4}, Lru/stalker/soc/ModDownload$Shot;-><init>()V

    .line 665
    iget-object v5, v0, Lru/stalker/soc/ModDownload$Mod;->cover:Ljava/lang/String;

    iput-object v5, v4, Lru/stalker/soc/ModDownload$Shot;->url:Ljava/lang/String;

    .line 666
    iget-object v0, v0, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    iput-object v0, v4, Lru/stalker/soc/ModDownload$Shot;->caption:Ljava/lang/String;

    .line 667
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 669
    :cond_0
    new-instance v0, Lru/stalker/soc/ModsPage$Aspect;

    iget-object v4, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    const/high16 v11, 0x3f100000    # 0.5625f

    invoke-direct {v0, v4, v11}, Lru/stalker/soc/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const/high16 v4, 0x41000000    # 8.0f

    const v12, -0xeaebf1

    .line 670
    invoke-direct {v1, v0, v4, v12}, Lru/stalker/soc/ModsPage;->rounded(Landroid/view/View;FI)V

    move-object v5, v3

    .line 671
    new-instance v3, Landroid/widget/ImageView;

    iget-object v6, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 672
    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 673
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v6, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v6}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 674
    new-instance v6, Landroid/view/View;

    iget-object v7, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 675
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, -0x1ff7f7fa

    const v14, 0x80806

    filled-new-array {v9, v14}, [I

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 676
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x42580000    # 54.0f

    invoke-direct {v1, v8}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v8

    const/16 v9, 0x50

    invoke-direct {v7, v13, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v6, v7}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 677
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x10

    .line 678
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 679
    invoke-direct {v1, v7}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v8

    invoke-direct {v1, v7}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v7

    const/high16 v14, 0x41100000    # 9.0f

    invoke-direct {v1, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v14

    const/4 v15, 0x0

    invoke-virtual {v6, v8, v15, v7, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v7, 0x41480000    # 12.5f

    const v8, -0x131c38

    .line 680
    const-string v14, ""

    invoke-direct {v1, v14, v7, v8, v2}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 681
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 682
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 683
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    invoke-direct {v8, v15, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 684
    const-string v8, "\u0418\u041b\u041b\u042e\u0421\u0422\u0420\u0410\u0426\u0418\u042f"

    const v12, -0x65697c

    invoke-direct {v1, v8, v12}, Lru/stalker/soc/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v8

    .line 685
    invoke-direct {v1}, Lru/stalker/soc/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    const/16 v4, 0x8

    invoke-direct {v1, v15, v4}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v15

    invoke-virtual {v6, v8, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v15, 0x41300000    # 11.0f

    .line 686
    invoke-direct {v1, v14, v15, v12, v2}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    .line 687
    invoke-direct {v1}, Lru/stalker/soc/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-direct {v1, v14, v4}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 688
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v13, v11, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v6, v4}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 689
    const-string v4, "\u2039"

    invoke-direct {v1, v4}, Lru/stalker/soc/ModsPage;->arrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 690
    const-string v6, "\u203a"

    invoke-direct {v1, v6}, Lru/stalker/soc/ModsPage;->arrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    .line 691
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x41f00000    # 30.0f

    invoke-direct {v1, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v15

    invoke-direct {v1, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v11

    const v13, 0x800013

    invoke-direct {v6, v15, v11, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 692
    invoke-direct {v1, v11}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v13

    iput v13, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 693
    invoke-virtual {v0, v4, v6}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 694
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v13

    invoke-direct {v1, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v14

    const v15, 0x800015

    invoke-direct {v6, v13, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 695
    invoke-direct {v1, v11}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v11

    iput v11, v6, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 696
    invoke-virtual {v0, v9, v6}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 697
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 699
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v6, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v6}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    .line 700
    invoke-virtual {v0, v11}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    move-object v6, v5

    move-object v5, v8

    move-object v8, v4

    move-object v4, v7

    .line 701
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 702
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 703
    invoke-virtual {v0, v7}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    const/4 v13, 0x7

    .line 704
    invoke-direct {v1, v13}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v10, v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 706
    new-array v13, v2, [Ljava/lang/Runnable;

    .line 707
    new-instance v0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda10;

    move-object v2, v6

    move-object v6, v12

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda10;-><init>(Lru/stalker/soc/ModsPage;Ljava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V

    aput-object v0, v13, v11

    const/4 v11, 0x0

    .line 724
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v11, v0, :cond_2

    .line 726
    new-instance v0, Lru/stalker/soc/ModsPage$Aspect;

    iget-object v4, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    const/high16 v5, 0x3f100000    # 0.5625f

    invoke-direct {v0, v4, v5}, Lru/stalker/soc/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const/high16 v4, 0x40800000    # 4.0f

    const v6, -0xeaebf1

    .line 727
    invoke-direct {v1, v0, v4, v6}, Lru/stalker/soc/ModsPage;->rounded(Landroid/view/View;FI)V

    .line 728
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 729
    invoke-direct {v1, v4}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v12, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v4, 0x0

    .line 730
    invoke-virtual {v12, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 731
    invoke-virtual {v0, v12}, Lru/stalker/soc/ModsPage$Aspect;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 732
    new-instance v4, Landroid/widget/ImageView;

    iget-object v12, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 733
    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 734
    iget-object v12, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lru/stalker/soc/ModDownload$Shot;

    iget-object v14, v14, Lru/stalker/soc/ModDownload$Shot;->url:Ljava/lang/String;

    const/16 v15, 0xf0

    invoke-static {v12, v14, v4, v15}, Lru/stalker/soc/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    .line 735
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v12, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v12}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 736
    new-instance v4, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda11;

    invoke-direct {v4, v1, v11, v13}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda11;-><init>(Lru/stalker/soc/ModsPage;I[Ljava/lang/Runnable;)V

    invoke-virtual {v0, v4}, Lru/stalker/soc/ModsPage$Aspect;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 740
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42b00000    # 88.0f

    invoke-direct {v1, v12}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    const/4 v15, -0x2

    invoke-direct {v4, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v11, :cond_1

    const/high16 v12, 0x40c00000    # 6.0f

    .line 741
    invoke-direct {v1, v12}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 742
    :cond_1
    invoke-virtual {v7, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 744
    :cond_2
    new-instance v0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda12;

    invoke-direct {v0, v1, v13}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda12;-><init>(Lru/stalker/soc/ModsPage;[Ljava/lang/Runnable;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 745
    new-instance v0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda13;

    invoke-direct {v0, v1, v13}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda13;-><init>(Lru/stalker/soc/ModsPage;[Ljava/lang/Runnable;)V

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 746
    new-instance v0, Landroid/view/GestureDetector;

    iget-object v4, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    new-instance v5, Lru/stalker/soc/ModsPage$2;

    invoke-direct {v5, v1, v2, v13}, Lru/stalker/soc/ModsPage$2;-><init>(Lru/stalker/soc/ModsPage;Ljava/util/List;[Ljava/lang/Runnable;)V

    invoke-direct {v0, v4, v5}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 761
    new-instance v2, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda14;

    invoke-direct {v2, v0}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda14;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const/16 v16, 0x0

    .line 762
    aget-object v0, v13, v16

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-object v10
.end method

.method private gameDirOrDefault()Ljava/io/File;
    .locals 1

    .line 318
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 319
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ModsPage$Host;->downloadDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private hero(Lru/stalker/soc/ModDownload$Mod;)Landroid/view/View;
    .locals 11

    .line 437
    new-instance v0, Lru/stalker/soc/ModsPage$Aspect;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    const v2, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v1, v2}, Lru/stalker/soc/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const/high16 v1, 0x41200000    # 10.0f

    const v2, -0xeaebf1

    .line 438
    invoke-direct {p0, v0, v1, v2}, Lru/stalker/soc/ModsPage;->rounded(Landroid/view/View;FI)V

    const/16 v1, 0x578

    .line 439
    invoke-direct {p0, p1, v1}, Lru/stalker/soc/ModsPage;->cover(Lru/stalker/soc/ModDownload$Mod;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 440
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 441
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 442
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0x3ff7f7fa

    const v6, 0x10080806

    const v7, -0xdf7f7fa

    filled-new-array {v7, v5, v6}, [I

    move-result-object v5

    invoke-direct {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 444
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 447
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 448
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41900000    # 18.0f

    .line 449
    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v7

    invoke-direct {p0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v8

    invoke-direct {p0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v1, v5, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 450
    iget-object v5, p1, Lru/stalker/soc/ModDownload$Mod;->kind:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, ""

    goto :goto_0

    :cond_0
    iget-object v5, p1, Lru/stalker/soc/ModDownload$Mod;->kind:Ljava/lang/String;

    sget-object v7, Lru/stalker/soc/ModsPage;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, " \u00b7 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_0
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0413\u041b\u0410\u0412\u041d\u041e\u0415 \u041d\u0410 \u0412\u0418\u0422\u0420\u0418\u041d\u0415"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v7, 0x41280000    # 10.5f

    const v8, -0x670da8

    invoke-direct {p0, v5, v7, v8, v2}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v7, 0x3e0f5c29    # 0.14f

    .line 451
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 452
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 453
    iget-object v5, p1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    sget-object v7, Lru/stalker/soc/ModsPage;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const/high16 v7, 0x41e00000    # 28.0f

    const v8, -0x131c38

    invoke-direct {p0, v5, v7, v8, v2}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v7, 0x3dcccccd    # 0.1f

    .line 454
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 v7, 0x2

    .line 455
    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 456
    iget-object v5, p1, Lru/stalker/soc/ModDownload$Mod;->tagline:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, p1, Lru/stalker/soc/ModDownload$Mod;->about:Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object v5, p1, Lru/stalker/soc/ModDownload$Mod;->tagline:Ljava/lang/String;

    :goto_1
    const v8, -0x171b28

    const/high16 v9, 0x41500000    # 13.0f

    const/4 v10, 0x0

    invoke-direct {p0, v5, v9, v8, v10}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 457
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 458
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v7, 0x0

    const v8, 0x3f8ccccd    # 1.1f

    .line 459
    invoke-virtual {v5, v7, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v7, 0x5

    .line 460
    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 461
    invoke-direct {p0, p1, v9}, Lru/stalker/soc/ModsPage;->statsLine(Lru/stalker/soc/ModDownload$Mod;F)Landroid/view/View;

    move-result-object v5

    const/16 v7, 0x8

    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 462
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 463
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 464
    iget-object v7, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    const-string v8, "\u041f\u043e\u0434\u0440\u043e\u0431\u043d\u0435\u0435"

    const/high16 v9, 0x42200000    # 40.0f

    invoke-interface {v7, v8, v2, v9}, Lru/stalker/soc/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v7, 0x41600000    # 14.0f

    .line 465
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 466
    new-instance v7, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda19;

    invoke-direct {v7, p0, p1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda19;-><init>(Lru/stalker/soc/ModsPage;Lru/stalker/soc/ModDownload$Mod;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 467
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x43200000    # 160.0f

    invoke-direct {p0, v8}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v8

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 468
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->stateLabel(Lru/stalker/soc/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 469
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->stateLabel(Lru/stalker/soc/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->stateColor(Lru/stalker/soc/ModDownload$Mod;)I

    move-result v7

    invoke-direct {p0, v2, v7}, Lru/stalker/soc/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 470
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 471
    invoke-direct {p0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 472
    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 473
    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    const/16 v2, 0xa

    .line 475
    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 476
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x435c0000    # 220.0f

    .line 477
    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 478
    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    new-instance v1, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda20;-><init>(Lru/stalker/soc/ModsPage;Lru/stalker/soc/ModDownload$Mod;)V

    invoke-virtual {v0, v1}, Lru/stalker/soc/ModsPage$Aspect;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private installBox(Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v3, p1

    .line 828
    new-instance v13, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 829
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 830
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0xe7e0ed

    const v6, -0xeaebf1

    filled-new-array {v5, v6}, [I

    move-result-object v5

    invoke-direct {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 831
    invoke-direct {v1, v4}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 832
    invoke-direct {v1, v4}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    const v6, 0x5579e030

    invoke-virtual {v2, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 833
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 834
    invoke-direct {v1, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41300000    # 11.0f

    invoke-direct {v1, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    invoke-direct {v1, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v2

    const/high16 v7, 0x41400000    # 12.0f

    invoke-direct {v1, v7}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v7

    invoke-virtual {v13, v5, v6, v2, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 836
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 837
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 838
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 839
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 840
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 841
    iget-object v7, v3, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u00ab"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u00bb"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41800000    # 16.0f

    const v9, -0x131c38

    invoke-direct {v1, v7, v8, v9, v0}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 842
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 843
    const-string v8, ""

    const/high16 v9, 0x41480000    # 12.5f

    const v10, -0x670da8

    invoke-direct {v1, v8, v9, v10, v0}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const/4 v11, 0x3

    .line 844
    invoke-direct {v1, v11}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v6, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 845
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v5, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 846
    iget-object v4, v1, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    const-string v6, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    const/high16 v11, 0x42280000    # 42.0f

    invoke-interface {v4, v6, v0, v11}, Lru/stalker/soc/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v6, 0x41700000    # 15.0f

    .line 847
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 848
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x43300000    # 176.0f

    invoke-direct {v1, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v14

    invoke-direct {v6, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v14, 0xa

    invoke-direct {v1, v6, v14}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 849
    iget-object v6, v1, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    const-string v14, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-interface {v6, v14, v5, v11}, Lru/stalker/soc/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v6

    const/high16 v11, 0x41580000    # 13.5f

    .line 850
    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 851
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x43040000    # 132.0f

    invoke-direct {v1, v14}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v14

    invoke-direct {v11, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v12, 0x8

    invoke-direct {v1, v11, v12}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v2, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 852
    invoke-virtual {v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v2, v9

    move-object v9, v6

    .line 854
    new-instance v6, Lru/stalker/soc/ModsPage$ProgressLine;

    iget-object v11, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v11}, Lru/stalker/soc/ModsPage$ProgressLine;-><init>(Landroid/content/Context;)V

    .line 855
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x40e00000    # 7.0f

    invoke-direct {v1, v12}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    const/4 v14, -0x1

    invoke-direct {v11, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41100000    # 9.0f

    .line 856
    invoke-direct {v1, v12}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 857
    invoke-virtual {v13, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v11, -0x65697c

    const/high16 v12, 0x41380000    # 11.5f

    .line 858
    invoke-direct {v1, v8, v12, v11, v5}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    const/4 v14, 0x2

    .line 859
    invoke-virtual {v11, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v14, 0x5

    .line 860
    invoke-direct {v1, v14}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v13, v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 862
    iget-object v14, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v14}, Lru/stalker/soc/GameFiles;->totalRam(Landroid/content/Context;)J

    move-result-wide v14

    long-to-double v14, v14

    const-wide/high16 v16, 0x41d0000000000000L    # 1.073741824E9

    div-double v14, v14, v16

    invoke-static {v14, v15}, Ljava/lang/Math;->round(D)J

    move-result-wide v14

    const-wide/16 v16, 0x6

    cmp-long v16, v14, v16

    if-gez v16, :cond_0

    .line 863
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v5, "\u0423 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 "

    invoke-direct {v0, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v5, " \u0413\u0411 \u043f\u0430\u043c\u044f\u0442\u0438, \u0430 \u043c\u043e\u0434 \u0440\u0430\u0441\u0441\u0447\u0438\u0442\u0430\u043d \u043d\u0430 6 \u0413\u0411 \u0438 \u0431\u043e\u043b\u044c\u0448\u0435 \u2014 \u0438\u0433\u0440\u0430 \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0442\u044c\u0441\u044f \u043d\u0430 \u0431\u043e\u043b\u044c\u0448\u0438\u0445 \u0443\u0440\u043e\u0432\u043d\u044f\u0445. \u0415\u0441\u043b\u0438 \u0440\u0435\u0448\u0438\u0442\u0435 \u043f\u043e\u043f\u0440\u043e\u0431\u043e\u0432\u0430\u0442\u044c, \u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043d\u0430\u0431\u043e\u0440 \u0433\u0440\u0430\u0444\u0438\u043a\u0438 \u00ab\u041c\u0438\u043d\u0438\u043c\u0443\u043c\u00bb \u0438\u043b\u0438 \u00ab\u042d\u043a\u043e\u043d\u043e\u043c\u043d\u043e\u00bb."

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v5, 0x0

    invoke-direct {v1, v0, v12, v10, v5}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v5, 0x6

    .line 865
    invoke-direct {v1, v5}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 863
    invoke-virtual {v13, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 867
    :cond_0
    new-instance v10, Lru/stalker/soc/SettingsWidgets$SwitchView;

    iget-object v0, v1, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v10, v0}, Lru/stalker/soc/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 868
    const-string v0, "\u0418\u0433\u0440\u0430\u0442\u044c \u0441 \u043c\u043e\u0434\u043e\u043c"

    invoke-direct {v1, v0, v8, v10}, Lru/stalker/soc/ModsPage;->switchRow(Ljava/lang/String;Ljava/lang/String;Lru/stalker/soc/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v12

    .line 869
    move-object v0, v12

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v5, 0x0

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/16 v5, 0x9

    .line 870
    invoke-direct {v1, v5}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v13, v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v8, v4

    move-object v4, v7

    move-object v7, v11

    move-object v11, v0

    .line 872
    new-instance v0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda24;

    move-object v5, v2

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v12}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda24;-><init>(Lru/stalker/soc/ModsPage;Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/soc/ModsPage$ProgressLine;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/soc/SettingsWidgets$SwitchView;Landroid/widget/TextView;Landroid/view/View;)V

    .line 932
    iget-object v4, v1, Lru/stalker/soc/ModsPage;->refreshers:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 933
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 935
    new-instance v4, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda25;

    invoke-direct {v4, v1, v2, v10}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda25;-><init>(Lru/stalker/soc/ModsPage;Ljava/io/File;Lru/stalker/soc/SettingsWidgets$SwitchView;)V

    invoke-virtual {v10, v4}, Lru/stalker/soc/SettingsWidgets$SwitchView;->setListener(Lru/stalker/soc/SettingsWidgets$OnToggle;)V

    .line 952
    new-instance v4, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;

    invoke-direct {v4, v1, v3, v2, v0}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda26;-><init>(Lru/stalker/soc/ModsPage;Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 963
    new-instance v0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda27;

    invoke-direct {v0, v1, v3, v2}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda27;-><init>(Lru/stalker/soc/ModsPage;Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;)V

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v13
.end method

.method static synthetic lambda$fullscreen$21(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 785
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$fullscreen$23(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 816
    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$gallery$20(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 761
    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$partsList$34(Lru/stalker/soc/ModDownload$Mod;Ljava/util/List;)V
    .locals 3

    .line 1015
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    .line 1016
    iget-boolean v1, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object p0, p0, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v0, v0, Lru/stalker/soc/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 1017
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/soc/SettingsWidgets$SwitchView;

    xor-int/lit8 v1, p0, 0x1

    invoke-virtual {v0, v1}, Lru/stalker/soc/SettingsWidgets$SwitchView;->setEnabled(Z)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method static synthetic lambda$render$9(Landroid/view/View;I)V
    .locals 1

    const/4 v0, 0x0

    .line 338
    invoke-virtual {p0, v0, p1}, Landroid/view/View;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$switchRow$39(Lru/stalker/soc/SettingsWidgets$SwitchView;Landroid/view/View;)V
    .locals 0

    .line 1333
    invoke-virtual {p0}, Lru/stalker/soc/SettingsWidgets$SwitchView;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lru/stalker/soc/SettingsWidgets$SwitchView;->performClick()Z

    :cond_0
    return-void
.end method

.method private load()V
    .locals 3

    const/4 v0, 0x1

    .line 221
    iput-boolean v0, p0, Lru/stalker/soc/ModsPage;->loading:Z

    const/4 v0, 0x0

    .line 222
    iput-object v0, p0, Lru/stalker/soc/ModsPage;->error:Ljava/lang/String;

    .line 223
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    .line 224
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->gameDirOrDefault()Ljava/io/File;

    move-result-object v0

    .line 225
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/ModsPage;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadStats()V
    .locals 5

    .line 288
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->mods:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 289
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 290
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {v1}, Lru/stalker/soc/ModsPage$Host;->shopDir()Ljava/io/File;

    move-result-object v1

    .line 291
    iget-object v2, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {v2}, Lru/stalker/soc/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v2

    .line 292
    iget-object v3, p0, Lru/stalker/soc/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda17;

    invoke-direct {v4, p0, v1, v0, v2}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda17;-><init>(Lru/stalker/soc/ModsPage;Ljava/io/File;Ljava/util/List;Ljava/io/File;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private markNav()V
    .locals 4

    .line 343
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 344
    :goto_1
    iget-object v3, p0, Lru/stalker/soc/ModsPage;->navShop:Landroid/widget/TextView;

    invoke-direct {p0, v3, v0}, Lru/stalker/soc/ModsPage;->styleNav(Landroid/widget/TextView;Z)V

    .line 345
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->navInstalled:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    if-nez v3, :cond_2

    iget-boolean v3, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-eqz v3, :cond_2

    move v1, v2

    :cond_2
    invoke-direct {p0, v0, v1}, Lru/stalker/soc/ModsPage;->styleNav(Landroid/widget/TextView;Z)V

    return-void
.end method

.method private static mb(J)Ljava/lang/String;
    .locals 2

    const-wide/32 v0, 0x3b9aca00

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    .line 1488
    invoke-static {p0, p1}, Lru/stalker/soc/ModDownload;->gb(J)Ljava/lang/String;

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

    .line 1489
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

    .line 1490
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

    .line 1299
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, -0x171b28

    const/4 v2, 0x0

    const/high16 v3, 0x41580000    # 13.5f

    .line 1300
    invoke-direct {p0, p1, v3, v1, v2}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    .line 1301
    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1302
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p2, :cond_0

    .line 1304
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    const/4 v1, 0x1

    const/high16 v2, 0x42200000    # 40.0f

    invoke-interface {p1, p2, v1, v2}, Lru/stalker/soc/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    const/high16 p2, 0x41600000    # 14.0f

    .line 1305
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1306
    new-instance p2, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda30;

    invoke-direct {p2, p0}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda30;-><init>(Lru/stalker/soc/ModsPage;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1307
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x435c0000    # 220.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1308
    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1309
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-object v0
.end method

.method private mlp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1526
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 1527
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private myRatingBox(Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;
    .locals 7

    .line 1065
    const-string v0, "\u0412\u0410\u0428\u0410 \u041e\u0426\u0415\u041d\u041a\u0410"

    invoke-direct {p0, v0}, Lru/stalker/soc/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1066
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->stats:Ljava/util/Map;

    iget-object v2, p1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/soc/ModApi$Stat;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 1067
    :cond_0
    iget-object v2, p1, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p2, v2}, Lru/stalker/soc/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ModDownload$Installed;

    move-result-object p2

    .line 1068
    :goto_0
    new-instance v2, Lru/stalker/soc/ModsPage$Stars;

    iget-object v3, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    const/4 v4, 0x0

    if-eqz p2, :cond_1

    iget-boolean v5, p0, Lru/stalker/soc/ModsPage;->rating:Z

    if-nez v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    invoke-direct {v2, v3, v5}, Lru/stalker/soc/ModsPage$Stars;-><init>(Landroid/content/Context;Z)V

    if-nez v1, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    .line 1069
    :cond_2
    iget v3, v1, Lru/stalker/soc/ModApi$Stat;->mine:I

    int-to-float v3, v3

    :goto_2
    invoke-virtual {v2, v3}, Lru/stalker/soc/ModsPage$Stars;->set(F)V

    .line 1070
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x433e0000    # 190.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x42080000    # 34.0f

    invoke-direct {p0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x6

    invoke-direct {p0, v3, v5}, Lru/stalker/soc/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p2, :cond_3

    .line 1071
    const-string v1, "\u041e\u0446\u0435\u043d\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u043f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043c\u043e\u0434\u0430"

    goto :goto_3

    .line 1072
    :cond_3
    iget-boolean v3, p0, Lru/stalker/soc/ModsPage;->rating:Z

    if-eqz v3, :cond_4

    const-string v1, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u2026"

    goto :goto_3

    :cond_4
    if-eqz v1, :cond_5

    .line 1073
    iget v1, v1, Lru/stalker/soc/ModApi$Stat;->mine:I

    if-lez v1, :cond_5

    const-string v1, "\u0421\u043f\u0430\u0441\u0438\u0431\u043e! \u041c\u043e\u0436\u043d\u043e \u043f\u043e\u043c\u0435\u043d\u044f\u0442\u044c \u2014 \u043a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u0434\u0440\u0443\u0433\u043e\u0439 \u0437\u0432\u0435\u0437\u0434\u044b"

    goto :goto_3

    .line 1074
    :cond_5
    const-string v1, "\u041a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u0437\u0432\u0435\u0437\u0434\u044b \u2014 \u043e\u0446\u0435\u043d\u043a\u0430 \u0443\u0439\u0434\u0451\u0442 \u043d\u0430 \u0441\u0430\u0439\u0442"

    :goto_3
    const/high16 v3, 0x41380000    # 11.5f

    const v5, -0x65697c

    .line 1071
    invoke-direct {p0, v1, v3, v5, v4}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v3, 0x5

    .line 1075
    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1076
    new-instance v3, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda18;

    invoke-direct {v3, p0, v1, p2, p1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda18;-><init>(Lru/stalker/soc/ModsPage;Landroid/widget/TextView;Lru/stalker/soc/ModDownload$Installed;Lru/stalker/soc/ModDownload$Mod;)V

    iput-object v3, v2, Lru/stalker/soc/ModsPage$Stars;->listener:Lru/stalker/soc/ModsPage$Stars$OnRate;

    return-object v0
.end method

.method private navItem(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const v0, -0x171b28

    const/4 v1, 0x1

    const/high16 v2, 0x41680000    # 14.5f

    .line 1264
    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x10

    .line 1265
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41800000    # 16.0f

    .line 1266
    invoke-direct {p0, v0}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private openCatalog(Z)V
    .locals 0

    .line 192
    iput-boolean p1, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    const/4 p1, 0x0

    .line 193
    iput-object p1, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    .line 194
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    return-void
.end method

.method private openMod(Lru/stalker/soc/ModDownload$Mod;)V
    .locals 0

    .line 198
    iput-object p1, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    const/4 p1, 0x0

    .line 199
    iput p1, p0, Lru/stalker/soc/ModsPage;->shot:I

    .line 200
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    return-void
.end method

.method private ownModsNote()Landroid/widget/TextView;
    .locals 4

    .line 429
    const-string v0, "\u0421\u0432\u043e\u0438 \u043c\u043e\u0434\u044b \u043c\u043e\u0436\u043d\u043e \u043a\u043b\u0430\u0441\u0442\u044c \u0432\u0440\u0443\u0447\u043d\u0443\u044e \u0432 \u043f\u0430\u043f\u043a\u0443 openxray/gamedata \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b: \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0438\u0445 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u0441\u0442\u0438\u0440\u0430\u0435\u0442. \u0421\u043e\u0445\u0440\u0430\u043d\u044f\u0442\u044c \u043f\u0430\u043f\u043a\u0443 \u043f\u0435\u0440\u0435\u0434 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435\u043c \u0438 \u0437\u0430\u043b\u0438\u0432\u0430\u0442\u044c \u0435\u0451 \u043e\u0431\u0440\u0430\u0442\u043d\u043e \u043d\u0435 \u043d\u0443\u0436\u043d\u043e \u2014 \u0442\u0430\u043a \u0432\u0435\u0440\u043d\u0443\u0442\u0441\u044f \u0441\u0442\u0430\u0440\u044b\u0435 \u0444\u0430\u0439\u043b\u044b \u0434\u0432\u0438\u0436\u043a\u0430."

    const-string v1, " \u00ab\u0413\u0430\u043d\u0441\u043b\u0438\u043d\u0433\u0435\u0440\u00bb \u0438 Call of Chernobyl \u0441\u0434\u0435\u043b\u0430\u043d\u044b \u0434\u043b\u044f \u00ab\u0417\u043e\u0432\u0430 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb \u2014 \u0438\u0445 \u0432\u0438\u0442\u0440\u0438\u043d\u0430 \u0432 \u00ab\u0417\u043e\u0432\u0435\u00bb, \u0432 \u00ab\u0422\u0435\u043d\u044c\u00bb \u043e\u043d\u0438 \u043d\u0435 \u0441\u0442\u0430\u0432\u044f\u0442\u0441\u044f."

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const v1, -0x65697c

    const/4 v2, 0x0

    const/high16 v3, 0x41400000    # 12.0f

    .line 425
    invoke-direct {p0, v0, v3, v1, v2}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    .line 431
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object v0
.end method

.method private partsList(Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 987
    iget-object v3, v1, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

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

    check-cast v6, Lru/stalker/soc/ModDownload$Part;

    iget-boolean v6, v6, Lru/stalker/soc/ModDownload$Part;->required:Z

    if-nez v6, :cond_0

    move v5, v7

    goto :goto_0

    :cond_1
    if-nez v5, :cond_2

    const/4 v1, 0x0

    return-object v1

    .line 989
    :cond_2
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 990
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 991
    iget-object v5, v1, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v2, v5}, Lru/stalker/soc/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ModDownload$Installed;

    move-result-object v5

    invoke-direct {v0, v1, v5}, Lru/stalker/soc/ModsPage;->chosenParts(Lru/stalker/soc/ModDownload$Mod;Lru/stalker/soc/ModDownload$Installed;)Ljava/util/Set;

    move-result-object v5

    .line 992
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 994
    iget-object v8, v1, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v7

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/soc/ModDownload$Part;

    .line 995
    iget-boolean v11, v10, Lru/stalker/soc/ModDownload$Part;->required:Z

    if-eqz v11, :cond_3

    goto :goto_1

    .line 997
    :cond_3
    iget-object v11, v10, Lru/stalker/soc/ModDownload$Part;->files:Ljava/util/List;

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

    check-cast v12, Lru/stalker/soc/ModDownload$FileEntry;

    iget-wide v12, v12, Lru/stalker/soc/ModDownload$FileEntry;->gz:J

    add-long/2addr v14, v12

    goto :goto_2

    :cond_4
    const-wide/16 v17, 0x0

    .line 998
    new-instance v11, Lru/stalker/soc/SettingsWidgets$SwitchView;

    iget-object v12, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v11, v12}, Lru/stalker/soc/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 999
    iget-object v12, v10, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v5, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual {v11, v12, v4}, Lru/stalker/soc/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 1000
    iget-object v12, v10, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    .line 1001
    new-instance v13, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda28;

    invoke-direct {v13, v0, v1, v2, v12}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda28;-><init>(Lru/stalker/soc/ModsPage;Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Lru/stalker/soc/SettingsWidgets$SwitchView;->setListener(Lru/stalker/soc/SettingsWidgets$OnToggle;)V

    .line 1007
    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1008
    iget-object v12, v10, Lru/stalker/soc/ModDownload$Part;->title:Ljava/lang/String;

    iget-object v10, v10, Lru/stalker/soc/ModDownload$Part;->about:Ljava/lang/String;

    invoke-direct {v0, v12, v10, v11}, Lru/stalker/soc/ModsPage;->switchRow(Ljava/lang/String;Ljava/lang/String;Lru/stalker/soc/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v10

    cmp-long v11, v14, v17

    if-lez v11, :cond_5

    .line 1009
    invoke-static {v14, v15}, Lru/stalker/soc/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v11

    goto :goto_3

    :cond_5
    const-string v11, ""

    :goto_3
    const/high16 v12, 0x41300000    # 11.0f

    const v13, -0x65697c

    invoke-direct {v0, v11, v12, v13, v7}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 1010
    move-object v12, v10

    check-cast v12, Landroid/widget/LinearLayout;

    invoke-direct {v0}, Lru/stalker/soc/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    const/4 v14, 0x6

    invoke-direct {v0, v13, v14}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v12, v11, v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    if-eqz v9, :cond_6

    move v9, v4

    goto :goto_4

    :cond_6
    const/4 v9, 0x5

    .line 1011
    :goto_4
    invoke-direct {v0, v9}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v3, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v9, v4

    goto/16 :goto_1

    .line 1014
    :cond_7
    iget-object v2, v0, Lru/stalker/soc/ModsPage;->refreshers:Ljava/util/List;

    new-instance v4, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda29;

    invoke-direct {v4, v1, v6}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda29;-><init>(Lru/stalker/soc/ModDownload$Mod;Ljava/util/List;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v3
.end method

.method private px(F)I
    .locals 1

    .line 1532
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/soc/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private refresh()V
    .locals 3

    const/4 v0, 0x1

    .line 254
    iput-boolean v0, p0, Lru/stalker/soc/ModsPage;->refreshing:Z

    .line 255
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->gameDirOrDefault()Ljava/io/File;

    move-result-object v0

    .line 256
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda0;

    invoke-direct {v2, p0, v0}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/ModsPage;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private render()V
    .locals 4

    .line 326
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mod:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lru/stalker/soc/ModsPage;->installedOnly:Z

    if-eqz v0, :cond_1

    const-string v0, "installed"

    goto :goto_0

    :cond_1
    const-string v0, "shop"

    .line 328
    :goto_0
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_2

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 329
    :goto_1
    instance-of v3, v1, Landroid/widget/ScrollView;

    if-eqz v3, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->getScrollY()I

    move-result v2

    .line 330
    :cond_3
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->refreshers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 331
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 332
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->markNav()V

    .line 333
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    if-eqz v1, :cond_4

    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->detail(Lru/stalker/soc/ModDownload$Mod;)Landroid/view/View;

    move-result-object v1

    goto :goto_2

    :cond_4
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->catalog()Landroid/view/View;

    move-result-object v1

    .line 334
    :goto_2
    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 335
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    if-lez v2, :cond_5

    .line 338
    new-instance v0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda2;

    invoke-direct {v0, v1, v2}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda2;-><init>(Landroid/view/View;I)V

    invoke-virtual {v1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_5
    return-void
.end method

.method private static reviewColor(Lru/stalker/soc/ModApi$Stat;)I
    .locals 4

    if-eqz p0, :cond_3

    .line 1166
    iget v0, p0, Lru/stalker/soc/ModApi$Stat;->votes:I

    if-nez v0, :cond_0

    goto :goto_0

    .line 1167
    :cond_0
    iget-wide v0, p0, Lru/stalker/soc/ModApi$Stat;->rating:D

    const-wide v2, 0x400e666666666666L    # 3.8

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_1

    const p0, -0x7034a6

    return p0

    :cond_1
    iget-wide v0, p0, Lru/stalker/soc/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    cmpl-double p0, v0, v2

    if-ltz p0, :cond_2

    const p0, -0x670da8

    return p0

    :cond_2
    const p0, -0x2798b6

    return p0

    :cond_3
    :goto_0
    const p0, -0x65697c

    return p0
.end method

.method private static reviewWord(Lru/stalker/soc/ModApi$Stat;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    .line 1158
    const-string p0, "\u2014"

    return-object p0

    .line 1159
    :cond_0
    iget v0, p0, Lru/stalker/soc/ModApi$Stat;->votes:I

    if-nez v0, :cond_1

    const-string p0, "\u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u043e\u0446\u0435\u043d\u043e\u043a"

    return-object p0

    .line 1160
    :cond_1
    iget-wide v0, p0, Lru/stalker/soc/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4012000000000000L    # 4.5

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_2

    const-string v0, "\u041e\u0447\u0435\u043d\u044c \u043f\u043e\u043b\u043e\u0436\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    goto :goto_0

    :cond_2
    iget-wide v0, p0, Lru/stalker/soc/ModApi$Stat;->rating:D

    const-wide v2, 0x400e666666666666L    # 3.8

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_3

    const-string v0, "\u041f\u043e\u043b\u043e\u0436\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    goto :goto_0

    .line 1161
    :cond_3
    iget-wide v0, p0, Lru/stalker/soc/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_4

    const-string v0, "\u0421\u043c\u0435\u0448\u0430\u043d\u043d\u044b\u0435"

    goto :goto_0

    :cond_4
    iget-wide v0, p0, Lru/stalker/soc/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_5

    const-string v0, "\u041e\u0442\u0440\u0438\u0446\u0430\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    goto :goto_0

    :cond_5
    const-string v0, "\u041e\u0447\u0435\u043d\u044c \u043e\u0442\u0440\u0438\u0446\u0430\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    .line 1162
    :goto_0
    sget-object v1, Lru/stalker/soc/ModsPage;->RU:Ljava/util/Locale;

    iget-wide v2, p0, Lru/stalker/soc/ModApi$Stat;->rating:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.1f"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget p0, p0, Lru/stalker/soc/ModApi$Stat;->votes:I

    invoke-static {p0}, Lru/stalker/soc/ModsPage;->count(I)Ljava/lang/String;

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

.method private reviewsBox(Lru/stalker/soc/ModDownload$Mod;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    .line 1024
    const-string v1, "\u041e\u0426\u0415\u041d\u041a\u0418 \u0418\u0413\u0420\u041e\u041a\u041e\u0412"

    invoke-direct {v0, v1}, Lru/stalker/soc/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1025
    iget-object v2, v0, Lru/stalker/soc/ModsPage;->stats:Ljava/util/Map;

    move-object/from16 v3, p1

    iget-object v3, v3, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/ModApi$Stat;

    .line 1026
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    .line 1027
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz v2, :cond_1

    .line 1028
    iget v5, v2, Lru/stalker/soc/ModApi$Stat;->votes:I

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    sget-object v5, Lru/stalker/soc/ModsPage;->RU:Ljava/util/Locale;

    iget-wide v6, v2, Lru/stalker/soc/ModApi$Stat;->rating:D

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
    const v6, -0x131c38

    const/high16 v7, 0x41f00000    # 30.0f

    const/4 v8, 0x1

    invoke-direct {v0, v5, v7, v6, v8}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1029
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1030
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1031
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1032
    new-instance v6, Lru/stalker/soc/ModsPage$Stars;

    iget-object v9, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    const/4 v10, 0x0

    invoke-direct {v6, v9, v10}, Lru/stalker/soc/ModsPage$Stars;-><init>(Landroid/content/Context;Z)V

    const/4 v9, 0x0

    if-nez v2, :cond_2

    move v11, v9

    goto :goto_2

    .line 1033
    :cond_2
    iget-wide v11, v2, Lru/stalker/soc/ModApi$Stat;->rating:D

    double-to-float v11, v11

    :goto_2
    invoke-virtual {v6, v11}, Lru/stalker/soc/ModsPage$Stars;->set(F)V

    .line 1034
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42b40000    # 90.0f

    invoke-direct {v0, v12}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v12

    const/high16 v13, 0x41800000    # 16.0f

    invoke-direct {v0, v13}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v2, :cond_3

    .line 1035
    const-string v6, "\u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0430\u0439\u0442\u043e\u043c"

    goto :goto_3

    :cond_3
    iget v6, v2, Lru/stalker/soc/ModApi$Stat;->votes:I

    if-nez v6, :cond_4

    const-string v6, "\u043e\u0446\u0435\u043d\u043e\u043a \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u2014 \u0431\u0443\u0434\u044c\u0442\u0435 \u043f\u0435\u0440\u0432\u044b\u043c"

    goto :goto_3

    .line 1036
    :cond_4
    iget v6, v2, Lru/stalker/soc/ModApi$Stat;->votes:I

    invoke-static {v6}, Lru/stalker/soc/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v6

    iget v11, v2, Lru/stalker/soc/ModApi$Stat;->votes:I

    int-to-long v11, v11

    const-string v13, "\u043e\u0446\u0435\u043d\u043a\u0438"

    const-string v14, "\u043e\u0446\u0435\u043d\u043e\u043a"

    const-string v15, "\u043e\u0446\u0435\u043d\u043a\u0430"

    invoke-static {v11, v12, v15, v13, v14}, Lru/stalker/soc/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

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

    const v12, -0x65697c

    .line 1035
    invoke-direct {v0, v6, v11, v12, v10}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v13, 0x2

    .line 1037
    invoke-direct {v0, v13}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v5, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1038
    invoke-direct {v0}, Lru/stalker/soc/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    const/16 v13, 0xa

    invoke-direct {v0, v6, v13}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x5

    .line 1039
    invoke-direct {v0, v5}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v2, :cond_7

    .line 1042
    iget-object v3, v2, Lru/stalker/soc/ModApi$Stat;->dist:[I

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

    .line 1044
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v14, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1045
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    add-int/lit8 v14, v5, 0x1

    .line 1046
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " \u2605"

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v0, v14, v11, v12, v8}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v14

    const/high16 v15, 0x41d00000    # 26.0f

    .line 1047
    invoke-direct {v0, v15}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v15

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1048
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1049
    new-instance v14, Lru/stalker/soc/ModsPage$ProgressLine;

    iget-object v15, v0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v14, v15}, Lru/stalker/soc/ModsPage$ProgressLine;-><init>(Landroid/content/Context;)V

    const v15, -0xd4ac6

    .line 1050
    iput v15, v14, Lru/stalker/soc/ModsPage$ProgressLine;->color:I

    .line 1051
    iget-object v15, v2, Lru/stalker/soc/ModApi$Stat;->dist:[I

    aget v15, v15, v5

    if-nez v15, :cond_6

    move v4, v9

    goto :goto_6

    :cond_6
    iget-object v15, v2, Lru/stalker/soc/ModApi$Stat;->dist:[I

    aget v15, v15, v5

    int-to-float v15, v15

    int-to-float v4, v13

    div-float/2addr v15, v4

    const v4, 0x3ca3d70a    # 0.02f

    invoke-static {v4, v15}, Ljava/lang/Math;->max(FF)F

    move-result v4

    :goto_6
    invoke-virtual {v14, v4}, Lru/stalker/soc/ModsPage$ProgressLine;->set(F)V

    .line 1052
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-direct {v0, v15}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v15

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v10, v15, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v8, 0x6

    invoke-direct {v0, v4, v8}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v14, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1053
    iget-object v4, v2, Lru/stalker/soc/ModApi$Stat;->dist:[I

    aget v4, v4, v5

    invoke-static {v4}, Lru/stalker/soc/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v11, v12, v10}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1054
    invoke-direct {v0, v7}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v14

    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setMinWidth(I)V

    const v14, 0x800005

    .line 1055
    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1056
    invoke-direct {v0}, Lru/stalker/soc/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-direct {v0, v14, v8}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1057
    invoke-direct {v0, v3}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, -0x1

    const/16 v4, 0x10

    const/4 v8, 0x1

    goto/16 :goto_5

    :cond_7
    return-object v1
.end method

.method private rounded(Landroid/view/View;FI)V
    .locals 1

    .line 1350
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1351
    invoke-direct {p0, p2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1352
    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1353
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x1

    .line 1354
    invoke-virtual {p1, p2}, Landroid/view/View;->setClipToOutline(Z)V

    return-void
.end method

.method private section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const v0, -0x861fd0

    const/4 v1, 0x1

    const/high16 v2, 0x41300000    # 11.0f

    .line 1258
    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3e4ccccd    # 0.2f

    .line 1259
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    return-object p1
.end method

.method private static signature(Ljava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/soc/ModDownload$Mod;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 281
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 282
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/soc/ModDownload$Mod;

    iget-object v2, v1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v2, 0x7c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-object v3, v1, Lru/stalker/soc/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget-wide v1, v1, Lru/stalker/soc/ModDownload$Mod;->size:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const/16 v1, 0x3b

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 283
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private soonCard()Landroid/view/View;
    .locals 8

    .line 518
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 519
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    .line 520
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 521
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v4, 0x41000000    # 8.0f

    .line 522
    invoke-direct {p0, v4}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v4, 0x1479e030

    .line 523
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 524
    invoke-direct {p0, v4}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {p0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    int-to-float v6, v6

    const v7, 0x4079e030

    invoke-virtual {v3, v4, v7, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 525
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 526
    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 527
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v4, 0x7f010fcb

    .line 528
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    const v4, 0x3f0ccccd    # 0.55f

    .line 529
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 530
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0x131c38

    .line 531
    const-string v5, "\u0421\u043a\u043e\u0440\u043e \u043d\u043e\u0432\u044b\u0435 \u043c\u043e\u0434\u044b"

    invoke-direct {p0, v5, v3, v4, v1}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 532
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v3, 0x8

    .line 533
    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v1, -0x65697c

    const/4 v3, 0x0

    .line 534
    const-string v4, "\u041e\u043d\u0438 \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c \u2014 \u0441 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u043e\u0439 \u0432 \u043e\u0434\u043d\u043e \u043a\u0430\u0441\u0430\u043d\u0438\u0435"

    const/high16 v5, 0x41380000    # 11.5f

    invoke-direct {p0, v4, v5, v1, v3}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 535
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v2, 0x3

    .line 536
    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private stateColor(Lru/stalker/soc/ModDownload$Mod;)I
    .locals 1

    .line 1130
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->stateLabel(Lru/stalker/soc/ModDownload$Mod;)Ljava/lang/String;

    move-result-object p1

    .line 1131
    const-string v0, "\u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041b\u0415\u041d"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, -0x861fd0

    return p1

    :cond_0
    const p1, -0x670da8

    return p1
.end method

.method private stateLabel(Lru/stalker/soc/ModDownload$Mod;)Ljava/lang/String;
    .locals 2

    .line 1120
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    .line 1121
    iget-boolean v1, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz v1, :cond_0

    iget-object v1, p1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v0, v0, Lru/stalker/soc/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\u041a\u0410\u0427\u0410\u0415\u0422\u0421\u042f"

    return-object p1

    .line 1122
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/soc/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    iget-object v1, p1, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v0, v1}, Lru/stalker/soc/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ModDownload$Installed;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_2

    .line 1123
    const-string p1, ""

    return-object p1

    .line 1124
    :cond_2
    iget-boolean v1, v0, Lru/stalker/soc/ModDownload$Installed;->complete:Z

    if-nez v1, :cond_3

    const-string p1, "\u041d\u0415 \u0414\u041e\u041a\u0410\u0427\u0410\u041d"

    return-object p1

    .line 1125
    :cond_3
    iget-boolean v1, v0, Lru/stalker/soc/ModDownload$Installed;->manual:Z

    if-nez v1, :cond_4

    iget-object p1, p1, Lru/stalker/soc/ModDownload$Mod;->version:Ljava/lang/String;

    iget-object v0, v0, Lru/stalker/soc/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    const-string p1, "\u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u0415"

    return-object p1

    .line 1126
    :cond_4
    const-string p1, "\u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041b\u0415\u041d"

    return-object p1
.end method

.method private statsLine(Lru/stalker/soc/ModDownload$Mod;F)Landroid/view/View;
    .locals 11

    .line 1136
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 1137
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1138
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->stats:Ljava/util/Map;

    iget-object p1, p1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/soc/ModApi$Stat;

    .line 1139
    new-instance v1, Lru/stalker/soc/ModsPage$Stars;

    iget-object v2, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lru/stalker/soc/ModsPage$Stars;-><init>(Landroid/content/Context;Z)V

    if-nez p1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    .line 1140
    :cond_0
    iget-wide v4, p1, Lru/stalker/soc/ModApi$Stat;->rating:D

    double-to-float v2, v4

    :goto_0
    invoke-virtual {v1, v2}, Lru/stalker/soc/ModsPage$Stars;->set(F)V

    .line 1141
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x40b33333    # 5.6f

    mul-float/2addr v4, p2

    invoke-direct {p0, v4}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    const v5, 0x3f8ccccd    # 1.1f

    mul-float/2addr v5, p2

    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p1, :cond_1

    .line 1143
    const-string p1, "\u043e\u0446\u0435\u043d\u043a\u0438 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u044e\u0442\u0441\u044f"

    goto :goto_2

    .line 1145
    :cond_1
    iget v1, p1, Lru/stalker/soc/ModApi$Stat;->votes:I

    const-string v2, " "

    const-string v4, " \u00b7 "

    if-lez v1, :cond_2

    .line 1146
    sget-object v1, Lru/stalker/soc/ModsPage;->RU:Ljava/util/Locale;

    iget-wide v5, p1, Lru/stalker/soc/ModApi$Stat;->rating:D

    .line 1145
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%.1f"

    invoke-static {v1, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget v5, p1, Lru/stalker/soc/ModApi$Stat;->votes:I

    invoke-static {v5}, Lru/stalker/soc/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v5

    iget v6, p1, Lru/stalker/soc/ModApi$Stat;->votes:I

    int-to-long v6, v6

    const-string v8, "\u043e\u0446\u0435\u043d\u043a\u0438"

    const-string v9, "\u043e\u0446\u0435\u043d\u043e\u043a"

    .line 1146
    const-string v10, "\u043e\u0446\u0435\u043d\u043a\u0430"

    invoke-static {v6, v7, v10, v8, v9}, Lru/stalker/soc/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_2
    const-string v1, "\u043d\u0435\u0442 \u043e\u0446\u0435\u043d\u043e\u043a"

    :goto_1
    iget v5, p1, Lru/stalker/soc/ModApi$Stat;->downloads:I

    .line 1147
    invoke-static {v5}, Lru/stalker/soc/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v5

    iget p1, p1, Lru/stalker/soc/ModApi$Stat;->downloads:I

    int-to-long v6, p1

    const-string p1, "\u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f"

    const-string v8, "\u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0439"

    const-string v9, "\u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435"

    invoke-static {v6, v7, v9, p1, v8}, Lru/stalker/soc/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_2
    const/high16 v1, 0x3f800000    # 1.0f

    sub-float/2addr p2, v1

    const v2, -0x65697c

    const/4 v4, 0x1

    .line 1149
    invoke-direct {p0, p1, p2, v2, v4}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 1150
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1151
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1152
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p2, v3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v1, 0x6

    invoke-direct {p0, p2, v1}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private styleNav(Landroid/widget/TextView;Z)V
    .locals 6

    .line 1271
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    .line 1272
    new-array v3, v3, [I

    if-eqz p2, :cond_0

    const v5, 0x4079e030

    aput v5, v3, v4

    const v4, 0x79e030

    aput v4, v3, v2

    goto :goto_0

    :cond_0
    aput v4, v3, v4

    aput v4, v3, v2

    :goto_0
    invoke-direct {v0, v1, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1273
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p2, :cond_1

    const v0, -0x670da8

    goto :goto_1

    :cond_1
    const v0, -0x171b28

    .line 1274
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 1275
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->barDrawable()Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    goto :goto_2

    :cond_2
    move-object p2, v0

    :goto_2
    invoke-virtual {p1, p2, v0, v0, v0}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x41200000    # 10.0f

    .line 1276
    invoke-direct {p0, p2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    return-void
.end method

.method private switchRow(Ljava/lang/String;Ljava/lang/String;Lru/stalker/soc/SettingsWidgets$SwitchView;)Landroid/view/View;
    .locals 7

    .line 1315
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1316
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1317
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1318
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 1319
    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x33000000

    .line 1320
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 1321
    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    const v5, 0x3379e030

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1322
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1323
    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v2

    invoke-direct {p0, v5}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {v0, v4, v6, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1324
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1325
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41600000    # 14.0f

    const v6, -0x131c38

    .line 1326
    invoke-direct {p0, p1, v5, v6, v4}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41300000    # 11.0f

    const v5, -0x65697c

    .line 1327
    invoke-direct {p0, p2, p1, v5, v1}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    .line 1328
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1329
    invoke-direct {p0, p2}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1330
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1331
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    const/16 p2, 0x8

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1332
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1333
    new-instance p1, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda21;

    invoke-direct {p1, p3}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda21;-><init>(Lru/stalker/soc/SettingsWidgets$SwitchView;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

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

    .line 1192
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1193
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1194
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1195
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1197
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

    .line 1199
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1200
    invoke-direct {p0, v7}, Lru/stalker/soc/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v4, v3

    :cond_0
    const/high16 v6, 0x41280000    # 10.5f

    const v8, -0x171b28

    .line 1203
    invoke-direct {p0, v5, v6, v8, v1}, Lru/stalker/soc/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1204
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v8, 0x40800000    # 4.0f

    .line 1205
    invoke-direct {p0, v8}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v8, 0x26ffffff

    .line 1206
    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1207
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x40e00000    # 7.0f

    .line 1208
    invoke-direct {p0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v8

    const/high16 v9, 0x40400000    # 3.0f

    invoke-direct {p0, v9}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v10

    invoke-direct {p0, v6}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v9}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v5, v8, v10, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1209
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-direct {p0, v6, v7}, Lru/stalker/soc/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    :goto_1
    invoke-virtual {v2, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 1502
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1503
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1504
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1505
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 1506
    sget-object p1, Lru/stalker/soc/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/soc/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 1507
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private tile()Landroid/widget/LinearLayout;
    .locals 5

    .line 1494
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1495
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1496
    new-instance v1, Lru/stalker/soc/SettingsWidgets$TileBg;

    iget-object v2, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/soc/SettingsWidgets$TileBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 1497
    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41100000    # 9.0f

    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v1

    invoke-direct {p0, v3}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    int-to-float p2, p2

    .line 1516
    invoke-direct {p0, p2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    return-object p1
.end method

.method private withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    int-to-float p2, p2

    .line 1521
    invoke-direct {p0, p2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object p1
.end method

.method private wrap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 1512
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method back()Z
    .locals 1

    .line 185
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 186
    iput-object v0, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    .line 187
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$card$13$ru-stalker-soc-ModsPage(Lru/stalker/soc/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 513
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->openMod(Lru/stalker/soc/ModDownload$Mod;)V

    return-void
.end method

.method synthetic lambda$catalog$10$ru-stalker-soc-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 371
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/soc/ModsPage$Host;->pickZip()V

    return-void
.end method

.method synthetic lambda$detail$14$ru-stalker-soc-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 553
    invoke-virtual {p0}, Lru/stalker/soc/ModsPage;->back()Z

    return-void
.end method

.method synthetic lambda$detail$15$ru-stalker-soc-ModsPage(Lru/stalker/soc/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 651
    iget-object p2, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    iget-object p1, p1, Lru/stalker/soc/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    invoke-interface {p2, p1}, Lru/stalker/soc/ModsPage$Host;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$fullscreen$22$ru-stalker-soc-ModsPage([ILjava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 5

    .line 0
    const/4 v0, 0x0

    .line 788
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

    .line 789
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/soc/ModDownload$Shot;

    .line 790
    iget-object v2, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    iget-object v3, v1, Lru/stalker/soc/ModDownload$Shot;->url:Ljava/lang/String;

    const/16 v4, 0x640

    invoke-static {v2, v3, p3, v4}, Lru/stalker/soc/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    .line 791
    iget-object p3, v1, Lru/stalker/soc/ModDownload$Shot;->caption:Ljava/lang/String;

    const-string v2, ""

    if-nez p3, :cond_0

    move-object p3, v2

    goto :goto_0

    :cond_0
    iget-object p3, v1, Lru/stalker/soc/ModDownload$Shot;->caption:Ljava/lang/String;

    :goto_0
    aget p1, p1, v0

    add-int/lit8 p1, p1, 0x1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    .line 792
    iget-boolean v0, v1, Lru/stalker/soc/ModDownload$Shot;->art:Z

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

    .line 791
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$fullscreen$24$ru-stalker-soc-ModsPage([ILandroid/content/DialogInterface;)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 819
    aget p1, p1, p2

    iput p1, p0, Lru/stalker/soc/ModsPage;->shot:I

    .line 820
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    :cond_0
    return-void
.end method

.method synthetic lambda$gallery$16$ru-stalker-soc-ModsPage(Ljava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 4

    .line 708
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 709
    :cond_0
    iget v0, p0, Lru/stalker/soc/ModsPage;->shot:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    iput v0, p0, Lru/stalker/soc/ModsPage;->shot:I

    .line 710
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/soc/ModDownload$Shot;

    const/4 v1, 0x0

    .line 711
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 712
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    iget-object v2, v0, Lru/stalker/soc/ModDownload$Shot;->url:Ljava/lang/String;

    const/16 v3, 0x4b0

    invoke-static {v1, v2, p2, v3}, Lru/stalker/soc/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    .line 713
    iget-object p2, v0, Lru/stalker/soc/ModDownload$Shot;->caption:Ljava/lang/String;

    if-nez p2, :cond_1

    const-string p2, ""

    goto :goto_0

    :cond_1
    iget-object p2, v0, Lru/stalker/soc/ModDownload$Shot;->caption:Ljava/lang/String;

    :goto_0
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 714
    iget-boolean p2, v0, Lru/stalker/soc/ModDownload$Shot;->art:Z

    const/16 p3, 0x8

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    move p2, v0

    goto :goto_1

    :cond_2
    move p2, p3

    :goto_1
    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 715
    iget p2, p0, Lru/stalker/soc/ModsPage;->shot:I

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

    .line 716
    :goto_2
    invoke-virtual {p6}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p5

    if-ge p2, p5, :cond_5

    .line 717
    invoke-virtual {p6, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 718
    invoke-virtual {p5}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lru/stalker/soc/ModsPage;->px(F)I

    move-result v2

    iget v3, p0, Lru/stalker/soc/ModsPage;->shot:I

    if-ne p2, v3, :cond_3

    const v3, -0x861fd0

    goto :goto_3

    :cond_3
    move v3, v0

    :goto_3
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 719
    iget v1, p0, Lru/stalker/soc/ModsPage;->shot:I

    if-ne p2, v1, :cond_4

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_4
    const v1, 0x3f1eb852    # 0.62f

    :goto_4
    invoke-virtual {p5, v1}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 721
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

    .line 722
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, p4, :cond_7

    move p3, v0

    :cond_7
    invoke-virtual {p8, p3}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$gallery$17$ru-stalker-soc-ModsPage(I[Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 737
    iput p1, p0, Lru/stalker/soc/ModsPage;->shot:I

    const/4 p1, 0x0

    .line 738
    aget-object p1, p2, p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$gallery$18$ru-stalker-soc-ModsPage([Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 744
    iget p2, p0, Lru/stalker/soc/ModsPage;->shot:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lru/stalker/soc/ModsPage;->shot:I

    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$gallery$19$ru-stalker-soc-ModsPage([Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 745
    iget p2, p0, Lru/stalker/soc/ModsPage;->shot:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lru/stalker/soc/ModsPage;->shot:I

    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$hero$11$ru-stalker-soc-ModsPage(Lru/stalker/soc/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 466
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->openMod(Lru/stalker/soc/ModDownload$Mod;)V

    return-void
.end method

.method synthetic lambda$hero$12$ru-stalker-soc-ModsPage(Lru/stalker/soc/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 480
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->openMod(Lru/stalker/soc/ModDownload$Mod;)V

    return-void
.end method

.method synthetic lambda$installBox$25$ru-stalker-soc-ModsPage(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/soc/ModsPage$ProgressLine;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/soc/SettingsWidgets$SwitchView;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 24

    .line 0
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p9

    .line 873
    iget-object v8, v1, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v0, v8}, Lru/stalker/soc/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ModDownload$Installed;

    move-result-object v8

    move-object/from16 v9, p0

    .line 874
    invoke-direct {v9, v1, v8}, Lru/stalker/soc/ModsPage;->chosenParts(Lru/stalker/soc/ModDownload$Mod;Lru/stalker/soc/ModDownload$Installed;)Ljava/util/Set;

    move-result-object v10

    .line 875
    sget-object v11, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    .line 876
    iget-boolean v12, v11, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz v12, :cond_0

    iget-object v12, v1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v15, v11, Lru/stalker/soc/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    const/4 v12, 0x1

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    .line 877
    :goto_0
    iget-boolean v15, v11, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz v15, :cond_1

    if-nez v12, :cond_1

    const/4 v15, 0x1

    goto :goto_1

    :cond_1
    const/4 v15, 0x0

    :goto_1
    if-eqz v8, :cond_2

    const/16 v16, 0x1

    goto :goto_2

    :cond_2
    const/16 v16, 0x0

    :goto_2
    if-eqz v16, :cond_3

    .line 879
    iget-boolean v14, v8, Lru/stalker/soc/ModDownload$Installed;->manual:Z

    if-nez v14, :cond_3

    iget-boolean v14, v8, Lru/stalker/soc/ModDownload$Installed;->complete:Z

    if-eqz v14, :cond_3

    iget-object v14, v1, Lru/stalker/soc/ModDownload$Mod;->version:Ljava/lang/String;

    iget-object v13, v8, Lru/stalker/soc/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    iget-object v13, v8, Lru/stalker/soc/ModDownload$Installed;->parts:Ljava/util/Set;

    invoke-interface {v13, v10}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    const/4 v13, 0x1

    goto :goto_3

    :cond_3
    const/4 v13, 0x0

    .line 880
    :goto_3
    invoke-static {v0, v1, v10}, Lru/stalker/soc/ModDownload;->bytesToGet(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;Ljava/util/Set;)J

    move-result-wide v18

    .line 881
    invoke-static {v0}, Lru/stalker/soc/GameFiles;->fotoStatus(Ljava/io/File;)I

    move-result v10

    const/4 v14, 0x1

    if-ne v10, v14, :cond_4

    move v10, v14

    goto :goto_4

    :cond_4
    const/4 v10, 0x0

    .line 883
    :goto_4
    const-string v17, ""

    const/high16 v20, 0x3f800000    # 1.0f

    const-string v14, "\u00bb"

    const-wide/16 v21, 0x0

    if-eqz v12, :cond_9

    .line 884
    iget-object v0, v1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v8, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u00ab"

    invoke-direct {v1, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 885
    iget-object v0, v11, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    if-eqz v0, :cond_6

    iget-object v0, v11, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_5

    :cond_5
    iget-object v0, v11, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    goto :goto_6

    :cond_6
    :goto_5
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    :goto_6
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 886
    iget-wide v0, v11, Lru/stalker/soc/DownloadService$State;->total:J

    cmp-long v0, v0, v21

    if-lez v0, :cond_7

    iget-wide v0, v11, Lru/stalker/soc/DownloadService$State;->done:J

    long-to-float v0, v0

    iget-wide v1, v11, Lru/stalker/soc/DownloadService$State;->total:J

    long-to-float v1, v1

    div-float/2addr v0, v1

    goto :goto_7

    :cond_7
    const/high16 v0, -0x40800000    # -1.0f

    :goto_7
    invoke-virtual {v4, v0}, Lru/stalker/soc/ModsPage$ProgressLine;->set(F)V

    .line 887
    iget-wide v0, v11, Lru/stalker/soc/DownloadService$State;->total:J

    cmp-long v0, v0, v21

    if-lez v0, :cond_8

    invoke-static {v11}, Lru/stalker/soc/DownloadService;->describe(Lru/stalker/soc/DownloadService$State;)Ljava/lang/String;

    move-result-object v17

    :cond_8
    move-object/from16 v0, v17

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 888
    const-string v0, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_e

    :cond_9
    if-eqz v16, :cond_a

    if-eqz v13, :cond_a

    move/from16 v0, v20

    goto :goto_8

    :cond_a
    const/16 v23, 0x0

    move/from16 v0, v23

    .line 890
    :goto_8
    invoke-virtual {v4, v0}, Lru/stalker/soc/ModsPage$ProgressLine;->set(F)V

    if-nez v16, :cond_b

    .line 892
    iget-object v0, v1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u00ab"

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 893
    const-string v0, "\u041d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 894
    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_9

    .line 895
    :cond_b
    iget-boolean v0, v8, Lru/stalker/soc/ModDownload$Installed;->manual:Z

    const-string v4, "\u0414\u043e\u043a\u0430\u0447\u0430\u0442\u044c"

    move/from16 v23, v0

    const-string v0, "\u00ab"

    if-eqz v23, :cond_c

    .line 896
    iget-object v8, v1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb \u0432 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b"

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 897
    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d \u0432\u0440\u0443\u0447\u043d\u0443\u044e"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 898
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_9

    .line 899
    :cond_c
    iget-boolean v9, v8, Lru/stalker/soc/ModDownload$Installed;->complete:Z

    if-nez v9, :cond_d

    .line 900
    iget-object v8, v1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb \u0441\u043a\u0430\u0447\u0430\u043d \u043d\u0435 \u0434\u043e \u043a\u043e\u043d\u0446\u0430"

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 901
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u0435\u0440\u0432\u0430\u043d\u0430 \u2014 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 902
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto/16 :goto_9

    .line 903
    :cond_d
    iget-object v4, v1, Lru/stalker/soc/ModDownload$Mod;->version:Ljava/lang/String;

    iget-object v9, v8, Lru/stalker/soc/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_e

    .line 904
    iget-object v0, v1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v9, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u00ab"

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 905
    iget-object v0, v8, Lru/stalker/soc/ModDownload$Installed;->version:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 \u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2014 \u0432\u044b\u0448\u043b\u0430 \u043d\u043e\u0432\u0430\u044f"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 906
    const-string v0, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9

    .line 907
    :cond_e
    const-string v4, "\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    if-nez v13, :cond_f

    .line 908
    iget-object v8, v1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 909
    const-string v0, "\u0412\u044b\u0431\u043e\u0440 \u0434\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u0439 \u0438\u0437\u043c\u0435\u043d\u0451\u043d"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 910
    const-string v0, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_9

    .line 912
    :cond_f
    iget-object v9, v1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 913
    iget-object v0, v8, Lru/stalker/soc/ModDownload$Installed;->version:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0412\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u0432\u0441\u0451 \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 914
    const-string v0, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_9
    if-nez p1, :cond_10

    move-wide/from16 v2, v21

    goto :goto_a

    .line 916
    :cond_10
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    .line 917
    :goto_a
    iget-object v0, v11, Lru/stalker/soc/DownloadService$State;->error:Ljava/lang/String;

    if-eqz v0, :cond_11

    iget-object v0, v1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v1, v11, Lru/stalker/soc/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-boolean v0, v11, Lru/stalker/soc/DownloadService$State;->running:Z

    if-nez v0, :cond_11

    iget-object v0, v11, Lru/stalker/soc/DownloadService$State;->error:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_b

    :cond_11
    move-object/from16 v0, v17

    :goto_b
    cmp-long v1, v18, v21

    if-lez v1, :cond_13

    .line 919
    invoke-static/range {v18 .. v19}, Lru/stalker/soc/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v3}, Lru/stalker/soc/ModDownload;->gb(J)Ljava/lang/String;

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

    move-result-object v17

    :cond_12
    :goto_c
    move-object/from16 v1, v17

    goto :goto_d

    :cond_13
    if-eqz v16, :cond_12

    .line 920
    const-string v17, "\u0412\u0441\u0435 \u0444\u0430\u0439\u043b\u044b \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"

    goto :goto_c

    :goto_d
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 919
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_e
    xor-int/lit8 v0, v15, 0x1

    .line 922
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    if-eqz v15, :cond_14

    const v0, 0x3ecccccd    # 0.4f

    goto :goto_f

    :cond_14
    move/from16 v0, v20

    .line 923
    :goto_f
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setAlpha(F)V

    if-eqz v16, :cond_15

    if-nez v12, :cond_15

    const/4 v0, 0x0

    goto :goto_10

    :cond_15
    const/16 v0, 0x8

    :goto_10
    move-object/from16 v1, p8

    .line 924
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 925
    sget-boolean v0, Lru/stalker/soc/GameFiles;->fotoChosen:Z

    if-eqz v0, :cond_16

    if-eqz v10, :cond_16

    const/4 v0, 0x1

    goto :goto_11

    :cond_16
    const/4 v0, 0x0

    :goto_11
    const/4 v1, 0x0

    invoke-virtual {v7, v0, v1}, Lru/stalker/soc/SettingsWidgets$SwitchView;->setOn(ZZ)V

    if-nez v10, :cond_17

    .line 926
    const-string v0, "\u0421\u0442\u0430\u043d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e, \u043a\u043e\u0433\u0434\u0430 \u043c\u043e\u0434 \u0441\u043a\u0430\u0447\u0430\u0435\u0442\u0441\u044f"

    :goto_12
    move-object/from16 v2, p10

    goto :goto_13

    .line 927
    :cond_17
    sget-boolean v0, Lru/stalker/soc/GameFiles;->fotoChosen:Z

    if-eqz v0, :cond_18

    const-string v0, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0441\u044e\u0436\u0435\u0442, \u043b\u043e\u043a\u0430\u0446\u0438\u0438 \u0438 \u043c\u0435\u0445\u0430\u043d\u0438\u043a\u0438 \u043c\u043e\u0434\u0430, \u0441\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    goto :goto_12

    .line 928
    :cond_18
    const-string v0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u043e\u0431\u044b\u0447\u043d\u0430\u044f \u0438\u0433\u0440\u0430, \u0435\u0451 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    goto :goto_12

    .line 926
    :goto_13
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v10, :cond_19

    if-nez v12, :cond_19

    const/4 v13, 0x1

    goto :goto_14

    :cond_19
    move v13, v1

    .line 929
    :goto_14
    invoke-virtual {v7, v13}, Lru/stalker/soc/SettingsWidgets$SwitchView;->setEnabled(Z)V

    if-eqz v10, :cond_1a

    if-nez v12, :cond_1a

    goto :goto_15

    :cond_1a
    const v20, 0x3ee66666    # 0.45f

    :goto_15
    move-object/from16 v1, p11

    move/from16 v0, v20

    .line 930
    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method synthetic lambda$installBox$26$ru-stalker-soc-ModsPage(Ljava/io/File;)V
    .locals 1

    .line 946
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/soc/GameFiles;->seedFotoSettings(Landroid/content/Context;Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method synthetic lambda$installBox$27$ru-stalker-soc-ModsPage(Ljava/io/File;Lru/stalker/soc/SettingsWidgets$SwitchView;Z)V
    .locals 2

    .line 936
    invoke-static {p1}, Lru/stalker/soc/GameFiles;->fotoStatus(Ljava/io/File;)I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 p1, 0x0

    .line 938
    invoke-virtual {p2, p1, v1}, Lru/stalker/soc/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 939
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    const-string p2, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043c\u043e\u0434"

    invoke-interface {p1, p2}, Lru/stalker/soc/ModsPage$Host;->toast(Ljava/lang/String;)V

    return-void

    .line 942
    :cond_0
    sput-boolean p3, Lru/stalker/soc/GameFiles;->fotoChosen:Z

    .line 943
    iget-object p2, p0, Lru/stalker/soc/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "foto_mode"

    invoke-interface {p2, v0, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p3, :cond_1

    .line 944
    iget-object p2, p0, Lru/stalker/soc/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p3, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda16;

    invoke-direct {p3, p0, p1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda16;-><init>(Lru/stalker/soc/ModsPage;Ljava/io/File;)V

    invoke-interface {p2, p3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 949
    :cond_1
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/soc/ModsPage$Host;->modeChanged()V

    .line 950
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->refreshers:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Runnable;

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    goto :goto_0

    :cond_2
    return-void
.end method

.method synthetic lambda$installBox$28$ru-stalker-soc-ModsPage(Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 2

    .line 953
    sget-object p4, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    .line 954
    iget-boolean v0, p4, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v1, p4, Lru/stalker/soc/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 955
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/soc/ModsPage$Host;->stopDownload()V

    return-void

    .line 958
    :cond_0
    iget-boolean p4, p4, Lru/stalker/soc/DownloadService$State;->running:Z

    if-eqz p4, :cond_1

    return-void

    .line 959
    :cond_1
    iget-object p4, p1, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p2, p4}, Lru/stalker/soc/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ModDownload$Installed;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ModsPage;->chosenParts(Lru/stalker/soc/ModDownload$Mod;Lru/stalker/soc/ModDownload$Installed;)Ljava/util/Set;

    move-result-object p2

    .line 960
    iget-object p4, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    iget-object p1, p1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    const-string v0, ","

    invoke-static {v0, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p4, p1, p2}, Lru/stalker/soc/ModsPage$Host;->startModDownload(Ljava/lang/String;Ljava/lang/String;)V

    .line 961
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$installBox$29$ru-stalker-soc-ModsPage(ZLjava/io/File;)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    .line 970
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    const-string v0, "\u041d\u0435 \u0432\u0441\u0435 \u0444\u0430\u0439\u043b\u044b \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-interface {p1, v0}, Lru/stalker/soc/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 971
    :cond_0
    invoke-static {p2}, Lru/stalker/soc/GameFiles;->fotoStatus(Ljava/io/File;)I

    move-result p1

    const/4 p2, 0x1

    if-eq p1, p2, :cond_1

    sget-boolean p1, Lru/stalker/soc/GameFiles;->fotoChosen:Z

    if-eqz p1, :cond_1

    const/4 p1, 0x0

    .line 972
    sput-boolean p1, Lru/stalker/soc/GameFiles;->fotoChosen:Z

    .line 973
    iget-object p2, p0, Lru/stalker/soc/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "foto_mode"

    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 975
    :cond_1
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/soc/ModsPage$Host;->modeChanged()V

    .line 976
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    return-void
.end method

.method synthetic lambda$installBox$30$ru-stalker-soc-ModsPage(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;)V
    .locals 2

    .line 968
    iget-object p2, p2, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p1, p2}, Lru/stalker/soc/ModDownload;->remove(Ljava/io/File;Ljava/lang/String;)Z

    move-result p2

    .line 969
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda22;-><init>(Lru/stalker/soc/ModsPage;ZLjava/io/File;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$installBox$31$ru-stalker-soc-ModsPage(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 967
    iget-object p3, p0, Lru/stalker/soc/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p4, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda38;

    invoke-direct {p4, p0, p1, p2}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda38;-><init>(Lru/stalker/soc/ModsPage;Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;)V

    invoke-interface {p3, p4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$installBox$32$ru-stalker-soc-ModsPage(Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;Landroid/view/View;)V
    .locals 3

    .line 963
    new-instance p3, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    const v1, 0x10302d1

    invoke-direct {p3, v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    iget-object v0, p1, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u043c\u043e\u0434 \u00ab"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 964
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    const-string v0, "\u0424\u0430\u0439\u043b\u044b \u043c\u043e\u0434\u0430 \u0443\u0434\u0430\u043b\u044f\u0442\u0441\u044f \u0438\u0437 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b. \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0438\u0433\u0440\u044b \u0441 \u043c\u043e\u0434\u043e\u043c \u043e\u0441\u0442\u0430\u043d\u0443\u0442\u0441\u044f \u2014 \u0435\u0441\u043b\u0438 \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u0442\u0435 \u043c\u043e\u0434 \u0441\u043d\u043e\u0432\u0430, \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0435 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    .line 965
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda23;

    invoke-direct {v0, p0, p2, p1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda23;-><init>(Lru/stalker/soc/ModsPage;Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;)V

    .line 967
    const-string p1, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-virtual {p3, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 p3, 0x0

    .line 979
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 980
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$load$3$ru-stalker-soc-ModsPage(Ljava/util/List;Ljava/lang/String;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 237
    iput-boolean v0, p0, Lru/stalker/soc/ModsPage;->loading:Z

    .line 238
    iput-object p1, p0, Lru/stalker/soc/ModsPage;->mods:Ljava/util/List;

    .line 239
    iput-object p2, p0, Lru/stalker/soc/ModsPage;->error:Ljava/lang/String;

    if-eqz p1, :cond_0

    .line 240
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/soc/ModsPage;->loadedAt:J

    .line 241
    :cond_0
    iget-object p2, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    if-eqz p2, :cond_3

    if-eqz p1, :cond_3

    .line 243
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 p2, 0x0

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/soc/ModDownload$Mod;

    iget-object v1, v0, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    move-object p2, v0

    goto :goto_0

    .line 244
    :cond_2
    iput-object p2, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    .line 246
    :cond_3
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    .line 247
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->loadStats()V

    return-void
.end method

.method synthetic lambda$load$4$ru-stalker-soc-ModsPage(Ljava/io/File;)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 229
    :try_start_0
    invoke-static {p1}, Lru/stalker/soc/ModDownload;->fetch(Ljava/io/File;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v0

    move-object v0, p1

    move-object p1, v3

    goto :goto_1

    :catch_0
    move-exception p1

    .line 231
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

    .line 236
    :goto_1
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda3;-><init>(Lru/stalker/soc/ModsPage;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$loadStats$7$ru-stalker-soc-ModsPage(Ljava/util/Map;)V
    .locals 0

    .line 311
    iput-object p1, p0, Lru/stalker/soc/ModsPage;->stats:Ljava/util/Map;

    .line 312
    iget-boolean p1, p0, Lru/stalker/soc/ModsPage;->shown:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    :cond_0
    return-void
.end method

.method synthetic lambda$loadStats$8$ru-stalker-soc-ModsPage(Ljava/io/File;Ljava/util/List;Ljava/io/File;)V
    .locals 6

    .line 295
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/soc/ModApi;->stats(Landroid/content/Context;Ljava/io/File;)Ljava/util/Map;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 299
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

    check-cast v1, Lru/stalker/soc/ModDownload$Mod;

    .line 300
    iget-object v2, v1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/soc/ModApi$Stat;

    if-nez p3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    .line 301
    :cond_1
    iget-object v3, v1, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p3, v3}, Lru/stalker/soc/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ModDownload$Installed;

    move-result-object v3

    :goto_1
    if-eqz v2, :cond_0

    .line 302
    iget-boolean v2, v2, Lru/stalker/soc/ModApi$Stat;->installed:Z

    if-nez v2, :cond_0

    if-eqz v3, :cond_0

    .line 304
    :try_start_1
    iget-object v2, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    iget-object v4, v1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v5, v3, Lru/stalker/soc/ModDownload$Installed;->version:Ljava/lang/String;

    if-nez v5, :cond_2

    const-string v3, ""

    goto :goto_2

    :cond_2
    iget-object v3, v3, Lru/stalker/soc/ModDownload$Installed;->version:Ljava/lang/String;

    :goto_2
    invoke-static {v2, p1, v4, v3}, Lru/stalker/soc/ModApi;->installed(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/soc/ModApi$Stat;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 305
    iget-object v1, v1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 310
    :cond_3
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    new-instance p2, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda39;

    invoke-direct {p2, p0, v0}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda39;-><init>(Lru/stalker/soc/ModsPage;Ljava/util/Map;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :catch_1
    return-void
.end method

.method synthetic lambda$message$38$ru-stalker-soc-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 1306
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->load()V

    return-void
.end method

.method synthetic lambda$myRatingBox$35$ru-stalker-soc-ModsPage(Lru/stalker/soc/ModApi$Stat;Lru/stalker/soc/ModDownload$Mod;Ljava/lang/String;I)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1093
    iput-boolean v0, p0, Lru/stalker/soc/ModsPage;->rating:Z

    if-eqz p1, :cond_0

    .line 1094
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->stats:Ljava/util/Map;

    iget-object p2, p2, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1095
    :cond_0
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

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

    invoke-interface {p1, p2}, Lru/stalker/soc/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 1096
    iget-boolean p1, p0, Lru/stalker/soc/ModsPage;->shown:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    :cond_2
    return-void
.end method

.method synthetic lambda$myRatingBox$36$ru-stalker-soc-ModsPage(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;Ljava/lang/String;I)V
    .locals 8

    .line 0
    const/4 v1, 0x0

    .line 1086
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ctx:Landroid/content/Context;

    iget-object v2, p2, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-static {v0, p1, v2, p3, p4}, Lru/stalker/soc/ModApi;->rate(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;I)Lru/stalker/soc/ModApi$Stat;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, p1

    move-object v6, v1

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 1088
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

    .line 1092
    :goto_1
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda15;

    move-object v3, p0

    move-object v5, p2

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda15;-><init>(Lru/stalker/soc/ModsPage;Lru/stalker/soc/ModApi$Stat;Lru/stalker/soc/ModDownload$Mod;Ljava/lang/String;I)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$myRatingBox$37$ru-stalker-soc-ModsPage(Landroid/widget/TextView;Lru/stalker/soc/ModDownload$Installed;Lru/stalker/soc/ModDownload$Mod;I)V
    .locals 6

    .line 1077
    iget-boolean v0, p0, Lru/stalker/soc/ModsPage;->rating:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1078
    iput-boolean v0, p0, Lru/stalker/soc/ModsPage;->rating:Z

    .line 1079
    const-string v0, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1080
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->host:Lru/stalker/soc/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/soc/ModsPage$Host;->shopDir()Ljava/io/File;

    move-result-object v2

    if-eqz p2, :cond_2

    .line 1081
    iget-object p1, p2, Lru/stalker/soc/ModDownload$Installed;->version:Ljava/lang/String;

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p2, Lru/stalker/soc/ModDownload$Installed;->version:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    iget-object p1, p3, Lru/stalker/soc/ModDownload$Mod;->version:Ljava/lang/String;

    :goto_1
    move-object v4, p1

    .line 1082
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda31;

    move-object v1, p0

    move-object v3, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda31;-><init>(Lru/stalker/soc/ModsPage;Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;Ljava/lang/String;I)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-soc-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 129
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->openCatalog(Z)V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-soc-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 132
    invoke-direct {p0, p1}, Lru/stalker/soc/ModsPage;->openCatalog(Z)V

    return-void
.end method

.method synthetic lambda$new$2$ru-stalker-soc-ModsPage(Lru/stalker/soc/ModsPage$Host;Landroid/view/View;)V
    .locals 0

    .line 143
    invoke-virtual {p0}, Lru/stalker/soc/ModsPage;->back()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-interface {p1}, Lru/stalker/soc/ModsPage$Host;->back()V

    :cond_0
    return-void
.end method

.method synthetic lambda$partsList$33$ru-stalker-soc-ModsPage(Lru/stalker/soc/ModDownload$Mod;Ljava/io/File;Ljava/lang/String;Z)V
    .locals 1

    .line 1002
    iget-object v0, p1, Lru/stalker/soc/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p2, v0}, Lru/stalker/soc/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/soc/ModDownload$Installed;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/ModsPage;->chosenParts(Lru/stalker/soc/ModDownload$Mod;Lru/stalker/soc/ModDownload$Installed;)Ljava/util/Set;

    move-result-object p2

    if-eqz p4, :cond_0

    .line 1003
    invoke-interface {p2, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-interface {p2, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1004
    :goto_0
    iget-object p3, p0, Lru/stalker/soc/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    iget-object p1, p1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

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

    .line 1005
    iget-object p1, p0, Lru/stalker/soc/ModsPage;->refreshers:Ljava/util/List;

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

.method synthetic lambda$refresh$5$ru-stalker-soc-ModsPage(Ljava/util/List;)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 263
    iput-boolean v0, p0, Lru/stalker/soc/ModsPage;->refreshing:Z

    if-eqz p1, :cond_6

    .line 264
    iget-boolean v0, p0, Lru/stalker/soc/ModsPage;->loading:Z

    if-eqz v0, :cond_0

    goto :goto_1

    .line 265
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/soc/ModsPage;->loadedAt:J

    .line 266
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->mods:Ljava/util/List;

    if-eqz v0, :cond_1

    invoke-static {v0}, Lru/stalker/soc/ModsPage;->signature(Ljava/util/List;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lru/stalker/soc/ModsPage;->signature(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_1

    .line 267
    :cond_1
    iput-object p1, p0, Lru/stalker/soc/ModsPage;->mods:Ljava/util/List;

    const/4 v0, 0x0

    .line 268
    iput-object v0, p0, Lru/stalker/soc/ModsPage;->error:Ljava/lang/String;

    .line 269
    iget-object v1, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    if-eqz v1, :cond_4

    .line 271
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_2
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/soc/ModDownload$Mod;

    iget-object v2, v1, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    iget-object v3, v3, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    move-object v0, v1

    goto :goto_0

    .line 272
    :cond_3
    iput-object v0, p0, Lru/stalker/soc/ModsPage;->current:Lru/stalker/soc/ModDownload$Mod;

    .line 274
    :cond_4
    iget-boolean p1, p0, Lru/stalker/soc/ModsPage;->shown:Z

    if-eqz p1, :cond_5

    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    .line 275
    :cond_5
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->loadStats()V

    :cond_6
    :goto_1
    return-void
.end method

.method synthetic lambda$refresh$6$ru-stalker-soc-ModsPage(Ljava/io/File;)V
    .locals 2

    .line 259
    :try_start_0
    invoke-static {p1}, Lru/stalker/soc/ModDownload;->fetch(Ljava/io/File;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 262
    :goto_0
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda32;

    invoke-direct {v1, p0, p1}, Lru/stalker/soc/ModsPage$$ExternalSyntheticLambda32;-><init>(Lru/stalker/soc/ModsPage;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method onHide()V
    .locals 2

    const/4 v0, 0x0

    .line 179
    iput-boolean v0, p0, Lru/stalker/soc/ModsPage;->shown:Z

    .line 180
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method onShow()V
    .locals 4

    const/4 v0, 0x1

    .line 161
    iput-boolean v0, p0, Lru/stalker/soc/ModsPage;->shown:Z

    .line 164
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->mods:Ljava/util/List;

    if-nez v0, :cond_0

    iget-boolean v1, p0, Lru/stalker/soc/ModsPage;->loading:Z

    if-nez v1, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->load()V

    goto :goto_0

    .line 165
    :cond_0
    iget-boolean v1, p0, Lru/stalker/soc/ModsPage;->loading:Z

    if-nez v1, :cond_2

    iget-boolean v1, p0, Lru/stalker/soc/ModsPage;->refreshing:Z

    if-nez v1, :cond_2

    if-eqz v0, :cond_2

    .line 166
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/soc/ModsPage;->loadedAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x493e0

    cmp-long v0, v0, v2

    if-lez v0, :cond_2

    .line 167
    :cond_1
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    .line 168
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->loadStats()V

    .line 169
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->refresh()V

    goto :goto_0

    .line 171
    :cond_2
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->render()V

    .line 172
    invoke-direct {p0}, Lru/stalker/soc/ModsPage;->loadStats()V

    .line 174
    :goto_0
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 175
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/ModsPage;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method view()Landroid/view/View;
    .locals 1

    .line 158
    iget-object v0, p0, Lru/stalker/soc/ModsPage;->root:Landroid/view/View;

    return-object v0
.end method
