.class final Lru/stalker/cop/ModsPage;
.super Ljava/lang/Object;
.source "ModsPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/ModsPage$Host;,
        Lru/stalker/cop/ModsPage$Aspect;,
        Lru/stalker/cop/ModsPage$ProgressLine;,
        Lru/stalker/cop/ModsPage$Stars;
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

.field private current:Lru/stalker/cop/ModDownload$Mod;

.field private error:Ljava/lang/String;

.field private final host:Lru/stalker/cop/ModsPage$Host;

.field private installedOnly:Z

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private loading:Z

.field private mods:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/cop/ModDownload$Mod;",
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

.field private final root:Landroid/view/View;

.field private final screen:Landroid/widget/FrameLayout;

.field private shot:I

.field private shown:Z

.field private stats:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/cop/ModApi$Stat;",
            ">;"
        }
    .end annotation
.end field

.field private final tick:Ljava/lang/Runnable;

.field private final ui:Landroid/os/Handler;

.field private wasRunning:Z


# direct methods
.method static bridge synthetic -$$Nest$fgethost(Lru/stalker/cop/ModsPage;)Lru/stalker/cop/ModsPage$Host;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrefreshers(Lru/stalker/cop/ModsPage;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/ModsPage;->refreshers:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshot(Lru/stalker/cop/ModsPage;)I
    .locals 0

    iget p0, p0, Lru/stalker/cop/ModsPage;->shot:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lru/stalker/cop/ModsPage;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cop/ModsPage;->shown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/cop/ModsPage;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetwasRunning(Lru/stalker/cop/ModsPage;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cop/ModsPage;->wasRunning:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputshot(Lru/stalker/cop/ModsPage;I)V
    .locals 0

    iput p1, p0, Lru/stalker/cop/ModsPage;->shot:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputwasRunning(Lru/stalker/cop/ModsPage;Z)V
    .locals 0

    iput-boolean p1, p0, Lru/stalker/cop/ModsPage;->wasRunning:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mfullscreen(Lru/stalker/cop/ModsPage;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->fullscreen(Ljava/util/List;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mloadStats(Lru/stalker/cop/ModsPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->loadStats()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrender(Lru/stalker/cop/ModsPage;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 63
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ru"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    sput-object v0, Lru/stalker/cop/ModsPage;->RU:Ljava/util/Locale;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/cop/ModsPage$Host;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 84
    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    .line 69
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/cop/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    .line 70
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, v0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    .line 75
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    iput-object v3, v0, Lru/stalker/cop/ModsPage;->stats:Ljava/util/Map;

    .line 82
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/cop/ModsPage;->refreshers:Ljava/util/List;

    .line 196
    new-instance v3, Lru/stalker/cop/ModsPage$1;

    invoke-direct {v3, v0}, Lru/stalker/cop/ModsPage$1;-><init>(Lru/stalker/cop/ModsPage;)V

    iput-object v3, v0, Lru/stalker/cop/ModsPage;->tick:Ljava/lang/Runnable;

    .line 85
    iput-object v1, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    .line 86
    iput-object v2, v0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    .line 87
    invoke-interface {v2}, Lru/stalker/cop/ModsPage$Host;->prefs()Landroid/content/SharedPreferences;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/cop/ModsPage;->prefs:Landroid/content/SharedPreferences;

    .line 89
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 90
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 91
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 92
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v8, -0x3ff4f4f8

    const v9, -0xff4f4f8

    const v10, 0xb0b08

    filled-new-array {v10, v8, v9}, [I

    move-result-object v8

    invoke-direct {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 93
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41d00000    # 26.0f

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v7

    const/4 v8, -0x1

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 96
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 97
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, -0x29f2f3f7

    const v10, -0x19f7f7fa

    filled-new-array {v9, v10}, [I

    move-result-object v9

    invoke-direct {v6, v7, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 98
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 101
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 102
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v10, 0x41200000    # 10.0f

    .line 103
    invoke-direct {v0, v10}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v10}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    invoke-virtual {v6, v4, v11, v4, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 104
    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    sget-object v12, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v13, -0xf6f6f9

    const v14, -0xf1f2f6

    filled-new-array {v13, v14}, [I

    move-result-object v13

    invoke-direct {v11, v12, v13}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 105
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 106
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    .line 107
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v12, 0x41600000    # 14.0f

    .line 108
    invoke-direct {v0, v12}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v13

    invoke-direct {v0, v10}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v11, v13, v4, v10, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 109
    new-instance v10, Landroid/widget/ImageView;

    invoke-direct {v10, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v13, 0x7f010439

    .line 110
    invoke-virtual {v10, v13}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 111
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x41f00000    # 30.0f

    invoke-direct {v0, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v15

    invoke-direct {v0, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v14

    invoke-direct {v13, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 113
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x41800000    # 16.0f

    const v14, -0x131c38

    .line 114
    const-string v15, "\u041c\u041e\u0414\u042b"

    invoke-direct {v0, v15, v13, v14, v9}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const v13, 0x3e23d70a    # 0.16f

    .line 115
    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 116
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v9, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x41000000    # 8.0f

    .line 118
    invoke-direct {v0, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v15

    iput v15, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 119
    invoke-virtual {v11, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42280000    # 42.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v10

    invoke-direct {v9, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 121
    new-instance v9, Landroid/view/View;

    invoke-direct {v9, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 122
    new-instance v10, Landroid/graphics/drawable/GradientDrawable;

    sget-object v11, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v15, 0xe03930

    const v13, -0x551fc6d0

    filled-new-array {v15, v13, v15}, [I

    move-result-object v13

    invoke-direct {v10, v11, v13}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v9, v10}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 123
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v10, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41400000    # 12.0f

    .line 124
    invoke-direct {v0, v11}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v13

    const/high16 v15, 0x40800000    # 4.0f

    invoke-direct {v0, v15}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    invoke-direct {v0, v11}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v15

    invoke-direct {v0, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v11

    invoke-virtual {v10, v13, v12, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 125
    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    const-string v9, "\u0412\u0438\u0442\u0440\u0438\u043d\u0430"

    invoke-direct {v0, v9}, Lru/stalker/cop/ModsPage;->navItem(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/cop/ModsPage;->navShop:Landroid/widget/TextView;

    .line 127
    new-instance v10, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda22;

    invoke-direct {v10, v0}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda22;-><init>(Lru/stalker/cop/ModsPage;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42180000    # 38.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    invoke-direct {v10, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    const-string v9, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044b\u0435"

    invoke-direct {v0, v9}, Lru/stalker/cop/ModsPage;->navItem(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/cop/ModsPage;->navInstalled:Landroid/widget/TextView;

    .line 130
    new-instance v10, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda23;

    invoke-direct {v10, v0}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda23;-><init>(Lru/stalker/cop/ModsPage;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 131
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v10, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v9, 0x41300000    # 11.0f

    const v10, -0x65697c

    .line 132
    const-string v11, "\u0412 \u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0435 \u043c\u043e\u0434\u0430 \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u043b\u0438 \u0438\u043d\u0441\u0442\u0440\u0443\u043a\u0446\u0438\u044f \u043f\u043e \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0435. \u0421 \u043c\u043e\u0434\u043e\u043c \u2014 \u0441\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438: \u043e\u0431\u044b\u0447\u043d\u0430\u044f \u0438\u0433\u0440\u0430 \u043d\u0435 \u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f, \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c\u0441\u044f \u043c\u043e\u0436\u043d\u043e \u0432 \u043b\u044e\u0431\u043e\u0439 \u043c\u043e\u043c\u0435\u043d\u0442."

    invoke-direct {v0, v11, v9, v10, v4}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    const/4 v10, 0x0

    const v11, 0x3f8f5c29    # 1.12f

    .line 134
    invoke-virtual {v9, v10, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/16 v10, 0x50

    .line 135
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 136
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v8, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x41600000    # 14.0f

    .line 137
    invoke-direct {v0, v11}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    const/high16 v13, 0x41400000    # 12.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v14

    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v13

    invoke-virtual {v10, v11, v12, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 138
    invoke-virtual {v6, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 139
    const-string v9, "\u041d\u0430\u0437\u0430\u0434"

    const/high16 v10, 0x42200000    # 40.0f

    invoke-interface {v2, v9, v4, v10}, Lru/stalker/cop/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/cop/ModsPage;->backBtn:Landroid/widget/TextView;

    const/high16 v10, 0x41700000    # 15.0f

    .line 140
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextSize(F)V

    .line 141
    new-instance v10, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda24;

    invoke-direct {v10, v0, v2}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda24;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModsPage$Host;)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v2, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41400000    # 12.0f

    .line 143
    invoke-direct {v0, v13}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v10

    const/high16 v11, 0x40c00000    # 6.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v0, v13}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    invoke-virtual {v2, v10, v11, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 144
    invoke-virtual {v6, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 145
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x43160000    # 150.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v9

    invoke-direct {v2, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 146
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v6, -0xdbdde6

    .line 147
    invoke-virtual {v2, v6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 148
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v9

    invoke-direct {v6, v9, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/cop/ModsPage;->screen:Landroid/widget/FrameLayout;

    .line 151
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    iput-object v3, v0, Lru/stalker/cop/ModsPage;->root:Landroid/view/View;

    .line 153
    invoke-direct {v0}, Lru/stalker/cop/ModsPage;->markNav()V

    return-void
.end method

.method private arrow(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const/high16 v0, 0x41a00000    # 20.0f

    const v1, -0x131c38

    const/4 v2, 0x1

    .line 1289
    invoke-direct {p0, p1, v0, v1, v2}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 1290
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x40400000    # 3.0f

    .line 1291
    invoke-direct {p0, v0}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v0

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, v1, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1292
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1293
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/high16 v1, -0x70000000

    .line 1294
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1295
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    const v2, 0x60e03930

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1296
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private barDrawable()Landroid/graphics/drawable/GradientDrawable;
    .locals 3

    .line 1282
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v1, -0x1fc6d0

    .line 1283
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x40400000    # 3.0f

    .line 1284
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    const/high16 v2, 0x41b00000    # 22.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setSize(II)V

    return-object v0
.end method

.method private box(Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 5

    .line 1253
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41400000    # 12.0f

    .line 1254
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v3

    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1255
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private bullet(Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 1243
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v1, -0x1fc6d0

    const/4 v2, 0x1

    .line 1244
    const-string v3, "\u2022"

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v3, v4, v1, v2}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1245
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v1, -0x171b28

    const/4 v2, 0x0

    .line 1246
    invoke-direct {p0, p1, v4, v1, v2}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v1, 0x0

    const v3, 0x3f8a3d71    # 1.08f

    .line 1247
    invoke-virtual {p1, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1248
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v2, 0x6

    invoke-direct {p0, v1, v2}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private card(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;
    .locals 9

    .line 439
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 440
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 441
    new-instance v2, Lru/stalker/cop/SettingsWidgets$TileBg;

    iget-object v3, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/cop/SettingsWidgets$TileBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 442
    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41100000    # 9.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v0, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 443
    new-instance v3, Lru/stalker/cop/ModsPage$Aspect;

    iget-object v4, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    const/high16 v5, 0x3f100000    # 0.5625f

    invoke-direct {v3, v4, v5}, Lru/stalker/cop/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const v4, -0xeaebf1

    .line 444
    invoke-direct {p0, v3, v2, v4}, Lru/stalker/cop/ModsPage;->rounded(Landroid/view/View;FI)V

    const/16 v4, 0x258

    .line 445
    invoke-direct {p0, p1, v4}, Lru/stalker/cop/ModsPage;->cover(Lru/stalker/cop/ModDownload$Mod;I)Landroid/widget/ImageView;

    move-result-object v4

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 446
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->stateLabel(Lru/stalker/cop/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_0

    .line 447
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->stateLabel(Lru/stalker/cop/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->stateColor(Lru/stalker/cop/ModDownload$Mod;)I

    move-result v6

    invoke-direct {p0, v4, v6}, Lru/stalker/cop/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    .line 448
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const v7, 0x800035

    const/4 v8, -0x2

    invoke-direct {v6, v8, v8, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 450
    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v7

    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v8

    invoke-virtual {v6, v5, v7, v8, v5}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 451
    invoke-virtual {v3, v4, v6}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 453
    :cond_0
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 454
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 455
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 456
    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {v3, v4, v5, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 457
    iget-object v2, p1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    const/high16 v4, 0x41800000    # 16.0f

    const v6, -0x131c38

    invoke-direct {p0, v2, v4, v6, v1}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 458
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v1, 0x7

    .line 459
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 460
    iget-object v2, p1, Lru/stalker/cop/ModDownload$Mod;->tagline:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, p1, Lru/stalker/cop/ModDownload$Mod;->about:Ljava/lang/String;

    goto :goto_0

    :cond_1
    iget-object v2, p1, Lru/stalker/cop/ModDownload$Mod;->tagline:Ljava/lang/String;

    :goto_0
    const v4, -0x65697c

    const/high16 v6, 0x41380000    # 11.5f

    invoke-direct {p0, v2, v6, v4, v5}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v4, 0x2

    .line 461
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 462
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v4, 0x3

    .line 463
    invoke-direct {p0, v4}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 464
    invoke-direct {p0, p1, v6}, Lru/stalker/cop/ModsPage;->statsLine(Lru/stalker/cop/ModDownload$Mod;F)Landroid/view/View;

    move-result-object v2

    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 465
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 466
    new-instance v1, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$Mod;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private catalog()Landroid/view/View;
    .locals 14

    .line 305
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 306
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 307
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 308
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 309
    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    const/high16 v7, 0x41900000    # 18.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v7

    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v2, v4, v6, v7, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 310
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 312
    iget-boolean v3, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-eqz v3, :cond_0

    const-string v3, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043d\u044b\u0435 \u043c\u043e\u0434\u044b"

    goto :goto_0

    :cond_0
    const-string v3, "\u041c\u043e\u0434\u044b \u0434\u043b\u044f \u00ab\u0417\u043e\u0432\u0430 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb"

    :goto_0
    const/high16 v4, 0x41a80000    # 21.0f

    const v6, -0x131c38

    invoke-direct {p0, v3, v4, v6, v1}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v3, 0x3d23d70a    # 0.04f

    .line 313
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 314
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41400000    # 12.0f

    const v3, -0x65697c

    .line 315
    const-string v4, ""

    const/4 v6, 0x0

    invoke-direct {p0, v4, v1, v3, v6}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v3, 0x2

    .line 316
    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 318
    iget-object v3, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {v3}, Lru/stalker/cop/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v3

    const/4 v4, 0x0

    const/16 v7, 0xa

    if-nez v3, :cond_1

    .line 319
    const-string v3, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 320
    const-string v1, "\u041c\u043e\u0434\u044b \u0441\u0442\u0430\u0432\u044f\u0442\u0441\u044f \u0440\u044f\u0434\u043e\u043c \u0441 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b. \u0423\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u00ab\u0417\u043e\u0432\u0430 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443 \u2014 \u0438 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0430\u0439\u0442\u0435\u0441\u044c \u0441\u044e\u0434\u0430."

    invoke-direct {p0, v1, v4}, Lru/stalker/cop/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 321
    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 320
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    .line 325
    :cond_1
    iget-object v3, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    const-string v8, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u043c\u043e\u0434 \u0438\u0437 ZIP"

    const/high16 v9, 0x42280000    # 42.0f

    invoke-interface {v3, v8, v6, v9}, Lru/stalker/cop/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v3

    .line 326
    new-instance v8, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda9;

    invoke-direct {v8, p0}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda9;-><init>(Lru/stalker/cop/ModsPage;)V

    invoke-virtual {v3, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 327
    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v2, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    iget-boolean v3, p0, Lru/stalker/cop/ModsPage;->loading:Z

    if-eqz v3, :cond_2

    .line 329
    const-string v3, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0432\u0438\u0442\u0440\u0438\u043d\u0443\u2026"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 330
    const-string v1, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432 \u0441 \u0441\u0430\u0439\u0442\u0430\u2026"

    invoke-direct {p0, v1, v4}, Lru/stalker/cop/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    .line 333
    :cond_2
    iget-object v3, p0, Lru/stalker/cop/ModsPage;->error:Ljava/lang/String;

    const-string v8, "\u041f\u043e\u0432\u0442\u043e\u0440\u0438\u0442\u044c"

    if-nez v3, :cond_15

    iget-object v3, p0, Lru/stalker/cop/ModsPage;->mods:Ljava/util/List;

    if-nez v3, :cond_3

    goto/16 :goto_9

    .line 338
    :cond_3
    sget-object v3, Lru/stalker/cop/ModDownload;->fallbackNote:Ljava/lang/String;

    if-eqz v3, :cond_4

    .line 339
    iget-boolean v9, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-nez v9, :cond_4

    invoke-direct {p0, v3, v8}, Lru/stalker/cop/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v2, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 340
    :cond_4
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 341
    iget-object v8, p0, Lru/stalker/cop/ModsPage;->mods:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_5
    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lru/stalker/cop/ModDownload$Mod;

    .line 342
    iget-boolean v10, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-eqz v10, :cond_6

    iget-object v10, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {v10}, Lru/stalker/cop/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v10

    iget-object v11, v9, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v10, v11}, Lru/stalker/cop/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ModDownload$Installed;

    move-result-object v10

    if-eqz v10, :cond_5

    :cond_6
    invoke-interface {v3, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 343
    :cond_7
    iget-object v8, p0, Lru/stalker/cop/ModsPage;->mods:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    int-to-long v9, v8

    .line 344
    const-string v11, "\u043c\u043e\u0434\u0430"

    const-string v12, "\u043c\u043e\u0434\u043e\u0432"

    const-string v13, "\u043c\u043e\u0434"

    invoke-static {v9, v10, v13, v11, v12}, Lru/stalker/cop/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u00b7 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430"

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 346
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v1

    const/16 v8, 0x10

    if-eqz v1, :cond_b

    .line 347
    iget-boolean v1, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-eqz v1, :cond_8

    const-string v3, "\u041f\u043e\u043a\u0430 \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u043e. \u0417\u0430\u0433\u043b\u044f\u043d\u0438\u0442\u0435 \u043d\u0430 \u0432\u0438\u0442\u0440\u0438\u043d\u0443."

    goto :goto_2

    .line 348
    :cond_8
    const-string v3, "\u041d\u0430 \u0441\u0430\u0439\u0442\u0435 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u043c\u043e\u0434\u043e\u0432 \u0434\u043b\u044f \u00ab\u0417\u043e\u0432\u0430 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb."

    :goto_2
    if-eqz v1, :cond_9

    goto :goto_3

    :cond_9
    const-string v4, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u0441\u043f\u0438\u0441\u043e\u043a"

    .line 347
    :goto_3
    invoke-direct {p0, v3, v4}, Lru/stalker/cop/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    .line 348
    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 347
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 349
    iget-boolean v1, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-eqz v1, :cond_a

    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->ownModsNote()Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v8}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    return-object v0

    .line 352
    :cond_b
    iget-boolean v1, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-nez v1, :cond_c

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/ModDownload$Mod;

    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->hero(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v2, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 353
    :cond_c
    iget-boolean v1, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-eqz v1, :cond_d

    const-string v1, "\u041d\u0410 \u042d\u0422\u041e\u041c \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415"

    goto :goto_4

    :cond_d
    const-string v1, "\u0412\u0421\u0415 \u041c\u041e\u0414\u042b"

    :goto_4
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 354
    iget-boolean v9, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-eqz v9, :cond_e

    const/16 v9, 0xc

    goto :goto_5

    :cond_e
    move v9, v8

    :goto_5
    invoke-direct {p0, v9}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v2, v1, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 357
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 358
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_6
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lru/stalker/cop/ModDownload$Mod;

    invoke-direct {p0, v9}, Lru/stalker/cop/ModsPage;->card(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;

    move-result-object v9

    invoke-interface {v1, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 359
    :cond_f
    iget-boolean v3, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-nez v3, :cond_10

    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->soonCard()Landroid/view/View;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 360
    :cond_10
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v3, v6

    :goto_7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, -0x1

    const/4 v12, 0x3

    if-eqz v9, :cond_13

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    if-nez v3, :cond_11

    .line 362
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v13, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 363
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x8

    .line 364
    invoke-direct {p0, v13}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v2, v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 366
    :cond_11
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v13, v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v3, :cond_12

    .line 367
    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v10

    iput v10, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 368
    :cond_12
    invoke-virtual {v4, v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    .line 369
    rem-int/2addr v3, v12

    goto :goto_7

    :cond_13
    :goto_8
    if-eqz v3, :cond_14

    if-ge v3, v12, :cond_14

    .line 372
    new-instance v1, Landroid/view/View;

    iget-object v5, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-direct {p0, v5, v7}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    .line 375
    :cond_14
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->ownModsNote()Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {p0, v8}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    .line 334
    :cond_15
    :goto_9
    const-string v3, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0430\u0439\u0442\u043e\u043c"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 335
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->error:Ljava/lang/String;

    if-eqz v1, :cond_16

    goto :goto_a

    :cond_16
    const-string v1, "\u0421\u043f\u0438\u0441\u043e\u043a \u043c\u043e\u0434\u043e\u0432 \u043f\u0443\u0441\u0442."

    :goto_a
    invoke-direct {p0, v1, v8}, Lru/stalker/cop/ModsPage;->message(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private chip(Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    const/high16 v0, 0x41280000    # 10.5f

    const/4 v1, 0x1

    .line 1340
    invoke-direct {p0, p1, v0, p2, v1}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3df5c28f    # 0.12f

    .line 1341
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1342
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1343
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1344
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    const v2, 0x3f333333    # 0.7f

    invoke-static {p2, v2}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result p2

    invoke-virtual {v0, v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const p2, -0x4feff0f5

    .line 1345
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1346
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x41100000    # 9.0f

    .line 1347
    invoke-direct {p0, p2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v0

    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v2

    invoke-direct {p0, p2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result p2

    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    invoke-virtual {p1, v0, v2, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private chosenParts(Lru/stalker/cop/ModDownload$Mod;Lru/stalker/cop/ModDownload$Installed;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/cop/ModDownload$Mod;",
            "Lru/stalker/cop/ModDownload$Installed;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1109
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 1110
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->prefs:Landroid/content/SharedPreferences;

    iget-object v2, p1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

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

    .line 1112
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

    .line 1113
    iget-boolean v1, p2, Lru/stalker/cop/ModDownload$Installed;->manual:Z

    if-nez v1, :cond_2

    .line 1114
    iget-object p2, p2, Lru/stalker/cop/ModDownload$Installed;->parts:Ljava/util/Set;

    invoke-interface {v0, p2}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_2

    .line 1116
    :cond_2
    iget-object p2, p1, Lru/stalker/cop/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    :goto_1
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/ModDownload$Part;

    iget-boolean v2, v1, Lru/stalker/cop/ModDownload$Part;->def:Z

    if-eqz v2, :cond_3

    iget-object v1, v1, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1118
    :cond_4
    :goto_2
    iget-object p1, p1, Lru/stalker/cop/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/cop/ModDownload$Part;

    iget-boolean v1, p2, Lru/stalker/cop/ModDownload$Part;->required:Z

    if-eqz v1, :cond_5

    iget-object p2, p2, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v0, p2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_6
    return-object v0
.end method

.method private static count(I)Ljava/lang/String;
    .locals 2

    .line 1486
    sget-object v0, Lru/stalker/cop/ModsPage;->RU:Ljava/util/Locale;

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

.method private cover(Lru/stalker/cop/ModDownload$Mod;I)Landroid/widget/ImageView;
    .locals 2

    .line 1173
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1174
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1175
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    iget-object p1, p1, Lru/stalker/cop/ModDownload$Mod;->cover:Ljava/lang/String;

    invoke-static {v1, p1, v0, p2}, Lru/stalker/cop/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    return-object v0
.end method

.method private detail(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 496
    iget-object v2, v0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {v2}, Lru/stalker/cop/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v2

    .line 497
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v4, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 498
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 499
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 500
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41800000    # 16.0f

    .line 501
    invoke-direct {v0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v8

    const/high16 v9, 0x41900000    # 18.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v10

    invoke-direct {v0, v9}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v5, v6, v8, v10, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 502
    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 505
    iget-object v6, v1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u2039  \u0412\u0438\u0442\u0440\u0438\u043d\u0430  /  "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v8, 0x41400000    # 12.0f

    const v9, -0x65697c

    invoke-direct {v0, v6, v8, v9, v4}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 506
    new-instance v10, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda12;

    invoke-direct {v10, v0}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cop/ModsPage;)V

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v10, 0x40000000    # 2.0f

    .line 507
    invoke-direct {v0, v10}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v11

    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v6, v13, v11, v13, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 508
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 509
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v11, 0x10

    .line 510
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 511
    iget-object v12, v1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    sget-object v14, Lru/stalker/cop/ModsPage;->RU:Ljava/util/Locale;

    invoke-virtual {v12, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v12

    const/high16 v14, 0x41c00000    # 24.0f

    const v15, -0x131c38

    invoke-direct {v0, v12, v14, v15, v4}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    const v14, 0x3dcccccd    # 0.1f

    .line 512
    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 513
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 514
    iget-object v12, v1, Lru/stalker/cop/ModDownload$Mod;->version:Ljava/lang/String;

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "\u0412\u0415\u0420\u0421\u0418\u042f "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const v14, -0x1fc6d0

    invoke-direct {v0, v12, v14}, Lru/stalker/cop/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v12

    .line 515
    invoke-direct {v0}, Lru/stalker/cop/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    const/16 v15, 0xa

    invoke-direct {v0, v14, v15}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v6, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 519
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 520
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x8

    .line 521
    invoke-direct {v0, v12}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v5, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    invoke-direct/range {p0 .. p1}, Lru/stalker/cop/ModsPage;->gallery(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;

    move-result-object v14

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const v9, 0x3fcccccd    # 1.6f

    invoke-direct {v10, v13, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v14, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 523
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v14, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v10, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 524
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 525
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v14, v13, v15, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 526
    invoke-direct {v0, v8}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v11

    iput v11, v14, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 527
    invoke-virtual {v6, v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 528
    new-instance v6, Lru/stalker/cop/ModsPage$Aspect;

    iget-object v11, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    const v14, 0x3ef0a3d7    # 0.47f

    invoke-direct {v6, v11, v14}, Lru/stalker/cop/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const v11, -0xeaebf1

    const/high16 v14, 0x40c00000    # 6.0f

    .line 529
    invoke-direct {v0, v6, v14, v11}, Lru/stalker/cop/ModsPage;->rounded(Landroid/view/View;FI)V

    const/16 v11, 0x2bc

    .line 530
    invoke-direct {v0, v1, v11}, Lru/stalker/cop/ModsPage;->cover(Lru/stalker/cop/ModDownload$Mod;I)Landroid/widget/ImageView;

    move-result-object v11

    new-instance v14, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v14, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v11, v14}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 531
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 532
    iget-object v6, v1, Lru/stalker/cop/ModDownload$Mod;->about:Ljava/lang/String;

    const v11, -0x171b28

    invoke-direct {v0, v6, v8, v11, v13}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const v14, 0x3f8f5c29    # 1.12f

    const/4 v7, 0x0

    .line 533
    invoke-virtual {v6, v7, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v14, 0x7

    .line 534
    invoke-direct {v0, v14}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v10, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    iget-object v6, v0, Lru/stalker/cop/ModsPage;->stats:Ljava/util/Map;

    iget-object v7, v1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/cop/ModApi$Stat;

    .line 536
    invoke-static {v6}, Lru/stalker/cop/ModsPage;->reviewWord(Lru/stalker/cop/ModApi$Stat;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6}, Lru/stalker/cop/ModsPage;->reviewColor(Lru/stalker/cop/ModApi$Stat;)I

    move-result v14

    const-string v8, "\u041e\u0426\u0415\u041d\u041a\u0418"

    invoke-direct {v0, v8, v7, v14}, Lru/stalker/cop/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v7

    invoke-direct {v0, v12}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v10, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 537
    const-string v7, "\u2014"

    if-nez v6, :cond_0

    move-object v6, v7

    goto :goto_0

    :cond_0
    iget v6, v6, Lru/stalker/cop/ModApi$Stat;->downloads:I

    invoke-static {v6}, Lru/stalker/cop/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v6

    :goto_0
    const-string v8, "\u0421\u041a\u0410\u0427\u0418\u0412\u0410\u041d\u0418\u0419"

    invoke-direct {v0, v8, v6, v11}, Lru/stalker/cop/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v6

    const/4 v8, 0x3

    invoke-direct {v0, v8}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v10, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 538
    iget-wide v13, v1, Lru/stalker/cop/ModDownload$Mod;->size:J

    const-wide/16 v16, 0x0

    cmp-long v13, v13, v16

    if-lez v13, :cond_1

    iget-wide v13, v1, Lru/stalker/cop/ModDownload$Mod;->size:J

    invoke-static {v13, v14}, Lru/stalker/cop/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v7

    :cond_1
    const-string v13, "\u0420\u0410\u0417\u041c\u0415\u0420"

    invoke-direct {v0, v13, v7, v11}, Lru/stalker/cop/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v7

    invoke-direct {v0, v8}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v10, v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 539
    iget-object v7, v1, Lru/stalker/cop/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    const-string v13, "\u0410\u0412\u0422\u041e\u0420\u042b"

    if-nez v7, :cond_2

    iget-object v7, v1, Lru/stalker/cop/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-direct {v0, v13, v7, v11}, Lru/stalker/cop/ModsPage;->fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v7

    invoke-direct {v0, v8}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v10, v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 540
    :cond_2
    iget-object v7, v1, Lru/stalker/cop/ModDownload$Mod;->tags:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v7, v1, Lru/stalker/cop/ModDownload$Mod;->tags:Ljava/util/List;

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->tags(Ljava/util/List;)Landroid/view/View;

    move-result-object v7

    invoke-direct {v0, v12}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v10, v7, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 543
    :cond_3
    invoke-direct {v0, v1, v2}, Lru/stalker/cop/ModsPage;->installBox(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;

    move-result-object v7

    const/16 v10, 0xc

    invoke-direct {v0, v10}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 546
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 547
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0xe

    .line 548
    invoke-direct {v0, v10}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 549
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 550
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 551
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v6, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 552
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 553
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 554
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v10, v6, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 555
    invoke-direct {v0, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v15

    iput v15, v10, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 556
    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 558
    iget-object v7, v1, Lru/stalker/cop/ModDownload$Mod;->description:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_4

    .line 559
    const-string v7, "\u041e\u0411 \u042d\u0422\u041e\u041c \u041c\u041e\u0414\u0415"

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 560
    iget-object v7, v1, Lru/stalker/cop/ModDownload$Mod;->description:Ljava/util/List;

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

    .line 561
    invoke-direct {v0, v10, v14, v11, v6}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const v14, 0x3f970a3d    # 1.18f

    const/4 v15, 0x0

    .line 562
    invoke-virtual {v10, v15, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v14, 0x7

    .line 563
    invoke-direct {v0, v14}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 566
    :cond_4
    iget-object v6, v1, Lru/stalker/cop/ModDownload$Mod;->features:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_8

    .line 567
    const-string v6, "\u041e\u0421\u041e\u0411\u0415\u041d\u041d\u041e\u0421\u0422\u0418"

    invoke-direct {v0, v6}, Lru/stalker/cop/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x10

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 570
    iget-object v6, v1, Lru/stalker/cop/ModDownload$Mod;->features:Ljava/util/List;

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

    .line 572
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v14, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x0

    .line 573
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v11, 0x7

    .line 574
    invoke-direct {v0, v11}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v5, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v14, v6

    :cond_5
    const/4 v6, 0x0

    .line 576
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    invoke-direct {v11, v6, v12, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v8, 0x41000000    # 8.0f

    if-ne v10, v4, :cond_6

    .line 577
    invoke-direct {v0, v8}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 578
    :cond_6
    aget-object v12, v15, v6

    aget-object v15, v15, v4

    invoke-direct {v0, v12, v15}, Lru/stalker/cop/ModsPage;->feature(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v14, v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    .line 579
    rem-int/lit8 v10, v10, 0x2

    const/4 v8, 0x3

    const v11, -0x171b28

    const/16 v12, 0x8

    goto :goto_2

    :cond_7
    if-ne v10, v4, :cond_8

    .line 581
    new-instance v7, Landroid/view/View;

    iget-object v8, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v12, -0x1

    invoke-direct {v8, v6, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v10, 0x8

    invoke-direct {v0, v8, v10}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v14, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 583
    :cond_8
    invoke-direct {v0, v1, v2}, Lru/stalker/cop/ModsPage;->partsList(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;

    move-result-object v7

    const/high16 v8, 0x41380000    # 11.5f

    if-eqz v7, :cond_9

    .line 585
    const-string v10, "\u0414\u041e\u041f\u041e\u041b\u041d\u0415\u041d\u0418\u042f"

    invoke-direct {v0, v10}, Lru/stalker/cop/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    const/16 v11, 0x10

    invoke-direct {v0, v11}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 586
    const-string v10, "\u0421\u0442\u0430\u0432\u044f\u0442\u0441\u044f \u0432\u043c\u0435\u0441\u0442\u0435 \u0441 \u043c\u043e\u0434\u043e\u043c; \u0432\u044b\u0431\u043e\u0440 \u043c\u043e\u0436\u043d\u043e \u043f\u043e\u043c\u0435\u043d\u044f\u0442\u044c \u0438 \u043d\u0430\u0436\u0430\u0442\u044c \u00ab\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c\u00bb."

    const v6, -0x65697c

    const/4 v14, 0x0

    invoke-direct {v0, v10, v8, v6, v14}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const/4 v11, 0x3

    .line 587
    invoke-direct {v0, v11}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v10, 0x6

    .line 588
    invoke-direct {v0, v10}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 591
    :cond_9
    invoke-direct/range {p0 .. p1}, Lru/stalker/cop/ModsPage;->reviewsBox(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 592
    invoke-direct {v0, v1, v2}, Lru/stalker/cop/ModsPage;->myRatingBox(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;

    move-result-object v2

    const/16 v5, 0xa

    invoke-direct {v0, v5}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v9, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 593
    iget-object v2, v1, Lru/stalker/cop/ModDownload$Mod;->requirements:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_b

    .line 594
    const-string v2, "\u0422\u0420\u0415\u0411\u041e\u0412\u0410\u041d\u0418\u042f"

    invoke-direct {v0, v2}, Lru/stalker/cop/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 595
    iget-object v5, v1, Lru/stalker/cop/ModDownload$Mod;->requirements:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->bullet(Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    const/4 v10, 0x5

    invoke-direct {v0, v10}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v2, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    :cond_a
    const/16 v7, 0xa

    .line 596
    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v9, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 598
    :cond_b
    invoke-direct {v0, v13}, Lru/stalker/cop/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 599
    iget-object v5, v1, Lru/stalker/cop/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_c

    iget-object v5, v1, Lru/stalker/cop/ModDownload$Mod;->authors:Ljava/lang/String;

    const/4 v6, 0x0

    const v7, -0x171b28

    const/high16 v14, 0x41400000    # 12.0f

    invoke-direct {v0, v5, v14, v7, v6}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v7, 0x5

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    :cond_c
    const/4 v6, 0x0

    .line 600
    :goto_4
    iget-object v5, v1, Lru/stalker/cop/ModDownload$Mod;->port:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_d

    iget-object v5, v1, Lru/stalker/cop/ModDownload$Mod;->port:Ljava/lang/String;

    const v7, -0x65697c

    invoke-direct {v0, v5, v8, v7, v6}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v7, 0x4

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 601
    :cond_d
    iget-object v5, v1, Lru/stalker/cop/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_e

    .line 602
    iget-object v5, v1, Lru/stalker/cop/ModDownload$Mod;->sourceTitle:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  \u203a"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v7, -0xd9fa8

    const/high16 v14, 0x41400000    # 12.0f

    invoke-direct {v0, v5, v14, v7, v4}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x40c00000    # 6.0f

    .line 603
    invoke-direct {v0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v7

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5, v6, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 604
    new-instance v5, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda13;

    invoke-direct {v5, v0, v1}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda13;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$Mod;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v1, 0x2

    .line 605
    invoke-direct {v0, v1}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_e
    const/16 v5, 0xa

    .line 607
    invoke-direct {v0, v5}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v9, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3
.end method

.method private fact(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 5

    .line 1180
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1181
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41200000    # 10.0f

    const v3, -0x65697c

    const/4 v4, 0x1

    .line 1182
    invoke-direct {p0, p1, v2, v3, v4}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v2, 0x3dcccccd    # 0.1f

    .line 1183
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v2, 0x42b80000    # 92.0f

    .line 1184
    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1185
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    .line 1186
    invoke-direct {p0, p2, p1, p3, v4}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    .line 1187
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1188
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1189
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, p3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private feature(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 7

    .line 1218
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1219
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1220
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 1221
    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x22000000

    .line 1222
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 1223
    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    const v5, 0x26e03930

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1224
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1225
    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v2

    const/high16 v6, 0x41100000    # 9.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v0, v4, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1226
    new-instance v2, Landroid/view/View;

    iget-object v4, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1227
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v5, 0x40000000    # 2.0f

    .line 1228
    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v5, -0x1fc6d0

    .line 1229
    invoke-virtual {v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1230
    invoke-virtual {v2, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1231
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1232
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1233
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41580000    # 13.5f

    const v6, -0x131c38

    .line 1234
    invoke-direct {p0, p1, v5, v6, v4}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41380000    # 11.5f

    const v4, -0x65697c

    .line 1235
    invoke-direct {p0, p2, p1, v4, v1}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x0

    const v4, 0x3f8ccccd    # 1.1f

    .line 1236
    invoke-virtual {p1, p2, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 p2, 0x3

    .line 1237
    invoke-direct {p0, p2}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1238
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 p2, 0x9

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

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
            "Lru/stalker/cop/ModDownload$Shot;",
            ">;)V"
        }
    .end annotation

    .line 724
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 725
    :cond_0
    new-instance v5, Landroid/app/Dialog;

    iget-object v0, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    const v1, 0x103000a

    invoke-direct {v5, v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    .line 726
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, -0x1000000

    .line 727
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 728
    new-instance v3, Landroid/widget/ImageView;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 729
    sget-object v1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 730
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 731
    const-string v1, ""

    const/high16 v4, 0x41600000    # 14.0f

    const v6, -0x131c38

    const/4 v7, 0x1

    invoke-direct {p0, v1, v4, v6, v7}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    const/16 v1, 0x11

    .line 732
    invoke-virtual {v11, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 733
    invoke-direct {p0, v8}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    invoke-direct {p0, v8}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v13

    invoke-direct {p0, v4}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v11, v9, v12, v13, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 734
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v9, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/high16 v12, -0x30000000

    const/4 v13, 0x0

    filled-new-array {v12, v13}, [I

    move-result-object v12

    invoke-direct {v4, v9, v12}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 735
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x2

    const/16 v12, 0x50

    invoke-direct {v4, v2, v9, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v11, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 736
    const-string v2, "\u2715"

    invoke-direct {p0, v2, v8, v6, v7}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 737
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 738
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v4}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    const v7, 0x800035

    invoke-direct {v1, v6, v4, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 739
    invoke-direct {p0, v10}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v10}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v1, v13, v4, v6, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 740
    invoke-virtual {v0, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 741
    new-instance v1, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda17;

    invoke-direct {v1, v5}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda17;-><init>(Landroid/app/Dialog;)V

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 742
    iget v1, p0, Lru/stalker/cop/ModsPage;->shot:I

    filled-new-array {v1}, [I

    move-result-object v4

    .line 743
    new-instance v6, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda18;

    move-object v7, p0

    move-object v9, p1

    move-object v10, v3

    move-object v8, v4

    invoke-direct/range {v6 .. v11}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda18;-><init>(Lru/stalker/cop/ModsPage;[ILjava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;)V

    move-object v2, v7

    .line 750
    new-instance p1, Landroid/view/GestureDetector;

    iget-object v7, v2, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    new-instance v1, Lru/stalker/cop/ModsPage$3;

    invoke-direct/range {v1 .. v6}, Lru/stalker/cop/ModsPage$3;-><init>(Lru/stalker/cop/ModsPage;Landroid/widget/ImageView;[ILandroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-direct {p1, v7, v1}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 772
    new-instance v1, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda19;

    invoke-direct {v1, p1}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda19;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {v3, v1}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 773
    invoke-virtual {v5, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 774
    new-instance p1, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda20;

    invoke-direct {p1, p0, v4}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cop/ModsPage;[I)V

    invoke-virtual {v5, p1}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    .line 778
    invoke-interface {v6}, Ljava/lang/Runnable;->run()V

    .line 779
    invoke-virtual {v5}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method private gallery(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;
    .locals 17

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 613
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v10, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 614
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 615
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, v0, Lru/stalker/cop/ModDownload$Mod;->gallery:Ljava/util/List;

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 616
    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v0, Lru/stalker/cop/ModDownload$Mod;->cover:Ljava/lang/String;

    if-eqz v4, :cond_0

    .line 617
    new-instance v4, Lru/stalker/cop/ModDownload$Shot;

    invoke-direct {v4}, Lru/stalker/cop/ModDownload$Shot;-><init>()V

    .line 618
    iget-object v5, v0, Lru/stalker/cop/ModDownload$Mod;->cover:Ljava/lang/String;

    iput-object v5, v4, Lru/stalker/cop/ModDownload$Shot;->url:Ljava/lang/String;

    .line 619
    iget-object v0, v0, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    iput-object v0, v4, Lru/stalker/cop/ModDownload$Shot;->caption:Ljava/lang/String;

    .line 620
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 622
    :cond_0
    new-instance v0, Lru/stalker/cop/ModsPage$Aspect;

    iget-object v4, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    const/high16 v11, 0x3f100000    # 0.5625f

    invoke-direct {v0, v4, v11}, Lru/stalker/cop/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const/high16 v4, 0x41000000    # 8.0f

    const v12, -0xeaebf1

    .line 623
    invoke-direct {v1, v0, v4, v12}, Lru/stalker/cop/ModsPage;->rounded(Landroid/view/View;FI)V

    move-object v5, v3

    .line 624
    new-instance v3, Landroid/widget/ImageView;

    iget-object v6, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v6}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 625
    sget-object v6, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v6}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 626
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v6, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v6}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 627
    new-instance v6, Landroid/view/View;

    iget-object v7, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 628
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v9, -0x1ff7f7fa

    const v14, 0x80806

    filled-new-array {v9, v14}, [I

    move-result-object v9

    invoke-direct {v7, v8, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 629
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v8, 0x42580000    # 54.0f

    invoke-direct {v1, v8}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v8

    const/16 v9, 0x50

    invoke-direct {v7, v13, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v6, v7}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 630
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x10

    .line 631
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 632
    invoke-direct {v1, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v8

    invoke-direct {v1, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v7

    const/high16 v14, 0x41100000    # 9.0f

    invoke-direct {v1, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v14

    const/4 v15, 0x0

    invoke-virtual {v6, v8, v15, v7, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v7, 0x41480000    # 12.5f

    const v8, -0x131c38

    .line 633
    const-string v14, ""

    invoke-direct {v1, v14, v7, v8, v2}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 634
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 635
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 636
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v11, -0x2

    invoke-direct {v8, v15, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 637
    const-string v8, "\u0418\u041b\u041b\u042e\u0421\u0422\u0420\u0410\u0426\u0418\u042f"

    const v12, -0x65697c

    invoke-direct {v1, v8, v12}, Lru/stalker/cop/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v8

    const/16 v15, 0x8

    .line 638
    invoke-virtual {v8, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 639
    invoke-direct {v1}, Lru/stalker/cop/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-direct {v1, v4, v15}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x41300000    # 11.0f

    .line 640
    invoke-direct {v1, v14, v4, v12, v2}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 641
    invoke-direct {v1}, Lru/stalker/cop/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-direct {v1, v12, v15}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v6, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 642
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v12, v13, v11, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v6, v12}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 643
    const-string v6, "\u2039"

    invoke-direct {v1, v6}, Lru/stalker/cop/ModsPage;->arrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    .line 644
    const-string v9, "\u203a"

    invoke-direct {v1, v9}, Lru/stalker/cop/ModsPage;->arrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v9

    .line 645
    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 646
    invoke-virtual {v9, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 647
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x41f00000    # 30.0f

    invoke-direct {v1, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v15

    invoke-direct {v1, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v11

    const v13, 0x800013

    invoke-direct {v12, v15, v11, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 648
    invoke-direct {v1, v11}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v13

    iput v13, v12, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 649
    invoke-virtual {v0, v6, v12}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 650
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v13

    invoke-direct {v1, v14}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v14

    const v15, 0x800015

    invoke-direct {v12, v13, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 651
    invoke-direct {v1, v11}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v11

    iput v11, v12, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 652
    invoke-virtual {v0, v9, v12}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 653
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 655
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v11, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v11}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v11, 0x0

    .line 656
    invoke-virtual {v0, v11}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    move-object v12, v5

    move-object v5, v8

    move-object v8, v6

    move-object v6, v4

    move-object v4, v7

    .line 657
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 658
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 659
    invoke-virtual {v0, v7}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    const/4 v13, 0x7

    .line 660
    invoke-direct {v1, v13}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v10, v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 662
    new-array v13, v2, [Ljava/lang/Runnable;

    .line 663
    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda0;

    move-object v2, v12

    invoke-direct/range {v0 .. v9}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/ModsPage;Ljava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V

    aput-object v0, v13, v11

    const/4 v11, 0x0

    .line 680
    :goto_0
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v0

    if-ge v11, v0, :cond_2

    .line 682
    new-instance v0, Lru/stalker/cop/ModsPage$Aspect;

    iget-object v4, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    const/high16 v5, 0x3f100000    # 0.5625f

    invoke-direct {v0, v4, v5}, Lru/stalker/cop/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const/high16 v4, 0x40800000    # 4.0f

    const v6, -0xeaebf1

    .line 683
    invoke-direct {v1, v0, v4, v6}, Lru/stalker/cop/ModsPage;->rounded(Landroid/view/View;FI)V

    .line 684
    new-instance v12, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v12}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 685
    invoke-direct {v1, v4}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v12, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/4 v4, 0x0

    .line 686
    invoke-virtual {v12, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 687
    invoke-virtual {v0, v12}, Lru/stalker/cop/ModsPage$Aspect;->setForeground(Landroid/graphics/drawable/Drawable;)V

    .line 688
    new-instance v4, Landroid/widget/ImageView;

    iget-object v12, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 689
    sget-object v12, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v12}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 690
    iget-object v12, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-interface {v2, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lru/stalker/cop/ModDownload$Shot;

    iget-object v14, v14, Lru/stalker/cop/ModDownload$Shot;->url:Ljava/lang/String;

    const/16 v15, 0xf0

    invoke-static {v12, v14, v4, v15}, Lru/stalker/cop/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    .line 691
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v14, -0x1

    invoke-direct {v12, v14, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v12}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 692
    new-instance v4, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda1;

    invoke-direct {v4, v1, v11, v13}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/ModsPage;I[Ljava/lang/Runnable;)V

    invoke-virtual {v0, v4}, Lru/stalker/cop/ModsPage$Aspect;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 696
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42b00000    # 88.0f

    invoke-direct {v1, v12}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    const/4 v15, -0x2

    invoke-direct {v4, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v11, :cond_1

    const/high16 v12, 0x40c00000    # 6.0f

    .line 697
    invoke-direct {v1, v12}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 698
    :cond_1
    invoke-virtual {v7, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_0

    .line 700
    :cond_2
    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda2;

    invoke-direct {v0, v1, v13}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/ModsPage;[Ljava/lang/Runnable;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 701
    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda3;

    invoke-direct {v0, v1, v13}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/ModsPage;[Ljava/lang/Runnable;)V

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 702
    new-instance v0, Landroid/view/GestureDetector;

    iget-object v4, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    new-instance v5, Lru/stalker/cop/ModsPage$2;

    invoke-direct {v5, v1, v2, v13}, Lru/stalker/cop/ModsPage$2;-><init>(Lru/stalker/cop/ModsPage;Ljava/util/List;[Ljava/lang/Runnable;)V

    invoke-direct {v0, v4, v5}, Landroid/view/GestureDetector;-><init>(Landroid/content/Context;Landroid/view/GestureDetector$OnGestureListener;)V

    .line 717
    new-instance v2, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda4;-><init>(Landroid/view/GestureDetector;)V

    invoke-virtual {v3, v2}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    const/16 v16, 0x0

    .line 718
    aget-object v0, v13, v16

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-object v10
.end method

.method private gameDirOrDefault()Ljava/io/File;
    .locals 1

    .line 274
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/cop/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    return-object v0

    .line 275
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/cop/ModsPage$Host;->downloadDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method

.method private hero(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;
    .locals 11

    .line 390
    new-instance v0, Lru/stalker/cop/ModsPage$Aspect;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    const v2, 0x3ecccccd    # 0.4f

    invoke-direct {v0, v1, v2}, Lru/stalker/cop/ModsPage$Aspect;-><init>(Landroid/content/Context;F)V

    const/high16 v1, 0x41200000    # 10.0f

    const v2, -0xeaebf1

    .line 391
    invoke-direct {p0, v0, v1, v2}, Lru/stalker/cop/ModsPage;->rounded(Landroid/view/View;FI)V

    const/16 v1, 0x578

    .line 392
    invoke-direct {p0, p1, v1}, Lru/stalker/cop/ModsPage;->cover(Lru/stalker/cop/ModDownload$Mod;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 393
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 394
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 395
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0x3ff7f7fa

    const v6, 0x10080806

    const v7, -0xdf7f7fa

    filled-new-array {v7, v5, v6}, [I

    move-result-object v5

    invoke-direct {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 397
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 400
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 401
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v5, 0x41900000    # 18.0f

    .line 402
    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v7

    invoke-direct {p0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v8

    invoke-direct {p0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v1, v5, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 403
    const-string v5, "coc"

    iget-object v7, p1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const-string v5, "\u0413\u041b\u0410\u0412\u041d\u041e\u0415 \u041d\u0410 \u0412\u0418\u0422\u0420\u0418\u041d\u0415 \u00b7 \u0421\u0412\u041e\u0411\u041e\u0414\u041d\u0410\u042f \u0418\u0413\u0420\u0410"

    goto :goto_0

    :cond_0
    const-string v5, "\u0413\u041b\u0410\u0412\u041d\u041e\u0415 \u041d\u0410 \u0412\u0418\u0422\u0420\u0418\u041d\u0415 \u00b7 \u041e\u0420\u0423\u0416\u0415\u0419\u041d\u042b\u0419 \u041c\u041e\u0414"

    :goto_0
    const/high16 v7, 0x41280000    # 10.5f

    const v8, -0xd9fa8

    invoke-direct {p0, v5, v7, v8, v2}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v7, 0x3e0f5c29    # 0.14f

    .line 404
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 405
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 406
    iget-object v5, p1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    sget-object v7, Lru/stalker/cop/ModsPage;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    const/high16 v7, 0x41e00000    # 28.0f

    const v8, -0x131c38

    invoke-direct {p0, v5, v7, v8, v2}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v7, 0x3dcccccd    # 0.1f

    .line 407
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 v7, 0x2

    .line 408
    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v1, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 409
    iget-object v5, p1, Lru/stalker/cop/ModDownload$Mod;->tagline:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v5, p1, Lru/stalker/cop/ModDownload$Mod;->about:Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object v5, p1, Lru/stalker/cop/ModDownload$Mod;->tagline:Ljava/lang/String;

    :goto_1
    const v8, -0x171b28

    const/high16 v9, 0x41500000    # 13.0f

    const/4 v10, 0x0

    invoke-direct {p0, v5, v9, v8, v10}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 410
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 411
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/4 v7, 0x0

    const v8, 0x3f8ccccd    # 1.1f

    .line 412
    invoke-virtual {v5, v7, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/4 v7, 0x5

    .line 413
    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    invoke-direct {p0, p1, v9}, Lru/stalker/cop/ModsPage;->statsLine(Lru/stalker/cop/ModDownload$Mod;F)Landroid/view/View;

    move-result-object v5

    const/16 v7, 0x8

    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 415
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 416
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 417
    iget-object v7, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    const-string v8, "\u041f\u043e\u0434\u0440\u043e\u0431\u043d\u0435\u0435"

    const/high16 v9, 0x42200000    # 40.0f

    invoke-interface {v7, v8, v2, v9}, Lru/stalker/cop/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v7, 0x41600000    # 14.0f

    .line 418
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 419
    new-instance v7, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda39;

    invoke-direct {v7, p0, p1}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda39;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$Mod;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 420
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x43200000    # 160.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v8

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 421
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->stateLabel(Lru/stalker/cop/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_2

    .line 422
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->stateLabel(Lru/stalker/cop/ModDownload$Mod;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->stateColor(Lru/stalker/cop/ModDownload$Mod;)I

    move-result v7

    invoke-direct {p0, v2, v7}, Lru/stalker/cop/ModsPage;->chip(Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 423
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 424
    invoke-direct {p0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    iput v6, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 425
    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 426
    invoke-virtual {v5, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    const/16 v2, 0xa

    .line 428
    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x435c0000    # 220.0f

    .line 430
    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 431
    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/ModsPage$Aspect;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 433
    new-instance v1, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda40;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$Mod;)V

    invoke-virtual {v0, v1}, Lru/stalker/cop/ModsPage$Aspect;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private installBox(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;
    .locals 14

    .line 840
    iget-boolean v0, p1, Lru/stalker/cop/ModDownload$Mod;->manual:Z

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p2}, Lru/stalker/cop/ModsPage;->manualInstallBox(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 841
    :cond_0
    new-instance v13, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 842
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 843
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v2, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v3, -0xe0ebed

    const v4, -0xeaebf1

    filled-new-array {v3, v4}, [I

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 844
    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 845
    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v3

    const v4, 0x55e03930

    invoke-virtual {v1, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 846
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 847
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v3

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {v13, v3, v4, v1, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 849
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 850
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 851
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 852
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 853
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 854
    iget-object v5, p1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u00ab"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u00bb"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41800000    # 16.0f

    const v7, -0x131c38

    invoke-direct {p0, v5, v6, v7, v0}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 855
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v6, 0x41480000    # 12.5f

    const v7, -0xd9fa8

    .line 856
    const-string v8, ""

    invoke-direct {p0, v8, v6, v7, v0}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v7, 0x3

    .line 857
    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 858
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v7, v3, v9, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 859
    iget-object v2, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    const-string v4, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    const/high16 v7, 0x42280000    # 42.0f

    invoke-interface {v2, v4, v0, v7}, Lru/stalker/cop/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x41700000    # 15.0f

    .line 860
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 861
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x43300000    # 176.0f

    invoke-direct {p0, v10}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v10

    invoke-direct {v4, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0xa

    invoke-direct {p0, v4, v10}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 862
    iget-object v4, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    const-string v10, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-interface {v4, v10, v3, v7}, Lru/stalker/cop/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v7, 0x41580000    # 13.5f

    .line 863
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 864
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x43040000    # 132.0f

    invoke-direct {p0, v10}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v10

    invoke-direct {v7, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v9, 0x8

    invoke-direct {p0, v7, v9}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 865
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object v9, v4

    move-object v4, v5

    move-object v5, v6

    .line 867
    new-instance v6, Lru/stalker/cop/ModsPage$ProgressLine;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v1}, Lru/stalker/cop/ModsPage$ProgressLine;-><init>(Landroid/content/Context;)V

    .line 868
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40e00000    # 7.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v7

    const/4 v10, -0x1

    invoke-direct {v1, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41100000    # 9.0f

    .line 869
    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 870
    invoke-virtual {v13, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x41380000    # 11.5f

    const v7, -0x65697c

    .line 871
    invoke-direct {p0, v8, v1, v7, v3}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const/4 v1, 0x2

    .line 872
    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    const/4 v1, 0x5

    .line 873
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v13, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 875
    new-instance v10, Lru/stalker/cop/SettingsWidgets$SwitchView;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v10, v1}, Lru/stalker/cop/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 876
    const-string v1, "\u0418\u0433\u0440\u0430\u0442\u044c \u0441 \u043c\u043e\u0434\u043e\u043c"

    invoke-direct {p0, v1, v8, v10}, Lru/stalker/cop/ModsPage;->switchRow(Ljava/lang/String;Ljava/lang/String;Lru/stalker/cop/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v12

    .line 877
    move-object v1, v12

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    move-object v11, v0

    check-cast v11, Landroid/widget/TextView;

    const/16 v0, 0x9

    .line 878
    invoke-direct {p0, v0}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v13, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 880
    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda25;

    move-object v1, p0

    move-object v3, p1

    move-object v8, v2

    move-object/from16 v2, p2

    invoke-direct/range {v0 .. v12}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda25;-><init>(Lru/stalker/cop/ModsPage;Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/cop/ModsPage$ProgressLine;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/cop/SettingsWidgets$SwitchView;Landroid/widget/TextView;Landroid/view/View;)V

    .line 937
    iget-object v4, p0, Lru/stalker/cop/ModsPage;->refreshers:Ljava/util/List;

    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 938
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 940
    new-instance v4, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;

    invoke-direct {v4, p0, p1, v2, v10}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda26;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;Lru/stalker/cop/SettingsWidgets$SwitchView;)V

    invoke-virtual {v10, v4}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setListener(Lru/stalker/cop/SettingsWidgets$OnToggle;)V

    .line 954
    new-instance v4, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda27;

    invoke-direct {v4, p0, p1, v2, v0}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda27;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;Ljava/lang/Runnable;)V

    invoke-virtual {v8, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 965
    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda28;

    invoke-direct {v0, p0, p1, v2}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda28;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;)V

    invoke-virtual {v9, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v13
.end method

.method static synthetic lambda$fullscreen$19(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 741
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$fullscreen$21(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 772
    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$gallery$18(Landroid/view/GestureDetector;Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 717
    invoke-virtual {p0, p2}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0

    return p0
.end method

.method static synthetic lambda$manualInstallBox$24(Ljava/io/File;Landroid/widget/TextView;[Z[Ljava/lang/String;Landroid/widget/TextView;Lru/stalker/cop/SettingsWidgets$SwitchView;[ZLandroid/widget/TextView;)V
    .locals 2

    .line 805
    invoke-static {p0}, Lru/stalker/cop/CocFiles;->installed(Ljava/io/File;)Z

    move-result p0

    const/4 v0, 0x0

    .line 806
    aget-boolean v1, p2, v0

    if-eqz v1, :cond_0

    const-string p3, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0432\u0441\u0435 50 \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u0438 CRC32. \u042d\u0442\u043e \u043c\u043e\u0436\u0435\u0442 \u0437\u0430\u043d\u044f\u0442\u044c \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u043c\u0438\u043d\u0443\u0442\u2026"

    goto :goto_0

    .line 807
    :cond_0
    aget-object p3, p3, v0

    if-eqz p3, :cond_1

    goto :goto_0

    :cond_1
    if-eqz p0, :cond_2

    const-string p3, "\u0412\u0441\u0435 50 \u0430\u0440\u0445\u0438\u0432\u043e\u0432 \u043d\u0430\u0439\u0434\u0435\u043d\u044b. \u0414\u043b\u044f \u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0438 \u0441\u043e\u0434\u0435\u0440\u0436\u0438\u043c\u043e\u0433\u043e \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u0444\u0430\u0439\u043b\u044b\u00bb."

    goto :goto_0

    .line 808
    :cond_2
    const-string p3, "\u0424\u0430\u0439\u043b\u044b \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0443\u044e\u0442 \u0438\u043b\u0438 \u043d\u0435 \u0441\u043e\u043e\u0442\u0432\u0435\u0442\u0441\u0442\u0432\u0443\u044e\u0442 CoC 1.4.22. \u0412\u044b\u043f\u043e\u043b\u043d\u0438\u0442\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0443 \u043f\u043e \u0438\u043d\u0441\u0442\u0440\u0443\u043a\u0446\u0438\u0438."

    .line 806
    :goto_0
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 809
    aget-boolean p1, p2, v0

    const/4 p3, 0x1

    xor-int/2addr p1, p3

    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setEnabled(Z)V

    if-eqz p0, :cond_3

    .line 810
    aget-boolean p1, p2, v0

    if-nez p1, :cond_3

    aget-boolean p1, p6, v0

    if-nez p1, :cond_3

    move p1, p3

    goto :goto_1

    :cond_3
    move p1, v0

    :goto_1
    invoke-virtual {p5, p1}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setEnabled(Z)V

    if-eqz p0, :cond_4

    .line 811
    sget-boolean p1, Lru/stalker/cop/CocFiles;->chosen:Z

    if-eqz p1, :cond_4

    goto :goto_2

    :cond_4
    move p3, v0

    :goto_2
    invoke-virtual {p5, p3, v0}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setOn(ZZ)V

    if-nez p0, :cond_5

    .line 812
    const-string p0, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u043e \u043f\u043e\u0441\u043b\u0435 \u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u044f \u0444\u0430\u0439\u043b\u043e\u0432 \u043c\u043e\u0434\u0430"

    goto :goto_3

    :cond_5
    sget-boolean p0, Lru/stalker/cop/CocFiles;->chosen:Z

    if-eqz p0, :cond_6

    .line 813
    const-string p0, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 CoC, \u0441\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0438 \u043c\u0430\u0433\u0430\u0437\u0438\u043d"

    goto :goto_3

    :cond_6
    const-string p0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u043e\u0431\u044b\u0447\u043d\u044b\u0439 \u00ab\u0417\u043e\u0432 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb"

    .line 812
    :goto_3
    invoke-virtual {p7, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$partsList$37(Lru/stalker/cop/ModDownload$Mod;Ljava/util/List;)V
    .locals 3

    .line 1018
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    .line 1019
    iget-boolean v1, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    iget-object p0, p0, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v0, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    move p0, v2

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 1020
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/SettingsWidgets$SwitchView;

    xor-int/lit8 v1, p0, 0x1

    invoke-virtual {v0, v1}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setEnabled(Z)V

    goto :goto_1

    :cond_1
    return-void
.end method

.method static synthetic lambda$render$7(Landroid/view/View;I)V
    .locals 1

    const/4 v0, 0x0

    .line 294
    invoke-virtual {p0, v0, p1}, Landroid/view/View;->scrollTo(II)V

    return-void
.end method

.method static synthetic lambda$switchRow$42(Lru/stalker/cop/SettingsWidgets$SwitchView;Landroid/view/View;)V
    .locals 0

    .line 1335
    invoke-virtual {p0}, Lru/stalker/cop/SettingsWidgets$SwitchView;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lru/stalker/cop/SettingsWidgets$SwitchView;->performClick()Z

    :cond_0
    return-void
.end method

.method private load()V
    .locals 3

    const/4 v0, 0x1

    .line 212
    iput-boolean v0, p0, Lru/stalker/cop/ModsPage;->loading:Z

    const/4 v0, 0x0

    .line 213
    iput-object v0, p0, Lru/stalker/cop/ModsPage;->error:Ljava/lang/String;

    .line 214
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    .line 215
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->gameDirOrDefault()Ljava/io/File;

    move-result-object v0

    .line 216
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda34;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda34;-><init>(Lru/stalker/cop/ModsPage;Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadStats()V
    .locals 5

    .line 244
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->mods:Ljava/util/List;

    if-eqz v0, :cond_1

    .line 245
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 246
    :cond_0
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {v1}, Lru/stalker/cop/ModsPage$Host;->shopDir()Ljava/io/File;

    move-result-object v1

    .line 247
    iget-object v2, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {v2}, Lru/stalker/cop/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v2

    .line 248
    iget-object v3, p0, Lru/stalker/cop/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v4, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda35;

    invoke-direct {v4, p0, v1, v0, v2}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda35;-><init>(Lru/stalker/cop/ModsPage;Ljava/io/File;Ljava/util/List;Ljava/io/File;)V

    invoke-interface {v3, v4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private manualInstallBox(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;
    .locals 19

    move-object/from16 v1, p0

    move-object/from16 v7, p1

    .line 784
    const-string v0, "\u0420\u0423\u0427\u041d\u0410\u042f \u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0410 \u00b7 MODDB"

    invoke-direct {v1, v0}, Lru/stalker/cop/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v8

    .line 785
    const-string v0, "\u0421\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b \u0438 \u0444\u0438\u043d\u0430\u043b\u044c\u043d\u044b\u0439 \u043f\u0430\u0442\u0447 \u0441 \u0441\u0430\u0439\u0442\u0430 \u0430\u0432\u0442\u043e\u0440\u043e\u0432. \u041d\u0430 \u043d\u0430\u0448\u0435\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0435 \u0430\u0440\u0445\u0438\u0432\u043e\u0432 CoC \u043d\u0435\u0442."

    const/high16 v2, 0x41480000    # 12.5f

    const v3, -0x131c38

    const/4 v9, 0x0

    invoke-direct {v1, v0, v2, v3, v9}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v4, 0x7

    invoke-direct {v1, v4}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 786
    iget-object v0, v7, Lru/stalker/cop/ModDownload$Mod;->downloads:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/high16 v6, 0x42280000    # 42.0f

    if-eqz v5, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/ModDownload$DownloadLink;

    .line 787
    iget-object v10, v1, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    iget-object v11, v5, Lru/stalker/cop/ModDownload$DownloadLink;->title:Ljava/lang/String;

    invoke-interface {v10, v11, v9, v6}, Lru/stalker/cop/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v6

    .line 788
    new-instance v10, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda30;

    invoke-direct {v10, v1, v5}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda30;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$DownloadLink;)V

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v5, 0x6

    .line 789
    invoke-direct {v1, v5}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    :cond_0
    move v0, v9

    .line 791
    :goto_1
    iget-object v5, v7, Lru/stalker/cop/ModDownload$Mod;->installation:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ge v0, v5, :cond_1

    add-int/lit8 v5, v0, 0x1

    .line 792
    iget-object v10, v7, Lru/stalker/cop/ModDownload$Mod;->installation:Ljava/util/List;

    invoke-interface {v10, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ". "

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2, v3, v9}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {v1, v4}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v0, v5

    goto :goto_1

    .line 793
    :cond_1
    new-instance v0, Ljava/io/File;

    const-string v3, "coc/database"

    move-object/from16 v11, p2

    invoke-direct {v0, v11, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u041f\u0430\u043f\u043a\u0430: "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x41380000    # 11.5f

    const v5, -0x65697c

    invoke-direct {v1, v0, v3, v5, v9}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {v1, v4}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v0, -0xd9fa8

    .line 794
    const-string v10, ""

    const/4 v12, 0x1

    invoke-direct {v1, v10, v2, v0, v12}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v2, 0xa

    .line 795
    invoke-direct {v1, v2}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v8, v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 796
    iget-object v13, v1, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    const-string v14, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c \u0444\u0430\u0439\u043b\u044b"

    invoke-interface {v13, v14, v12, v6}, Lru/stalker/cop/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v15

    .line 797
    invoke-direct {v1, v4}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v8, v15, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 798
    new-array v13, v12, [Z

    aput-boolean v9, v13, v9

    new-array v4, v12, [Z

    aput-boolean v9, v4, v9

    const/4 v6, 0x0

    .line 799
    filled-new-array {v6}, [Ljava/lang/String;

    move-result-object v14

    .line 800
    new-instance v6, Lru/stalker/cop/SettingsWidgets$SwitchView;

    iget-object v2, v1, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v2}, Lru/stalker/cop/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 801
    const-string v2, "\u0418\u0433\u0440\u0430\u0442\u044c \u0441 \u043c\u043e\u0434\u043e\u043c"

    invoke-direct {v1, v2, v10, v6}, Lru/stalker/cop/ModsPage;->switchRow(Ljava/lang/String;Ljava/lang/String;Lru/stalker/cop/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v2

    .line 802
    move-object v10, v2

    check-cast v10, Landroid/widget/LinearLayout;

    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    check-cast v10, Landroid/widget/LinearLayout;

    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v10

    move-object/from16 v18, v10

    check-cast v18, Landroid/widget/TextView;

    const/16 v10, 0x9

    .line 803
    invoke-direct {v1, v10}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 804
    new-instance v10, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda31;

    move-object v12, v0

    move-object/from16 v17, v4

    move-object/from16 v16, v6

    invoke-direct/range {v10 .. v18}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda31;-><init>(Ljava/io/File;Landroid/widget/TextView;[Z[Ljava/lang/String;Landroid/widget/TextView;Lru/stalker/cop/SettingsWidgets$SwitchView;[ZLandroid/widget/TextView;)V

    move-object v6, v10

    move-object v2, v13

    .line 815
    iget-object v0, v1, Lru/stalker/cop/ModsPage;->refreshers:Ljava/util/List;

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 816
    invoke-interface {v6}, Ljava/lang/Runnable;->run()V

    .line 817
    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda32;

    move-object/from16 v4, p2

    move v12, v3

    move v11, v5

    move-object v3, v6

    move-object v6, v14

    move-object/from16 v5, v17

    const/16 v10, 0xa

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda32;-><init>(Lru/stalker/cop/ModsPage;[ZLjava/lang/Runnable;Ljava/io/File;[Z[Ljava/lang/String;)V

    move-object v6, v3

    invoke-virtual {v15, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 830
    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;

    move-object/from16 v1, p0

    move-object/from16 v5, v16

    move-object/from16 v3, v17

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda33;-><init>(Lru/stalker/cop/ModsPage;[Z[ZLjava/io/File;Lru/stalker/cop/SettingsWidgets$SwitchView;Ljava/lang/Runnable;)V

    invoke-virtual {v5, v0}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setListener(Lru/stalker/cop/SettingsWidgets$OnToggle;)V

    .line 835
    iget-object v0, v7, Lru/stalker/cop/ModDownload$Mod;->verification:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, v7, Lru/stalker/cop/ModDownload$Mod;->verification:Ljava/lang/String;

    invoke-direct {v1, v0, v12, v11, v9}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {v1, v10}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v8, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_2
    return-object v8
.end method

.method private markNav()V
    .locals 4

    .line 299
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 300
    :goto_1
    iget-object v3, p0, Lru/stalker/cop/ModsPage;->navShop:Landroid/widget/TextView;

    invoke-direct {p0, v3, v0}, Lru/stalker/cop/ModsPage;->styleNav(Landroid/widget/TextView;Z)V

    .line 301
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->navInstalled:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    if-nez v3, :cond_2

    iget-boolean v3, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-eqz v3, :cond_2

    move v1, v2

    :cond_2
    invoke-direct {p0, v0, v1}, Lru/stalker/cop/ModsPage;->styleNav(Landroid/widget/TextView;Z)V

    return-void
.end method

.method private static mb(J)Ljava/lang/String;
    .locals 2

    const-wide/32 v0, 0x3b9aca00

    cmp-long v0, p0, v0

    if-ltz v0, :cond_0

    .line 1490
    invoke-static {p0, p1}, Lru/stalker/cop/ModDownload;->gb(J)Ljava/lang/String;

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

    .line 1491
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

    .line 1492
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

    .line 1301
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    const v1, -0x171b28

    const/4 v2, 0x0

    const/high16 v3, 0x41580000    # 13.5f

    .line 1302
    invoke-direct {p0, p1, v3, v1, v2}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    .line 1303
    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1304
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p2, :cond_0

    .line 1306
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    const/4 v1, 0x1

    const/high16 v2, 0x42200000    # 40.0f

    invoke-interface {p1, p2, v1, v2}, Lru/stalker/cop/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    const/high16 p2, 0x41600000    # 14.0f

    .line 1307
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1308
    new-instance p2, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda6;

    invoke-direct {p2, p0}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda6;-><init>(Lru/stalker/cop/ModsPage;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1309
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x435c0000    # 220.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {p2, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1310
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    iput v1, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1311
    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-object v0
.end method

.method private mlp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1528
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 1529
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private myRatingBox(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;
    .locals 7

    .line 1068
    const-string v0, "\u0412\u0410\u0428\u0410 \u041e\u0426\u0415\u041d\u041a\u0410"

    invoke-direct {p0, v0}, Lru/stalker/cop/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1069
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->stats:Ljava/util/Map;

    iget-object v2, p1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/ModApi$Stat;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 1070
    :cond_0
    iget-object v2, p1, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p2, v2}, Lru/stalker/cop/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ModDownload$Installed;

    move-result-object p2

    .line 1071
    :goto_0
    new-instance v2, Lru/stalker/cop/ModsPage$Stars;

    iget-object v3, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    const/4 v4, 0x0

    if-eqz p2, :cond_1

    iget-boolean v5, p0, Lru/stalker/cop/ModsPage;->rating:Z

    if-nez v5, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    move v5, v4

    :goto_1
    invoke-direct {v2, v3, v5}, Lru/stalker/cop/ModsPage$Stars;-><init>(Landroid/content/Context;Z)V

    if-nez v1, :cond_2

    const/4 v3, 0x0

    goto :goto_2

    .line 1072
    :cond_2
    iget v3, v1, Lru/stalker/cop/ModApi$Stat;->mine:I

    int-to-float v3, v3

    :goto_2
    invoke-virtual {v2, v3}, Lru/stalker/cop/ModsPage$Stars;->set(F)V

    .line 1073
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x433e0000    # 190.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    const/high16 v6, 0x42080000    # 34.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v5, 0x6

    invoke-direct {p0, v3, v5}, Lru/stalker/cop/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p2, :cond_3

    .line 1074
    const-string v1, "\u041e\u0446\u0435\u043d\u0438\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u043f\u043e\u0441\u043b\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438 \u043c\u043e\u0434\u0430"

    goto :goto_3

    .line 1075
    :cond_3
    iget-boolean v3, p0, Lru/stalker/cop/ModsPage;->rating:Z

    if-eqz v3, :cond_4

    const-string v1, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u2026"

    goto :goto_3

    :cond_4
    if-eqz v1, :cond_5

    .line 1076
    iget v1, v1, Lru/stalker/cop/ModApi$Stat;->mine:I

    if-lez v1, :cond_5

    const-string v1, "\u0421\u043f\u0430\u0441\u0438\u0431\u043e! \u041c\u043e\u0436\u043d\u043e \u043f\u043e\u043c\u0435\u043d\u044f\u0442\u044c \u2014 \u043a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u0434\u0440\u0443\u0433\u043e\u0439 \u0437\u0432\u0435\u0437\u0434\u044b"

    goto :goto_3

    .line 1077
    :cond_5
    const-string v1, "\u041a\u043e\u0441\u043d\u0438\u0442\u0435\u0441\u044c \u0437\u0432\u0435\u0437\u0434\u044b \u2014 \u043e\u0446\u0435\u043d\u043a\u0430 \u0443\u0439\u0434\u0451\u0442 \u043d\u0430 \u0441\u0430\u0439\u0442"

    :goto_3
    const/high16 v3, 0x41380000    # 11.5f

    const v5, -0x65697c

    .line 1074
    invoke-direct {p0, v1, v3, v5, v4}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v3, 0x5

    .line 1078
    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1079
    new-instance v3, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0, v1, p2, p1}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda5;-><init>(Lru/stalker/cop/ModsPage;Landroid/widget/TextView;Lru/stalker/cop/ModDownload$Installed;Lru/stalker/cop/ModDownload$Mod;)V

    iput-object v3, v2, Lru/stalker/cop/ModsPage$Stars;->listener:Lru/stalker/cop/ModsPage$Stars$OnRate;

    return-object v0
.end method

.method private navItem(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const v0, -0x171b28

    const/4 v1, 0x1

    const/high16 v2, 0x41680000    # 14.5f

    .line 1266
    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x10

    .line 1267
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x41800000    # 16.0f

    .line 1268
    invoke-direct {p0, v0}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v0

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private openCatalog(Z)V
    .locals 0

    .line 183
    iput-boolean p1, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    const/4 p1, 0x0

    .line 184
    iput-object p1, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    .line 185
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    return-void
.end method

.method private openMod(Lru/stalker/cop/ModDownload$Mod;)V
    .locals 0

    .line 189
    iput-object p1, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    const/4 p1, 0x0

    .line 190
    iput p1, p0, Lru/stalker/cop/ModsPage;->shot:I

    .line 191
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    return-void
.end method

.method private ownModsNote()Landroid/widget/TextView;
    .locals 4

    const v0, -0x65697c

    const/4 v1, 0x0

    .line 381
    const-string v2, "\u0421\u0432\u043e\u0438 \u043c\u043e\u0434\u044b \u043c\u043e\u0436\u043d\u043e \u043a\u043b\u0430\u0441\u0442\u044c \u0432\u0440\u0443\u0447\u043d\u0443\u044e \u0432 \u043f\u0430\u043f\u043a\u0443 openxray/gamedata \u0432\u043d\u0443\u0442\u0440\u0438 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b: \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u043f\u0440\u0438\u043b\u043e\u0436\u0435\u043d\u0438\u044f \u0438\u0445 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u0441\u0442\u0438\u0440\u0430\u0435\u0442. \u0421\u043e\u0445\u0440\u0430\u043d\u044f\u0442\u044c \u043f\u0430\u043f\u043a\u0443 \u043f\u0435\u0440\u0435\u0434 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435\u043c \u0438 \u0437\u0430\u043b\u0438\u0432\u0430\u0442\u044c \u0435\u0451 \u043e\u0431\u0440\u0430\u0442\u043d\u043e \u043d\u0435 \u043d\u0443\u0436\u043d\u043e \u2014 \u0442\u0430\u043a \u0432\u0435\u0440\u043d\u0443\u0442\u0441\u044f \u0441\u0442\u0430\u0440\u044b\u0435 \u0444\u0430\u0439\u043b\u044b \u0434\u0432\u0438\u0436\u043a\u0430."

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {p0, v2, v3, v0, v1}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    .line 384
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    return-object v0
.end method

.method private partsList(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;)Landroid/view/View;
    .locals 19

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 990
    iget-object v3, v1, Lru/stalker/cop/ModDownload$Mod;->parts:Ljava/util/List;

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

    check-cast v6, Lru/stalker/cop/ModDownload$Part;

    iget-boolean v6, v6, Lru/stalker/cop/ModDownload$Part;->required:Z

    if-nez v6, :cond_0

    move v5, v7

    goto :goto_0

    :cond_1
    if-nez v5, :cond_2

    const/4 v1, 0x0

    return-object v1

    .line 992
    :cond_2
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 993
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 994
    iget-object v5, v1, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v2, v5}, Lru/stalker/cop/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ModDownload$Installed;

    move-result-object v5

    invoke-direct {v0, v1, v5}, Lru/stalker/cop/ModsPage;->chosenParts(Lru/stalker/cop/ModDownload$Mod;Lru/stalker/cop/ModDownload$Installed;)Ljava/util/Set;

    move-result-object v5

    .line 995
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 997
    iget-object v8, v1, Lru/stalker/cop/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    move v9, v7

    :goto_1
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_7

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/cop/ModDownload$Part;

    .line 998
    iget-boolean v11, v10, Lru/stalker/cop/ModDownload$Part;->required:Z

    if-eqz v11, :cond_3

    goto :goto_1

    .line 1000
    :cond_3
    iget-object v11, v10, Lru/stalker/cop/ModDownload$Part;->files:Ljava/util/List;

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

    check-cast v12, Lru/stalker/cop/ModDownload$FileEntry;

    iget-wide v12, v12, Lru/stalker/cop/ModDownload$FileEntry;->gz:J

    add-long/2addr v14, v12

    goto :goto_2

    :cond_4
    const-wide/16 v17, 0x0

    .line 1001
    new-instance v11, Lru/stalker/cop/SettingsWidgets$SwitchView;

    iget-object v12, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v11, v12}, Lru/stalker/cop/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 1002
    iget-object v12, v10, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    invoke-interface {v5, v12}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    invoke-virtual {v11, v12, v4}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 1003
    iget-object v12, v10, Lru/stalker/cop/ModDownload$Part;->id:Ljava/lang/String;

    .line 1004
    new-instance v13, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda10;

    invoke-direct {v13, v0, v1, v2, v12}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setListener(Lru/stalker/cop/SettingsWidgets$OnToggle;)V

    .line 1010
    invoke-interface {v6, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1011
    iget-object v12, v10, Lru/stalker/cop/ModDownload$Part;->title:Ljava/lang/String;

    iget-object v10, v10, Lru/stalker/cop/ModDownload$Part;->about:Ljava/lang/String;

    invoke-direct {v0, v12, v10, v11}, Lru/stalker/cop/ModsPage;->switchRow(Ljava/lang/String;Ljava/lang/String;Lru/stalker/cop/SettingsWidgets$SwitchView;)Landroid/view/View;

    move-result-object v10

    cmp-long v11, v14, v17

    if-lez v11, :cond_5

    .line 1012
    invoke-static {v14, v15}, Lru/stalker/cop/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v11

    goto :goto_3

    :cond_5
    const-string v11, ""

    :goto_3
    const/high16 v12, 0x41300000    # 11.0f

    const v13, -0x65697c

    invoke-direct {v0, v11, v12, v13, v7}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 1013
    move-object v12, v10

    check-cast v12, Landroid/widget/LinearLayout;

    invoke-direct {v0}, Lru/stalker/cop/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    const/4 v14, 0x6

    invoke-direct {v0, v13, v14}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v12, v11, v7, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    if-eqz v9, :cond_6

    move v9, v4

    goto :goto_4

    :cond_6
    const/4 v9, 0x5

    .line 1014
    :goto_4
    invoke-direct {v0, v9}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v3, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v9, v4

    goto/16 :goto_1

    .line 1017
    :cond_7
    iget-object v2, v0, Lru/stalker/cop/ModsPage;->refreshers:Ljava/util/List;

    new-instance v4, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda11;

    invoke-direct {v4, v1, v6}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda11;-><init>(Lru/stalker/cop/ModDownload$Mod;Ljava/util/List;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v3
.end method

.method private px(F)I
    .locals 1

    .line 1534
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/cop/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private render()V
    .locals 4

    .line 282
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    if-eqz v0, :cond_0

    iget-object v0, v0, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mod:"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    iget-boolean v0, p0, Lru/stalker/cop/ModsPage;->installedOnly:Z

    if-eqz v0, :cond_1

    const-string v0, "installed"

    goto :goto_0

    :cond_1
    const-string v0, "shop"

    .line 284
    :goto_0
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v1

    const/4 v2, 0x0

    if-lez v1, :cond_2

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    .line 285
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

    .line 286
    :cond_3
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->refreshers:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 287
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 288
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->markNav()V

    .line 289
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    if-eqz v1, :cond_4

    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->detail(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;

    move-result-object v1

    goto :goto_2

    :cond_4
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->catalog()Landroid/view/View;

    move-result-object v1

    .line 290
    :goto_2
    invoke-virtual {v1, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 291
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->screen:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    if-lez v2, :cond_5

    .line 294
    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda21;

    invoke-direct {v0, v1, v2}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda21;-><init>(Landroid/view/View;I)V

    invoke-virtual {v1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_5
    return-void
.end method

.method private static reviewColor(Lru/stalker/cop/ModApi$Stat;)I
    .locals 4

    if-eqz p0, :cond_3

    .line 1168
    iget v0, p0, Lru/stalker/cop/ModApi$Stat;->votes:I

    if-nez v0, :cond_0

    goto :goto_0

    .line 1169
    :cond_0
    iget-wide v0, p0, Lru/stalker/cop/ModApi$Stat;->rating:D

    const-wide v2, 0x400e666666666666L    # 3.8

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_1

    const p0, -0x7034a6

    return p0

    :cond_1
    iget-wide v0, p0, Lru/stalker/cop/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    cmpl-double p0, v0, v2

    if-ltz p0, :cond_2

    const p0, -0xd9fa8

    return p0

    :cond_2
    const p0, -0x2798b6

    return p0

    :cond_3
    :goto_0
    const p0, -0x65697c

    return p0
.end method

.method private static reviewWord(Lru/stalker/cop/ModApi$Stat;)Ljava/lang/String;
    .locals 4

    if-nez p0, :cond_0

    .line 1160
    const-string p0, "\u2014"

    return-object p0

    .line 1161
    :cond_0
    iget v0, p0, Lru/stalker/cop/ModApi$Stat;->votes:I

    if-nez v0, :cond_1

    const-string p0, "\u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u043e\u0446\u0435\u043d\u043e\u043a"

    return-object p0

    .line 1162
    :cond_1
    iget-wide v0, p0, Lru/stalker/cop/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4012000000000000L    # 4.5

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_2

    const-string v0, "\u041e\u0447\u0435\u043d\u044c \u043f\u043e\u043b\u043e\u0436\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    goto :goto_0

    :cond_2
    iget-wide v0, p0, Lru/stalker/cop/ModApi$Stat;->rating:D

    const-wide v2, 0x400e666666666666L    # 3.8

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_3

    const-string v0, "\u041f\u043e\u043b\u043e\u0436\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    goto :goto_0

    .line 1163
    :cond_3
    iget-wide v0, p0, Lru/stalker/cop/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4008000000000000L    # 3.0

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_4

    const-string v0, "\u0421\u043c\u0435\u0448\u0430\u043d\u043d\u044b\u0435"

    goto :goto_0

    :cond_4
    iget-wide v0, p0, Lru/stalker/cop/ModApi$Stat;->rating:D

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    cmpl-double v0, v0, v2

    if-ltz v0, :cond_5

    const-string v0, "\u041e\u0442\u0440\u0438\u0446\u0430\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    goto :goto_0

    :cond_5
    const-string v0, "\u041e\u0447\u0435\u043d\u044c \u043e\u0442\u0440\u0438\u0446\u0430\u0442\u0435\u043b\u044c\u043d\u044b\u0435"

    .line 1164
    :goto_0
    sget-object v1, Lru/stalker/cop/ModsPage;->RU:Ljava/util/Locale;

    iget-wide v2, p0, Lru/stalker/cop/ModApi$Stat;->rating:D

    invoke-static {v2, v3}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v2

    filled-new-array {v2}, [Ljava/lang/Object;

    move-result-object v2

    const-string v3, "%.1f"

    invoke-static {v1, v3, v2}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget p0, p0, Lru/stalker/cop/ModApi$Stat;->votes:I

    invoke-static {p0}, Lru/stalker/cop/ModsPage;->count(I)Ljava/lang/String;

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

.method private reviewsBox(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    .line 1027
    const-string v1, "\u041e\u0426\u0415\u041d\u041a\u0418 \u0418\u0413\u0420\u041e\u041a\u041e\u0412"

    invoke-direct {v0, v1}, Lru/stalker/cop/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1028
    iget-object v2, v0, Lru/stalker/cop/ModsPage;->stats:Ljava/util/Map;

    move-object/from16 v3, p1

    iget-object v3, v3, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ModApi$Stat;

    .line 1029
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    .line 1030
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz v2, :cond_1

    .line 1031
    iget v5, v2, Lru/stalker/cop/ModApi$Stat;->votes:I

    if-nez v5, :cond_0

    goto :goto_0

    :cond_0
    sget-object v5, Lru/stalker/cop/ModsPage;->RU:Ljava/util/Locale;

    iget-wide v6, v2, Lru/stalker/cop/ModApi$Stat;->rating:D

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

    invoke-direct {v0, v5, v7, v6, v8}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1032
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1033
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1034
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1035
    new-instance v6, Lru/stalker/cop/ModsPage$Stars;

    iget-object v9, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    const/4 v10, 0x0

    invoke-direct {v6, v9, v10}, Lru/stalker/cop/ModsPage$Stars;-><init>(Landroid/content/Context;Z)V

    const/4 v9, 0x0

    if-nez v2, :cond_2

    move v11, v9

    goto :goto_2

    .line 1036
    :cond_2
    iget-wide v11, v2, Lru/stalker/cop/ModApi$Stat;->rating:D

    double-to-float v11, v11

    :goto_2
    invoke-virtual {v6, v11}, Lru/stalker/cop/ModsPage$Stars;->set(F)V

    .line 1037
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42b40000    # 90.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v12

    const/high16 v13, 0x41800000    # 16.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v2, :cond_3

    .line 1038
    const-string v6, "\u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0430\u0439\u0442\u043e\u043c"

    goto :goto_3

    :cond_3
    iget v6, v2, Lru/stalker/cop/ModApi$Stat;->votes:I

    if-nez v6, :cond_4

    const-string v6, "\u043e\u0446\u0435\u043d\u043e\u043a \u043f\u043e\u043a\u0430 \u043d\u0435\u0442 \u2014 \u0431\u0443\u0434\u044c\u0442\u0435 \u043f\u0435\u0440\u0432\u044b\u043c"

    goto :goto_3

    .line 1039
    :cond_4
    iget v6, v2, Lru/stalker/cop/ModApi$Stat;->votes:I

    invoke-static {v6}, Lru/stalker/cop/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v6

    iget v11, v2, Lru/stalker/cop/ModApi$Stat;->votes:I

    int-to-long v11, v11

    const-string v13, "\u043e\u0446\u0435\u043d\u043a\u0438"

    const-string v14, "\u043e\u0446\u0435\u043d\u043e\u043a"

    const-string v15, "\u043e\u0446\u0435\u043d\u043a\u0430"

    invoke-static {v11, v12, v15, v13, v14}, Lru/stalker/cop/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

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

    .line 1038
    invoke-direct {v0, v6, v11, v12, v10}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/4 v13, 0x2

    .line 1040
    invoke-direct {v0, v13}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v5, v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1041
    invoke-direct {v0}, Lru/stalker/cop/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    const/16 v13, 0xa

    invoke-direct {v0, v6, v13}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, 0x5

    .line 1042
    invoke-direct {v0, v5}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v2, :cond_7

    .line 1045
    iget-object v3, v2, Lru/stalker/cop/ModApi$Stat;->dist:[I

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

    .line 1047
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v14, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1048
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    add-int/lit8 v14, v5, 0x1

    .line 1049
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " \u2605"

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    invoke-direct {v0, v14, v11, v12, v8}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v14

    const/high16 v15, 0x41d00000    # 26.0f

    .line 1050
    invoke-direct {v0, v15}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v15

    invoke-virtual {v14, v15}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1051
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1052
    new-instance v14, Lru/stalker/cop/ModsPage$ProgressLine;

    iget-object v15, v0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v14, v15}, Lru/stalker/cop/ModsPage$ProgressLine;-><init>(Landroid/content/Context;)V

    const v15, -0xd4ac6

    .line 1053
    iput v15, v14, Lru/stalker/cop/ModsPage$ProgressLine;->color:I

    .line 1054
    iget-object v15, v2, Lru/stalker/cop/ModApi$Stat;->dist:[I

    aget v15, v15, v5

    if-nez v15, :cond_6

    move v4, v9

    goto :goto_6

    :cond_6
    iget-object v15, v2, Lru/stalker/cop/ModApi$Stat;->dist:[I

    aget v15, v15, v5

    int-to-float v15, v15

    int-to-float v4, v13

    div-float/2addr v15, v4

    const v4, 0x3ca3d70a    # 0.02f

    invoke-static {v4, v15}, Ljava/lang/Math;->max(FF)F

    move-result v4

    :goto_6
    invoke-virtual {v14, v4}, Lru/stalker/cop/ModsPage$ProgressLine;->set(F)V

    .line 1055
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-direct {v0, v15}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v15

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v10, v15, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v8, 0x6

    invoke-direct {v0, v4, v8}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v14, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1056
    iget-object v4, v2, Lru/stalker/cop/ModApi$Stat;->dist:[I

    aget v4, v4, v5

    invoke-static {v4}, Lru/stalker/cop/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v11, v12, v10}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1057
    invoke-direct {v0, v7}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v14

    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setMinWidth(I)V

    const v14, 0x800005

    .line 1058
    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1059
    invoke-direct {v0}, Lru/stalker/cop/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-direct {v0, v14, v8}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v6, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1060
    invoke-direct {v0, v3}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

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

    .line 1352
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1353
    invoke-direct {p0, p2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1354
    invoke-virtual {v0, p3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1355
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 p2, 0x1

    .line 1356
    invoke-virtual {p1, p2}, Landroid/view/View;->setClipToOutline(Z)V

    return-void
.end method

.method private section(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const v0, -0x1fc6d0

    const/4 v1, 0x1

    const/high16 v2, 0x41300000    # 11.0f

    .line 1260
    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3e4ccccd    # 0.2f

    .line 1261
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    return-object p1
.end method

.method private soonCard()Landroid/view/View;
    .locals 8

    .line 471
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 472
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    .line 473
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 474
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v4, 0x41000000    # 8.0f

    .line 475
    invoke-direct {p0, v4}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v4, 0x14e03930

    .line 476
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 477
    invoke-direct {p0, v4}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40a00000    # 5.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    int-to-float v6, v6

    const v7, 0x40e03930

    invoke-virtual {v3, v4, v7, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 478
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 479
    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v4, v5, v6, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 480
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v4, 0x7f010439

    .line 481
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageResource(I)V

    const v4, 0x3f0ccccd    # 0.55f

    .line 482
    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 483
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x41700000    # 15.0f

    const v4, -0x131c38

    .line 484
    const-string v5, "\u0421\u043a\u043e\u0440\u043e \u043d\u043e\u0432\u044b\u0435 \u043c\u043e\u0434\u044b"

    invoke-direct {p0, v5, v3, v4, v1}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 485
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/16 v3, 0x8

    .line 486
    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v1, -0x65697c

    const/4 v3, 0x0

    .line 487
    const-string v4, "\u041e\u043d\u0438 \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c \u2014 \u0441 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u043e\u0439 \u0432 \u043e\u0434\u043d\u043e \u043a\u0430\u0441\u0430\u043d\u0438\u0435"

    const/high16 v5, 0x41380000    # 11.5f

    invoke-direct {p0, v4, v5, v1, v3}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 488
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v2, 0x3

    .line 489
    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private stateColor(Lru/stalker/cop/ModDownload$Mod;)I
    .locals 1

    .line 1132
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->stateLabel(Lru/stalker/cop/ModDownload$Mod;)Ljava/lang/String;

    move-result-object p1

    .line 1133
    const-string v0, "\u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041b\u0415\u041d"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const p1, -0x1fc6d0

    return p1

    :cond_0
    const p1, -0xd9fa8

    return p1
.end method

.method private stateLabel(Lru/stalker/cop/ModDownload$Mod;)Ljava/lang/String;
    .locals 2

    .line 1123
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    .line 1124
    iget-boolean v1, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v1, :cond_0

    iget-object v1, p1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v0, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p1, "\u041a\u0410\u0427\u0410\u0415\u0422\u0421\u042f"

    return-object p1

    .line 1125
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/cop/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/cop/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    iget-object v1, p1, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v0, v1}, Lru/stalker/cop/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ModDownload$Installed;

    move-result-object v0

    :goto_0
    if-nez v0, :cond_2

    .line 1126
    const-string p1, ""

    return-object p1

    .line 1127
    :cond_2
    iget-boolean v1, v0, Lru/stalker/cop/ModDownload$Installed;->manual:Z

    if-nez v1, :cond_3

    iget-object p1, p1, Lru/stalker/cop/ModDownload$Mod;->version:Ljava/lang/String;

    iget-object v0, v0, Lru/stalker/cop/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "\u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u0415"

    return-object p1

    .line 1128
    :cond_3
    const-string p1, "\u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041b\u0415\u041d"

    return-object p1
.end method

.method private statsLine(Lru/stalker/cop/ModDownload$Mod;F)Landroid/view/View;
    .locals 11

    .line 1138
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 1139
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1140
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->stats:Ljava/util/Map;

    iget-object p1, p1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cop/ModApi$Stat;

    .line 1141
    new-instance v1, Lru/stalker/cop/ModsPage$Stars;

    iget-object v2, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, Lru/stalker/cop/ModsPage$Stars;-><init>(Landroid/content/Context;Z)V

    if-nez p1, :cond_0

    const/4 v2, 0x0

    goto :goto_0

    .line 1142
    :cond_0
    iget-wide v4, p1, Lru/stalker/cop/ModApi$Stat;->rating:D

    double-to-float v2, v4

    :goto_0
    invoke-virtual {v1, v2}, Lru/stalker/cop/ModsPage$Stars;->set(F)V

    .line 1143
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x40b33333    # 5.6f

    mul-float/2addr v4, p2

    invoke-direct {p0, v4}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    const v5, 0x3f8ccccd    # 1.1f

    mul-float/2addr v5, p2

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    invoke-direct {v2, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez p1, :cond_1

    .line 1145
    const-string p1, "\u043e\u0446\u0435\u043d\u043a\u0438 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u044e\u0442\u0441\u044f"

    goto :goto_2

    .line 1147
    :cond_1
    iget v1, p1, Lru/stalker/cop/ModApi$Stat;->votes:I

    const-string v2, " "

    const-string v4, " \u00b7 "

    if-lez v1, :cond_2

    .line 1148
    sget-object v1, Lru/stalker/cop/ModsPage;->RU:Ljava/util/Locale;

    iget-wide v5, p1, Lru/stalker/cop/ModApi$Stat;->rating:D

    .line 1147
    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%.1f"

    invoke-static {v1, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    iget v5, p1, Lru/stalker/cop/ModApi$Stat;->votes:I

    invoke-static {v5}, Lru/stalker/cop/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v5

    iget v6, p1, Lru/stalker/cop/ModApi$Stat;->votes:I

    int-to-long v6, v6

    const-string v8, "\u043e\u0446\u0435\u043d\u043a\u0438"

    const-string v9, "\u043e\u0446\u0435\u043d\u043e\u043a"

    .line 1148
    const-string v10, "\u043e\u0446\u0435\u043d\u043a\u0430"

    invoke-static {v6, v7, v10, v8, v9}, Lru/stalker/cop/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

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
    iget v5, p1, Lru/stalker/cop/ModApi$Stat;->downloads:I

    .line 1149
    invoke-static {v5}, Lru/stalker/cop/ModsPage;->count(I)Ljava/lang/String;

    move-result-object v5

    iget p1, p1, Lru/stalker/cop/ModApi$Stat;->downloads:I

    int-to-long v6, p1

    const-string p1, "\u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f"

    const-string v8, "\u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0439"

    const-string v9, "\u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435"

    invoke-static {v6, v7, v9, p1, v8}, Lru/stalker/cop/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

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

    .line 1151
    invoke-direct {p0, p1, p2, v2, v4}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 1152
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1153
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1154
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {p2, v3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v1, 0x6

    invoke-direct {p0, p2, v1}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private styleNav(Landroid/widget/TextView;Z)V
    .locals 6

    .line 1273
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    .line 1274
    new-array v3, v3, [I

    if-eqz p2, :cond_0

    const v5, 0x40e03930

    aput v5, v3, v4

    const v4, 0xe03930

    aput v4, v3, v2

    goto :goto_0

    :cond_0
    aput v4, v3, v4

    aput v4, v3, v2

    :goto_0
    invoke-direct {v0, v1, v3}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1275
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz p2, :cond_1

    const v0, -0xd9fa8

    goto :goto_1

    :cond_1
    const v0, -0x171b28

    .line 1276
    :goto_1
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    .line 1277
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->barDrawable()Landroid/graphics/drawable/GradientDrawable;

    move-result-object p2

    goto :goto_2

    :cond_2
    move-object p2, v0

    :goto_2
    invoke-virtual {p1, p2, v0, v0, v0}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x41200000    # 10.0f

    .line 1278
    invoke-direct {p0, p2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    return-void
.end method

.method private switchRow(Ljava/lang/String;Ljava/lang/String;Lru/stalker/cop/SettingsWidgets$SwitchView;)Landroid/view/View;
    .locals 7

    .line 1317
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1318
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1319
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1320
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 1321
    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x33000000

    .line 1322
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 1323
    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    const v5, 0x33e03930

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1324
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1325
    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v2

    invoke-direct {p0, v5}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {v0, v4, v6, v2, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1326
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1327
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41600000    # 14.0f

    const v6, -0x131c38

    .line 1328
    invoke-direct {p0, p1, v5, v6, v4}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41300000    # 11.0f

    const v5, -0x65697c

    .line 1329
    invoke-direct {p0, p2, p1, v5, v1}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    .line 1330
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1331
    invoke-direct {p0, p2}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v2, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1332
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, v1, p2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1333
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    const/16 p2, 0x8

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, p3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1334
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1335
    new-instance p1, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda37;

    invoke-direct {p1, p3}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda37;-><init>(Lru/stalker/cop/SettingsWidgets$SwitchView;)V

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

    .line 1194
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1195
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1196
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1197
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1199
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

    .line 1201
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1202
    invoke-direct {p0, v7}, Lru/stalker/cop/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v4, v3

    :cond_0
    const/high16 v6, 0x41280000    # 10.5f

    const v8, -0x171b28

    .line 1205
    invoke-direct {p0, v5, v6, v8, v1}, Lru/stalker/cop/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1206
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v8, 0x40800000    # 4.0f

    .line 1207
    invoke-direct {p0, v8}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v8, 0x26ffffff

    .line 1208
    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1209
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x40e00000    # 7.0f

    .line 1210
    invoke-direct {p0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v8

    const/high16 v9, 0x40400000    # 3.0f

    invoke-direct {p0, v9}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v10

    invoke-direct {p0, v6}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v6

    invoke-direct {p0, v9}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v9

    invoke-virtual {v5, v8, v10, v6, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1211
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-direct {p0, v6, v7}, Lru/stalker/cop/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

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

    .line 1504
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1505
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1506
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1507
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 1508
    sget-object p1, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/cop/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 1509
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private tile()Landroid/widget/LinearLayout;
    .locals 5

    .line 1496
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1497
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1498
    new-instance v1, Lru/stalker/cop/SettingsWidgets$TileBg;

    iget-object v2, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/cop/SettingsWidgets$TileBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 1499
    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41100000    # 9.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v1

    invoke-direct {p0, v3}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    int-to-float p2, p2

    .line 1518
    invoke-direct {p0, p2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    return-object p1
.end method

.method private withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 0

    int-to-float p2, p2

    .line 1523
    invoke-direct {p0, p2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object p1
.end method

.method private wrap()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 1514
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method


# virtual methods
.method back()Z
    .locals 1

    .line 176
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    const/4 v0, 0x0

    .line 177
    iput-object v0, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    .line 178
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$card$11$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 466
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->openMod(Lru/stalker/cop/ModDownload$Mod;)V

    return-void
.end method

.method synthetic lambda$catalog$8$ru-stalker-cop-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 326
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/cop/ModsPage$Host;->pickZip()V

    return-void
.end method

.method synthetic lambda$detail$12$ru-stalker-cop-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 506
    invoke-virtual {p0}, Lru/stalker/cop/ModsPage;->back()Z

    return-void
.end method

.method synthetic lambda$detail$13$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 604
    iget-object p2, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    iget-object p1, p1, Lru/stalker/cop/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    invoke-interface {p2, p1}, Lru/stalker/cop/ModsPage$Host;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$fullscreen$20$ru-stalker-cop-ModsPage([ILjava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;)V
    .locals 5

    .line 0
    const/4 v0, 0x0

    .line 744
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

    .line 745
    invoke-interface {p2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/ModDownload$Shot;

    .line 746
    iget-object v2, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    iget-object v3, v1, Lru/stalker/cop/ModDownload$Shot;->url:Ljava/lang/String;

    const/16 v4, 0x640

    invoke-static {v2, v3, p3, v4}, Lru/stalker/cop/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    .line 747
    iget-object p3, v1, Lru/stalker/cop/ModDownload$Shot;->caption:Ljava/lang/String;

    const-string v2, ""

    if-nez p3, :cond_0

    move-object p3, v2

    goto :goto_0

    :cond_0
    iget-object p3, v1, Lru/stalker/cop/ModDownload$Shot;->caption:Ljava/lang/String;

    :goto_0
    aget p1, p1, v0

    add-int/lit8 p1, p1, 0x1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    .line 748
    iget-boolean v0, v1, Lru/stalker/cop/ModDownload$Shot;->art:Z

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

    .line 747
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$fullscreen$22$ru-stalker-cop-ModsPage([ILandroid/content/DialogInterface;)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 775
    aget p1, p1, p2

    iput p1, p0, Lru/stalker/cop/ModsPage;->shot:I

    .line 776
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    :cond_0
    return-void
.end method

.method synthetic lambda$gallery$14$ru-stalker-cop-ModsPage(Ljava/util/List;Landroid/widget/ImageView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 4

    .line 664
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 665
    :cond_0
    iget v0, p0, Lru/stalker/cop/ModsPage;->shot:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    add-int/2addr v0, v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    rem-int/2addr v0, v1

    iput v0, p0, Lru/stalker/cop/ModsPage;->shot:I

    .line 666
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/ModDownload$Shot;

    const/4 v1, 0x0

    .line 667
    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 668
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    iget-object v2, v0, Lru/stalker/cop/ModDownload$Shot;->url:Ljava/lang/String;

    const/16 v3, 0x4b0

    invoke-static {v1, v2, p2, v3}, Lru/stalker/cop/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    .line 669
    iget-object p2, v0, Lru/stalker/cop/ModDownload$Shot;->caption:Ljava/lang/String;

    if-nez p2, :cond_1

    const-string p2, ""

    goto :goto_0

    :cond_1
    iget-object p2, v0, Lru/stalker/cop/ModDownload$Shot;->caption:Ljava/lang/String;

    :goto_0
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 670
    iget-boolean p2, v0, Lru/stalker/cop/ModDownload$Shot;->art:Z

    const/16 p3, 0x8

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    move p2, v0

    goto :goto_1

    :cond_2
    move p2, p3

    :goto_1
    invoke-virtual {p4, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 671
    iget p2, p0, Lru/stalker/cop/ModsPage;->shot:I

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

    .line 672
    :goto_2
    invoke-virtual {p6}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p5

    if-ge p2, p5, :cond_5

    .line 673
    invoke-virtual {p6, p2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    .line 674
    invoke-virtual {p5}, Landroid/view/View;->getForeground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    check-cast v1, Landroid/graphics/drawable/GradientDrawable;

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/ModsPage;->px(F)I

    move-result v2

    iget v3, p0, Lru/stalker/cop/ModsPage;->shot:I

    if-ne p2, v3, :cond_3

    const v3, -0x1fc6d0

    goto :goto_3

    :cond_3
    move v3, v0

    :goto_3
    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 675
    iget v1, p0, Lru/stalker/cop/ModsPage;->shot:I

    if-ne p2, v1, :cond_4

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_4
    const v1, 0x3f1eb852    # 0.62f

    :goto_4
    invoke-virtual {p5, v1}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_2

    .line 677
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

    .line 678
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-le p1, p4, :cond_7

    move p3, v0

    :cond_7
    invoke-virtual {p8, p3}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method synthetic lambda$gallery$15$ru-stalker-cop-ModsPage(I[Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 693
    iput p1, p0, Lru/stalker/cop/ModsPage;->shot:I

    const/4 p1, 0x0

    .line 694
    aget-object p1, p2, p1

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$gallery$16$ru-stalker-cop-ModsPage([Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 700
    iget p2, p0, Lru/stalker/cop/ModsPage;->shot:I

    add-int/lit8 p2, p2, -0x1

    iput p2, p0, Lru/stalker/cop/ModsPage;->shot:I

    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$gallery$17$ru-stalker-cop-ModsPage([Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 701
    iget p2, p0, Lru/stalker/cop/ModsPage;->shot:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lru/stalker/cop/ModsPage;->shot:I

    const/4 p2, 0x0

    aget-object p1, p1, p2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$hero$10$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 433
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->openMod(Lru/stalker/cop/ModDownload$Mod;)V

    return-void
.end method

.method synthetic lambda$hero$9$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$Mod;Landroid/view/View;)V
    .locals 0

    .line 419
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->openMod(Lru/stalker/cop/ModDownload$Mod;)V

    return-void
.end method

.method synthetic lambda$installBox$29$ru-stalker-cop-ModsPage(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/cop/ModsPage$ProgressLine;Landroid/widget/TextView;Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/cop/SettingsWidgets$SwitchView;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 25

    .line 0
    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    move-object/from16 v6, p7

    move-object/from16 v7, p9

    .line 881
    iget-object v8, v1, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {v0, v8}, Lru/stalker/cop/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ModDownload$Installed;

    move-result-object v8

    move-object/from16 v9, p0

    .line 882
    invoke-direct {v9, v1, v8}, Lru/stalker/cop/ModsPage;->chosenParts(Lru/stalker/cop/ModDownload$Mod;Lru/stalker/cop/ModDownload$Installed;)Ljava/util/Set;

    move-result-object v10

    .line 883
    sget-object v11, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    .line 884
    iget-boolean v12, v11, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v12, :cond_0

    iget-object v12, v1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v15, v11, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v12, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_0

    const/4 v12, 0x1

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    .line 885
    :goto_0
    iget-boolean v15, v11, Lru/stalker/cop/DownloadService$State;->running:Z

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

    .line 887
    iget-boolean v14, v8, Lru/stalker/cop/ModDownload$Installed;->manual:Z

    if-nez v14, :cond_3

    iget-object v14, v1, Lru/stalker/cop/ModDownload$Mod;->version:Ljava/lang/String;

    iget-object v13, v8, Lru/stalker/cop/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {v14, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    iget-object v13, v8, Lru/stalker/cop/ModDownload$Installed;->parts:Ljava/util/Set;

    invoke-interface {v13, v10}, Ljava/util/Set;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    const/4 v13, 0x1

    goto :goto_3

    :cond_3
    const/4 v13, 0x0

    .line 888
    :goto_3
    invoke-static {v0, v1, v10}, Lru/stalker/cop/ModDownload;->bytesToGet(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;Ljava/util/Set;)J

    move-result-wide v18

    .line 889
    const-string v10, "coc"

    iget-object v14, v1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v10, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 890
    invoke-static {v0}, Lru/stalker/cop/CocFiles;->installed(Ljava/io/File;)Z

    move-result v14

    const/4 v0, 0x1

    goto :goto_4

    :cond_4
    invoke-static {v0}, Lru/stalker/cop/GameFiles;->gunslingerStatus(Ljava/io/File;)I

    move-result v14

    const/4 v0, 0x1

    if-ne v14, v0, :cond_5

    move v14, v0

    goto :goto_4

    :cond_5
    const/4 v14, 0x0

    :goto_4
    if-eqz v10, :cond_6

    .line 891
    sget-boolean v17, Lru/stalker/cop/CocFiles;->chosen:Z

    goto :goto_5

    :cond_6
    sget-boolean v17, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    .line 892
    :goto_5
    const-string v20, ""

    const/high16 v21, 0x3f800000    # 1.0f

    const-string v0, "\u00bb"

    const-wide/16 v22, 0x0

    if-eqz v12, :cond_b

    .line 893
    iget-object v1, v1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v13, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u00ab"

    invoke-direct {v8, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 894
    iget-object v0, v11, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    if-eqz v0, :cond_8

    iget-object v0, v11, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_6

    :cond_7
    iget-object v0, v11, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    goto :goto_7

    :cond_8
    :goto_6
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    :goto_7
    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 895
    iget-wide v0, v11, Lru/stalker/cop/DownloadService$State;->total:J

    cmp-long v0, v0, v22

    if-lez v0, :cond_9

    iget-wide v0, v11, Lru/stalker/cop/DownloadService$State;->done:J

    long-to-float v0, v0

    iget-wide v1, v11, Lru/stalker/cop/DownloadService$State;->total:J

    long-to-float v1, v1

    div-float/2addr v0, v1

    goto :goto_8

    :cond_9
    const/high16 v0, -0x40800000    # -1.0f

    :goto_8
    invoke-virtual {v4, v0}, Lru/stalker/cop/ModsPage$ProgressLine;->set(F)V

    .line 896
    iget-wide v0, v11, Lru/stalker/cop/DownloadService$State;->total:J

    cmp-long v0, v0, v22

    if-lez v0, :cond_a

    invoke-static {v11}, Lru/stalker/cop/DownloadService;->describe(Lru/stalker/cop/DownloadService$State;)Ljava/lang/String;

    move-result-object v20

    :cond_a
    move-object/from16 v0, v20

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 897
    const-string v0, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    move/from16 v24, v10

    goto/16 :goto_10

    :cond_b
    if-eqz v16, :cond_c

    if-eqz v13, :cond_c

    move/from16 v9, v21

    goto :goto_9

    :cond_c
    const/16 v24, 0x0

    move/from16 v9, v24

    .line 899
    :goto_9
    invoke-virtual {v4, v9}, Lru/stalker/cop/ModsPage$ProgressLine;->set(F)V

    if-nez v16, :cond_d

    .line 901
    iget-object v4, v1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u00ab"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 902
    const-string v0, "\u041d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 903
    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_a
    move/from16 v24, v10

    goto/16 :goto_b

    .line 904
    :cond_d
    iget-boolean v4, v8, Lru/stalker/cop/ModDownload$Installed;->manual:Z

    const-string v9, "\u00ab"

    if-eqz v4, :cond_e

    .line 905
    iget-object v0, v1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb \u0432 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 906
    const-string v0, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d \u0432\u0440\u0443\u0447\u043d\u0443\u044e"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 907
    const-string v0, "\u0414\u043e\u043a\u0430\u0447\u0430\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_a

    .line 908
    :cond_e
    iget-object v4, v1, Lru/stalker/cop/ModDownload$Mod;->version:Ljava/lang/String;

    move/from16 v24, v10

    iget-object v10, v8, Lru/stalker/cop/ModDownload$Installed;->version:Ljava/lang/String;

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_f

    .line 909
    iget-object v4, v1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c \u00ab"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 910
    iget-object v0, v8, Lru/stalker/cop/ModDownload$Installed;->version:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 \u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2014 \u0432\u044b\u0448\u043b\u0430 \u043d\u043e\u0432\u0430\u044f"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 911
    const-string v0, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b

    .line 912
    :cond_f
    const-string v0, "\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    if-nez v13, :cond_10

    .line 913
    iget-object v4, v1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 914
    const-string v0, "\u0412\u044b\u0431\u043e\u0440 \u0434\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u0439 \u0438\u0437\u043c\u0435\u043d\u0451\u043d"

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 915
    const-string v0, "\u041f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_b

    .line 917
    :cond_10
    iget-object v4, v1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 918
    iget-object v0, v8, Lru/stalker/cop/ModDownload$Installed;->version:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0412\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u0432\u0441\u0451 \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 919
    const-string v0, "\u041f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c"

    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_b
    if-nez p1, :cond_11

    move-wide/from16 v2, v22

    goto :goto_c

    .line 921
    :cond_11
    new-instance v0, Landroid/os/StatFs;

    invoke-virtual/range {p1 .. p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/StatFs;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Landroid/os/StatFs;->getAvailableBytes()J

    move-result-wide v2

    .line 922
    :goto_c
    iget-object v0, v11, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    if-eqz v0, :cond_12

    iget-object v0, v1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v1, v11, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    iget-boolean v0, v11, Lru/stalker/cop/DownloadService$State;->running:Z

    if-nez v0, :cond_12

    iget-object v0, v11, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    :cond_12
    move-object/from16 v0, v20

    :goto_d
    cmp-long v1, v18, v22

    if-lez v1, :cond_14

    .line 924
    invoke-static/range {v18 .. v19}, Lru/stalker/cop/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v3}, Lru/stalker/cop/ModDownload;->gb(J)Ljava/lang/String;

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

    move-result-object v20

    :cond_13
    :goto_e
    move-object/from16 v1, v20

    goto :goto_f

    :cond_14
    if-eqz v16, :cond_13

    .line 925
    const-string v20, "\u0412\u0441\u0435 \u0444\u0430\u0439\u043b\u044b \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"

    goto :goto_e

    :goto_f
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 924
    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_10
    xor-int/lit8 v0, v15, 0x1

    .line 927
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    if-eqz v15, :cond_15

    const v0, 0x3ecccccd    # 0.4f

    goto :goto_11

    :cond_15
    move/from16 v0, v21

    .line 928
    :goto_11
    invoke-virtual {v6, v0}, Landroid/widget/TextView;->setAlpha(F)V

    if-eqz v16, :cond_16

    if-nez v12, :cond_16

    const/4 v0, 0x0

    goto :goto_12

    :cond_16
    const/16 v0, 0x8

    :goto_12
    move-object/from16 v1, p8

    .line 929
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v17, :cond_17

    if-eqz v14, :cond_17

    const/4 v0, 0x1

    goto :goto_13

    :cond_17
    const/4 v0, 0x0

    :goto_13
    const/4 v1, 0x0

    .line 930
    invoke-virtual {v7, v0, v1}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setOn(ZZ)V

    if-nez v14, :cond_18

    .line 931
    const-string v0, "\u0421\u0442\u0430\u043d\u0435\u0442 \u0434\u043e\u0441\u0442\u0443\u043f\u043d\u043e, \u043a\u043e\u0433\u0434\u0430 \u043c\u043e\u0434 \u0441\u043a\u0430\u0447\u0430\u0435\u0442\u0441\u044f"

    :goto_14
    move-object/from16 v2, p10

    goto :goto_15

    :cond_18
    if-eqz v17, :cond_1a

    if-eqz v24, :cond_19

    .line 932
    const-string v0, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 Call of Chernobyl, \u0441\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    goto :goto_14

    :cond_19
    const-string v0, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u043e\u0440\u0443\u0436\u0438\u0435 \u0438 \u043c\u0435\u0445\u0430\u043d\u0438\u043a\u0438 \u043c\u043e\u0434\u0430, \u0441\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    goto :goto_14

    .line 933
    :cond_1a
    const-string v0, "\u0412\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u043e\u0431\u044b\u0447\u043d\u0430\u044f \u0438\u0433\u0440\u0430, \u0435\u0451 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    goto :goto_14

    .line 931
    :goto_15
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v14, :cond_1b

    if-nez v12, :cond_1b

    const/4 v13, 0x1

    goto :goto_16

    :cond_1b
    move v13, v1

    .line 934
    :goto_16
    invoke-virtual {v7, v13}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setEnabled(Z)V

    if-eqz v14, :cond_1c

    if-nez v12, :cond_1c

    goto :goto_17

    :cond_1c
    const v21, 0x3ee66666    # 0.45f

    :goto_17
    move-object/from16 v1, p11

    move/from16 v0, v21

    .line 935
    invoke-virtual {v1, v0}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method synthetic lambda$installBox$30$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;Lru/stalker/cop/SettingsWidgets$SwitchView;Z)V
    .locals 4

    .line 941
    iget-object v0, p1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    const-string v1, "coc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_0

    invoke-static {p2}, Lru/stalker/cop/CocFiles;->installed(Ljava/io/File;)Z

    move-result p2

    if-nez p2, :cond_1

    goto :goto_0

    :cond_0
    invoke-static {p2}, Lru/stalker/cop/GameFiles;->gunslingerStatus(Ljava/io/File;)I

    move-result p2

    if-eq p2, v3, :cond_1

    .line 942
    :goto_0
    invoke-virtual {p3, v2, v3}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 943
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    const-string p2, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043c\u043e\u0434"

    invoke-interface {p1, p2}, Lru/stalker/cop/ModsPage$Host;->toast(Ljava/lang/String;)V

    return-void

    .line 946
    :cond_1
    iget-object p1, p1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lru/stalker/cop/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1, p4}, Lru/stalker/cop/CocFiles;->choose(Landroid/content/SharedPreferences;Z)V

    goto :goto_1

    :cond_2
    if-eqz p4, :cond_3

    .line 948
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1, v2}, Lru/stalker/cop/CocFiles;->choose(Landroid/content/SharedPreferences;Z)V

    .line 949
    :cond_3
    sput-boolean p4, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    .line 950
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "gunslinger_mode"

    invoke-interface {p1, p2, p4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 952
    :goto_1
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/cop/ModsPage$Host;->modeChanged()V

    return-void
.end method

.method synthetic lambda$installBox$31$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 2

    .line 955
    sget-object p4, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    .line 956
    iget-boolean v0, p4, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz v0, :cond_0

    iget-object v0, p1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v1, p4, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 957
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/cop/ModsPage$Host;->stopDownload()V

    return-void

    .line 960
    :cond_0
    iget-boolean p4, p4, Lru/stalker/cop/DownloadService$State;->running:Z

    if-eqz p4, :cond_1

    return-void

    .line 961
    :cond_1
    iget-object p4, p1, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p2, p4}, Lru/stalker/cop/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ModDownload$Installed;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/ModsPage;->chosenParts(Lru/stalker/cop/ModDownload$Mod;Lru/stalker/cop/ModDownload$Installed;)Ljava/util/Set;

    move-result-object p2

    .line 962
    iget-object p4, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    iget-object p1, p1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    const-string v0, ","

    invoke-static {v0, p2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p4, p1, p2}, Lru/stalker/cop/ModsPage$Host;->startModDownload(Ljava/lang/String;Ljava/lang/String;)V

    .line 963
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    const-wide/16 v0, 0x12c

    invoke-virtual {p1, p3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method synthetic lambda$installBox$32$ru-stalker-cop-ModsPage(ZLru/stalker/cop/ModDownload$Mod;Ljava/io/File;)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    .line 972
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    const-string v0, "\u041d\u0435 \u0432\u0441\u0435 \u0444\u0430\u0439\u043b\u044b \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-interface {p1, v0}, Lru/stalker/cop/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 973
    :cond_0
    const-string p1, "coc"

    iget-object p2, p2, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_1

    invoke-static {p3}, Lru/stalker/cop/CocFiles;->installed(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_1

    iget-object p1, p0, Lru/stalker/cop/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1, p2}, Lru/stalker/cop/CocFiles;->choose(Landroid/content/SharedPreferences;Z)V

    .line 974
    :cond_1
    invoke-static {p3}, Lru/stalker/cop/GameFiles;->gunslingerStatus(Ljava/io/File;)I

    move-result p1

    const/4 p3, 0x1

    if-eq p1, p3, :cond_2

    sget-boolean p1, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    if-eqz p1, :cond_2

    .line 975
    sput-boolean p2, Lru/stalker/cop/GameFiles;->gunslingerChosen:Z

    .line 976
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "gunslinger_mode"

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 978
    :cond_2
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/cop/ModsPage$Host;->modeChanged()V

    .line 979
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    return-void
.end method

.method synthetic lambda$installBox$33$ru-stalker-cop-ModsPage(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;)V
    .locals 3

    .line 970
    iget-object v0, p2, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p1, v0}, Lru/stalker/cop/ModDownload;->remove(Ljava/io/File;Ljava/lang/String;)Z

    move-result v0

    .line 971
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, v0, p2, p1}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cop/ModsPage;ZLru/stalker/cop/ModDownload$Mod;Ljava/io/File;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$installBox$34$ru-stalker-cop-ModsPage(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 969
    iget-object p3, p0, Lru/stalker/cop/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p4, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda41;

    invoke-direct {p4, p0, p1, p2}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda41;-><init>(Lru/stalker/cop/ModsPage;Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;)V

    invoke-interface {p3, p4}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$installBox$35$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;Landroid/view/View;)V
    .locals 3

    .line 965
    new-instance p3, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    const v1, 0x10302d1

    invoke-direct {p3, v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    iget-object v0, p1, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u043c\u043e\u0434 \u00ab"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb?"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 966
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    const-string v0, "\u0424\u0430\u0439\u043b\u044b \u043c\u043e\u0434\u0430 \u0443\u0434\u0430\u043b\u044f\u0442\u0441\u044f \u0438\u0437 \u043f\u0430\u043f\u043a\u0438 \u0438\u0433\u0440\u044b. \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0438\u0433\u0440\u044b \u0441 \u043c\u043e\u0434\u043e\u043c \u043e\u0441\u0442\u0430\u043d\u0443\u0442\u0441\u044f \u2014 \u0435\u0441\u043b\u0438 \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u0442\u0435 \u043c\u043e\u0434 \u0441\u043d\u043e\u0432\u0430, \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0435 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    .line 967
    invoke-virtual {p3, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p3

    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p2, p1}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda7;-><init>(Lru/stalker/cop/ModsPage;Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;)V

    .line 969
    const-string p1, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-virtual {p3, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 p3, 0x0

    .line 982
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 983
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$load$3$ru-stalker-cop-ModsPage(Ljava/util/List;Ljava/lang/String;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 228
    iput-boolean v0, p0, Lru/stalker/cop/ModsPage;->loading:Z

    .line 229
    iput-object p1, p0, Lru/stalker/cop/ModsPage;->mods:Ljava/util/List;

    .line 230
    iput-object p2, p0, Lru/stalker/cop/ModsPage;->error:Ljava/lang/String;

    .line 231
    iget-object p2, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    if-eqz p2, :cond_2

    if-eqz p1, :cond_2

    .line 233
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

    check-cast v0, Lru/stalker/cop/ModDownload$Mod;

    iget-object v1, v0, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    iget-object v2, v2, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    move-object p2, v0

    goto :goto_0

    .line 234
    :cond_1
    iput-object p2, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    .line 236
    :cond_2
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    .line 237
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->loadStats()V

    return-void
.end method

.method synthetic lambda$load$4$ru-stalker-cop-ModsPage(Ljava/io/File;)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 220
    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v1, p1}, Lru/stalker/cop/ModDownload;->fetch(Landroid/content/Context;Ljava/io/File;)Ljava/util/List;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v3, v0

    move-object v0, p1

    move-object p1, v3

    goto :goto_1

    :catch_0
    move-exception p1

    .line 222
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

    .line 227
    :goto_1
    iget-object v1, p0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda38;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda38;-><init>(Lru/stalker/cop/ModsPage;Ljava/util/List;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$loadStats$5$ru-stalker-cop-ModsPage(Ljava/util/Map;)V
    .locals 0

    .line 267
    iput-object p1, p0, Lru/stalker/cop/ModsPage;->stats:Ljava/util/Map;

    .line 268
    iget-boolean p1, p0, Lru/stalker/cop/ModsPage;->shown:Z

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    :cond_0
    return-void
.end method

.method synthetic lambda$loadStats$6$ru-stalker-cop-ModsPage(Ljava/io/File;Ljava/util/List;Ljava/io/File;)V
    .locals 6

    .line 251
    :try_start_0
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/cop/ModApi;->stats(Landroid/content/Context;Ljava/io/File;)Ljava/util/Map;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    .line 255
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

    check-cast v1, Lru/stalker/cop/ModDownload$Mod;

    .line 256
    iget-object v2, v1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ModApi$Stat;

    if-nez p3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    .line 257
    :cond_1
    iget-object v3, v1, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p3, v3}, Lru/stalker/cop/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ModDownload$Installed;

    move-result-object v3

    :goto_1
    if-eqz v2, :cond_0

    .line 258
    iget-boolean v2, v2, Lru/stalker/cop/ModApi$Stat;->installed:Z

    if-nez v2, :cond_0

    if-eqz v3, :cond_0

    .line 260
    :try_start_1
    iget-object v2, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    iget-object v4, v1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v5, v3, Lru/stalker/cop/ModDownload$Installed;->version:Ljava/lang/String;

    if-nez v5, :cond_2

    const-string v3, ""

    goto :goto_2

    :cond_2
    iget-object v3, v3, Lru/stalker/cop/ModDownload$Installed;->version:Ljava/lang/String;

    :goto_2
    invoke-static {v2, p1, v4, v3}, Lru/stalker/cop/ModApi;->installed(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/cop/ModApi$Stat;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 261
    iget-object v1, v1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 266
    :cond_3
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    new-instance p2, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda29;

    invoke-direct {p2, p0, v0}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda29;-><init>(Lru/stalker/cop/ModsPage;Ljava/util/Map;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :catch_1
    return-void
.end method

.method synthetic lambda$manualInstallBox$23$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$DownloadLink;Landroid/view/View;)V
    .locals 0

    .line 788
    iget-object p2, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    iget-object p1, p1, Lru/stalker/cop/ModDownload$DownloadLink;->url:Ljava/lang/String;

    invoke-interface {p2, p1}, Lru/stalker/cop/ModsPage$Host;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$manualInstallBox$25$ru-stalker-cop-ModsPage([Z[ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 823
    aput-boolean v0, p1, v0

    if-eqz p3, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    aput-boolean p1, p2, v0

    if-nez p3, :cond_1

    .line 824
    const-string p1, "\u041f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u043f\u0440\u043e\u0439\u0434\u0435\u043d\u0430: 50 \u0430\u0440\u0445\u0438\u0432\u043e\u0432, \u0440\u0430\u0437\u043c\u0435\u0440\u044b \u0438 CRC32 \u0441\u043e\u0432\u043f\u0430\u0434\u0430\u044e\u0442 \u0441 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u043e\u043c CoC 1.4.22."

    goto :goto_1

    :cond_1
    move-object p1, p3

    :goto_1
    aput-object p1, p4, v0

    if-eqz p3, :cond_2

    .line 825
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1, v0}, Lru/stalker/cop/CocFiles;->choose(Landroid/content/SharedPreferences;Z)V

    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/cop/ModsPage$Host;->modeChanged()V

    .line 826
    :cond_2
    invoke-interface {p5}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$manualInstallBox$26$ru-stalker-cop-ModsPage(Ljava/io/File;[Z[Z[Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 7

    .line 821
    invoke-static {p1}, Lru/stalker/cop/CocFiles;->verify(Ljava/io/File;)Ljava/lang/String;

    move-result-object v4

    .line 822
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda36;

    move-object v1, p0

    move-object v2, p2

    move-object v3, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda36;-><init>(Lru/stalker/cop/ModsPage;[Z[ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$manualInstallBox$27$ru-stalker-cop-ModsPage([ZLjava/lang/Runnable;Ljava/io/File;[Z[Ljava/lang/String;Landroid/view/View;)V
    .locals 7

    .line 0
    const/4 p6, 0x0

    .line 818
    aget-boolean v0, p1, p6

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 819
    aput-boolean v0, p1, p6

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 820
    iget-object p6, p0, Lru/stalker/cop/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda42;

    move-object v1, p0

    move-object v3, p1

    move-object v6, p2

    move-object v2, p3

    move-object v4, p4

    move-object v5, p5

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda42;-><init>(Lru/stalker/cop/ModsPage;Ljava/io/File;[Z[Z[Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-interface {p6, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$manualInstallBox$28$ru-stalker-cop-ModsPage([Z[ZLjava/io/File;Lru/stalker/cop/SettingsWidgets$SwitchView;Ljava/lang/Runnable;Z)V
    .locals 1

    .line 0
    if-eqz p6, :cond_1

    const/4 v0, 0x0

    .line 832
    aget-boolean p1, p1, v0

    if-nez p1, :cond_0

    aget-boolean p1, p2, v0

    if-nez p1, :cond_0

    invoke-static {p3}, Lru/stalker/cop/CocFiles;->installed(Ljava/io/File;)Z

    move-result p1

    if-nez p1, :cond_1

    :cond_0
    invoke-virtual {p4, v0, v0}, Lru/stalker/cop/SettingsWidgets$SwitchView;->setOn(ZZ)V

    return-void

    .line 833
    :cond_1
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1, p6}, Lru/stalker/cop/CocFiles;->choose(Landroid/content/SharedPreferences;Z)V

    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/cop/ModsPage$Host;->modeChanged()V

    invoke-interface {p5}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method synthetic lambda$message$41$ru-stalker-cop-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 1308
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->load()V

    return-void
.end method

.method synthetic lambda$myRatingBox$38$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModApi$Stat;Lru/stalker/cop/ModDownload$Mod;Ljava/lang/String;I)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1096
    iput-boolean v0, p0, Lru/stalker/cop/ModsPage;->rating:Z

    if-eqz p1, :cond_0

    .line 1097
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->stats:Ljava/util/Map;

    iget-object p2, p2, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1098
    :cond_0
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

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

    invoke-interface {p1, p2}, Lru/stalker/cop/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 1099
    iget-boolean p1, p0, Lru/stalker/cop/ModsPage;->shown:Z

    if-eqz p1, :cond_2

    iget-object p1, p0, Lru/stalker/cop/ModsPage;->current:Lru/stalker/cop/ModDownload$Mod;

    if-eqz p1, :cond_2

    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    :cond_2
    return-void
.end method

.method synthetic lambda$myRatingBox$39$ru-stalker-cop-ModsPage(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;Ljava/lang/String;I)V
    .locals 8

    .line 0
    const/4 v1, 0x0

    .line 1089
    :try_start_0
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->ctx:Landroid/content/Context;

    iget-object v2, p2, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-static {v0, p1, v2, p3, p4}, Lru/stalker/cop/ModApi;->rate(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;I)Lru/stalker/cop/ModApi$Stat;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v4, p1

    move-object v6, v1

    goto :goto_1

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 1091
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

    .line 1095
    :goto_1
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;

    move-object v3, p0

    move-object v5, p2

    move v7, p4

    invoke-direct/range {v2 .. v7}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda15;-><init>(Lru/stalker/cop/ModsPage;Lru/stalker/cop/ModApi$Stat;Lru/stalker/cop/ModDownload$Mod;Ljava/lang/String;I)V

    invoke-virtual {p1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$myRatingBox$40$ru-stalker-cop-ModsPage(Landroid/widget/TextView;Lru/stalker/cop/ModDownload$Installed;Lru/stalker/cop/ModDownload$Mod;I)V
    .locals 6

    .line 1080
    iget-boolean v0, p0, Lru/stalker/cop/ModsPage;->rating:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1081
    iput-boolean v0, p0, Lru/stalker/cop/ModsPage;->rating:Z

    .line 1082
    const-string v0, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1083
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->host:Lru/stalker/cop/ModsPage$Host;

    invoke-interface {p1}, Lru/stalker/cop/ModsPage$Host;->shopDir()Ljava/io/File;

    move-result-object v2

    if-eqz p2, :cond_2

    .line 1084
    iget-object p1, p2, Lru/stalker/cop/ModDownload$Installed;->version:Ljava/lang/String;

    if-nez p1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p2, Lru/stalker/cop/ModDownload$Installed;->version:Ljava/lang/String;

    goto :goto_1

    :cond_2
    :goto_0
    iget-object p1, p3, Lru/stalker/cop/ModDownload$Mod;->version:Ljava/lang/String;

    :goto_1
    move-object v4, p1

    .line 1085
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda8;

    move-object v1, p0

    move-object v3, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/ModsPage$$ExternalSyntheticLambda8;-><init>(Lru/stalker/cop/ModsPage;Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;Ljava/lang/String;I)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-cop-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 127
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->openCatalog(Z)V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-cop-ModsPage(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 130
    invoke-direct {p0, p1}, Lru/stalker/cop/ModsPage;->openCatalog(Z)V

    return-void
.end method

.method synthetic lambda$new$2$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModsPage$Host;Landroid/view/View;)V
    .locals 0

    .line 141
    invoke-virtual {p0}, Lru/stalker/cop/ModsPage;->back()Z

    move-result p2

    if-nez p2, :cond_0

    invoke-interface {p1}, Lru/stalker/cop/ModsPage$Host;->back()V

    :cond_0
    return-void
.end method

.method synthetic lambda$partsList$36$ru-stalker-cop-ModsPage(Lru/stalker/cop/ModDownload$Mod;Ljava/io/File;Ljava/lang/String;Z)V
    .locals 1

    .line 1005
    iget-object v0, p1, Lru/stalker/cop/ModDownload$Mod;->dir:Ljava/lang/String;

    invoke-static {p2, v0}, Lru/stalker/cop/ModDownload;->installed(Ljava/io/File;Ljava/lang/String;)Lru/stalker/cop/ModDownload$Installed;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/ModsPage;->chosenParts(Lru/stalker/cop/ModDownload$Mod;Lru/stalker/cop/ModDownload$Installed;)Ljava/util/Set;

    move-result-object p2

    if-eqz p4, :cond_0

    .line 1006
    invoke-interface {p2, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    invoke-interface {p2, p3}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 1007
    :goto_0
    iget-object p3, p0, Lru/stalker/cop/ModsPage;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    iget-object p1, p1, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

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

    .line 1008
    iget-object p1, p0, Lru/stalker/cop/ModsPage;->refreshers:Ljava/util/List;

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

.method onHide()V
    .locals 2

    const/4 v0, 0x0

    .line 170
    iput-boolean v0, p0, Lru/stalker/cop/ModsPage;->shown:Z

    .line 171
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method onShow()V
    .locals 2

    const/4 v0, 0x1

    .line 159
    iput-boolean v0, p0, Lru/stalker/cop/ModsPage;->shown:Z

    .line 160
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->mods:Ljava/util/List;

    if-nez v0, :cond_0

    iget-boolean v0, p0, Lru/stalker/cop/ModsPage;->loading:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->load()V

    goto :goto_0

    .line 162
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->render()V

    .line 163
    invoke-direct {p0}, Lru/stalker/cop/ModsPage;->loadStats()V

    .line 165
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 166
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/ModsPage;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method view()Landroid/view/View;
    .locals 1

    .line 156
    iget-object v0, p0, Lru/stalker/cop/ModsPage;->root:Landroid/view/View;

    return-object v0
.end method
