.class final Lru/stalker/anomaly/ModManager;
.super Ljava/lang/Object;
.source "ModManager.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModManager$Host;,
        Lru/stalker/anomaly/ModManager$DragReorder;
    }
.end annotation


# static fields
.field static final AMBER:I = -0x1f80d0

.field static final BLUE:I = -0x804d20

.field static final GREEN:I = -0x7034a6

.field static final ORANGE:I = -0x1f7ac6

.field static final RED:I = -0x1fa5b6


# instance fields
.field private archive:Lru/stalker/anomaly/ModImport$Archive;

.field private build:Lru/stalker/anomaly/ModCheck$BuildReport;

.field private checking:Z

.field private checkingName:Ljava/lang/String;

.field private final chosen:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModImport$Option;",
            ">;"
        }
    .end annotation
.end field

.field private final ctx:Landroid/content/Context;

.field private detail:Ljava/lang/String;

.field private final host:Lru/stalker/anomaly/ModsPage$Host;

.field private importBusy:Z

.field private importCancel:Z

.field private importDone:J

.field private importError:Ljava/lang/String;

.field private importResult:Lru/stalker/anomaly/ModImport$Result;

.field private importStage:Ljava/lang/String;

.field private importTitle:Ljava/lang/String;

.field private importTotal:J

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private lib:Lru/stalker/anomaly/ModLibrary;

.field private final main:Landroid/os/Handler;

.field private final mh:Lru/stalker/anomaly/ModManager$Host;

.field private final prefs:Landroid/content/SharedPreferences;

.field private final reportStamp:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final reports:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/ModCheck$Report;",
            ">;"
        }
    .end annotation
.end field

.field private final ui:Lru/stalker/anomaly/ModsPage;


# direct methods
.method public static synthetic $r8$lambda$UE9cY_oeio2yKfn23r73AkS-428(Lru/stalker/anomaly/ModManager;Landroid/net/Uri;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModManager;->opened(Landroid/net/Uri;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetimportCancel(Lru/stalker/anomaly/ModManager;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/ModManager;->importCancel:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/anomaly/ModManager;)Lru/stalker/anomaly/ModsPage;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputimportDone(Lru/stalker/anomaly/ModManager;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/anomaly/ModManager;->importDone:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputimportStage(Lru/stalker/anomaly/ModManager;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->importStage:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputimportTitle(Lru/stalker/anomaly/ModManager;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputimportTotal(Lru/stalker/anomaly/ModManager;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/anomaly/ModManager;->importTotal:J

    return-void
.end method

.method static bridge synthetic -$$Nest$mmove(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;I)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/ModManager;->move(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;I)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smhost(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/anomaly/ModManager;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/ModsPage;Lru/stalker/anomaly/ModsPage$Host;Lru/stalker/anomaly/ModManager$Host;)V
    .locals 2

    .line 83
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->io:Ljava/util/concurrent/ExecutorService;

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    .line 68
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    .line 69
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->reportStamp:Ljava/util/Map;

    .line 72
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->checkingName:Ljava/lang/String;

    .line 77
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    .line 78
    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->importStage:Ljava/lang/String;

    .line 84
    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    .line 85
    iput-object p2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    .line 86
    iput-object p3, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    .line 87
    iput-object p4, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    .line 88
    invoke-interface {p3}, Lru/stalker/anomaly/ModsPage$Host;->prefs()Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    return-void
.end method

.method private activeProfile()Lru/stalker/anomaly/ModLibrary$Profile;
    .locals 5

    .line 1142
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/anomaly/ModLibrary;->profiles(Landroid/content/SharedPreferences;)Ljava/util/List;

    move-result-object v0

    .line 1143
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v1}, Lru/stalker/anomaly/ModLibrary;->activeKey(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v1

    .line 1144
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModLibrary$Profile;

    iget-object v4, v3, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    return-object v3

    :cond_1
    const/4 v1, 0x0

    .line 1145
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModLibrary$Profile;

    return-object v0
.end method

.method private askName(Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Consumer;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1477
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1478
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    .line 1479
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setSelectAllOnFocus(Z)V

    .line 1480
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    .line 1481
    new-instance p2, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {p2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1482
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v2, 0x41a00000    # 20.0f

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41000000    # 8.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v4, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {p2, v1, v3, v2, v4}, Landroid/widget/FrameLayout;->setPadding(IIII)V

    .line 1483
    invoke-virtual {p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1484
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const v3, 0x10302d1

    invoke-direct {v1, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 1485
    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1486
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda56;

    invoke-direct {p2, v0, p3}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda56;-><init>(Landroid/widget/EditText;Ljava/util/function/Consumer;)V

    .line 1487
    const-string p3, "\u0413\u043e\u0442\u043e\u0432\u043e"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 p3, 0x0

    .line 1491
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1492
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private banner(ILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;
    .locals 7

    .line 2075
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 2076
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2077
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, 0x3e75c28f    # 0.24f

    .line 2078
    invoke-static {p1, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    const v5, 0x3d75c28f    # 0.06f

    invoke-static {p1, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    filled-new-array {v4, v5}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 2079
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 2080
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const v5, 0x3f99999a    # 1.2f

    invoke-virtual {v3, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    const v5, 0x3f19999a    # 0.6f

    invoke-static {p1, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v2, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 2081
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2082
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v6, 0x41300000    # 11.0f

    invoke-virtual {v5, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {v0, v2, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2083
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v3, 0x10

    .line 2084
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v3, -0x1fa5b6

    if-ne p1, v3, :cond_0

    .line 2085
    const-string p1, "st_broken"

    goto :goto_0

    :cond_0
    const v3, -0x1f80d0

    if-ne p1, v3, :cond_1

    const-string p1, "st_notes"

    goto :goto_0

    :cond_1
    const v3, -0x1f7ac6

    if-ne p1, v3, :cond_2

    const-string p1, "st_partial"

    goto :goto_0

    :cond_2
    const v3, -0x7034a6

    if-ne p1, v3, :cond_3

    const-string p1, "st_ok"

    goto :goto_0

    :cond_3
    const/4 p1, 0x0

    :goto_0
    if-eqz p1, :cond_4

    const/high16 v3, 0x41d00000    # 26.0f

    .line 2086
    invoke-direct {p0, p1, v3}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2087
    :cond_4
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41700000    # 15.0f

    const v5, -0x161d13

    invoke-virtual {v3, p2, v4, v5, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 2088
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-eqz p1, :cond_5

    const/16 p1, 0xa

    goto :goto_1

    :cond_5
    move p1, v6

    :goto_1
    invoke-virtual {v1, v3, p1}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v2, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2089
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz p3, :cond_6

    .line 2090
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_6

    .line 2091
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 p2, 0x41480000    # 12.5f

    const v1, -0x231b19

    invoke-virtual {p1, p3, p2, v1, v6}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x0

    const p3, 0x3f8ccccd    # 1.1f

    .line 2092
    invoke-virtual {p1, p2, p3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2093
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 p3, 0x5

    invoke-virtual {p2, p3}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_6
    return-object v0
.end method

.method private buildCard(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;ZLjava/lang/String;)Landroid/view/View;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/anomaly/ModLibrary;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Profile;",
            ">;",
            "Lru/stalker/anomaly/ModLibrary$Profile;",
            "Z",
            "Ljava/lang/String;",
            ")",
            "Landroid/view/View;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    .line 1256
    new-instance v5, Landroid/widget/FrameLayout;

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1257
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1258
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    if-eqz v4, :cond_0

    const-string v8, "frame_card"

    goto :goto_0

    :cond_0
    const-string v8, "frame_card_off"

    :goto_0
    const/high16 v9, 0x41600000    # 14.0f

    const v10, -0xfdbe4ec

    const v11, 0x3de147ae    # 0.11f

    invoke-static {v7, v8, v11, v9, v10}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1259
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {v7, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v9, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v11, 0x41200000    # 10.0f

    invoke-virtual {v10, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v12, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    invoke-virtual {v6, v7, v9, v10, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1260
    new-instance v7, Lru/stalker/anomaly/ModArt$CoverView;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    move-object/from16 v10, p5

    invoke-static {v9, v10}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v10

    invoke-direct {v7, v9, v10}, Lru/stalker/anomaly/ModArt$CoverView;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    .line 1261
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v9, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    int-to-float v9, v9

    iput v9, v7, Lru/stalker/anomaly/ModArt$CoverView;->radius:F

    .line 1262
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x42c00000    # 96.0f

    invoke-virtual {v10, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    const/4 v12, -0x1

    invoke-direct {v9, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1263
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 1264
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1265
    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v13, v3, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    if-eqz v4, :cond_1

    const v15, -0x161d13

    goto :goto_1

    :cond_1
    const v15, -0x232c1d

    :goto_1
    const/high16 v11, 0x41840000    # 16.5f

    invoke-virtual {v10, v13, v11, v15, v9}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 1266
    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1267
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1268
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1270
    new-instance v10, Ljava/util/LinkedHashSet;

    invoke-direct {v10}, Ljava/util/LinkedHashSet;-><init>()V

    .line 1271
    iget-object v11, v3, Lru/stalker/anomaly/ModLibrary$Profile;->order:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v15, 0x0

    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_6

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v8, v16

    check-cast v8, Ljava/lang/String;

    .line 1272
    iget-object v14, v3, Lru/stalker/anomaly/ModLibrary$Profile;->enabled:Ljava/util/Set;

    invoke-interface {v14, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2

    goto :goto_3

    .line 1273
    :cond_2
    invoke-virtual {v1, v8}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object v14

    if-nez v14, :cond_4

    :cond_3
    :goto_3
    const/high16 v8, 0x41000000    # 8.0f

    goto :goto_2

    :cond_4
    add-int/lit8 v15, v15, 0x1

    .line 1276
    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    invoke-interface {v14, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lru/stalker/anomaly/ModCheck$Report;

    if-eqz v8, :cond_3

    .line 1277
    iget-object v8, v8, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_5
    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_3

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    invoke-static {v14}, Lru/stalker/anomaly/ModArt;->tagIcon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    if-eqz v16, :cond_5

    invoke-virtual {v10, v14}, Ljava/util/LinkedHashSet;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1279
    :cond_6
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    if-nez v15, :cond_7

    const-string v11, "\u0411\u0435\u0437 \u043c\u043e\u0434\u043e\u0432"

    move-object v14, v10

    goto :goto_6

    :cond_7
    move-object v14, v10

    int-to-long v9, v15

    .line 1280
    const-string v11, "\u043c\u043e\u0434\u0430"

    const-string v12, "\u043c\u043e\u0434\u043e\u0432"

    .line 1279
    const-string v13, "\u043c\u043e\u0434"

    invoke-static {v9, v10, v13, v11, v12}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1280
    iget-boolean v10, v3, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    if-eqz v10, :cond_8

    const-string v10, " \u00b7 \u0441\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f"

    goto :goto_5

    :cond_8
    const-string v10, " \u00b7 \u043e\u0431\u0449\u0438\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f"

    :goto_5
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    :goto_6
    const/high16 v9, 0x41280000    # 10.5f

    const v10, -0x72655f

    const/4 v12, 0x0

    .line 1279
    invoke-virtual {v8, v11, v9, v10, v12}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    const/4 v11, 0x1

    .line 1281
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1282
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1283
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1284
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1286
    invoke-virtual {v14}, Ljava/util/LinkedHashSet;->iterator()Ljava/util/Iterator;

    move-result-object v9

    const/4 v12, 0x0

    :goto_7
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    const/4 v15, 0x5

    if-eqz v13, :cond_b

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    if-lt v12, v15, :cond_9

    goto :goto_9

    .line 1288
    :cond_9
    invoke-static {v13}, Lru/stalker/anomaly/ModArt;->tagIcon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/high16 v15, 0x41b00000    # 22.0f

    invoke-direct {v0, v13, v15}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v13

    move/from16 v16, v10

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v18, 0x3

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v14, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    move-object/from16 v19, v9

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v9, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    invoke-direct {v11, v14, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-nez v12, :cond_a

    const/4 v9, 0x0

    goto :goto_8

    :cond_a
    move/from16 v9, v18

    :goto_8
    invoke-virtual {v10, v11, v9}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v8, v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v12, v12, 0x1

    move/from16 v10, v16

    move-object/from16 v9, v19

    goto :goto_7

    :cond_b
    :goto_9
    move/from16 v16, v10

    const/16 v18, 0x3

    .line 1291
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x41c00000    # 24.0f

    invoke-virtual {v11, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    const/4 v12, -0x1

    invoke-direct {v10, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v15}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1292
    new-instance v8, Landroid/view/View;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v11, 0x1

    const/4 v12, 0x0

    invoke-direct {v9, v11, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1293
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    if-eqz v4, :cond_c

    const-string v9, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u0430"

    goto :goto_a

    :cond_c
    const-string v9, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u044c"

    :goto_a
    xor-int/lit8 v12, v4, 0x1

    const/high16 v13, 0x42100000    # 36.0f

    invoke-interface {v8, v9, v12, v13}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v9, 0x41480000    # 12.5f

    .line 1294
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setTextSize(F)V

    if-nez v4, :cond_d

    .line 1295
    new-instance v9, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;

    invoke-direct {v9, v0, v1, v2, v3}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda19;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_b

    :cond_d
    const v1, 0x3f0ccccd    # 0.55f

    .line 1296
    invoke-virtual {v8, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1297
    :goto_b
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/4 v12, -0x1

    invoke-direct {v1, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1298
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, 0x0

    invoke-direct {v8, v13, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v10, 0xa

    invoke-virtual {v1, v8, v10}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1299
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v4, :cond_e

    .line 1301
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v7, "\u2713 \u0412\u041a\u041b\u042e\u0427\u0415\u041d\u0410"

    const/high16 v8, 0x41100000    # 9.0f

    const v10, -0x161d13

    const/4 v11, 0x1

    invoke-virtual {v1, v7, v8, v10, v11}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v7, 0x3dcccccd    # 0.1f

    .line 1302
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1303
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    sget-object v8, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, -0x267fc9

    const v12, -0x55a1e0

    filled-new-array {v10, v12}, [I

    move-result-object v10

    invoke-direct {v7, v8, v10}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1304
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x41000000    # 8.0f

    invoke-virtual {v8, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    int-to-float v8, v8

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v12, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    int-to-float v10, v12

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    int-to-float v12, v12

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v14, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    int-to-float v13, v13

    const/16 v14, 0x8

    new-array v14, v14, [F

    const/16 v17, 0x0

    aput v8, v14, v17

    const/4 v11, 0x1

    aput v10, v14, v11

    const/4 v8, 0x0

    aput v8, v14, v16

    aput v8, v14, v18

    const/4 v10, 0x4

    aput v12, v14, v10

    aput v13, v14, v15

    const/4 v10, 0x6

    aput v8, v14, v10

    const/4 v10, 0x7

    aput v8, v14, v10

    invoke-virtual {v7, v14}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadii([F)V

    .line 1305
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1306
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-virtual {v7, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x40400000    # 3.0f

    invoke-virtual {v8, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x41000000    # 8.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v14, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v1, v7, v8, v12, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1307
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const v8, 0x800033

    invoke-direct {v7, v9, v9, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1308
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v8, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v10, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    const/4 v12, 0x0

    invoke-virtual {v7, v8, v10, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 1309
    invoke-virtual {v5, v1, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1311
    :cond_e
    new-instance v1, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;

    invoke-direct {v1, v0, v2, v3, v4}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda20;-><init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Z)V

    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1315
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v6, "\u22ef"

    const/high16 v7, 0x41a00000    # 20.0f

    const v10, -0x161d13

    const/4 v11, 0x1

    invoke-virtual {v1, v6, v7, v10, v11}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1316
    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v8, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x40800000    # 4.0f

    invoke-virtual {v8, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    const/4 v12, 0x0

    invoke-virtual {v1, v6, v12, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1317
    new-instance v6, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda21;

    invoke-direct {v6, v0, v2, v3, v4}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda21;-><init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Z)V

    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1318
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const v3, 0x800035

    invoke-direct {v2, v9, v9, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v5, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v5
.end method

.method private buildMenu(Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Z)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Profile;",
            ">;",
            "Lru/stalker/anomaly/ModLibrary$Profile;",
            "Z)V"
        }
    .end annotation

    .line 1323
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/anomaly/ModLibrary;->activeKey(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v6

    .line 1324
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1325
    const-string v0, "\u041f\u0435\u0440\u0435\u0438\u043c\u0435\u043d\u043e\u0432\u0430\u0442\u044c"

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1326
    iget-boolean v0, p2, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    if-eqz v0, :cond_0

    const-string v0, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u043e\u0431\u0449\u0438\u0435 \u0441 \u043e\u0441\u043d\u043e\u0432\u043d\u043e\u0439"

    goto :goto_0

    :cond_0
    const-string v0, "\u0421\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f"

    :goto_0
    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez p3, :cond_1

    .line 1327
    iget-object v0, p2, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    const-string v1, "main"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u0441\u0431\u043e\u0440\u043a\u0443"

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1328
    :cond_1
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const v2, 0x10302d1

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    iget-object v1, p2, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0421\u0431\u043e\u0440\u043a\u0430 \u00ab"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u00bb"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1329
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    .line 1330
    invoke-interface {v3, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    move-object v8, v1

    check-cast v8, [Ljava/lang/CharSequence;

    new-instance v1, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;

    move-object v2, p0

    move-object v5, p1

    move-object v4, p2

    move v7, p3

    invoke-direct/range {v1 .. v7}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Ljava/util/List;Ljava/lang/String;Z)V

    invoke-virtual {v0, v8, v1}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1355
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private card(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;ILandroid/widget/LinearLayout;Landroid/widget/ScrollView;)Landroid/view/View;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v3, p2

    .line 553
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v0, 0x10

    .line 554
    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 555
    iget-boolean v2, v3, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-eqz v2, :cond_0

    invoke-virtual/range {p1 .. p1}, Lru/stalker/anomaly/ModLibrary;->allOff()Z

    move-result v2

    if-nez v2, :cond_0

    move v2, v6

    goto :goto_0

    :cond_0
    move v2, v5

    .line 556
    :goto_0
    iget-object v7, v1, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    if-eqz v2, :cond_1

    const-string v8, "frame_card"

    goto :goto_1

    :cond_1
    const-string v8, "frame_card_off"

    :goto_1
    const/high16 v9, 0x41600000    # 14.0f

    const v10, -0xfdbe4ec

    const v11, 0x3de147ae    # 0.11f

    invoke-static {v7, v8, v11, v9, v10}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 557
    iget-object v7, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {v7, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v9, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x41100000    # 9.0f

    invoke-virtual {v9, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    iget-object v11, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x41800000    # 16.0f

    invoke-virtual {v11, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iget-object v12, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v12, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v4, v7, v9, v11, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 558
    iget-object v7, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    add-int/lit8 v10, p3, 0x1

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    filled-new-array {v10}, [Ljava/lang/Object;

    move-result-object v10

    const-string v11, "%02d"

    invoke-static {v9, v11, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    const v10, -0x72655f

    if-eqz v2, :cond_2

    const v11, -0x10170e

    goto :goto_2

    :cond_2
    move v11, v10

    :goto_2
    const/high16 v12, 0x41a00000    # 20.0f

    invoke-virtual {v7, v9, v12, v11, v6}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const/16 v9, 0x11

    .line 559
    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 560
    iget-object v9, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v9, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    int-to-float v8, v8

    if-eqz v2, :cond_3

    const v9, -0x661361a2

    goto :goto_3

    :cond_3
    move v9, v5

    :goto_3
    const/4 v11, 0x0

    invoke-virtual {v7, v8, v11, v11, v9}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 561
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x42080000    # 34.0f

    invoke-virtual {v9, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    const/4 v14, -0x2

    invoke-direct {v8, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v8, 0x40c00000    # 6.0f

    .line 562
    invoke-direct {v1, v3, v8, v5}, Lru/stalker/anomaly/ModManager;->coverOf(Lru/stalker/anomaly/ModLibrary$Mod;FI)Landroid/view/View;

    move-result-object v8

    if-nez v2, :cond_4

    const v9, 0x3ee66666    # 0.45f

    .line 563
    invoke-virtual {v8, v9}, Landroid/view/View;->setAlpha(F)V

    .line 564
    :cond_4
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v15, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x42d00000    # 104.0f

    invoke-virtual {v15, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    iget-object v15, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x42680000    # 58.0f

    invoke-virtual {v15, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    invoke-direct {v9, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 565
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v9, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 566
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 567
    iget-object v13, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v3}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v15

    if-eqz v2, :cond_5

    const v2, -0x161d13

    goto :goto_4

    :cond_5
    move v2, v10

    :goto_4
    const/high16 v14, 0x41680000    # 14.5f

    invoke-virtual {v13, v15, v14, v2, v6}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v13, 0x2

    .line 568
    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 569
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const v13, 0x3f733333    # 0.95f

    .line 570
    invoke-virtual {v2, v11, v13}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 571
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 572
    iget-object v2, v1, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v11, v3, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v2, v11}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModCheck$Report;

    .line 573
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v11, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 574
    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 575
    invoke-direct {v1, v3}, Lru/stalker/anomaly/ModManager;->verdict(Lru/stalker/anomaly/ModLibrary$Mod;)I

    move-result v0

    if-eqz v2, :cond_6

    iget-boolean v13, v2, Lru/stalker/anomaly/ModCheck$Report;->verified:Z

    if-eqz v13, :cond_6

    move v13, v6

    goto :goto_5

    :cond_6
    move v13, v5

    :goto_5
    invoke-direct {v1, v0, v13}, Lru/stalker/anomaly/ModManager;->statusMini(IZ)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v2, :cond_a

    .line 578
    iget-object v2, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move v13, v5

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    .line 579
    invoke-static {v14}, Lru/stalker/anomaly/ModArt;->tagIcon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_9

    const/4 v15, 0x4

    if-lt v13, v15, :cond_7

    goto :goto_8

    .line 581
    :cond_7
    invoke-direct {v1, v14, v12}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v14

    iget-object v15, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v6, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    iget-object v5, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-direct {v0, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-nez v13, :cond_8

    const/16 v5, 0x8

    goto :goto_7

    :cond_8
    const/4 v5, 0x3

    :goto_7
    invoke-virtual {v15, v0, v5}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v11, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v13, v13, 0x1

    :cond_9
    :goto_8
    const/4 v5, 0x0

    const/4 v6, 0x1

    goto :goto_6

    .line 585
    :cond_a
    iget-object v0, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v9, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 586
    iget-object v0, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-boolean v2, v3, Lru/stalker/anomaly/ModLibrary$Mod;->local:Z

    if-eqz v2, :cond_b

    const-string v2, "\u0421\u0432\u043e\u0439"

    goto :goto_9

    :cond_b
    iget-object v2, v3, Lru/stalker/anomaly/ModLibrary$Mod;->marker:Lorg/json/JSONObject;

    if-eqz v2, :cond_c

    iget-object v2, v3, Lru/stalker/anomaly/ModLibrary$Mod;->marker:Lorg/json/JSONObject;

    const-string v5, "catalog"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_c

    const-string v2, "\u0418\u0437 \u043a\u0430\u0442\u0430\u043b\u043e\u0433\u0430"

    goto :goto_9

    :cond_c
    const-string v2, "\u0421 \u0432\u0438\u0442\u0440\u0438\u043d\u044b"

    :goto_9
    iget-wide v5, v3, Lru/stalker/anomaly/ModLibrary$Mod;->size:J

    .line 587
    invoke-static {v5, v6}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x41280000    # 10.5f

    const/4 v6, 0x0

    .line 586
    invoke-virtual {v0, v2, v5, v10, v6}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/4 v2, 0x1

    .line 588
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 589
    iget-object v2, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v5, 0x3

    invoke-virtual {v2, v5}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v9, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 590
    iget-object v0, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v2, v6, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v5, 0xa

    invoke-virtual {v0, v2, v5}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v4, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 591
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 592
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 593
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 594
    new-instance v2, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v5, v1, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v2, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 595
    iget-boolean v5, v3, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    const/4 v6, 0x0

    invoke-virtual {v2, v5, v6}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 596
    new-instance v5, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda10;

    move-object/from16 v6, p1

    invoke-direct {v5, v1, v6, v3}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;)V

    invoke-virtual {v2, v5}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 597
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 598
    const-string v2, "nav_grip"

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {v1, v2, v5}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v10

    .line 599
    iget-object v2, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x42080000    # 34.0f

    invoke-virtual {v11, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iget-object v12, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x41c00000    # 24.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    invoke-direct {v5, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v11, 0x6

    invoke-virtual {v2, v5, v11}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 600
    iget-object v2, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v12, v1, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x42680000    # 58.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    const/4 v13, -0x2

    invoke-direct {v5, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v11}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 601
    new-instance v0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda11;

    invoke-direct {v0, v1, v3}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda11;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary$Mod;)V

    .line 605
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 606
    invoke-virtual {v8, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 607
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 608
    new-instance v0, Lru/stalker/anomaly/ModManager$DragReorder;

    move-object/from16 v5, p4

    move-object v2, v6

    move-object/from16 v6, p5

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/ModManager$DragReorder;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/ScrollView;)V

    invoke-virtual {v10, v0}, Landroid/widget/ImageView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v4
.end method

.method private closeArchive()V
    .locals 1

    .line 1681
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/anomaly/ModImport$Archive;->close()V

    :cond_0
    const/4 v0, 0x0

    .line 1682
    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    return-void
.end method

.method private compatCard(Lru/stalker/anomaly/ModLibrary;)Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 372
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 373
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, 0x66ec9e5e    # 5.5869992E23f

    .line 374
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ModManager;->panel(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 375
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x41100000    # 9.0f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v6, 0x41400000    # 12.0f

    invoke-virtual {v5, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x41000000    # 8.0f

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {v1, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 376
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    .line 377
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 378
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v6, 0x41380000    # 11.5f

    const v7, -0x161d13

    const-string v8, "\u0421\u041e\u0412\u041c\u0415\u0421\u0422\u0418\u041c\u041e\u0421\u0422\u042c"

    invoke-virtual {v5, v8, v6, v7, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v6, 0x3e23d70a    # 0.16f

    .line 379
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 380
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, 0x0

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 381
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-boolean v6, v0, Lru/stalker/anomaly/ModManager;->checking:Z

    if-eqz v6, :cond_0

    const-string v6, "\u041f\u0420\u041e\u0412\u0415\u0420\u042f\u042e\u2026"

    goto :goto_0

    :cond_0
    const-string v6, "\u041f\u0420\u041e\u0412\u0415\u0420\u0418\u0422\u042c"

    :goto_0
    const/high16 v10, 0x41180000    # 9.5f

    const v11, -0x1361a2

    invoke-virtual {v5, v6, v10, v11, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v6, 0x3e0f5c29    # 0.14f

    .line 382
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 383
    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-virtual {v6, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v11, 0x40000000    # 2.0f

    invoke-virtual {v10, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v12, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    invoke-virtual {v5, v6, v10, v7, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 384
    new-instance v6, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda9;

    invoke-direct {v6, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 388
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 389
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 390
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 391
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 393
    invoke-virtual/range {p1 .. p1}, Lru/stalker/anomaly/ModLibrary;->enabled()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move v5, v7

    move v6, v5

    move v10, v6

    move v11, v10

    move v12, v11

    :cond_1
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Lru/stalker/anomaly/ModLibrary$Mod;

    add-int/lit8 v12, v12, 0x1

    .line 395
    invoke-direct {v0, v13}, Lru/stalker/anomaly/ModManager;->verdict(Lru/stalker/anomaly/ModLibrary$Mod;)I

    move-result v13

    if-nez v13, :cond_2

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_2
    if-ne v13, v2, :cond_3

    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    :cond_3
    const/4 v14, 0x2

    if-ne v13, v14, :cond_4

    add-int/lit8 v10, v10, 0x1

    goto :goto_1

    :cond_4
    const/4 v14, 0x3

    if-ne v13, v14, :cond_1

    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 401
    :cond_5
    new-instance v4, Lru/stalker/anomaly/ModArt$Ring;

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v13}, Lru/stalker/anomaly/ModArt$Ring;-><init>(Landroid/content/Context;)V

    add-int v13, v5, v6

    add-int/2addr v13, v10

    add-int/2addr v13, v11

    if-nez v12, :cond_6

    const/4 v14, 0x0

    goto :goto_2

    :cond_6
    int-to-float v14, v5

    int-to-float v15, v6

    const/high16 v16, 0x3f400000    # 0.75f

    mul-float v15, v15, v16

    add-float/2addr v14, v15

    int-to-float v15, v10

    const/high16 v16, 0x3f000000    # 0.5f

    mul-float v15, v15, v16

    add-float/2addr v14, v15

    int-to-float v15, v12

    div-float/2addr v14, v15

    .line 403
    :goto_2
    iput v14, v4, Lru/stalker/anomaly/ModArt$Ring;->value:F

    .line 404
    iget-boolean v14, v0, Lru/stalker/anomaly/ModManager;->checking:Z

    if-nez v14, :cond_b

    if-ge v13, v12, :cond_7

    goto :goto_3

    :cond_7
    if-lez v11, :cond_8

    const v14, -0x1fa5b6

    goto :goto_4

    :cond_8
    if-lez v10, :cond_9

    const v14, -0x1f7ac6

    goto :goto_4

    :cond_9
    if-lez v6, :cond_a

    const v14, -0x1f80d0

    goto :goto_4

    :cond_a
    const v14, -0x7034a6

    goto :goto_4

    :cond_b
    :goto_3
    const v14, -0x72655f

    :goto_4
    iput v14, v4, Lru/stalker/anomaly/ModArt$Ring;->color:I

    if-nez v12, :cond_c

    .line 405
    const-string v13, "\u2014"

    goto :goto_6

    :cond_c
    iget-boolean v14, v0, Lru/stalker/anomaly/ModManager;->checking:Z

    if-nez v14, :cond_e

    if-ge v13, v12, :cond_d

    goto :goto_5

    :cond_d
    iget v13, v4, Lru/stalker/anomaly/ModArt$Ring;->value:F

    const/high16 v14, 0x42c80000    # 100.0f

    mul-float/2addr v13, v14

    invoke-static {v13}, Ljava/lang/Math;->round(F)I

    move-result v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, "%"

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    goto :goto_6

    :cond_e
    :goto_5
    const-string v13, "\u2026"

    :goto_6
    iput-object v13, v4, Lru/stalker/anomaly/ModArt$Ring;->big:Ljava/lang/String;

    if-nez v12, :cond_f

    .line 406
    const-string v13, "\u041d\u0415\u0422 \u041c\u041e\u0414\u041e\u0412"

    goto :goto_7

    :cond_f
    const-string v13, "\u0420\u0410\u0411\u041e\u0422\u0410\u0415\u0422"

    :goto_7
    iput-object v13, v4, Lru/stalker/anomaly/ModArt$Ring;->small:Ljava/lang/String;

    .line 407
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v15, 0x42980000    # 76.0f

    invoke-virtual {v14, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v7, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-direct {v13, v14, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 408
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 409
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    int-to-long v13, v12

    .line 410
    const-string v2, "\u043c\u043e\u0434\u0430 \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    const-string v7, "\u043c\u043e\u0434\u043e\u0432 \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e"

    const-string v15, "\u043c\u043e\u0434 \u0432\u043a\u043b\u044e\u0447\u0451\u043d"

    invoke-static {v13, v14, v15, v2, v7}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " "

    invoke-virtual {v7, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v7, "nav_mine"

    invoke-direct {v0, v7, v2}, Lru/stalker/anomaly/ModManager;->counter(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-lez v10, :cond_10

    if-lez v6, :cond_10

    if-lez v5, :cond_10

    const/4 v5, 0x0

    :cond_10
    const/4 v2, 0x4

    if-lez v5, :cond_11

    int-to-long v13, v5

    .line 412
    const-string v7, "\u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c"

    const-string v15, "\u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u044b"

    invoke-static {v13, v14, v7, v15, v15}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v7, "st_ok"

    invoke-direct {v0, v7, v5}, Lru/stalker/anomaly/ModManager;->counter(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v7, v2}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_11
    if-lez v6, :cond_12

    .line 413
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u0441 \u043f\u043e\u0434\u0441\u043a\u0430\u0437\u043a\u0430\u043c\u0438"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "st_notes"

    invoke-direct {v0, v6, v5}, Lru/stalker/anomaly/ModManager;->counter(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v6, v2}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_12
    if-lez v10, :cond_13

    .line 414
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u0447\u0430\u0441\u0442\u0438\u0447\u043d\u043e"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "st_partial"

    invoke-direct {v0, v6, v5}, Lru/stalker/anomaly/ModManager;->counter(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v6, v2}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_13
    if-lez v11, :cond_14

    .line 415
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u043d\u0435 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "st_broken"

    invoke-direct {v0, v6, v5}, Lru/stalker/anomaly/ModManager;->counter(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v6, v2}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 417
    :cond_14
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v7, 0x8

    invoke-virtual {v2, v5, v7}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 418
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private static composition(Lru/stalker/anomaly/ModCheck$Report;)Ljava/lang/String;
    .locals 8

    .line 989
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 990
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->models:I

    const-string v2, " "

    if-lez v1, :cond_0

    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->models:I

    iget v3, p0, Lru/stalker/anomaly/ModCheck$Report;->models:I

    int-to-long v3, v3

    const-string v5, "\u043c\u043e\u0434\u0435\u043b\u0438"

    const-string v6, "\u043c\u043e\u0434\u0435\u043b\u0435\u0439"

    const-string v7, "\u043c\u043e\u0434\u0435\u043b\u044c"

    invoke-static {v3, v4, v7, v5, v6}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 991
    :cond_0
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    if-lez v1, :cond_1

    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    iget v3, p0, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    int-to-long v3, v3

    const-string v5, "\u0442\u0435\u043a\u0441\u0442\u0443\u0440\u044b"

    const-string v6, "\u0442\u0435\u043a\u0441\u0442\u0443\u0440"

    const-string v7, "\u0442\u0435\u043a\u0441\u0442\u0443\u0440\u0430"

    invoke-static {v3, v4, v7, v5, v6}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 992
    :cond_1
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->sounds:I

    if-lez v1, :cond_2

    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->sounds:I

    iget v3, p0, Lru/stalker/anomaly/ModCheck$Report;->sounds:I

    int-to-long v3, v3

    const-string v5, "\u0437\u0432\u0443\u043a\u0430"

    const-string v6, "\u0437\u0432\u0443\u043a\u043e\u0432"

    const-string v7, "\u0437\u0432\u0443\u043a"

    invoke-static {v3, v4, v7, v5, v6}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 993
    :cond_2
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    if-lez v1, :cond_3

    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    iget v3, p0, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    int-to-long v3, v3

    const-string v5, "\u0441\u0446\u0435\u043d\u0430\u0440\u0438\u044f"

    const-string v6, "\u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0435\u0432"

    const-string v7, "\u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0439"

    invoke-static {v3, v4, v7, v5, v6}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 994
    :cond_3
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->configs:I

    if-lez v1, :cond_4

    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->configs:I

    iget v3, p0, Lru/stalker/anomaly/ModCheck$Report;->configs:I

    int-to-long v3, v3

    const-string v5, "\u0444\u0430\u0439\u043b\u0430 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a"

    const-string v6, "\u0444\u0430\u0439\u043b\u043e\u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a"

    const-string v7, "\u0444\u0430\u0439\u043b \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a"

    invoke-static {v3, v4, v7, v5, v6}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 995
    :cond_4
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->xmls:I

    if-lez v1, :cond_5

    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->xmls:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " xml"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 996
    :cond_5
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    if-lez v1, :cond_6

    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0448\u0435\u0439\u0434\u0435\u0440\u043e\u0432 \u0434\u043b\u044f \u041f\u041a"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 997
    :cond_6
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->total:I

    iget p0, p0, Lru/stalker/anomaly/ModCheck$Report;->total:I

    int-to-long v3, p0

    const-string p0, "\u0444\u0430\u0439\u043b\u0430"

    const-string v5, "\u0444\u0430\u0439\u043b\u043e\u0432"

    const-string v6, "\u0444\u0430\u0439\u043b"

    invoke-static {v3, v4, v6, p0, v5}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7

    const-string v0, ""

    goto :goto_0

    :cond_7
    const/16 v3, 0xa

    invoke-static {v0, v3}, Lru/stalker/anomaly/ModCheck;->join(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "."

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private confirmRemove(Lru/stalker/anomaly/ModLibrary$Mod;)V
    .locals 5

    .line 1038
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModCheck$Report;

    .line 1039
    iget-wide v1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->size:J

    invoke-static {v1, v2}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_1

    .line 1040
    iget-boolean v2, v0, Lru/stalker/anomaly/ModCheck$Report;->breaksSaves:Z

    if-nez v2, :cond_0

    iget-object v0, v0, Lru/stalker/anomaly/ModCheck$Report;->sectionsAdded:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    const-string v0, " \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u0441\u0434\u0435\u043b\u0430\u043d\u043d\u044b\u0435 \u0441 \u043d\u0438\u043c, \u043c\u043e\u0433\u0443\u0442 \u043f\u0435\u0440\u0435\u0441\u0442\u0430\u0442\u044c \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0442\u044c\u0441\u044f."

    goto :goto_0

    :cond_1
    const-string v0, ""

    .line 1041
    :goto_0
    iget-boolean v2, p1, Lru/stalker/anomaly/ModLibrary$Mod;->local:Z

    if-eqz v2, :cond_2

    const-string v2, " \u0427\u0442\u043e\u0431\u044b \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u043c\u043e\u0434, \u043f\u043e\u043d\u0430\u0434\u043e\u0431\u0438\u0442\u0441\u044f \u0435\u0433\u043e \u0430\u0440\u0445\u0438\u0432."

    goto :goto_1

    :cond_2
    const-string v2, " \u0412\u0435\u0440\u043d\u0443\u0442\u044c \u043c\u043e\u0436\u043d\u043e \u0441 \u0432\u0438\u0442\u0440\u0438\u043d\u044b."

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0424\u0430\u0439\u043b\u044b \u043c\u043e\u0434\u0430 \u0431\u0443\u0434\u0443\u0442 \u0443\u0434\u0430\u043b\u0435\u043d\u044b \u0441 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ")."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1042
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const v3, 0x10302d1

    invoke-direct {v1, v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    .line 1043
    invoke-virtual {p1}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u00ab"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb?"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 1044
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary$Mod;)V

    .line 1045
    const-string p1, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v1, 0x0

    .line 1054
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1055
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private static count(I)Ljava/lang/String;
    .locals 2

    .line 985
    new-instance v0, Ljava/util/Locale;

    const-string v1, "ru"

    invoke-direct {v0, v1}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%,d"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2c

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xa0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private counter(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 4

    .line 423
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 424
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x41880000    # 17.0f

    .line 425
    invoke-direct {p0, p1, v1}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 426
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v1, Ljava/util/Locale;

    const-string v2, "ru"

    invoke-direct {v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    const/high16 v1, 0x41280000    # 10.5f

    const v2, -0x232c1d

    const/4 v3, 0x1

    invoke-virtual {p1, p2, v1, v2, v3}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const p2, 0x3d75c28f    # 0.06f

    .line 427
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 428
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 429
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {p2}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {p2, v1, v2}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private coverOf(Lru/stalker/anomaly/ModLibrary$Mod;FI)Landroid/view/View;
    .locals 5

    .line 530
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 531
    new-instance v1, Lru/stalker/anomaly/ModArt$CoverView;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v4, p1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModCheck$Report;

    invoke-static {v3}, Lru/stalker/anomaly/ModArt;->coverFor(Lru/stalker/anomaly/ModCheck$Report;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lru/stalker/anomaly/ModArt$CoverView;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    .line 532
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v2, p2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result p2

    int-to-float p2, p2

    iput p2, v1, Lru/stalker/anomaly/ModArt$CoverView;->radius:F

    .line 533
    iput p3, v1, Lru/stalker/anomaly/ModArt$CoverView;->fade:I

    .line 534
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p3, -0x1

    invoke-direct {p2, p3, p3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 535
    iget-boolean p2, p1, Lru/stalker/anomaly/ModLibrary$Mod;->local:Z

    if-eqz p2, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object p1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-virtual {p2, p1}, Lru/stalker/anomaly/ModsPage;->shopCover(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_1

    .line 537
    new-instance p2, Lru/stalker/anomaly/ModManager$1;

    iget-object p3, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {p2, p0, p3, v1}, Lru/stalker/anomaly/ModManager$1;-><init>(Lru/stalker/anomaly/ModManager;Landroid/content/Context;Lru/stalker/anomaly/ModArt$CoverView;)V

    const/16 p3, 0x8

    .line 543
    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 544
    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, 0x1

    invoke-direct {p3, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 545
    iget-object p3, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const/16 v1, 0x384

    invoke-static {p3, p1, p2, v1}, Lru/stalker/anomaly/ModImages;->load(Landroid/content/Context;Ljava/lang/String;Landroid/widget/ImageView;I)V

    :cond_1
    return-object v0
.end method

.method private crashBanner(Lru/stalker/anomaly/ModLibrary;)Landroid/view/View;
    .locals 14

    .line 1061
    iget-object v0, p1, Lru/stalker/anomaly/ModLibrary;->gameDir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->logsDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    .line 1062
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 1065
    :cond_0
    array-length v2, v0

    const/4 v3, 0x0

    move-object v5, v1

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    aget-object v6, v0, v4

    invoke-virtual {v6}, Ljava/io/File;->isFile()Z

    move-result v7

    if-eqz v7, :cond_2

    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v7

    const-string v8, ".log"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_2

    if-eqz v5, :cond_1

    invoke-virtual {v6}, Ljava/io/File;->lastModified()J

    move-result-wide v7

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v9

    cmp-long v7, v7, v9

    if-lez v7, :cond_2

    :cond_1
    move-object v5, v6

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    if-eqz v5, :cond_d

    .line 1066
    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v6

    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "mods_crash_seen"

    const-wide/16 v8, 0x0

    invoke-interface {v0, v2, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    cmp-long v0, v6, v10

    if-gtz v0, :cond_4

    goto/16 :goto_5

    .line 1069
    :cond_4
    :try_start_0
    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v6

    .line 1070
    new-instance v2, Ljava/io/RandomAccessFile;

    const-string v0, "r"

    invoke-direct {v2, v5, v0}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-wide/32 v10, 0x10000

    sub-long v10, v6, v10

    .line 1071
    :try_start_1
    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v8

    sub-long/2addr v6, v8

    long-to-int v0, v6

    .line 1072
    new-array v0, v0, [B

    .line 1073
    invoke-virtual {v2, v8, v9}, Ljava/io/RandomAccessFile;->seek(J)V

    .line 1074
    invoke-virtual {v2, v0}, Ljava/io/RandomAccessFile;->readFully([B)V

    .line 1075
    new-instance v4, Ljava/lang/String;

    sget-object v6, Lru/stalker/anomaly/ModLibrary;->CP1251:Ljava/nio/charset/Charset;

    invoke-direct {v4, v0, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1076
    :try_start_2
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    .line 1080
    const-string v0, "FATAL ERROR"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v2, "LUA error"

    if-nez v0, :cond_5

    const-string v0, "stack trace"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-virtual {v4, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "[error]"

    invoke-virtual {v4, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_5

    return-object v1

    .line 1084
    :cond_5
    const-string v0, "\r?\n"

    invoke-virtual {v4, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 1085
    array-length v6, v0

    const/4 v7, 0x1

    sub-int/2addr v6, v7

    :goto_1
    if-ltz v6, :cond_8

    if-nez v1, :cond_8

    .line 1086
    aget-object v8, v0, v6

    .line 1087
    const-string v9, "Expression"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_6

    const-string v9, "Description"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_6

    const-string v9, "Arguments"

    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_6

    invoke-virtual {v8, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_6

    const-string v9, ".script:"

    .line 1088
    invoke-virtual {v8, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_7

    :cond_6
    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :cond_7
    add-int/lit8 v6, v6, -0x1

    goto :goto_1

    .line 1090
    :cond_8
    invoke-direct {p0, p1, v4}, Lru/stalker/anomaly/ModManager;->guess(Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object v13

    .line 1091
    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v10

    .line 1093
    const-string v0, ""

    if-eqz v1, :cond_9

    const-string v2, "^\\[error\\]\\s*"

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\n"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_9
    if-eqz v13, :cond_a

    .line 1094
    invoke-virtual {v13}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u041f\u043e\u0445\u043e\u0436\u0435, \u0434\u0435\u043b\u043e \u0432 \u043c\u043e\u0434\u0435 \u00ab"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u00bb."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_2

    :cond_a
    const-string v1, "\u041f\u043e \u0436\u0443\u0440\u043d\u0430\u043b\u0443 \u043d\u0435 \u0432\u0438\u0434\u043d\u043e, \u043a\u0430\u043a\u043e\u0439 \u043c\u043e\u0434 \u0432\u0438\u043d\u043e\u0432\u0430\u0442. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0432\u044b\u043a\u043b\u044e\u0447\u0430\u0442\u044c \u043c\u043e\u0434\u044b \u043f\u043e \u043e\u0434\u043d\u043e\u043c\u0443, \u043d\u0430\u0447\u0438\u043d\u0430\u044f \u0441 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0445 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u043d\u044b\u0445."

    :goto_2
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const v1, -0x1fa5b6

    .line 1092
    const-string v2, "\u041f\u0440\u043e\u0448\u043b\u044b\u0439 \u0437\u0430\u043f\u0443\u0441\u043a \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u0441\u044f \u0432\u044b\u043b\u0435\u0442\u043e\u043c"

    invoke-direct {p0, v1, v2, v0}, Lru/stalker/anomaly/ModManager;->banner(ILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1095
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, -0x2

    const/high16 v4, 0x41480000    # 12.5f

    const/high16 v5, 0x42080000    # 34.0f

    if-eqz v13, :cond_b

    .line 1096
    iget-boolean v6, v13, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-eqz v6, :cond_b

    .line 1097
    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-virtual {v13}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v12, "\u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u00ab"

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\u00bb"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v6, v8, v7, v5}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v6

    .line 1098
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1099
    new-instance v8, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;

    move-object v9, p0

    move-object v12, p1

    invoke-direct/range {v8 .. v13}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda45;-><init>(Lru/stalker/anomaly/ModManager;JLru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;)V

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1103
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {p1, v3, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    :cond_b
    move-object v9, p0

    .line 1105
    :goto_3
    iget-object p1, v9, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v6, "\u0421\u043a\u0440\u044b\u0442\u044c"

    invoke-interface {p1, v6, v3, v5}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    .line 1106
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1107
    new-instance v4, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda46;

    invoke-direct {v4, p0, v10, v11}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda46;-><init>(Lru/stalker/anomaly/ModManager;J)V

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1111
    iget-object v4, v9, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, v9, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x42f00000    # 120.0f

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-direct {v5, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    const/16 v6, 0x8

    if-lez v2, :cond_c

    move v3, v6

    :cond_c
    invoke-virtual {v4, v5, v3}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1112
    iget-object p1, v9, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {p1, v6}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    :catchall_0
    move-exception v0

    move-object v9, p0

    move-object p1, v0

    .line 1070
    :try_start_3
    invoke-virtual {v2}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p1
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_1

    :catch_0
    move-object v9, p0

    :catch_1
    return-object v1

    :cond_d
    :goto_5
    move-object v9, p0

    return-object v1
.end method

.method private emptyState()Landroid/view/View;
    .locals 11

    .line 489
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 490
    new-instance v1, Lru/stalker/anomaly/ModArt$CoverView;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const-string v3, "empty_mods"

    invoke-static {v2, v3}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Lru/stalker/anomaly/ModArt$CoverView;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    const/4 v2, 0x1

    .line 491
    iput v2, v1, Lru/stalker/anomaly/ModArt$CoverView;->fade:I

    .line 492
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    iput v3, v1, Lru/stalker/anomaly/ModArt$CoverView;->radius:F

    const/high16 v3, 0x3f800000    # 1.0f

    .line 493
    iput v3, v1, Lru/stalker/anomaly/ModArt$CoverView;->focusX:F

    .line 494
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 496
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 497
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v6, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    iget-object v7, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v7, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-virtual {v1, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 498
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v5, "\u0412\u0415\u0420\u0421\u0422\u0410\u041a \u041f\u0423\u0421\u0422"

    const v6, -0x161d13

    invoke-virtual {v3, v5, v4, v6, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const v4, 0x3dcccccd    # 0.1f

    .line 499
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 500
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 501
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v4, "\u0412\u043e\u0437\u044c\u043c\u0438\u0442\u0435 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u043d\u044b\u0435 \u043c\u043e\u0434\u044b \u043d\u0430 \u0432\u0438\u0442\u0440\u0438\u043d\u0435 \u0438\u043b\u0438 \u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0441\u0432\u043e\u0439 \u0438\u0437 \u0430\u0440\u0445\u0438\u0432\u0430 zip, 7z \u0438\u043b\u0438 rar \u2014 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0441\u0430\u043c \u0440\u0430\u0437\u043b\u043e\u0436\u0438\u0442 \u0444\u0430\u0439\u043b\u044b, \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442 \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u044c \u0438 \u043f\u043e\u043a\u0430\u0436\u0435\u0442, \u0447\u0442\u043e \u0431\u0443\u0434\u0435\u0442 \u0440\u0430\u0431\u043e\u0442\u0430\u0442\u044c."

    const/high16 v5, 0x41500000    # 13.0f

    const v6, -0x231b19

    const/4 v7, 0x0

    invoke-virtual {v3, v4, v5, v6, v7}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/4 v4, 0x0

    const v5, 0x3f8f5c29    # 1.12f

    .line 503
    invoke-virtual {v3, v4, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 504
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v6, 0x43be0000    # 380.0f

    invoke-virtual {v5, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    const/4 v6, -0x2

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 505
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 506
    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v5, "\u041d\u0430 \u0432\u0438\u0442\u0440\u0438\u043d\u0443"

    const/high16 v8, 0x42200000    # 40.0f

    invoke-interface {v4, v5, v2, v8}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x41600000    # 14.0f

    .line 507
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 508
    new-instance v5, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda25;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda25;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 509
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x433e0000    # 190.0f

    invoke-virtual {v9, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    invoke-direct {v5, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 510
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v5, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0441\u0432\u043e\u0439"

    invoke-interface {v2, v5, v7, v8}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    .line 511
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 512
    new-instance v4, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda26;

    invoke-direct {v4, p0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda26;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 513
    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v7, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-direct {v5, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0xa

    invoke-virtual {v4, v5, v6}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 514
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v4, 0xe

    invoke-virtual {v2, v4}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 516
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v2, 0x43700000    # 240.0f

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setMinimumHeight(I)V

    return-object v0
.end method

.method private findingBlock(Lru/stalker/anomaly/ModCheck$Finding;)Landroid/view/View;
    .locals 8

    .line 1012
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1013
    iget v1, p1, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    const/4 v2, 0x1

    const/4 v3, 0x3

    if-ne v1, v3, :cond_0

    const-string v1, "st_broken"

    goto :goto_0

    :cond_0
    iget v1, p1, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_1

    const-string v1, "st_notes"

    goto :goto_0

    :cond_1
    iget v1, p1, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    if-ne v1, v2, :cond_2

    const-string v1, "st_ok"

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    const/high16 v4, 0x41d00000    # 26.0f

    if-eqz v1, :cond_3

    .line 1014
    invoke-direct {p0, v1, v4}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 1016
    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x41500000    # 13.0f

    const v6, -0xefe8e4

    const-string v7, "i"

    invoke-virtual {v1, v7, v5, v6, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v5, 0x11

    .line 1017
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 1018
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1019
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const v6, -0x804d20

    .line 1020
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1021
    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x40000000    # 2.0f

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    const v7, -0xd5cbc0

    invoke-virtual {v5, v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1022
    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1023
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v6, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    iget-object v7, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v7, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-direct {v5, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1025
    :goto_1
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1026
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1027
    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v5, p1, Lru/stalker/anomaly/ModCheck$Finding;->title:Ljava/lang/String;

    const/high16 v6, 0x41580000    # 13.5f

    const v7, -0x161d13

    invoke-virtual {v4, v5, v6, v7, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1028
    iget-object v2, p1, Lru/stalker/anomaly/ModCheck$Finding;->detail:Ljava/lang/String;

    const/4 v4, 0x0

    if-eqz v2, :cond_4

    iget-object v2, p1, Lru/stalker/anomaly/ModCheck$Finding;->detail:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    .line 1029
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object p1, p1, Lru/stalker/anomaly/ModCheck$Finding;->detail:Ljava/lang/String;

    const/high16 v5, 0x41400000    # 12.0f

    const v6, -0x72655f

    invoke-virtual {v2, p1, v5, v6, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v2, 0x0

    const v5, 0x3f8ccccd    # 1.1f

    .line 1030
    invoke-virtual {p1, v2, v5}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1031
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1033
    :cond_4
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v3, 0xa

    invoke-virtual {p1, v2, v3}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private findingLine(Lru/stalker/anomaly/ModCheck$Finding;Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 1001
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1002
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget v2, p1, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    invoke-static {v2}, Lru/stalker/anomaly/ModManager;->levelMark(I)Ljava/lang/String;

    move-result-object v2

    iget v3, p1, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    invoke-static {v3}, Lru/stalker/anomaly/ModManager;->levelColor(I)I

    move-result v3

    const/4 v4, 0x1

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v1, v2, v5, v3, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v2, 0x11

    .line 1003
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1004
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1005
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    if-nez p2, :cond_0

    const-string p2, ""

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ": "

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    iget-object p1, p1, Lru/stalker/anomaly/ModCheck$Finding;->title:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const p2, -0x231b19

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v5, p2, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x2

    .line 1006
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1007
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v2, 0x4

    invoke-virtual {p2, v1, v2}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private gameToggle(Lru/stalker/anomaly/ModLibrary;)Landroid/view/View;
    .locals 10

    .line 329
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 330
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 331
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 332
    invoke-virtual {p1}, Lru/stalker/anomaly/ModLibrary;->allOff()Z

    move-result v1

    xor-int/lit8 v3, v1, 0x1

    .line 333
    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    if-nez v1, :cond_0

    const-string v6, "frame_card"

    goto :goto_0

    :cond_0
    const-string v6, "frame_card_off"

    :goto_0
    const/high16 v7, 0x41800000    # 16.0f

    const v8, -0x33dbe7f1    # -4.3016252E7f

    const v9, 0x3de147ae    # 0.11f

    invoke-static {v5, v6, v9, v7, v8}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 334
    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v5, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v6, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    invoke-virtual {v0, v5, v4, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 335
    const-string v2, "nav_mine"

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-direct {p0, v2, v5}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v2

    .line 336
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 337
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    if-nez v1, :cond_1

    const v1, -0x161d13

    goto :goto_1

    :cond_1
    const v1, -0x72655f

    :goto_1
    const-string v5, "\u041c\u041e\u0414\u042b \u0412 \u0418\u0413\u0420\u0415"

    const/high16 v6, 0x41500000    # 13.0f

    const/4 v7, 0x1

    invoke-virtual {v2, v5, v6, v1, v7}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x3d75c28f    # 0.06f

    .line 338
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 339
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 340
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v6, 0xa

    invoke-virtual {v2, v5, v6}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 341
    new-instance v1, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 342
    invoke-virtual {v1, v3, v4}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 343
    new-instance v2, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, p1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda14;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;)V

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 352
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 353
    new-instance p1, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda15;

    invoke-direct {p1, v1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda15;-><init>(Lru/stalker/anomaly/SettingsWidgets$SwitchView;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private guess(Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;
    .locals 9

    .line 1118
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit16 v0, v0, -0x1770

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 1119
    invoke-virtual {p2, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    .line 1122
    invoke-virtual {p1}, Lru/stalker/anomaly/ModLibrary;->enabled()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, -0x1

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModLibrary$Mod;

    .line 1123
    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v5, v3, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModCheck$Report;

    if-nez v4, :cond_1

    goto :goto_0

    .line 1125
    :cond_1
    iget-object v4, v4, Lru/stalker/anomaly/ModCheck$Report;->provides:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const-string v6, ".script"

    if-eqz v5, :cond_3

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1126
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p2, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    if-le v5, v2, :cond_2

    move-object v1, v3

    move v2, v5

    goto :goto_1

    .line 1129
    :cond_3
    invoke-virtual {p1, v3}, Lru/stalker/anomaly/ModLibrary;->index(Lru/stalker/anomaly/ModLibrary$Mod;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_4
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_0

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/ModLibrary$Entry;

    .line 1130
    iget-object v7, v5, Lru/stalker/anomaly/ModLibrary$Entry;->path:Ljava/lang/String;

    iget-object v5, v5, Lru/stalker/anomaly/ModLibrary$Entry;->path:Ljava/lang/String;

    const/16 v8, 0x2f

    invoke-virtual {v5, v8}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v7, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v5

    .line 1131
    const-string v7, "mod_"

    invoke-virtual {v5, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_5

    goto :goto_2

    .line 1132
    :cond_5
    invoke-virtual {p2, v5}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    if-le v5, v2, :cond_4

    move-object v1, v3

    move v2, v5

    goto :goto_2

    :cond_6
    return-object v1
.end method

.method private static host(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 2025
    :try_start_0
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    const-string v0, "^www\\."

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    .line 2027
    :catch_0
    const-string p0, "\u0441\u0430\u0439\u0442\u0430"

    return-object p0
.end method

.method private icon(Ljava/lang/String;F)Landroid/widget/ImageView;
    .locals 3

    .line 358
    new-instance v0, Landroid/widget/ImageView;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 359
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-static {v1, p1}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 360
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 361
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v1, p2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v2, p2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result p2

    invoke-direct {p1, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private importCode(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Ljava/lang/String;)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/anomaly/ModLibrary;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Profile;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 1444
    :try_start_0
    invoke-virtual {p3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p3

    .line 1445
    const-string v0, "SMB1:"

    invoke-virtual {p3, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_9

    .line 1446
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x5

    invoke-virtual {p3, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p3

    const/16 v3, 0x8

    invoke-static {p3, v3}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p3

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p3, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 1447
    new-instance p3, Lru/stalker/anomaly/ModLibrary$Profile;

    invoke-direct {p3}, Lru/stalker/anomaly/ModLibrary$Profile;-><init>()V

    const/4 v1, 0x1

    move v3, v1

    .line 1451
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    move v6, v5

    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const-string v8, "p"

    if-eqz v7, :cond_1

    :try_start_1
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/anomaly/ModLibrary$Profile;

    iget-object v7, v7, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    move v6, v1

    goto :goto_1

    :cond_1
    if-nez v6, :cond_8

    .line 1455
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, p3, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    .line 1456
    const-string v1, "n"

    const-string v3, "\u0421\u0431\u043e\u0440\u043a\u0430 \u0434\u0440\u0443\u0433\u0430"

    invoke-virtual {v0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p3, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    .line 1457
    const-string v1, "m"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 1458
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :goto_2
    if-eqz v0, :cond_4

    .line 1459
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v5, v3, :cond_4

    .line 1460
    invoke-virtual {v0, v5}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 1461
    const-string v4, "[a-z0-9_]+"

    invoke-virtual {v3, v4}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_3

    .line 1462
    :cond_2
    iget-object v4, p3, Lru/stalker/anomaly/ModLibrary$Profile;->order:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1463
    iget-object v4, p3, Lru/stalker/anomaly/ModLibrary$Profile;->enabled:Ljava/util/Set;

    invoke-interface {v4, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1464
    invoke-virtual {p1, v3}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object v4

    if-nez v4, :cond_3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 1466
    :cond_4
    iget-object p1, p1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModLibrary$Mod;

    iget-object v3, p3, Lru/stalker/anomaly/ModLibrary$Profile;->order:Ljava/util/List;

    iget-object v4, v0, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    iget-object v3, p3, Lru/stalker/anomaly/ModLibrary$Profile;->order:Ljava/util/List;

    iget-object v0, v0, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 1467
    :cond_6
    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1468
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1}, Lru/stalker/anomaly/ModLibrary;->activeKey(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2, v0}, Lru/stalker/anomaly/ModLibrary;->saveProfiles(Landroid/content/SharedPreferences;Ljava/util/List;Ljava/lang/String;)V

    .line 1469
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_7

    iget-object p2, p3, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0421\u0431\u043e\u0440\u043a\u0430 \u00ab"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u0430"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_5
    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_6

    :cond_7
    invoke-static {v1, v2}, Lru/stalker/anomaly/ModCheck;->join(Ljava/util/List;I)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0421\u0431\u043e\u0440\u043a\u0430 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u0430. \u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043c\u043e\u0434\u043e\u0432: "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u2014 \u043f\u043e\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0438\u0445 \u0441 \u0432\u0438\u0442\u0440\u0438\u043d\u044b"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_5

    :goto_6
    invoke-interface {p1, p2}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    goto :goto_7

    :cond_8
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0

    .line 1445
    :cond_9
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u044d\u0442\u043e \u043d\u0435 \u043a\u043e\u0434 \u0441\u0431\u043e\u0440\u043a\u0438"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :catch_0
    move-exception p1

    .line 1471
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u041a\u043e\u0434 \u043d\u0435 \u043f\u043e\u0434\u043e\u0448\u0451\u043b: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 1473
    :goto_7
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method private info(Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 2051
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v0}, Lru/stalker/anomaly/ModsPage;->tile()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2052
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const v2, -0x231b19

    const/4 v3, 0x0

    const/high16 v4, 0x41580000    # 13.5f

    invoke-virtual {v1, p1, v4, v2, v3}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/4 v1, 0x0

    const v2, 0x3f933333    # 1.15f

    .line 2053
    invoke-virtual {p1, v1, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 2054
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private install()V
    .locals 7

    .line 1761
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v4

    if-eqz v4, :cond_4

    .line 1762
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    if-nez v0, :cond_0

    goto :goto_2

    .line 1763
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1764
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v1, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0445\u043e\u0442\u044f \u0431\u044b \u043e\u0434\u0438\u043d \u0432\u0430\u0440\u0438\u0430\u043d\u0442"

    invoke-interface {v0, v1}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    return-void

    .line 1767
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_0

    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    goto :goto_1

    :cond_3
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    iget-object v0, v0, Lru/stalker/anomaly/ModImport$Archive;->title:Ljava/lang/String;

    :goto_1
    move-object v5, v0

    .line 1768
    iput-object v5, p0, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    const/4 v0, 0x1

    .line 1769
    iput-boolean v0, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    const/4 v0, 0x0

    .line 1770
    iput-boolean v0, p0, Lru/stalker/anomaly/ModManager;->importCancel:Z

    const/4 v0, 0x0

    .line 1771
    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    .line 1772
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    .line 1773
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    .line 1774
    new-instance v3, Ljava/util/ArrayList;

    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    invoke-direct {v3, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1775
    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda17;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModImport$Archive;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;)V

    invoke-interface {v6, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_4
    :goto_2
    return-void
.end method

.method private kicker(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 321
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v1, Ljava/util/Locale;

    const-string v2, "ru"

    invoke-direct {v1, v2}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const v1, -0x36402d

    const/4 v2, 0x1

    const/high16 v3, 0x41280000    # 10.5f

    invoke-virtual {v0, p1, v3, v1, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3e0f5c29    # 0.14f

    .line 322
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 323
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    const/high16 v2, -0x34000000    # -3.3554432E7f

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-object p1
.end method

.method static synthetic lambda$askName$35(Landroid/widget/EditText;Ljava/util/function/Consumer;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1488
    invoke-virtual {p0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 1489
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p2

    const/16 p3, 0x3c

    if-le p2, p3, :cond_0

    const/4 p2, 0x0

    invoke-virtual {p0, p2, p3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_0
    invoke-interface {p1, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method static synthetic lambda$gameToggle$6(Lru/stalker/anomaly/SettingsWidgets$SwitchView;Landroid/view/View;)V
    .locals 0

    .line 353
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->performClick()Z

    return-void
.end method

.method static synthetic lambda$modPage$14(Lru/stalker/anomaly/SettingsWidgets$SwitchView;Landroid/view/View;)V
    .locals 0

    .line 858
    invoke-virtual {p0}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->performClick()Z

    return-void
.end method

.method static synthetic lambda$modPage$18(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 0

    .line 883
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$modPage$19(Lru/stalker/anomaly/ModCheck$Finding;Lru/stalker/anomaly/ModCheck$Finding;)I
    .locals 0

    .line 927
    iget p1, p1, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    iget p0, p0, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    sub-int/2addr p1, p0

    return p1
.end method

.method static synthetic lambda$ratingRules$54(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2069
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$resultView$46(Lru/stalker/anomaly/ModCheck$Finding;Lru/stalker/anomaly/ModCheck$Finding;)I
    .locals 0

    .line 1827
    iget p1, p1, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    iget p0, p0, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    sub-int/2addr p1, p0

    return p1
.end method

.method private static levelColor(I)I
    .locals 1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    const p0, -0x1fa5b6

    return p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const p0, -0x1f80d0

    return p0

    :cond_1
    const/4 v0, 0x1

    if-ne p0, v0, :cond_2

    const p0, -0x7034a6

    return p0

    :cond_2
    const p0, -0x804d20

    return p0
.end method

.method private static levelMark(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    .line 226
    const-string p0, "\u2715"

    return-object p0

    :cond_0
    const/4 v0, 0x2

    if-ne p0, v0, :cond_1

    const-string p0, "!"

    return-object p0

    :cond_1
    const/4 v0, 0x1

    if-ne p0, v0, :cond_2

    const-string p0, "\u2713"

    return-object p0

    :cond_2
    const-string p0, "i"

    return-object p0
.end method

.method private lib()Lru/stalker/anomaly/ModLibrary;
    .locals 4

    .line 92
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ModsPage$Host;->gameDir()Ljava/io/File;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 94
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->lib:Lru/stalker/anomaly/ModLibrary;

    if-eqz v2, :cond_1

    iget-object v2, v2, Lru/stalker/anomaly/ModLibrary;->gameDir:Ljava/io/File;

    invoke-virtual {v0, v2}, Ljava/io/File;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    .line 95
    :cond_1
    new-instance v2, Lru/stalker/anomaly/ModLibrary;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/ModLibrary;-><init>(Ljava/io/File;)V

    iput-object v2, p0, Lru/stalker/anomaly/ModManager;->lib:Lru/stalker/anomaly/ModLibrary;

    .line 96
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 97
    iput-object v1, p0, Lru/stalker/anomaly/ModManager;->build:Lru/stalker/anomaly/ModCheck$BuildReport;

    .line 100
    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->lib:Lru/stalker/anomaly/ModLibrary;

    iget-object v1, v1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModLibrary$Mod;

    .line 101
    iget-object v2, v1, Lru/stalker/anomaly/ModLibrary$Mod;->title:Ljava/lang/String;

    if-eqz v2, :cond_4

    iget-object v2, v1, Lru/stalker/anomaly/ModLibrary$Mod;->title:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 102
    :cond_4
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v3, v1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->shopTitle(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_3

    .line 103
    iput-object v2, v1, Lru/stalker/anomaly/ModLibrary$Mod;->title:Ljava/lang/String;

    goto :goto_0

    .line 106
    :cond_5
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->lib:Lru/stalker/anomaly/ModLibrary;

    return-object v0
.end method

.method private modPage(Lru/stalker/anomaly/ModLibrary$Mod;)Landroid/view/View;
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 784
    invoke-direct {v0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v2

    .line 785
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 786
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 787
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 788
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 789
    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v7, v1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/anomaly/ModCheck$Report;

    .line 790
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/ModManager;->verdict(Lru/stalker/anomaly/ModLibrary$Mod;)I

    move-result v7

    .line 793
    new-instance v8, Landroid/widget/FrameLayout;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 794
    invoke-direct {v0, v1, v9, v5}, Lru/stalker/anomaly/ModManager;->coverOf(Lru/stalker/anomaly/ModLibrary$Mod;FI)Landroid/view/View;

    move-result-object v10

    .line 795
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v11, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 796
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 797
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 798
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x41900000    # 18.0f

    invoke-virtual {v11, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v15, 0x41200000    # 10.0f

    invoke-virtual {v14, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x41400000    # 12.0f

    invoke-virtual {v13, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    invoke-virtual {v10, v11, v14, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 799
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-boolean v12, v1, Lru/stalker/anomaly/ModLibrary$Mod;->local:Z

    if-eqz v12, :cond_0

    const-string v12, "\u0421\u0412\u041e\u0419 \u041c\u041e\u0414"

    goto :goto_0

    :cond_0
    const-string v12, "\u041c\u041e\u0414 \u0421 \u0412\u0418\u0422\u0420\u0418\u041d\u042b"

    :goto_0
    const-string v13, "\u2039\u2039  \u041c\u041e\u0418 \u041c\u041e\u0414\u042b  /  "

    invoke-virtual {v13, v12}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const v13, -0x1361a2

    const/high16 v14, 0x41380000    # 11.5f

    invoke-virtual {v11, v12, v14, v13, v5}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    const v12, 0x3e0f5c29    # 0.14f

    .line 800
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 801
    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x40800000    # 4.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x41f00000    # 30.0f

    invoke-virtual {v13, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-virtual {v14, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    const/4 v9, 0x0

    invoke-virtual {v11, v9, v12, v13, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 802
    new-instance v12, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda47;

    invoke-direct {v12, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda47;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 803
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 804
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v1}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v12

    const/high16 v13, 0x41b80000    # 23.0f

    const v14, -0x161d13

    invoke-virtual {v11, v12, v13, v14, v5}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    .line 805
    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v12, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    int-to-float v12, v12

    const/high16 v13, -0x23000000

    const/4 v15, 0x0

    invoke-virtual {v11, v12, v15, v15, v13}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/4 v12, 0x2

    .line 806
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 807
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 808
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v15, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    move/from16 v17, v5

    const/high16 v5, 0x43a50000    # 330.0f

    invoke-virtual {v15, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    const/4 v15, -0x2

    invoke-direct {v13, v5, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 809
    iget-object v5, v2, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v5

    .line 810
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    .line 811
    iget-object v13, v1, Lru/stalker/anomaly/ModLibrary$Mod;->version:Ljava/lang/String;

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_1

    const-string v13, "\u0412\u0415\u0420\u0421\u0418\u042f "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v13, v1, Lru/stalker/anomaly/ModLibrary$Mod;->version:Ljava/lang/String;

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "   |   "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 812
    :cond_1
    iget-wide v14, v1, Lru/stalker/anomaly/ModLibrary$Mod;->size:J

    invoke-static {v14, v15}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/util/Locale;

    const-string v13, "ru"

    invoke-direct {v15, v13}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v15}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "   |   "

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "-\u0419 \u0418\u0417 "

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 813
    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v5}, Lru/stalker/anomaly/ModManager;->kicker(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v13, 0x4

    invoke-virtual {v11, v13}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v10, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 814
    iget-boolean v5, v1, Lru/stalker/anomaly/ModLibrary$Mod;->local:Z

    if-eqz v5, :cond_3

    iget-object v5, v1, Lru/stalker/anomaly/ModLibrary$Mod;->source:Ljava/lang/String;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_2

    const/4 v5, 0x0

    goto :goto_1

    :cond_2
    iget-object v5, v1, Lru/stalker/anomaly/ModLibrary$Mod;->source:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "\u0418\u0437 \u0430\u0440\u0445\u0438\u0432\u0430 "

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_3
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v11, v1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-virtual {v5, v11}, Lru/stalker/anomaly/ModsPage;->shopAbout(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_1
    if-eqz v5, :cond_4

    .line 815
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_4

    .line 816
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const v13, -0x272f22

    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v11, v5, v14, v13, v9}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 817
    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 818
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 819
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x40c00000    # 6.0f

    invoke-virtual {v11, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    int-to-float v11, v11

    const/high16 v13, -0x34000000    # -3.3554432E7f

    const/4 v15, 0x0

    invoke-virtual {v5, v11, v15, v15, v13}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 820
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v15, 0x43a50000    # 330.0f

    invoke-virtual {v14, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    const/4 v15, -0x2

    invoke-direct {v13, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v14, 0x5

    invoke-virtual {v11, v13, v14}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v10, v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 822
    :cond_4
    invoke-virtual {v8, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 824
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v5, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v10, 0x10

    .line 825
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 826
    invoke-static {v7}, Lru/stalker/anomaly/ModManager;->verdictColor(I)I

    move-result v11

    const v13, 0x3f4ccccd    # 0.8f

    invoke-static {v11, v13}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v11

    invoke-direct {v0, v11}, Lru/stalker/anomaly/ModManager;->panel(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 827
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x41000000    # 8.0f

    invoke-virtual {v11, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v15, 0x40c00000    # 6.0f

    invoke-virtual {v13, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    move/from16 v16, v12

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x41600000    # 14.0f

    invoke-virtual {v12, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v10, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v5, v11, v13, v12, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 828
    invoke-static {v7}, Lru/stalker/anomaly/ModManager;->stIcon(I)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_5

    const/high16 v11, 0x42100000    # 36.0f

    .line 829
    invoke-direct {v0, v10, v11}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 830
    :cond_5
    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    if-eqz v6, :cond_6

    iget-boolean v11, v6, Lru/stalker/anomaly/ModCheck$Report;->verified:Z

    if-eqz v11, :cond_6

    move/from16 v11, v17

    goto :goto_2

    :cond_6
    move v11, v9

    :goto_2
    invoke-static {v7, v11}, Lru/stalker/anomaly/ModManager;->verdictText(IZ)Ljava/lang/String;

    move-result-object v7

    new-instance v11, Ljava/util/Locale;

    const-string v12, "ru"

    invoke-direct {v11, v12}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v11}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    const/high16 v11, 0x41480000    # 12.5f

    move/from16 v12, v17

    const v13, -0x161d13

    invoke-virtual {v10, v7, v11, v13, v12}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const v10, 0x3d75c28f    # 0.06f

    .line 831
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 832
    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x42dc0000    # 110.0f

    invoke-virtual {v10, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 833
    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v10}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    const/16 v15, 0x8

    invoke-virtual {v10, v12, v15}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 834
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const v10, 0x800035

    const/4 v12, -0x2

    invoke-direct {v7, v12, v12, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 835
    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x41400000    # 12.0f

    invoke-virtual {v10, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v12, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    invoke-virtual {v7, v9, v10, v12, v9}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 836
    invoke-virtual {v8, v5, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 837
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x43160000    # 150.0f

    invoke-virtual {v7, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    const/4 v10, -0x1

    invoke-direct {v5, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 839
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 840
    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 841
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v7, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-virtual {v8, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x41800000    # 16.0f

    invoke-virtual {v10, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x41900000    # 18.0f

    invoke-virtual {v13, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    invoke-virtual {v5, v7, v8, v10, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 842
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 845
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v7, 0x10

    .line 846
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 847
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v8, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 848
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 849
    iget-boolean v7, v1, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-eqz v7, :cond_7

    const v7, -0x1361a2

    goto :goto_3

    :cond_7
    const v7, 0x55ffffff    # 3.518437E13f

    :goto_3
    invoke-direct {v0, v7}, Lru/stalker/anomaly/ModManager;->panel(I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 850
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-virtual {v7, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v10, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v8, v7, v9, v10, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 851
    new-instance v7, Lru/stalker/anomaly/SettingsWidgets$SwitchView;

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v7, v10}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    .line 852
    iget-boolean v10, v1, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    invoke-virtual {v7, v10, v9}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 853
    new-instance v10, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda48;

    invoke-direct {v10, v0, v2, v1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda48;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;)V

    invoke-virtual {v7, v10}, Lru/stalker/anomaly/SettingsWidgets$SwitchView;->setListener(Lru/stalker/anomaly/SettingsWidgets$OnToggle;)V

    .line 854
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 855
    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-boolean v13, v1, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-eqz v13, :cond_8

    const-string v13, "\u0412\u041a\u041b\u042e\u0427\u0401\u041d"

    goto :goto_4

    :cond_8
    const-string v13, "\u0412\u042b\u041a\u041b\u042e\u0427\u0415\u041d"

    :goto_4
    iget-boolean v14, v1, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-eqz v14, :cond_9

    const v14, -0x161d13

    goto :goto_5

    :cond_9
    const v14, -0x72655f

    :goto_5
    const/high16 v12, 0x41700000    # 15.0f

    const/4 v15, 0x1

    invoke-virtual {v10, v13, v12, v14, v15}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const v12, 0x3dcccccd    # 0.1f

    .line 856
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 857
    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v12}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    const/16 v14, 0xa

    invoke-virtual {v12, v13, v14}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v8, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 858
    new-instance v10, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda49;

    invoke-direct {v10, v7}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda49;-><init>(Lru/stalker/anomaly/SettingsWidgets$SwitchView;)V

    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 859
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x42300000    # 44.0f

    invoke-virtual {v10, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    const/high16 v12, 0x3fa00000    # 1.25f

    invoke-direct {v7, v9, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 860
    iget-object v7, v2, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v7

    .line 861
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v10, "\u0412\u044b\u0448\u0435"

    const/high16 v12, 0x42280000    # 42.0f

    invoke-interface {v8, v10, v9, v12}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    .line 862
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v10, 0x3f800000    # 1.0f

    if-lez v7, :cond_a

    move v13, v10

    goto :goto_6

    :cond_a
    const v13, 0x3ecccccd    # 0.4f

    .line 863
    :goto_6
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 864
    new-instance v13, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda50;

    invoke-direct {v13, v0, v7, v2, v1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda50;-><init>(Lru/stalker/anomaly/ModManager;ILru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;)V

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 865
    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v15, v9, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v14, 0x8

    invoke-virtual {v13, v15, v14}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v4, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 866
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v13, "\u041d\u0438\u0436\u0435"

    invoke-interface {v8, v13, v9, v12}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    .line 867
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setTextSize(F)V

    .line 868
    iget-object v13, v2, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v13

    const/16 v17, 0x1

    add-int/lit8 v13, v13, -0x1

    if-ge v7, v13, :cond_b

    move v13, v10

    goto :goto_7

    :cond_b
    const v13, 0x3ecccccd    # 0.4f

    :goto_7
    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setAlpha(F)V

    .line 869
    new-instance v13, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda51;

    invoke-direct {v13, v0, v7, v2, v1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda51;-><init>(Lru/stalker/anomaly/ModManager;ILru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;)V

    invoke-virtual {v8, v13}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 870
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v7, v9, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v14, 0x8

    invoke-virtual {v2, v7, v14}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 871
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v7, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-interface {v2, v7, v9, v12}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    .line 872
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setTextSize(F)V

    const v7, -0xf5f70

    .line 873
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 874
    new-instance v7, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda52;

    invoke-direct {v7, v0, v1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda52;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary$Mod;)V

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 875
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v8, v9, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v14, 0x8

    invoke-virtual {v7, v8, v14}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 876
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 879
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v4, v1, Lru/stalker/anomaly/ModLibrary$Mod;->dir:Ljava/io/File;

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u041f\u0430\u043f\u043a\u0430 \u043c\u043e\u0434\u0430: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v7, 0x41380000    # 11.5f

    const v8, -0x72655f

    invoke-virtual {v2, v4, v7, v8, v9}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v12, 0x1

    .line 880
    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 882
    new-instance v4, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda53;

    invoke-direct {v4}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda53;-><init>()V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 885
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v7, 0xa

    invoke-virtual {v4, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v5, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v6, :cond_c

    .line 888
    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u044c\u2026"

    const-string v2, "\u042d\u0442\u043e \u0437\u0430\u043d\u0438\u043c\u0430\u0435\u0442 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0441\u0435\u043a\u0443\u043d\u0434."

    invoke-direct {v0, v8, v1, v2}, Lru/stalker/anomaly/ModManager;->banner(ILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v4, 0xc

    invoke-virtual {v2, v4}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v5, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3

    .line 893
    :cond_c
    new-instance v2, Lru/stalker/anomaly/ModArt$Flow;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x41000000    # 8.0f

    invoke-virtual {v7, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v12, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    invoke-direct {v2, v4, v7, v12}, Lru/stalker/anomaly/ModArt$Flow;-><init>(Landroid/content/Context;II)V

    .line 894
    iget v4, v6, Lru/stalker/anomaly/ModCheck$Report;->models:I

    .line 895
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v7, "cat_models"

    const-string v8, "\u041c\u041e\u0414\u0415\u041b\u0418"

    filled-new-array {v7, v8, v4}, [Ljava/lang/Object;

    move-result-object v18

    iget v4, v6, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v7, "cat_textures"

    const-string v8, "\u0422\u0415\u041a\u0421\u0422\u0423\u0420\u042b"

    filled-new-array {v7, v8, v4}, [Ljava/lang/Object;

    move-result-object v19

    iget v4, v6, Lru/stalker/anomaly/ModCheck$Report;->sounds:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v7, "cat_sounds"

    const-string v8, "\u0417\u0412\u0423\u041a\u0418"

    filled-new-array {v7, v8, v4}, [Ljava/lang/Object;

    move-result-object v20

    iget v4, v6, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    .line 896
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v7, "cat_scripts"

    const-string v8, "\u0421\u0426\u0415\u041d\u0410\u0420\u0418\u0418"

    filled-new-array {v7, v8, v4}, [Ljava/lang/Object;

    move-result-object v21

    iget v4, v6, Lru/stalker/anomaly/ModCheck$Report;->configs:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v7, "cat_dltx"

    const-string v8, "\u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418"

    filled-new-array {v7, v8, v4}, [Ljava/lang/Object;

    move-result-object v22

    iget v4, v6, Lru/stalker/anomaly/ModCheck$Report;->xmls:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v7, "cat_ui"

    const-string v8, "\u0418\u041d\u0422\u0415\u0420\u0424\u0415\u0419\u0421"

    filled-new-array {v7, v8, v4}, [Ljava/lang/Object;

    move-result-object v23

    iget v4, v6, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    .line 897
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const-string v7, "cat_shaders"

    const-string v8, "\u0428\u0415\u0419\u0414\u0415\u0420\u042b \u041f\u041a"

    filled-new-array {v7, v8, v4}, [Ljava/lang/Object;

    move-result-object v24

    filled-new-array/range {v18 .. v24}, [[Ljava/lang/Object;

    move-result-object v4

    move v7, v9

    :goto_8
    const/4 v8, 0x7

    if-ge v7, v8, :cond_e

    .line 898
    aget-object v8, v4, v7

    .line 899
    aget-object v12, v8, v16

    check-cast v12, Ljava/lang/Integer;

    invoke-virtual {v12}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-nez v12, :cond_d

    goto/16 :goto_9

    .line 900
    :cond_d
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v12, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v14, 0x10

    .line 901
    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 902
    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const v15, 0x3de147ae    # 0.11f

    const v14, -0xfedefea

    const-string v11, "frame_card_off"

    const/high16 v10, 0x41400000    # 12.0f

    invoke-static {v13, v11, v15, v10, v14}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 903
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x41000000    # 8.0f

    invoke-virtual {v11, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v15, 0x40e00000    # 7.0f

    invoke-virtual {v13, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    iget-object v15, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v15, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x40e00000    # 7.0f

    invoke-virtual {v10, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-virtual {v12, v11, v13, v15, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 904
    aget-object v10, v8, v9

    check-cast v10, Ljava/lang/String;

    const/high16 v11, 0x42000000    # 32.0f

    invoke-direct {v0, v10, v11}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v10

    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 905
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v10, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v15, 0x1

    .line 906
    invoke-virtual {v10, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 907
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    aget-object v13, v8, v15

    check-cast v13, Ljava/lang/String;

    const/high16 v14, 0x41180000    # 9.5f

    const v9, -0x72655f

    invoke-virtual {v11, v13, v14, v9, v15}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    const v9, 0x3df5c28f    # 0.12f

    .line 908
    invoke-virtual {v11, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 909
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 910
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    aget-object v8, v8, v16

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static {v8}, Lru/stalker/anomaly/ModManager;->count(I)Ljava/lang/String;

    move-result-object v8

    const/high16 v11, 0x41880000    # 17.0f

    const v13, -0x161d13

    invoke-virtual {v9, v8, v11, v13, v15}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 911
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v8}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    const/4 v11, 0x7

    invoke-virtual {v8, v9, v11}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v12, v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 912
    new-instance v8, Landroid/view/ViewGroup$LayoutParams;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x42f80000    # 124.0f

    invoke-virtual {v9, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    const/4 v14, -0x2

    invoke-direct {v8, v9, v14}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v12, v8}, Lru/stalker/anomaly/ModArt$Flow;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_9
    add-int/lit8 v7, v7, 0x1

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v11, 0x41480000    # 12.5f

    goto/16 :goto_8

    .line 914
    :cond_e
    const-string v4, "\u0427\u0422\u041e \u0412\u041d\u0423\u0422\u0420\u0418"

    invoke-direct {v0, v4}, Lru/stalker/anomaly/ModManager;->sectionHead(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v8, 0xe

    invoke-virtual {v7, v8}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v5, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 915
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v14, 0x8

    invoke-virtual {v4, v14}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v5, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 918
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 919
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 920
    invoke-virtual {v4, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v7, 0x44ec9e5e

    .line 921
    invoke-direct {v0, v7}, Lru/stalker/anomaly/ModManager;->panel(I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 922
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v7, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v9, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v10, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v11, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    invoke-virtual {v4, v7, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 923
    const-string v7, "\u0421\u041e\u0412\u041c\u0415\u0421\u0422\u0418\u041c\u041e\u0421\u0422\u042c"

    invoke-direct {v0, v7}, Lru/stalker/anomaly/ModManager;->sectionHead(Ljava/lang/String;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 924
    new-instance v7, Ljava/util/ArrayList;

    iget-object v8, v6, Lru/stalker/anomaly/ModCheck$Report;->findings:Ljava/util/List;

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 925
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->build:Lru/stalker/anomaly/ModCheck$BuildReport;

    if-nez v8, :cond_f

    const/4 v8, 0x0

    goto :goto_a

    :cond_f
    iget-object v8, v8, Lru/stalker/anomaly/ModCheck$BuildReport;->perMod:Ljava/util/Map;

    iget-object v9, v1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    :goto_a
    if-eqz v8, :cond_10

    .line 926
    iget-boolean v9, v1, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-eqz v9, :cond_10

    invoke-interface {v7, v8}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 927
    :cond_10
    new-instance v8, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda54;

    invoke-direct {v8}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda54;-><init>()V

    invoke-static {v7, v8}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 928
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_11

    new-instance v8, Lru/stalker/anomaly/ModCheck$Finding;

    const-string v9, "\u041d\u0438\u0447\u0435\u0433\u043e \u043c\u0435\u0448\u0430\u044e\u0449\u0435\u0433\u043e \u043d\u0435 \u043d\u0430\u0448\u043b\u043e\u0441\u044c"

    const-string v10, "\u041c\u043e\u0434 \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c \u0441 \u043d\u0430\u0448\u0438\u043c \u043f\u043e\u0440\u0442\u043e\u043c \u0438 \u0441 \u0434\u0440\u0443\u0433\u0438\u043c\u0438 \u0432\u043a\u043b\u044e\u0447\u0451\u043d\u043d\u044b\u043c\u0438 \u043c\u043e\u0434\u0430\u043c\u0438."

    const/4 v12, 0x1

    invoke-direct {v8, v12, v9, v10}, Lru/stalker/anomaly/ModCheck$Finding;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    invoke-interface {v7, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_11
    const/4 v12, 0x1

    .line 929
    :goto_b
    iget-boolean v8, v6, Lru/stalker/anomaly/ModCheck$Report;->verified:Z

    if-eqz v8, :cond_12

    new-instance v8, Lru/stalker/anomaly/ModCheck$Finding;

    const-string v9, "\u041f\u0435\u0440\u0435\u043d\u0435\u0441\u0451\u043d \u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d \u043d\u0430\u043c\u0438"

    const-string v10, "\u041c\u043e\u0434 \u0441 \u0432\u0438\u0442\u0440\u0438\u043d\u044b: \u0434\u0432\u0438\u0436\u043a\u043e\u0432\u044b\u0435 \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u043e\u0441\u0442\u0438 \u0438 \u0448\u0435\u0439\u0434\u0435\u0440\u044b \u043f\u0435\u0440\u0435\u043d\u0435\u0441\u0435\u043d\u044b \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u044b, \u043f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u043e \u043d\u0430 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0435."

    invoke-direct {v8, v12, v9, v10}, Lru/stalker/anomaly/ModCheck$Finding;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    const/4 v9, 0x0

    invoke-interface {v7, v9, v8}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 930
    :cond_12
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_c
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_13

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lru/stalker/anomaly/ModCheck$Finding;

    invoke-direct {v0, v8}, Lru/stalker/anomaly/ModManager;->findingBlock(Lru/stalker/anomaly/ModCheck$Finding;)Landroid/view/View;

    move-result-object v8

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v10, 0x9

    invoke-virtual {v9, v10}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_c

    .line 931
    :cond_13
    iget-boolean v1, v1, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-nez v1, :cond_14

    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v7, "\u041c\u043e\u0434 \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d: \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u044c \u0441 \u0434\u0440\u0443\u0433\u0438\u043c\u0438 \u043c\u043e\u0434\u0430\u043c\u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u0442\u0441\u044f \u0434\u043b\u044f \u0432\u043a\u043b\u044e\u0447\u0451\u043d\u043d\u044b\u0445."

    const/high16 v8, 0x41380000    # 11.5f

    const v9, -0x72655f

    const/4 v10, 0x0

    invoke-virtual {v1, v7, v8, v9, v10}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v14, 0x8

    invoke-virtual {v7, v14}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_14
    const/4 v12, 0x1

    .line 932
    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 933
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/4 v14, -0x2

    invoke-direct {v1, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 934
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 935
    invoke-virtual {v1, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, 0x44ec9e5e

    .line 936
    invoke-direct {v0, v4}, Lru/stalker/anomaly/ModManager;->panel(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 937
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v4, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x41600000    # 14.0f

    invoke-virtual {v7, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v9, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v10, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-virtual {v1, v4, v7, v9, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 938
    const-string v4, "\u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u042f"

    invoke-direct {v0, v4}, Lru/stalker/anomaly/ModManager;->sectionHead(Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 939
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 940
    const-string v7, "nav_saves"

    const/high16 v8, 0x42380000    # 46.0f

    invoke-direct {v0, v7, v8}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 942
    iget-boolean v7, v6, Lru/stalker/anomaly/ModCheck$Report;->newGameOnly:Z

    if-eqz v7, :cond_15

    .line 944
    const-string v7, "\u041d\u0423\u0416\u041d\u0410 \u041d\u041e\u0412\u0410\u042f \u0418\u0413\u0420\u0410"

    const-string v8, "\u041c\u043e\u0434 \u043c\u0435\u043d\u044f\u0435\u0442 \u043a\u0430\u0440\u0442\u044b \u0438\u043b\u0438 \u0441\u043f\u0430\u0432\u043d \u2014 \u0441\u043e \u0441\u0442\u0430\u0440\u044b\u043c\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f\u043c\u0438 \u043e\u043d \u043d\u0435 \u0437\u0430\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442."

    goto :goto_d

    .line 945
    :cond_15
    iget-boolean v7, v6, Lru/stalker/anomaly/ModCheck$Report;->breaksSaves:Z

    if-eqz v7, :cond_16

    .line 947
    const-string v7, "\u0412\u041a\u041b\u042e\u0427\u0410\u0422\u042c \u2014 \u0421\u041c\u0415\u041b\u041e, \u0421\u041d\u0418\u041c\u0410\u0422\u042c \u2014 \u041e\u0421\u0422\u041e\u0420\u041e\u0416\u041d\u041e"

    const-string v8, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u0441\u0434\u0435\u043b\u0430\u043d\u043d\u044b\u0435 \u0441 \u043c\u043e\u0434\u043e\u043c, \u0431\u0435\u0437 \u043d\u0435\u0433\u043e \u043c\u043e\u0433\u0443\u0442 \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c\u0441\u044f. \u0414\u043b\u044f \u043e\u043f\u044b\u0442\u043e\u0432 \u0437\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0431\u043e\u0440\u043a\u0443 \u0441\u043e \u0441\u0432\u043e\u0438\u043c\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f\u043c\u0438."

    goto :goto_d

    .line 950
    :cond_16
    const-string v7, "\u041c\u041e\u0416\u041d\u041e \u0412 \u041b\u042e\u0411\u041e\u0419 \u041c\u041e\u041c\u0415\u041d\u0422"

    const-string v8, "\u041c\u043e\u0434 \u043d\u0435 \u0434\u043e\u0431\u0430\u0432\u043b\u044f\u0435\u0442 \u0432 \u043c\u0438\u0440 \u043d\u0438\u0447\u0435\u0433\u043e, \u0447\u0442\u043e \u043f\u043e\u043f\u0430\u0434\u0430\u0435\u0442 \u0432 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f: \u0432\u043a\u043b\u044e\u0447\u0430\u0439\u0442\u0435 \u0438 \u0432\u044b\u043a\u043b\u044e\u0447\u0430\u0439\u0442\u0435 \u043f\u043e\u0441\u0440\u0435\u0434\u0438 \u043f\u0440\u043e\u0445\u043e\u0436\u0434\u0435\u043d\u0438\u044f."

    .line 952
    :goto_d
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v9, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x1

    .line 953
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 954
    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v11, 0x41500000    # 13.0f

    const v13, -0x161d13

    invoke-virtual {v10, v7, v11, v13, v12}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const v10, 0x3d75c28f    # 0.06f

    .line 955
    invoke-virtual {v7, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 956
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 957
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x41380000    # 11.5f

    const v11, -0x72655f

    const/4 v12, 0x0

    invoke-virtual {v7, v8, v10, v11, v12}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const v8, 0x3f8ccccd    # 1.1f

    const/4 v15, 0x0

    .line 958
    invoke-virtual {v7, v15, v8}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 959
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v10, 0x4

    invoke-virtual {v8, v10}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v9, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 960
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    invoke-direct {v8, v12, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v10, 0xa

    invoke-virtual {v7, v8, v10}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 961
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v7, v10}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v1, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 962
    iget-boolean v4, v6, Lru/stalker/anomaly/ModCheck$Report;->breaksSaves:Z

    if-nez v4, :cond_18

    iget-boolean v4, v6, Lru/stalker/anomaly/ModCheck$Report;->newGameOnly:Z

    if-eqz v4, :cond_17

    goto :goto_e

    :cond_17
    const/16 v10, 0xa

    goto :goto_f

    .line 963
    :cond_18
    :goto_e
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v6, "\u041d\u043e\u0432\u0430\u044f \u0441\u0431\u043e\u0440\u043a\u0430"

    const/high16 v7, 0x42100000    # 36.0f

    const/4 v9, 0x0

    invoke-interface {v4, v6, v9, v7}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v6, 0x41480000    # 12.5f

    .line 964
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextSize(F)V

    .line 965
    new-instance v6, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda55;

    invoke-direct {v6, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda55;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 966
    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x435c0000    # 220.0f

    invoke-virtual {v8, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    const/4 v14, -0x2

    invoke-direct {v7, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v10, 0xa

    invoke-virtual {v6, v7, v10}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 968
    :goto_f
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v4, v10}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 969
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v4, 0xe

    invoke-virtual {v1, v4}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v5, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3
.end method

.method private move(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;I)V
    .locals 0

    .line 758
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lru/stalker/anomaly/ModLibrary;->move(Lru/stalker/anomaly/ModLibrary$Mod;I)V

    .line 759
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->rebuild()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 761
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 763
    :goto_0
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method private needsCheck(Lru/stalker/anomaly/ModLibrary;)Z
    .locals 7

    .line 521
    iget-object v0, p1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModLibrary$Mod;

    .line 522
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->reportStamp:Ljava/util/Map;

    iget-object v4, v1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-eqz v3, :cond_1

    .line 523
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v1}, Lru/stalker/anomaly/ModManager;->stamp(Lru/stalker/anomaly/ModLibrary$Mod;)J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-eqz v1, :cond_0

    :cond_1
    return v2

    .line 525
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->build:Lru/stalker/anomaly/ModCheck$BuildReport;

    if-nez v0, :cond_3

    iget-object p1, p1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    return v2

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method private newBuildCard(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;)Landroid/view/View;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/anomaly/ModLibrary;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Profile;",
            ">;)",
            "Landroid/view/View;"
        }
    .end annotation

    .line 1359
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1360
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    .line 1361
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1362
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1363
    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x41400000    # 12.0f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v4, 0x66100d16

    .line 1364
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1365
    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v6, 0x40e00000    # 7.0f

    invoke-virtual {v5, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    int-to-float v5, v5

    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x40a00000    # 5.0f

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    int-to-float v6, v6

    const v7, -0x77232c1d

    invoke-virtual {v3, v4, v7, v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(IIFF)V

    .line 1366
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1367
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v4, "+"

    const/high16 v5, 0x42080000    # 34.0f

    const v6, -0x161d13

    invoke-virtual {v3, v4, v5, v6, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1368
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1369
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1370
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v4, "\u041d\u043e\u0432\u0430\u044f \u0441\u0431\u043e\u0440\u043a\u0430"

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v3, v4, v5, v6, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1371
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1372
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1373
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v3, "\u0441 \u0442\u0435\u043c, \u0447\u0442\u043e \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u0441\u0435\u0439\u0447\u0430\u0441"

    const/high16 v4, 0x41300000    # 11.0f

    const v5, -0x72655f

    const/4 v6, 0x0

    invoke-virtual {v1, v3, v4, v5, v6}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1374
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1375
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v1, v2, v4, v3, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1376
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1377
    new-instance v1, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private notesStrip(Lru/stalker/anomaly/ModLibrary;)Landroid/view/View;
    .locals 10

    .line 453
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->build:Lru/stalker/anomaly/ModCheck$BuildReport;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    iget-boolean v0, p0, Lru/stalker/anomaly/ModManager;->checking:Z

    if-eqz v0, :cond_0

    goto/16 :goto_3

    .line 454
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 455
    invoke-virtual {p1}, Lru/stalker/anomaly/ModLibrary;->enabled()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModLibrary$Mod;

    .line 456
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->build:Lru/stalker/anomaly/ModCheck$BuildReport;

    iget-object v3, v3, Lru/stalker/anomaly/ModCheck$BuildReport;->perMod:Ljava/util/Map;

    iget-object v4, v2, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-nez v3, :cond_2

    goto :goto_0

    .line 458
    :cond_2
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModCheck$Finding;

    .line 459
    iget v5, v4, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    const/4 v6, 0x2

    if-lt v5, v6, :cond_3

    iget-object v5, v4, Lru/stalker/anomaly/ModCheck$Finding;->title:Ljava/lang/String;

    const-string v6, "\u041f\u0435\u0440\u0435\u043a\u0440\u044b\u0442 "

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_4

    goto :goto_1

    .line 460
    :cond_4
    invoke-virtual {v2}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v5

    iget-object v4, v4, Lru/stalker/anomaly/ModCheck$Finding;->title:Ljava/lang/String;

    filled-new-array {v5, v4}, [Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 463
    :cond_5
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    return-object v1

    .line 464
    :cond_6
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {p1, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 465
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 466
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, 0x40e07f30

    const v5, 0x10e07f30

    filled-new-array {v4, v5}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 467
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 468
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    const v4, 0x70e07f30

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 469
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 470
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v3, 0x41400000    # 12.0f

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x41100000    # 9.0f

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-virtual {p1, v2, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 471
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    .line 472
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 473
    const-string v4, "st_notes"

    const/high16 v5, 0x41b00000    # 22.0f

    invoke-direct {p0, v4, v5}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 474
    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v5, "\u041d\u0410 \u0427\u0422\u041e \u041e\u0411\u0420\u0410\u0422\u0418\u0422\u042c \u0412\u041d\u0418\u041c\u0410\u041d\u0418\u0415"

    const v6, -0x161d13

    invoke-virtual {v4, v5, v3, v6, v1}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const v5, 0x3e0f5c29    # 0.14f

    .line 475
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 476
    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    const/16 v7, 0x8

    invoke-virtual {v5, v6, v7}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 477
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v2, 0x0

    move v4, v2

    .line 478
    :goto_2
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    const/4 v6, 0x3

    if-ge v4, v5, :cond_7

    if-ge v4, v6, :cond_7

    .line 479
    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/String;

    aget-object v7, v7, v1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u00ab"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\u00bb \u2014 "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const v7, -0x231b19

    invoke-virtual {v5, v6, v3, v7, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 480
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 481
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 482
    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v7, 0x4

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {p1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    .line 484
    :cond_7
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v6, :cond_8

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v6

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0438 \u0435\u0449\u0451 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u2014 \u043d\u0430 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430\u0445 \u043c\u043e\u0434\u043e\u0432"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v3, 0x41300000    # 11.0f

    const v4, -0x72655f

    invoke-virtual {v1, v0, v3, v4, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v1, v6}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_8
    return-object p1

    :cond_9
    :goto_3
    return-object v1
.end method

.method private opened(Landroid/net/Uri;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 1649
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->closeArchive()V

    const/4 v0, 0x0

    .line 1650
    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    .line 1651
    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    const/4 v0, 0x1

    .line 1652
    iput-boolean v0, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    .line 1653
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->importStage:Ljava/lang/String;

    const-wide/16 v0, 0x0

    .line 1654
    iput-wide v0, p0, Lru/stalker/anomaly/ModManager;->importTotal:J

    iput-wide v0, p0, Lru/stalker/anomaly/ModManager;->importDone:J

    .line 1655
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    .line 1656
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/ModManager;Landroid/net/Uri;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private optionsView()Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    .line 1686
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 1687
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v3, 0x66ec9e5e    # 5.5869992E23f

    .line 1688
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ModManager;->panel(I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1689
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-virtual {v5, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v6, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v7, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v1, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1690
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v4, "\u041d\u041e\u0412\u042b\u0419 \u041c\u041e\u0414"

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1691
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    iget-object v4, v4, Lru/stalker/anomaly/ModImport$Archive;->fileName:Ljava/lang/String;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    iget-wide v5, v5, Lru/stalker/anomaly/ModImport$Archive;->fileSize:J

    invoke-static {v5, v6}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    .line 1692
    invoke-virtual {v6}, Lru/stalker/anomaly/ModImport$Archive;->unpacked()J

    move-result-wide v6

    invoke-static {v6, v7}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 \u0432 \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u0430\u043d\u043d\u043e\u043c \u0432\u0438\u0434\u0435 \u043e\u043a\u043e\u043b\u043e "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41380000    # 11.5f

    const v6, -0x72655f

    const/4 v7, 0x0

    .line 1691
    invoke-virtual {v3, v4, v5, v6, v7}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1693
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v8, 0x4

    invoke-virtual {v4, v8}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1694
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    .line 1695
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1696
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v9, "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435"

    const/high16 v10, 0x41500000    # 13.0f

    const v11, -0x231b19

    invoke-virtual {v4, v9, v10, v11, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x42b40000    # 90.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    const/4 v13, -0x2

    invoke-direct {v9, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1697
    new-instance v4, Landroid/widget/EditText;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v9}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1698
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const v9, -0x161d13

    .line 1699
    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v12, 0x41600000    # 14.0f

    .line 1700
    invoke-virtual {v4, v12}, Landroid/widget/EditText;->setTextSize(F)V

    .line 1701
    invoke-virtual {v4, v2}, Landroid/widget/EditText;->setSingleLine(Z)V

    .line 1702
    new-instance v14, Lru/stalker/anomaly/ModManager$2;

    invoke-direct {v14, v0}, Lru/stalker/anomaly/ModManager$2;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v4, v14}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 1707
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v14, v7, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1708
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v14, 0x8

    invoke-virtual {v4, v14}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1709
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    iget-object v3, v3, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-gt v3, v2, :cond_0

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    iget-boolean v3, v3, Lru/stalker/anomaly/ModImport$Archive;->fomod:Z

    if-eqz v3, :cond_5

    .line 1710
    :cond_0
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    iget-boolean v4, v4, Lru/stalker/anomaly/ModImport$Archive;->fomod:Z

    if-eqz v4, :cond_1

    const-string v4, "\u0412 \u0430\u0440\u0445\u0438\u0432\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a \u2014 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435, \u0447\u0442\u043e \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u0442\u044c:"

    goto :goto_0

    :cond_1
    const-string v4, "\u0412 \u0430\u0440\u0445\u0438\u0432\u0435 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0432\u0430\u0440\u0438\u0430\u043d\u0442\u043e\u0432 \u2014 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435, \u0447\u0442\u043e \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u0442\u044c. \u0412\u044b\u0431\u0440\u0430\u043d\u043d\u043e\u0435 \u0441\u0442\u0430\u0432\u0438\u0442\u0441\u044f \u043f\u043e \u043f\u043e\u0440\u044f\u0434\u043a\u0443, \u043f\u043e\u0437\u0434\u043d\u0435\u0435 \u043f\u0435\u0440\u0435\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u0440\u0430\u043d\u043d\u0435\u0435:"

    :goto_0
    const/high16 v15, 0x41480000    # 12.5f

    invoke-virtual {v3, v4, v15, v11, v7}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v11, 0xa

    .line 1711
    invoke-virtual {v4, v11}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    .line 1710
    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1713
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    iget-object v3, v3, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lru/stalker/anomaly/ModImport$Option;

    .line 1714
    iget-object v14, v15, Lru/stalker/anomaly/ModImport$Option;->group:Ljava/lang/String;

    invoke-virtual {v14}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-nez v14, :cond_2

    iget-object v14, v15, Lru/stalker/anomaly/ModImport$Option;->group:Ljava/lang/String;

    invoke-virtual {v14, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_2

    .line 1715
    iget-object v4, v15, Lru/stalker/anomaly/ModImport$Option;->group:Ljava/lang/String;

    .line 1716
    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v10, Ljava/util/Locale;

    const-string v13, "ru"

    invoke-direct {v10, v13}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v10}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v14, v10}, Lru/stalker/anomaly/ModsPage;->section(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v13, v11}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v1, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1718
    :cond_2
    new-instance v10, Landroid/widget/CheckBox;

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v10, v13}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    .line 1719
    iget-object v13, v15, Lru/stalker/anomaly/ModImport$Option;->title:Ljava/lang/String;

    iget-boolean v14, v15, Lru/stalker/anomaly/ModImport$Option;->required:Z

    if-eqz v14, :cond_3

    const-string v14, " (\u043e\u0431\u044f\u0437\u0430\u0442\u0435\u043b\u044c\u043d\u043e)"

    goto :goto_2

    :cond_3
    const-string v14, ""

    :goto_2
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    .line 1720
    invoke-virtual {v10, v9}, Landroid/widget/CheckBox;->setTextColor(I)V

    const/high16 v11, 0x41580000    # 13.5f

    .line 1721
    invoke-virtual {v10, v11}, Landroid/widget/CheckBox;->setTextSize(F)V

    .line 1722
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    invoke-interface {v11, v15}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v11

    invoke-virtual {v10, v11}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 1723
    iget-boolean v11, v15, Lru/stalker/anomaly/ModImport$Option;->required:Z

    xor-int/2addr v11, v2

    invoke-virtual {v10, v11}, Landroid/widget/CheckBox;->setEnabled(Z)V

    .line 1724
    new-instance v11, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda28;

    invoke-direct {v11, v0, v15}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda28;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModImport$Option;)V

    invoke-virtual {v10, v11}, Landroid/widget/CheckBox;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1735
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v11, v8}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v1, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1736
    iget-object v10, v15, Lru/stalker/anomaly/ModImport$Option;->about:Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_4

    .line 1737
    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v11, v15, Lru/stalker/anomaly/ModImport$Option;->about:Ljava/lang/String;

    invoke-virtual {v10, v11, v5, v6, v7}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const/4 v11, 0x3

    .line 1738
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1739
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x42000000    # 32.0f

    invoke-virtual {v11, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    invoke-virtual {v10, v11, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1740
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_4
    const/high16 v10, 0x41500000    # 13.0f

    const/16 v11, 0xa

    const/4 v13, -0x2

    const/16 v14, 0x8

    goto/16 :goto_1

    .line 1744
    :cond_5
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1745
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v5, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c"

    const/high16 v6, 0x42280000    # 42.0f

    invoke-interface {v4, v5, v2, v6}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    .line 1746
    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1747
    new-instance v4, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda29;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda29;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1748
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x43820000    # 260.0f

    invoke-virtual {v5, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    const/4 v8, -0x2

    invoke-direct {v4, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1749
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v4, "\u0414\u0440\u0443\u0433\u043e\u0439 \u0430\u0440\u0445\u0438\u0432"

    invoke-interface {v2, v4, v7, v6}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x41500000    # 13.0f

    .line 1750
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1751
    new-instance v4, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda30;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda30;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1755
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x432a0000    # 170.0f

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    const/4 v8, -0x2

    invoke-direct {v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v6, 0x8

    invoke-virtual {v4, v5, v6}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1756
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v4, 0xe

    invoke-virtual {v2, v4}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v1
.end method

.method private orderBar()Landroid/view/View;
    .locals 7

    .line 435
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 436
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 437
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const/high16 v2, 0x41900000    # 18.0f

    const v3, -0x19dfe6ed

    const-string v4, "frame_bar"

    const v5, 0x3e4ccccd    # 0.2f

    invoke-static {v1, v4, v5, v2, v3}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 438
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v2, 0x41800000    # 16.0f

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41400000    # 12.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v6, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v0, v1, v3, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 439
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v3, "\u21c5"

    const v4, -0x1361a2

    const/4 v5, 0x1

    invoke-virtual {v1, v3, v2, v4, v5}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 440
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 441
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v2, 0x41600000    # 14.0f

    const v3, -0x161d13

    const-string v4, "\u041f\u041e\u0420\u042f\u0414\u041e\u041a \u0417\u0410\u0413\u0420\u0423\u0417\u041a\u0418"

    invoke-virtual {v1, v4, v2, v3, v5}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x3e23d70a    # 0.16f

    .line 442
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 443
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v2}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    const/16 v4, 0xa

    invoke-virtual {v2, v3, v4}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 444
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v2, 0x41180000    # 9.5f

    const v3, -0x72655f

    const-string v4, "\u0422\u042f\u041d\u0418\u0422\u0415 \u0417\u0410 \u283f \u2014 \u041f\u041e\u0420\u042f\u0414\u041e\u041a"

    invoke-virtual {v1, v4, v2, v3, v5}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x3dcccccd    # 0.1f

    .line 445
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const v2, 0x800005

    .line 446
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 447
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private panel(I)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 367
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const/high16 v0, 0x41900000    # 18.0f

    const v1, -0x19dfe6ed

    const-string v2, "frame_panel"

    const v3, 0x3e051eb8    # 0.13f

    invoke-static {p1, v2, v3, v0, v1}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    return-object p1
.end method

.method private ratingRules(Ljava/lang/Runnable;)V
    .locals 4

    const/4 v0, 0x1

    .line 2063
    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->ratingRules(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz p1, :cond_0

    .line 2064
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u0432\u043e\u0439 \u043c\u043e\u0434 \u0438\u0437 \u0430\u0440\u0445\u0438\u0432\u0430 \u0432\u044b\u043a\u043b\u044e\u0447\u0430\u0435\u0442 \u0440\u0435\u0439\u0442\u0438\u043d\u0433: \u043f\u043e\u043a\u0430 \u043e\u043d \u0432\u043a\u043b\u044e\u0447\u0451\u043d, \u043e\u043f\u044b\u0442, \u0440\u0435\u0439\u0442\u0438\u043d\u0433, \u043c\u0435\u0434\u0430\u043b\u0438 \u0438 \u0441\u0435\u0437\u043e\u043d \u043d\u0435 \u0437\u0430\u0441\u0447\u0438\u0442\u044b\u0432\u0430\u044e\u0442\u0441\u044f. \u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0435\u0433\u043e \u0432 \u00ab\u041c\u043e\u0438\u0445 \u043c\u043e\u0434\u0430\u0445\u00bb \u2014 \u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0430\u044f \u0438\u0433\u0440\u0430 \u0441\u043d\u043e\u0432\u0430 \u043f\u043e\u0439\u0434\u0451\u0442 \u0432 \u0440\u0435\u0439\u0442\u0438\u043d\u0433.\n\n"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2066
    :cond_0
    new-instance v1, Lru/stalker/anomaly/Lang$Builder;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const v3, 0x10302d1

    invoke-direct {v1, v2, v3}, Lru/stalker/anomaly/Lang$Builder;-><init>(Landroid/content/Context;I)V

    if-eqz p1, :cond_1

    .line 2067
    const-string v2, "\u0421\u0432\u043e\u0439 \u043c\u043e\u0434 \u2014 \u0431\u0435\u0437 \u0440\u0435\u0439\u0442\u0438\u043d\u0433\u0430"

    goto :goto_0

    :cond_1
    const-string v2, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433 \u0438 \u043c\u043e\u0434\u044b"

    :goto_0
    invoke-virtual {v1, v2}, Lru/stalker/anomaly/Lang$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    .line 2068
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz p1, :cond_2

    .line 2069
    new-instance v2, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda4;

    invoke-direct {v2, p1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda4;-><init>(Ljava/lang/Runnable;)V

    const-string p1, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0430\u0440\u0445\u0438\u0432"

    invoke-virtual {v0, p1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {p1, v2, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    goto :goto_1

    .line 2070
    :cond_2
    const-string p1, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2071
    :goto_1
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private rebuild()V
    .locals 4

    .line 182
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 184
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Lru/stalker/anomaly/ModLibrary;->enabled()Ljava/util/List;

    move-result-object v2

    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    invoke-static {v1, v0, v2, v3}, Lru/stalker/anomaly/ModCheck;->build(Landroid/content/Context;Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Ljava/util/Map;)Lru/stalker/anomaly/ModCheck$BuildReport;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->build:Lru/stalker/anomaly/ModCheck$BuildReport;

    return-void
.end method

.method private resultView(Lru/stalker/anomaly/ModLibrary;)Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 1810
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    .line 1811
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 1812
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1813
    iget-object v4, v1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    move-object/from16 v5, p1

    invoke-virtual {v5, v4}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object v4

    if-eqz v4, :cond_0

    .line 1814
    invoke-direct {v0, v4}, Lru/stalker/anomaly/ModManager;->verdict(Lru/stalker/anomaly/ModLibrary$Mod;)I

    move-result v4

    goto :goto_0

    :cond_0
    iget-object v4, v1, Lru/stalker/anomaly/ModImport$Result;->report:Lru/stalker/anomaly/ModCheck$Report;

    iget v4, v4, Lru/stalker/anomaly/ModCheck$Report;->verdict:I

    .line 1815
    :goto_0
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u00ab"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 1816
    iget v6, v1, Lru/stalker/anomaly/ModImport$Result;->files:I

    iget v7, v1, Lru/stalker/anomaly/ModImport$Result;->files:I

    int-to-long v7, v7

    const-string v9, "\u0444\u0430\u0439\u043b\u0430"

    const-string v10, "\u0444\u0430\u0439\u043b\u043e\u0432"

    const-string v11, "\u0444\u0430\u0439\u043b"

    invoke-static {v7, v8, v11, v9, v10}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-wide v8, v1, Lru/stalker/anomaly/ModImport$Result;->bytes:J

    invoke-static {v8, v9}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v8

    .line 1817
    iget v9, v1, Lru/stalker/anomaly/ModImport$Result;->capped:I

    const-string v10, ""

    if-lez v9, :cond_1

    iget v9, v1, Lru/stalker/anomaly/ModImport$Result;->capped:I

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, " \u00b7 \u0443\u043c\u0435\u043d\u044c\u0448\u0435\u043d\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_1

    :cond_1
    move-object v9, v10

    :goto_1
    const/4 v11, 0x3

    if-ne v4, v11, :cond_2

    .line 1818
    const-string v11, ". \u041c\u043e\u0434 \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d: \u0434\u043b\u044f \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0432 \u043d\u0451\u043c \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435\u0442."

    goto :goto_2

    :cond_2
    const-string v11, ". \u041c\u043e\u0434 \u0432\u043a\u043b\u044e\u0447\u0451\u043d \u0438 \u0441\u0442\u043e\u0438\u0442 \u043f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u043c \u0432 \u0441\u043f\u0438\u0441\u043a\u0435."

    .line 1820
    :goto_2
    iget v12, v1, Lru/stalker/anomaly/ModImport$Result;->rawHeavy:I

    const-string v13, " "

    if-lez v12, :cond_3

    .line 1821
    iget v10, v1, Lru/stalker/anomaly/ModImport$Result;->rawHeavy:I

    iget v12, v1, Lru/stalker/anomaly/ModImport$Result;->rawHeavy:I

    int-to-long v14, v12

    const-string v12, "\u0442\u044f\u0436\u0451\u043b\u044b\u0435 \u043d\u0435\u0441\u0436\u0430\u0442\u044b\u0435 \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u044b"

    const-string v3, "\u0442\u044f\u0436\u0451\u043b\u044b\u0445 \u043d\u0435\u0441\u0436\u0430\u0442\u044b\u0445 \u0442\u0435\u043a\u0441\u0442\u0443\u0440"

    move-object/from16 v16, v2

    .line 1820
    const-string v2, "\u0442\u044f\u0436\u0451\u043b\u0430\u044f \u043d\u0435\u0441\u0436\u0430\u0442\u0430\u044f \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u0430"

    invoke-static {v14, v15, v2, v12, v3}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-wide v14, v1, Lru/stalker/anomaly/ModImport$Result;->rawHeavyBytes:J

    .line 1821
    invoke-static {v14, v15}, Lru/stalker/anomaly/ModsPage;->mb(J)Ljava/lang/String;

    move-result-object v3

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v14, "\n\u0412\u043d\u0438\u043c\u0430\u043d\u0438\u0435: \u0432 \u043c\u043e\u0434\u0435 "

    invoke-direct {v12, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ", \u043e\u0431\u044b\u0447\u043d\u043e \u0437\u043d\u0430\u0447\u043a\u0438 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430). \u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430\u0445 \u0441 4\u20136 \u0413\u0411 \u043f\u0430\u043c\u044f\u0442\u0438 \u0438\u0433\u0440\u0430 \u0441 \u043d\u0438\u043c \u043c\u043e\u0436\u0435\u0442 \u0432\u044b\u043b\u0435\u0442\u0430\u0442\u044c \u0438\u043b\u0438 \u0432\u044b\u0433\u0440\u0443\u0436\u0430\u0442\u044c\u0441\u044f \u2014 \u0435\u0441\u043b\u0438 \u0442\u0430\u043a, \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u043c\u043e\u0434 \u0432 \u00ab\u041c\u043e\u0438\u0445 \u043c\u043e\u0434\u0430\u0445\u00bb."

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_3

    :cond_3
    move-object/from16 v16, v2

    .line 1822
    :goto_3
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 1823
    invoke-static {v4}, Lru/stalker/anomaly/ModManager;->verdictColor(I)I

    move-result v3

    const/4 v6, 0x0

    invoke-static {v4, v6}, Lru/stalker/anomaly/ModManager;->verdictText(IZ)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/util/Locale;

    const-string v8, "ru"

    invoke-direct {v7, v8}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v7}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u2014 "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v3, v4, v2}, Lru/stalker/anomaly/ModManager;->banner(ILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    move-object/from16 v3, v16

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1824
    new-instance v2, Ljava/util/ArrayList;

    iget-object v4, v1, Lru/stalker/anomaly/ModImport$Result;->report:Lru/stalker/anomaly/ModCheck$Report;

    iget-object v4, v4, Lru/stalker/anomaly/ModCheck$Report;->findings:Ljava/util/List;

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 1825
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->build:Lru/stalker/anomaly/ModCheck$BuildReport;

    if-nez v4, :cond_4

    const/4 v4, 0x0

    goto :goto_4

    :cond_4
    iget-object v4, v4, Lru/stalker/anomaly/ModCheck$BuildReport;->perMod:Ljava/util/Map;

    iget-object v5, v1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/List;

    :goto_4
    if-eqz v4, :cond_5

    .line 1826
    invoke-interface {v2, v4}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 1827
    :cond_5
    new-instance v4, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda39;

    invoke-direct {v4}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda39;-><init>()V

    invoke-static {v2, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1828
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v4

    const/16 v5, 0x8

    if-nez v4, :cond_7

    .line 1829
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v7, "\u0421\u041e\u0412\u041c\u0415\u0421\u0422\u0418\u041c\u041e\u0421\u0422\u042c"

    invoke-virtual {v4, v7}, Lru/stalker/anomaly/ModsPage;->box(Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1830
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/anomaly/ModCheck$Finding;

    invoke-direct {v0, v7}, Lru/stalker/anomaly/ModManager;->findingBlock(Lru/stalker/anomaly/ModCheck$Finding;)Landroid/view/View;

    move-result-object v7

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v8, v5}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5

    .line 1831
    :cond_6
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v7, 0xc

    invoke-virtual {v2, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1833
    :cond_7
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1834
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v7, "\u041a \u043c\u043e\u0438\u043c \u043c\u043e\u0434\u0430\u043c"

    const/high16 v8, 0x42200000    # 40.0f

    const/4 v9, 0x1

    invoke-interface {v4, v7, v9, v8}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v7, 0x41600000    # 14.0f

    .line 1835
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1836
    new-instance v7, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda40;

    invoke-direct {v7, v0, v1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda40;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModImport$Result;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1841
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x43480000    # 200.0f

    invoke-virtual {v7, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    const/4 v9, -0x2

    invoke-direct {v1, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1842
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v4, "\u0414\u043e\u0431\u0430\u0432\u0438\u0442\u044c \u0435\u0449\u0451"

    invoke-interface {v1, v4, v6, v8}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v4, 0x41500000    # 13.0f

    .line 1843
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1844
    new-instance v4, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda41;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda41;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1848
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x432a0000    # 170.0f

    invoke-virtual {v7, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-direct {v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v5}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1849
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v4, 0xe

    invoke-virtual {v1, v4}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3
.end method

.method private sectionHead(Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 974
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 975
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 976
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v2, "\u2044\u2044\u2044"

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x1361a2

    const/4 v5, 0x1

    invoke-virtual {v1, v2, v3, v4, v5}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 977
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 978
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const v2, -0x161d13

    invoke-virtual {v1, p1, v3, v2, v5}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v1, 0x3e23d70a    # 0.16f

    .line 979
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 980
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v1}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v1, v2, v3}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private shareCode(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Profile;)V
    .locals 6

    .line 1422
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 1423
    const-string v1, "n"

    iget-object v2, p2, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1424
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 1426
    iget-object v2, p2, Lru/stalker/anomaly/ModLibrary$Profile;->order:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 1427
    iget-object v5, p2, Lru/stalker/anomaly/ModLibrary$Profile;->enabled:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_0

    .line 1428
    :cond_0
    invoke-virtual {p1, v4}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 1429
    iget-boolean v5, v5, Lru/stalker/anomaly/ModLibrary$Mod;->local:Z

    if-eqz v5, :cond_1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 1430
    :cond_1
    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_0

    .line 1432
    :cond_2
    const-string p1, "m"

    invoke-virtual {v0, p1, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1433
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    sget-object p2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p1, p2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p1

    const/16 p2, 0xa

    invoke-static {p1, p2}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SMB1:"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1434
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const-string v0, "clipboard"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/content/ClipboardManager;

    if-eqz p2, :cond_3

    .line 1435
    const-string v0, "\u041a\u043e\u0434 \u0441\u0431\u043e\u0440\u043a\u0438"

    invoke-static {v0, p1}, Landroid/content/ClipData;->newPlainText(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Landroid/content/ClipData;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/content/ClipboardManager;->setPrimaryClip(Landroid/content/ClipData;)V

    .line 1436
    :cond_3
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    if-lez v3, :cond_4

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, ". \u0421\u0432\u043e\u0438 \u043c\u043e\u0434\u044b ("

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ") \u0432 \u043a\u043e\u0434 \u043d\u0435 \u0432\u0445\u043e\u0434\u044f\u0442 \u2014 \u0434\u0440\u0443\u0433 \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u0442 \u0438\u0445 \u0441\u0430\u043c"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_4
    const-string p2, ""

    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041a\u043e\u0434 \u0441\u0431\u043e\u0440\u043a\u0438 \u0441\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u043d"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception p1

    .line 1438
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u0434\u0435\u043b\u0430\u0442\u044c \u043a\u043e\u0434: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    return-void
.end method

.method private simplePage(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 1637
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1638
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1639
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v2, 0x41900000    # 18.0f

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v0, v1, v3, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1640
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModManager;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1641
    invoke-direct {p0, p2}, Lru/stalker/anomaly/ModManager;->info(Ljava/lang/String;)Landroid/view/View;

    move-result-object p1

    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v1, 0xc

    invoke-virtual {p2, v1}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static stIcon(I)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 654
    :cond_0
    const-string p0, "st_broken"

    return-object p0

    .line 653
    :cond_1
    const-string p0, "st_partial"

    return-object p0

    .line 652
    :cond_2
    const-string p0, "st_notes"

    return-object p0

    .line 651
    :cond_3
    const-string p0, "st_ok"

    return-object p0
.end method

.method private static stamp(Lru/stalker/anomaly/ModLibrary$Mod;)J
    .locals 5

    .line 135
    iget-object p0, p0, Lru/stalker/anomaly/ModLibrary$Mod;->archives:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const-wide/16 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    const-wide/16 v3, 0x1f

    mul-long/2addr v0, v3

    invoke-virtual {v2}, Ljava/io/File;->length()J

    move-result-wide v3

    add-long/2addr v0, v3

    invoke-virtual {v2}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    add-long/2addr v0, v2

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private statusMini(IZ)Landroid/view/View;
    .locals 7

    .line 614
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 615
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 616
    invoke-static {p1}, Lru/stalker/anomaly/ModManager;->verdictColor(I)I

    move-result v1

    .line 617
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 618
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v3, 0x3e0f5c29    # 0.14f

    .line 619
    invoke-static {v1, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 620
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    const/high16 v4, 0x3f400000    # 0.75f

    invoke-static {v1, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 621
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 622
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v6, 0x41000000    # 8.0f

    invoke-virtual {v5, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v6, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v5, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 623
    invoke-static {p1}, Lru/stalker/anomaly/ModManager;->stIcon(I)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_0

    const/high16 v3, 0x41800000    # 16.0f

    .line 624
    invoke-direct {p0, v2, v3}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_0
    const/4 v2, 0x1

    if-nez p1, :cond_2

    if-eqz p2, :cond_1

    .line 625
    const-string p1, "\u041f\u0420\u041e\u0412\u0415\u0420\u0415\u041d"

    goto :goto_0

    :cond_1
    const-string p1, "\u0421\u041e\u0412\u041c\u0415\u0421\u0422\u0418\u041c"

    goto :goto_0

    :cond_2
    if-ne p1, v2, :cond_3

    const-string p1, "\u041f\u041e\u0414\u0421\u041a\u0410\u0417\u041a\u0418"

    goto :goto_0

    :cond_3
    const/4 p2, 0x2

    if-ne p1, p2, :cond_4

    .line 626
    const-string p1, "\u0427\u0410\u0421\u0422\u0418\u0427\u041d\u041e"

    goto :goto_0

    :cond_4
    const/4 p2, 0x3

    if-ne p1, p2, :cond_5

    const-string p1, "\u041d\u0415 \u0420\u0410\u0411\u041e\u0422\u0410\u0415\u0422"

    goto :goto_0

    :cond_5
    const-string p1, "\u041f\u0420\u041e\u0412\u0415\u0420\u041a\u0410\u2026"

    .line 627
    :goto_0
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v3, 0x41180000    # 9.5f

    invoke-virtual {p2, p1, v3, v1, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const p2, 0x3da3d70a    # 0.08f

    .line 628
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 629
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {p2}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/4 v2, 0x4

    invoke-virtual {p2, v1, v2}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private statusPill(IZ)Landroid/view/View;
    .locals 8

    .line 660
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 661
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 662
    invoke-static {p1}, Lru/stalker/anomaly/ModManager;->verdictColor(I)I

    move-result v1

    const/4 v2, 0x1

    if-nez p1, :cond_0

    .line 663
    const-string v3, "pill_ok"

    goto :goto_0

    :cond_0
    if-ne p1, v2, :cond_1

    const-string v3, "pill_notes"

    goto :goto_0

    :cond_1
    const/4 v3, 0x2

    if-ne p1, v3, :cond_2

    const-string v3, "pill_partial"

    goto :goto_0

    :cond_2
    const/4 v3, 0x3

    if-ne p1, v3, :cond_3

    const-string v3, "pill_broken"

    goto :goto_0

    :cond_3
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_4

    .line 664
    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-static {v4, v3}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_4

    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const/high16 v5, 0x41700000    # 15.0f

    const/4 v6, 0x0

    const v7, 0x3eeb851f    # 0.46f

    invoke-static {v4, v3, v7, v5, v6}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_1

    .line 666
    :cond_4
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 667
    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v4, 0x3df5c28f    # 0.12f

    .line 668
    invoke-static {v1, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 669
    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x3fc00000    # 1.5f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    const v5, 0x3f59999a    # 0.85f

    invoke-static {v1, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 670
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 672
    :goto_1
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x40e00000    # 7.0f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v6, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    iget-object v7, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v7, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    invoke-virtual {v0, v3, v4, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 673
    invoke-static {p1}, Lru/stalker/anomaly/ModManager;->stIcon(I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_5

    const/high16 v4, 0x41b00000    # 22.0f

    .line 674
    invoke-direct {p0, v3, v4}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 675
    :cond_5
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-static {p1, p2}, Lru/stalker/anomaly/ModManager;->verdictText(IZ)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/util/Locale;

    const-string v4, "ru"

    invoke-direct {p2, v4}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/high16 p2, 0x41300000    # 11.0f

    invoke-virtual {v3, p1, p2, v1, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const p2, 0x3da3d70a    # 0.08f

    .line 676
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 677
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {p2}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    const/4 v2, 0x5

    invoke-virtual {p2, v1, v2}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private switchTo(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/anomaly/ModLibrary;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Profile;",
            ">;",
            "Lru/stalker/anomaly/ModLibrary$Profile;",
            ")V"
        }
    .end annotation

    .line 1402
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v0}, Lru/stalker/anomaly/ModLibrary;->activeKey(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v0

    .line 1403
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModLibrary$Profile;

    iget-object v4, v3, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move-object v2, v3

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    const/4 v0, 0x0

    .line 1404
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lru/stalker/anomaly/ModLibrary$Profile;

    .line 1406
    :cond_2
    :try_start_0
    invoke-virtual {p1, v2, p3}, Lru/stalker/anomaly/ModLibrary;->switchProfile(Lru/stalker/anomaly/ModLibrary$Profile;Lru/stalker/anomaly/ModLibrary$Profile;)V

    .line 1407
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    iget-object v0, p3, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    invoke-static {p1, p2, v0}, Lru/stalker/anomaly/ModLibrary;->saveProfiles(Landroid/content/SharedPreferences;Ljava/util/List;Ljava/lang/String;)V

    .line 1408
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->rebuild()V

    .line 1410
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    iget-object p2, p3, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    iget-boolean v0, v2, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "\u00bb"

    if-nez v0, :cond_4

    :try_start_1
    iget-boolean p3, p3, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    if-eqz p3, :cond_3

    goto :goto_1

    .line 1412
    :cond_3
    const-string p3, ""

    goto :goto_2

    :cond_4
    :goto_1
    iget-object p3, v2, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    iget-object v0, v2, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, ". \u0423 \u0441\u0431\u043e\u0440\u043e\u043a \u0441\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f: \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u00ab"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\u00bb \u043d\u0435 \u043f\u0440\u043e\u043f\u0430\u043b\u0438 \u2014 \u043e\u043d\u0438 \u0432\u0435\u0440\u043d\u0443\u0442\u0441\u044f, \u043a\u043e\u0433\u0434\u0430 \u0441\u043d\u043e\u0432\u0430 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u00ab"

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u0430 \u0441\u0431\u043e\u0440\u043a\u0430 \u00ab"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1410
    invoke-interface {p1, p2}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :catch_0
    move-exception p1

    .line 1414
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0441\u0431\u043e\u0440\u043a\u0443: "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 1416
    :goto_3
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method private tagChip(Ljava/lang/String;)Landroid/view/View;
    .locals 6

    .line 634
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    .line 635
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 636
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 637
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v2, 0x66221b16

    .line 638
    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 639
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    const v3, 0x55ec9e5e

    invoke-virtual {v1, v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 640
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 641
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v2, 0x40800000    # 4.0f

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v3, 0x40000000    # 2.0f

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    iget-object v4, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x41000000    # 8.0f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v5, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v1, v2, v4, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 642
    invoke-static {p1}, Lru/stalker/anomaly/ModArt;->tagIcon(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v1, v2}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 643
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v2, Ljava/util/Locale;

    const-string v3, "ru"

    invoke-direct {v2, v3}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const v2, -0x232c1d

    const/4 v3, 0x1

    const/high16 v4, 0x41180000    # 9.5f

    invoke-virtual {v1, p1, v4, v2, v3}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v1, 0x3da3d70a    # 0.08f

    .line 644
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 645
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v1}, Lru/stalker/anomaly/ModsPage;->wrap()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {v1, v2, v3}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private title(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    .line 314
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const v1, -0x161d13

    const/4 v2, 0x1

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-virtual {v0, p1, v3, v1, v2}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3db851ec    # 0.09f

    .line 315
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 316
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    const/high16 v2, -0x34000000    # -3.3554432E7f

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-object p1
.end method

.method private toggle(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Z)V
    .locals 1

    .line 768
    :try_start_0
    invoke-virtual {p1, p2, p3}, Lru/stalker/anomaly/ModLibrary;->setEnabled(Lru/stalker/anomaly/ModLibrary$Mod;Z)V

    .line 769
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->rebuild()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 771
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    :goto_0
    if-nez p3, :cond_1

    .line 774
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object p3, p2, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {p1, p3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/ModCheck$Report;

    if-eqz p1, :cond_1

    .line 775
    iget-boolean p3, p1, Lru/stalker/anomaly/ModCheck$Report;->breaksSaves:Z

    if-nez p3, :cond_0

    iget-object p1, p1, Lru/stalker/anomaly/ModCheck$Report;->sectionsAdded:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1

    .line 776
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-virtual {p2}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "\u00ab"

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d. \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u0441\u0434\u0435\u043b\u0430\u043d\u043d\u044b\u0435 \u0441 \u043d\u0438\u043c, \u0431\u0435\u0437 \u043d\u0435\u0433\u043e \u043c\u043e\u0433\u0443\u0442 \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c\u0441\u044f."

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 778
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method private verdict(Lru/stalker/anomaly/ModLibrary$Mod;)I
    .locals 5

    .line 189
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModCheck$Report;

    if-nez v0, :cond_0

    const/4 p1, -0x1

    return p1

    .line 191
    :cond_0
    iget v1, v0, Lru/stalker/anomaly/ModCheck$Report;->verdict:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-nez v1, :cond_2

    .line 192
    iget-object v0, v0, Lru/stalker/anomaly/ModCheck$Report;->findings:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModCheck$Finding;

    iget v4, v4, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    if-lt v4, v3, :cond_1

    move v1, v2

    goto :goto_0

    .line 193
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->build:Lru/stalker/anomaly/ModCheck$BuildReport;

    if-nez v0, :cond_3

    const/4 v0, 0x0

    goto :goto_1

    :cond_3
    iget-object v0, v0, Lru/stalker/anomaly/ModCheck$BuildReport;->perMod:Ljava/util/Map;

    iget-object v4, p1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/List;

    :goto_1
    if-eqz v0, :cond_6

    .line 194
    iget-boolean p1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-eqz p1, :cond_6

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModCheck$Finding;

    .line 195
    iget v4, v0, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    if-lt v4, v3, :cond_5

    if-ge v1, v2, :cond_5

    move v1, v2

    .line 196
    :cond_5
    iget-object v0, v0, Lru/stalker/anomaly/ModCheck$Finding;->title:Ljava/lang/String;

    const-string v4, "\u0416\u0434\u0451\u0442"

    invoke-virtual {v0, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    if-ge v1, v3, :cond_4

    move v1, v3

    goto :goto_2

    :cond_6
    return v1
.end method

.method private static verdictColor(I)I
    .locals 1

    if-eqz p0, :cond_3

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    const p0, -0x72655f

    return p0

    :cond_0
    const p0, -0x1fa5b6

    return p0

    :cond_1
    const p0, -0x1f7ac6

    return p0

    :cond_2
    const p0, -0x1f80d0

    return p0

    :cond_3
    const p0, -0x7034a6

    return p0
.end method

.method private static verdictText(IZ)Ljava/lang/String;
    .locals 0

    if-eqz p0, :cond_3

    const/4 p1, 0x1

    if-eq p0, p1, :cond_2

    const/4 p1, 0x2

    if-eq p0, p1, :cond_1

    const/4 p1, 0x3

    if-eq p0, p1, :cond_0

    .line 207
    const-string p0, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e\u2026"

    return-object p0

    .line 206
    :cond_0
    const-string p0, "\u041d\u0435 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442"

    return-object p0

    .line 205
    :cond_1
    const-string p0, "\u0420\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0447\u0430\u0441\u0442\u0438\u0447\u043d\u043e"

    return-object p0

    .line 204
    :cond_2
    const-string p0, "\u0415\u0441\u0442\u044c \u043f\u043e\u0434\u0441\u043a\u0430\u0437\u043a\u0438 \u043f\u043e \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u0438"

    return-object p0

    :cond_3
    if-eqz p1, :cond_4

    .line 203
    const-string p0, "\u041f\u0440\u043e\u0432\u0435\u0440\u0435\u043d \u043d\u0430\u043c\u0438"

    return-object p0

    :cond_4
    const-string p0, "\u0421\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c"

    return-object p0
.end method


# virtual methods
.method add()Landroid/view/View;
    .locals 29

    move-object/from16 v0, p0

    .line 1498
    invoke-direct {v0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v1

    .line 1499
    const-string v2, "\u0414\u041e\u0411\u0410\u0412\u0418\u0422\u042c \u041c\u041e\u0414"

    if-nez v1, :cond_0

    const-string v1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443."

    invoke-direct {v0, v2, v1}, Lru/stalker/anomaly/ModManager;->simplePage(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    return-object v1

    .line 1500
    :cond_0
    new-instance v3, Landroid/widget/ScrollView;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1501
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1502
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1503
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1504
    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1505
    new-instance v6, Landroid/widget/FrameLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1506
    new-instance v7, Lru/stalker/anomaly/ModArt$CoverView;

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const-string v9, "banner_add"

    invoke-static {v8, v9}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lru/stalker/anomaly/ModArt$CoverView;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    .line 1507
    iput v4, v7, Lru/stalker/anomaly/ModArt$CoverView;->fade:I

    const/high16 v8, 0x3f800000    # 1.0f

    .line 1508
    iput v8, v7, Lru/stalker/anomaly/ModArt$CoverView;->focusX:F

    .line 1509
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v9, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1510
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1511
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1512
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {v9, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v14, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    iget-object v15, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x41200000    # 10.0f

    invoke-virtual {v15, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    invoke-virtual {v7, v9, v12, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1513
    invoke-direct {v0, v2}, Lru/stalker/anomaly/ModManager;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1514
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x41480000    # 12.5f

    const v12, -0x272f22

    const-string v14, "\u0421\u0432\u043e\u0439 \u043c\u043e\u0434 \u0438\u0437 \u0430\u0440\u0445\u0438\u0432\u0430 zip, 7z \u0438\u043b\u0438 rar \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u2014 \u0441 ModDB, \u0444\u043e\u0440\u0443\u043c\u043e\u0432, \u043e\u0442 \u0434\u0440\u0443\u0437\u0435\u0439. \u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u0440\u0430\u0437\u043b\u043e\u0436\u0438\u0442 \u0444\u0430\u0439\u043b\u044b, \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442 \u0441\u043e\u0432\u043c\u0435\u0441\u0442\u0438\u043c\u043e\u0441\u0442\u044c \u0438 \u043f\u043e\u043a\u0430\u0436\u0435\u0442, \u0447\u0442\u043e \u0437\u0430\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442."

    const/4 v15, 0x0

    invoke-virtual {v2, v14, v9, v12, v15}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1516
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-virtual {v9, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    int-to-float v9, v9

    const/high16 v12, -0x34000000    # -3.3554432E7f

    const/4 v14, 0x0

    invoke-virtual {v2, v9, v14, v14, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const v9, 0x3f8ccccd    # 1.1f

    .line 1517
    invoke-virtual {v2, v14, v9}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1518
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x43aa0000    # 340.0f

    invoke-virtual {v14, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    const/4 v14, -0x2

    invoke-direct {v12, v8, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v8, 0x4

    invoke-virtual {v9, v12, v8}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v7, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1519
    iget-boolean v2, v0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    if-nez v2, :cond_2

    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    if-nez v2, :cond_2

    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    if-eqz v2, :cond_1

    iget-object v2, v2, Lru/stalker/anomaly/ModImport$Archive;->unsupported:Ljava/lang/String;

    if-eqz v2, :cond_2

    :cond_1
    move v2, v4

    goto :goto_0

    :cond_2
    move v2, v15

    :goto_0
    const/16 v9, 0xa

    if-eqz v2, :cond_3

    .line 1521
    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v8, "\u0412\u044b\u0431\u0440\u0430\u0442\u044c \u0430\u0440\u0445\u0438\u0432 \u043c\u043e\u0434\u0430"

    const/high16 v15, 0x42300000    # 44.0f

    invoke-interface {v12, v8, v4, v15}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v12, 0x41680000    # 14.5f

    .line 1522
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1524
    new-instance v12, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda43;

    invoke-direct {v12, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda43;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1525
    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x43820000    # 260.0f

    invoke-virtual {v11, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    invoke-direct {v15, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v15, v9}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v7, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1527
    :cond_3
    invoke-virtual {v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1528
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    if-eqz v2, :cond_4

    const/high16 v2, 0x431e0000    # 158.0f

    goto :goto_1

    :cond_4
    const/high16 v2, 0x42dc0000    # 110.0f

    :goto_1
    invoke-virtual {v8, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    invoke-direct {v7, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1529
    new-instance v2, Lru/stalker/anomaly/ModArt$Hazard;

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v2, v6}, Lru/stalker/anomaly/ModArt$Hazard;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x40a00000    # 5.0f

    invoke-virtual {v7, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-direct {v6, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1530
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v2, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1531
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1532
    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {v8, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x41800000    # 16.0f

    invoke-virtual {v11, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x41900000    # 18.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    invoke-virtual {v2, v6, v8, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1533
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1535
    iget-boolean v5, v0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    const v6, 0x3dcccccd    # 0.1f

    const v8, -0x161d13

    const/high16 v11, 0x42100000    # 36.0f

    if-eqz v5, :cond_9

    .line 1536
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1537
    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v5, 0x66ec9e5e    # 5.5869992E23f

    .line 1538
    invoke-direct {v0, v5}, Lru/stalker/anomaly/ModManager;->panel(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1539
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v5, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v13, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    iget-object v15, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v15, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-virtual {v1, v5, v12, v13, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1540
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    if-nez v7, :cond_5

    const-string v7, "\u0427\u0418\u0422\u0410\u042e \u0410\u0420\u0425\u0418\u0412\u2026"

    goto :goto_2

    :cond_5
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    new-instance v12, Ljava/util/Locale;

    const-string v13, "ru"

    invoke-direct {v12, v13}, Ljava/util/Locale;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v12}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "\u0423\u0421\u0422\u0410\u041d\u0410\u0412\u041b\u0418\u0412\u0410\u042e \u00ab"

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u00bb"

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_2
    const/high16 v12, 0x41700000    # 15.0f

    invoke-virtual {v5, v7, v12, v8, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1541
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1542
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1543
    new-instance v5, Lru/stalker/anomaly/ModsPage$ProgressLine;

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Lru/stalker/anomaly/ModsPage$ProgressLine;-><init>(Landroid/content/Context;)V

    .line 1544
    iget-wide v6, v0, Lru/stalker/anomaly/ModManager;->importTotal:J

    const-wide/16 v12, 0x0

    cmp-long v8, v6, v12

    move-wide/from16 v16, v12

    if-lez v8, :cond_6

    iget-wide v12, v0, Lru/stalker/anomaly/ModManager;->importDone:J

    long-to-float v8, v12

    long-to-float v6, v6

    div-float/2addr v8, v6

    goto :goto_3

    :cond_6
    const/high16 v8, -0x40800000    # -1.0f

    :goto_3
    invoke-virtual {v5, v8}, Lru/stalker/anomaly/ModsPage$ProgressLine;->set(F)V

    .line 1545
    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x41000000    # 8.0f

    invoke-virtual {v8, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-direct {v7, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v9}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1546
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1547
    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->importStage:Ljava/lang/String;

    const/high16 v8, 0x41380000    # 11.5f

    const v10, -0x72655f

    const/4 v12, 0x0

    invoke-virtual {v6, v7, v8, v10, v12}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 1548
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1549
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1550
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v7, v12, v14, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1551
    iget-wide v6, v0, Lru/stalker/anomaly/ModManager;->importTotal:J

    cmp-long v8, v6, v16

    if-lez v8, :cond_7

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-wide v12, v0, Lru/stalker/anomaly/ModManager;->importDone:J

    long-to-float v10, v12

    const/high16 v12, 0x42c80000    # 100.0f

    mul-float/2addr v10, v12

    long-to-float v6, v6

    div-float/2addr v10, v6

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "%"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const v7, -0x1361a2

    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v8, v6, v13, v7, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1552
    :cond_7
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v6, 0x6

    invoke-virtual {v4, v6}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1553
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    if-eqz v4, :cond_8

    .line 1554
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v5, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v12, 0x0

    invoke-interface {v4, v5, v12, v11}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    .line 1555
    new-instance v5, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda44;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda44;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1556
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x43160000    # 150.0f

    invoke-virtual {v7, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-direct {v6, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6, v9}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1558
    :cond_8
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1559
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda31;

    invoke-direct {v4, v2}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda31;-><init>(Lru/stalker/anomaly/ModManager$Host;)V

    const-wide/16 v5, 0x190

    invoke-virtual {v1, v4, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-object v3

    .line 1562
    :cond_9
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    if-eqz v5, :cond_a

    .line 1563
    invoke-direct {v0, v1}, Lru/stalker/anomaly/ModManager;->resultView(Lru/stalker/anomaly/ModLibrary;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v3

    .line 1566
    :cond_a
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    const v5, -0x1fa5b6

    if-eqz v1, :cond_b

    const-string v12, "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c"

    invoke-direct {v0, v5, v12, v1}, Lru/stalker/anomaly/ModManager;->banner(ILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v13, 0x0

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v12

    invoke-virtual {v2, v1, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1567
    :cond_b
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    if-eqz v1, :cond_d

    iget-object v1, v1, Lru/stalker/anomaly/ModImport$Archive;->unsupported:Ljava/lang/String;

    if-nez v1, :cond_d

    .line 1568
    invoke-direct {v0}, Lru/stalker/anomaly/ModManager;->optionsView()Landroid/view/View;

    move-result-object v1

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    if-eqz v5, :cond_c

    move v15, v9

    goto :goto_4

    :cond_c
    const/4 v15, 0x0

    :goto_4
    invoke-virtual {v4, v15}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3

    .line 1571
    :cond_d
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    if-eqz v1, :cond_f

    const-string v12, "\u042d\u0442\u043e\u0442 \u0430\u0440\u0445\u0438\u0432 \u043d\u0435 \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u0442\u044c"

    iget-object v1, v1, Lru/stalker/anomaly/ModImport$Archive;->unsupported:Ljava/lang/String;

    invoke-direct {v0, v5, v12, v1}, Lru/stalker/anomaly/ModManager;->banner(ILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v1

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    if-eqz v12, :cond_e

    move v12, v9

    goto :goto_5

    :cond_e
    const/4 v12, 0x0

    :goto_5
    invoke-virtual {v5, v12}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1574
    :cond_f
    const-string v1, "\u041a\u0410\u041a \u042d\u0422\u041e \u0420\u0410\u0411\u041e\u0422\u0410\u0415\u0422"

    invoke-direct {v0, v1}, Lru/stalker/anomaly/ModManager;->sectionHead(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    if-nez v12, :cond_11

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    if-eqz v12, :cond_10

    goto :goto_6

    :cond_10
    const/4 v12, 0x0

    goto :goto_7

    :cond_11
    :goto_6
    const/16 v12, 0xe

    :goto_7
    invoke-virtual {v5, v12}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v2, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1575
    const-string v1, "\u0421\u041a\u0410\u0427\u0410\u0419\u0422\u0415"

    const-string v5, "\u041c\u043e\u0434 \u0434\u043b\u044f \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb 1.5.x \u2014 \u0430\u0440\u0445\u0438\u0432 zip, 7z \u0438\u043b\u0438 rar, \u043a\u0430\u043a \u043e\u043d \u043b\u0435\u0436\u0438\u0442 \u043d\u0430 ModDB."

    const-string v12, "nav_add"

    filled-new-array {v12, v1, v5}, [Ljava/lang/String;

    move-result-object v1

    const-string v5, "\u0412\u042b\u0411\u0415\u0420\u0418\u0422\u0415 \u0410\u0420\u0425\u0418\u0412"

    const-string v12, "\u041b\u0430\u0443\u043d\u0447\u0435\u0440 \u043d\u0430\u0439\u0434\u0451\u0442 gamedata, \u0430 \u0435\u0441\u043b\u0438 \u0432\u0430\u0440\u0438\u0430\u043d\u0442\u043e\u0432 \u043d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u2014 \u0441\u043f\u0440\u043e\u0441\u0438\u0442, \u0447\u0442\u043e \u0441\u0442\u0430\u0432\u0438\u0442\u044c."

    const-string v13, "cat_dxml"

    filled-new-array {v13, v5, v12}, [Ljava/lang/String;

    move-result-object v5

    const-string v12, "\u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0410"

    const-string v13, "\u0424\u0430\u0439\u043b\u044b \u0441\u0440\u0430\u0437\u0443 \u043b\u043e\u0436\u0430\u0442\u0441\u044f \u0432 \u0430\u0440\u0445\u0438\u0432 \u0438\u0433\u0440\u044b. \u041a\u0440\u0443\u043f\u043d\u044b\u0435 \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u044b \u0443\u043c\u0435\u043d\u044c\u0448\u0430\u044e\u0442\u0441\u044f \u0434\u043b\u044f \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430."

    const-string v15, "cat_textures"

    filled-new-array {v15, v12, v13}, [Ljava/lang/String;

    move-result-object v12

    const-string v13, "\u041f\u0420\u041e\u0412\u0415\u0420\u041a\u0410"

    const-string v15, "\u0427\u0442\u043e \u0437\u0430\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442, \u0447\u0435\u0433\u043e \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0438 \u0441 \u043a\u0430\u043a\u0438\u043c\u0438 \u043c\u043e\u0434\u0430\u043c\u0438 \u043e\u043d \u043f\u0435\u0440\u0435\u0441\u0435\u043a\u0430\u0435\u0442\u0441\u044f."

    const-string v7, "st_ok"

    filled-new-array {v7, v13, v15}, [Ljava/lang/String;

    move-result-object v13

    filled-new-array {v1, v5, v12, v13}, [[Ljava/lang/String;

    move-result-object v1

    .line 1580
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v5, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1581
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_8
    const/16 v15, 0x10

    const/4 v10, 0x4

    if-ge v13, v10, :cond_15

    .line 1584
    rem-int/lit8 v10, v13, 0x2

    if-nez v10, :cond_13

    .line 1585
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v12, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1586
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    if-nez v13, :cond_12

    const/4 v6, 0x0

    goto :goto_9

    :cond_12
    const/16 v6, 0x8

    :goto_9
    invoke-virtual {v9, v6}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v5, v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1588
    :cond_13
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v6, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1589
    invoke-virtual {v6, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1590
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const v15, 0x3de147ae    # 0.11f

    const v8, -0xfedefea

    const-string v11, "frame_card_off"

    const/high16 v14, 0x41400000    # 12.0f

    invoke-static {v9, v11, v15, v14, v8}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1591
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-virtual {v8, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v11, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iget-object v15, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v15, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v14, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    invoke-virtual {v6, v8, v11, v15, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1592
    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    add-int/lit8 v9, v13, 0x1

    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    const/high16 v14, 0x41d00000    # 26.0f

    const v15, -0x1361a2

    invoke-virtual {v8, v11, v14, v15, v4}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    .line 1593
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x41000000    # 8.0f

    invoke-virtual {v11, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    int-to-float v11, v11

    const v14, -0x661361a2

    const/4 v15, 0x0

    invoke-virtual {v8, v11, v15, v15, v14}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 1594
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v15, 0x41b00000    # 22.0f

    invoke-virtual {v14, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    const/4 v15, -0x2

    invoke-direct {v11, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1595
    aget-object v8, v1, v13

    const/16 v18, 0x0

    aget-object v8, v8, v18

    const/high16 v11, 0x42100000    # 36.0f

    invoke-direct {v0, v8, v11}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v8

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v4, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    move-object/from16 v21, v1

    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v1, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v1

    invoke-direct {v15, v4, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x4

    invoke-virtual {v14, v15, v1}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v6, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1596
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 1597
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1598
    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    aget-object v15, v21, v13

    aget-object v15, v15, v8

    const v1, -0x161d13

    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {v14, v15, v11, v1, v8}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v14

    const v8, 0x3dcccccd    # 0.1f

    .line 1599
    invoke-virtual {v14, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1600
    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1601
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    aget-object v13, v21, v13

    const/4 v14, 0x2

    aget-object v13, v13, v14

    const/high16 v15, 0x41280000    # 10.5f

    const v1, -0x72655f

    const/4 v8, 0x0

    invoke-virtual {v11, v13, v15, v1, v8}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v11, 0x3f87ae14    # 1.06f

    const/4 v13, 0x0

    .line 1602
    invoke-virtual {v1, v13, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1603
    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v11, v14}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v4, v1, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1604
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    const/4 v15, -0x2

    invoke-direct {v11, v8, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v15, 0xa

    invoke-virtual {v1, v11, v15}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1605
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v4, v8, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-nez v10, :cond_14

    const/4 v8, 0x0

    goto :goto_a

    :cond_14
    move v8, v15

    :goto_a
    invoke-virtual {v1, v4, v8}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v12, v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v13, v9

    move v10, v11

    move v9, v15

    move-object/from16 v1, v21

    const/4 v4, 0x1

    const v6, 0x3dcccccd    # 0.1f

    const v8, -0x161d13

    const/high16 v11, 0x42100000    # 36.0f

    const/4 v14, -0x2

    goto/16 :goto_8

    .line 1607
    :cond_15
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v4, 0x8

    invoke-virtual {v1, v4}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1609
    const-string v1, "\u0427\u0422\u041e \u041f\u041e\u0414\u0414\u0415\u0420\u0416\u0418\u0412\u0410\u0415\u0422\u0421\u042f"

    invoke-direct {v0, v1}, Lru/stalker/anomaly/ModManager;->sectionHead(Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v4, v15}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1610
    const-string v1, "\u041c\u043e\u0434\u0435\u043b\u0438, \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u044b, \u0437\u0432\u0443\u043a\u0438, \u0430\u043d\u0438\u043c\u0430\u0446\u0438\u0438"

    filled-new-array {v7, v1}, [Ljava/lang/String;

    move-result-object v21

    const-string v1, "\u0421\u0446\u0435\u043d\u0430\u0440\u0438\u0438, \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438, \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441, \u0442\u0435\u043a\u0441\u0442\u044b"

    filled-new-array {v7, v1}, [Ljava/lang/String;

    move-result-object v22

    const-string v1, "\u041f\u0440\u0430\u0432\u043a\u0438 DLTX \u0438 DXML"

    filled-new-array {v7, v1}, [Ljava/lang/String;

    move-result-object v23

    const-string v1, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0449\u0438\u043a\u0438 fomod \u0438 \u0432\u0430\u0440\u0438\u0430\u043d\u0442\u044b"

    filled-new-array {v7, v1}, [Ljava/lang/String;

    move-result-object v24

    const-string v1, "\u0410\u0440\u0445\u0438\u0432\u044b zip, 7z \u0438 rar"

    filled-new-array {v7, v1}, [Ljava/lang/String;

    move-result-object v25

    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u044b\u0435 \u0430\u0440\u0445\u0438\u0432\u044b \u0438\u0433\u0440\u044b .db"

    filled-new-array {v7, v1}, [Ljava/lang/String;

    move-result-object v26

    const-string v1, "st_notes"

    const-string v4, "\u0428\u0435\u0439\u0434\u0435\u0440\u044b \u0434\u043b\u044f \u041f\u041a \u2014 \u043d\u0435 \u043f\u0440\u0438\u043c\u0435\u043d\u044f\u0442\u0441\u044f"

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v27

    const-string v1, "st_broken"

    const-string v4, "exe, dll \u0438 \u0430\u0440\u0445\u0438\u0432\u044b \u043f\u043e\u0434 \u043f\u0430\u0440\u043e\u043b\u0435\u043c"

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v28

    filled-new-array/range {v21 .. v28}, [[Ljava/lang/String;

    move-result-object v1

    .line 1615
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 1616
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v12, 0x0

    .line 1617
    invoke-direct {v0, v12}, Lru/stalker/anomaly/ModManager;->panel(I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1618
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-virtual {v5, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x41200000    # 10.0f

    invoke-virtual {v7, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v8, v6}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-virtual {v8, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-virtual {v4, v5, v7, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v5, 0x0

    const/16 v6, 0x8

    const/4 v12, 0x0

    :goto_b
    if-ge v12, v6, :cond_18

    .line 1621
    rem-int/lit8 v6, v12, 0x2

    if-nez v6, :cond_17

    .line 1622
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1623
    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    if-nez v12, :cond_16

    const/4 v7, 0x0

    goto :goto_c

    :cond_16
    const/4 v7, 0x6

    :goto_c
    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1625
    :cond_17
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1626
    invoke-virtual {v6, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1627
    aget-object v7, v1, v12

    const/4 v8, 0x0

    aget-object v7, v7, v8

    const/high16 v9, 0x41b00000    # 22.0f

    invoke-direct {v0, v7, v9}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1628
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    aget-object v9, v1, v12

    const/16 v20, 0x1

    aget-object v9, v9, v20

    const/high16 v10, 0x41380000    # 11.5f

    const v11, -0x231b19

    invoke-virtual {v7, v9, v10, v11, v8}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 1629
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v10, v8, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v13, 0x8

    invoke-virtual {v9, v10, v13}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v6, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1630
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v8, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v12, v12, 0x1

    move v6, v13

    goto :goto_b

    :cond_18
    move v13, v6

    .line 1632
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v1, v13}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v2, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3
.end method

.method back()Z
    .locals 1

    .line 110
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->detail:Ljava/lang/String;

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 111
    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->detail:Ljava/lang/String;

    .line 112
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method builds()Landroid/view/View;
    .locals 22

    move-object/from16 v0, p0

    .line 1149
    invoke-direct {v0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v1

    .line 1150
    const-string v2, "\u0421\u0411\u041e\u0420\u041a\u0418"

    if-nez v1, :cond_0

    const-string v1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445."

    invoke-direct {v0, v2, v1}, Lru/stalker/anomaly/ModManager;->simplePage(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    return-object v1

    .line 1151
    :cond_0
    new-instance v6, Landroid/widget/ScrollView;

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v6, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 1152
    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1153
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v8, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1154
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1155
    invoke-virtual {v6, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1156
    new-instance v3, Landroid/widget/FrameLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1157
    new-instance v4, Lru/stalker/anomaly/ModArt$CoverView;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const-string v9, "banner_builds"

    invoke-static {v5, v9}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-direct {v4, v5, v9}, Lru/stalker/anomaly/ModArt$CoverView;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    .line 1158
    iput v7, v4, Lru/stalker/anomaly/ModArt$CoverView;->fade:I

    const/high16 v9, 0x3f800000    # 1.0f

    .line 1159
    iput v9, v4, Lru/stalker/anomaly/ModArt$CoverView;->focusX:F

    .line 1160
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v5, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1161
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1162
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1163
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {v5, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x41400000    # 12.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v14, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    iget-object v15, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x41000000    # 8.0f

    invoke-virtual {v15, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    invoke-virtual {v4, v5, v12, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1164
    invoke-direct {v0, v2}, Lru/stalker/anomaly/ModManager;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1165
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v5, "\u041d\u0430\u0431\u043e\u0440\u044b \u043c\u043e\u0434\u043e\u0432: \u0447\u0442\u043e \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u0438 \u0432 \u043a\u0430\u043a\u043e\u043c \u043f\u043e\u0440\u044f\u0434\u043a\u0435. \u0423 \u043a\u0430\u0436\u0434\u043e\u0439 \u0441\u0431\u043e\u0440\u043a\u0438 \u043c\u043e\u0433\u0443\u0442 \u0431\u044b\u0442\u044c \u0441\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u2014 \u0438\u0433\u0440\u0430 \u0441 \u043c\u043e\u0434\u0430\u043c\u0438 \u043d\u0435 \u0441\u043c\u0435\u0448\u0430\u0435\u0442\u0441\u044f \u0441 \u0438\u0433\u0440\u043e\u0439 \u0431\u0435\u0437 \u043d\u0438\u0445."

    const v12, -0x272f22

    const/4 v14, 0x0

    invoke-virtual {v2, v5, v13, v12, v14}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1167
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-virtual {v5, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    int-to-float v5, v5

    const/high16 v12, -0x34000000    # -3.3554432E7f

    const/4 v15, 0x0

    invoke-virtual {v2, v5, v15, v15, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 1168
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v15, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x43d20000    # 420.0f

    invoke-virtual {v15, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    const/4 v15, -0x2

    invoke-direct {v12, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v9, 0x4

    invoke-virtual {v5, v12, v9}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v4, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1169
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1170
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x42c00000    # 96.0f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-direct {v2, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1171
    new-instance v2, Lru/stalker/anomaly/ModArt$Hazard;

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/anomaly/ModArt$Hazard;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x40a00000    # 5.0f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-direct {v3, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1173
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v2}, Lru/stalker/anomaly/ModLibrary;->profiles(Landroid/content/SharedPreferences;)Ljava/util/List;

    move-result-object v2

    .line 1174
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-static {v3}, Lru/stalker/anomaly/ModLibrary;->activeKey(Landroid/content/SharedPreferences;)Ljava/lang/String;

    move-result-object v9

    .line 1175
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v12, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1176
    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1177
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x41200000    # 10.0f

    invoke-virtual {v5, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v4, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    invoke-virtual {v12, v3, v5, v4, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1179
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1180
    const-string v4, "\u041d\u0410\u0411\u041e\u0420 \u041c\u041e\u0414\u041e\u0412"

    const-string v5, "\u0447\u0442\u043e \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u0438 \u0432 \u043a\u0430\u043a\u043e\u043c \u043f\u043e\u0440\u044f\u0434\u043a\u0435"

    const-string v11, "nav_builds"

    filled-new-array {v11, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u0421\u0412\u041e\u0418 \u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u042f"

    const-string v11, "\u0438\u0433\u0440\u0430 \u0441 \u043c\u043e\u0434\u0430\u043c\u0438 \u043d\u0435 \u0441\u043c\u0435\u0448\u0430\u0435\u0442\u0441\u044f \u0441 \u0434\u0440\u0443\u0433\u043e\u0439"

    const-string v15, "nav_saves"

    filled-new-array {v15, v5, v11}, [Ljava/lang/String;

    move-result-object v5

    const-string v11, "\u041a\u041e\u0414 \u0414\u041b\u042f \u0414\u0420\u0423\u0413\u0410"

    const-string v15, "\u0442\u043e\u0442 \u0436\u0435 \u043d\u0430\u0431\u043e\u0440 \u2014 \u043e\u0434\u043d\u0438\u043c \u043a\u043e\u0434\u043e\u043c"

    const-string v10, "nav_share"

    filled-new-array {v10, v11, v15}, [Ljava/lang/String;

    move-result-object v11

    filled-new-array {v4, v5, v11}, [[Ljava/lang/String;

    move-result-object v4

    move v5, v14

    :goto_0
    move/from16 v16, v14

    const/16 v15, 0x10

    const/4 v11, 0x3

    if-ge v5, v11, :cond_2

    .line 1184
    new-instance v11, Landroid/widget/LinearLayout;

    const/16 v18, 0x2

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v11, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1185
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1186
    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const v15, 0x3de147ae    # 0.11f

    const v7, -0xfedefea

    move-object/from16 v19, v4

    const-string v4, "frame_card_off"

    invoke-static {v14, v4, v15, v13, v7}, Lru/stalker/anomaly/ModArt$Frame;->of(Landroid/content/Context;Ljava/lang/String;FFI)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1187
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x41100000    # 9.0f

    invoke-virtual {v4, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v15, 0x41000000    # 8.0f

    invoke-virtual {v14, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v13, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v13, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v13

    invoke-virtual {v11, v4, v14, v7, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1188
    aget-object v4, v19, v5

    aget-object v4, v4, v16

    const/high16 v7, 0x41d00000    # 26.0f

    invoke-direct {v0, v4, v7}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v4

    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1189
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 1190
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1191
    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    aget-object v14, v19, v5

    aget-object v14, v14, v7

    move/from16 v17, v5

    const/high16 v5, 0x41280000    # 10.5f

    const v15, -0x161d13

    invoke-virtual {v13, v14, v5, v15, v7}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v13, 0x3da3d70a    # 0.08f

    .line 1192
    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1193
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1194
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    aget-object v13, v19, v17

    aget-object v13, v13, v18

    move/from16 v7, v16

    const v14, -0x72655f

    const/high16 v15, 0x41200000    # 10.0f

    invoke-virtual {v5, v13, v15, v14, v7}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    move/from16 v13, v18

    .line 1195
    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1196
    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v4, v5, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1197
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v13, v7, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v14, 0x7

    invoke-virtual {v5, v13, v14}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v11, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1198
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v5, v7, v13, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-nez v17, :cond_1

    const/4 v7, 0x0

    goto :goto_1

    :cond_1
    const/16 v7, 0x8

    :goto_1
    invoke-virtual {v4, v5, v7}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v17, 0x1

    move-object/from16 v4, v19

    const/4 v7, 0x1

    const/high16 v13, 0x41400000    # 12.0f

    const/4 v14, 0x0

    goto/16 :goto_0

    .line 1200
    :cond_2
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1201
    const-string v3, "build_weapons"

    const-string v4, "build_hard"

    const-string v5, "build_main"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v7

    .line 1202
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    const/4 v13, 0x0

    .line 1203
    :goto_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    if-ge v13, v3, :cond_6

    .line 1204
    invoke-interface {v2, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModLibrary$Profile;

    .line 1205
    iget-object v4, v3, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_4

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const/4 v14, 0x1

    if-ne v4, v14, :cond_3

    goto :goto_3

    :cond_3
    const/4 v4, 0x0

    goto :goto_4

    :cond_4
    :goto_3
    const/4 v4, 0x1

    :goto_4
    if-eqz v4, :cond_5

    .line 1206
    invoke-virtual {v1, v3}, Lru/stalker/anomaly/ModLibrary;->capture(Lru/stalker/anomaly/ModLibrary$Profile;)V

    .line 1207
    :cond_5
    rem-int/lit8 v5, v13, 0x3

    aget-object v5, v7, v5

    const/high16 v14, 0x41600000    # 14.0f

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ModManager;->buildCard(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;ZLjava/lang/String;)Landroid/view/View;

    move-result-object v3

    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    goto :goto_2

    :cond_6
    const/high16 v14, 0x41600000    # 14.0f

    .line 1209
    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/ModManager;->newBuildCard(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;)Landroid/view/View;

    move-result-object v3

    invoke-interface {v11, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v3, 0x0

    const/4 v4, 0x0

    .line 1211
    :goto_5
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v5

    const/16 v7, 0xa

    if-ge v4, v5, :cond_9

    .line 1212
    rem-int/lit8 v5, v4, 0x2

    if-nez v5, :cond_7

    .line 1213
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1214
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v9, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v12, v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1216
    :cond_7
    invoke-interface {v11, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroid/view/View;

    iget-object v13, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v15, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x43040000    # 132.0f

    invoke-virtual {v15, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    move/from16 v21, v4

    const/4 v4, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v14, v4, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-nez v5, :cond_8

    const/4 v4, 0x0

    goto :goto_6

    :cond_8
    const/16 v4, 0xa

    :goto_6
    invoke-virtual {v13, v14, v4}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v21, 0x1

    const/high16 v14, 0x41600000    # 14.0f

    const/16 v15, 0x10

    goto :goto_5

    .line 1218
    :cond_9
    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v4

    const/16 v18, 0x2

    rem-int/lit8 v4, v4, 0x2

    const/4 v14, 0x1

    if-ne v4, v14, :cond_a

    new-instance v4, Landroid/view/View;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v11, 0x43040000    # 132.0f

    invoke-virtual {v9, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    const/4 v11, 0x0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v7, v11, v9, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v9, 0xa

    invoke-virtual {v5, v7, v9}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1219
    :cond_a
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1222
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x10

    .line 1223
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v4, 0x55ec9e5e

    .line 1224
    invoke-direct {v0, v4}, Lru/stalker/anomaly/ModManager;->panel(I)Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1225
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v5, 0x41800000    # 16.0f

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x41400000    # 12.0f

    invoke-virtual {v5, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x41600000    # 14.0f

    invoke-virtual {v9, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v11, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-virtual {v3, v4, v5, v9, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v4, 0x41e00000    # 28.0f

    .line 1226
    invoke-direct {v0, v10, v4}, Lru/stalker/anomaly/ModManager;->icon(Ljava/lang/String;F)Landroid/widget/ImageView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1227
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x1

    .line 1228
    invoke-virtual {v4, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1229
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v7, "\u041a\u041e\u0414 \u0421\u0411\u041e\u0420\u041a\u0418"

    const/high16 v9, 0x41600000    # 14.0f

    const v15, -0x161d13

    invoke-virtual {v5, v7, v9, v15, v14}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v7, 0x3e0f5c29    # 0.14f

    .line 1230
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1231
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1232
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const-string v7, "\u041c\u043e\u0434\u044b \u0441 \u0432\u0438\u0442\u0440\u0438\u043d\u044b \u0438 \u0438\u0445 \u043f\u043e\u0440\u044f\u0434\u043e\u043a \u2014 \u043e\u0434\u043d\u0438\u043c \u043a\u043e\u0434\u043e\u043c"

    const/high16 v9, 0x41280000    # 10.5f

    const/4 v11, 0x0

    const v14, -0x72655f

    invoke-virtual {v5, v7, v9, v14, v11}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v13, 0x2

    .line 1233
    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1234
    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v7, v13}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v4, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1235
    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v7, v11, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/16 v9, 0xa

    invoke-virtual {v5, v7, v9}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1236
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v5, "\u041a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c"

    const/high16 v7, 0x42100000    # 36.0f

    const/4 v14, 0x1

    invoke-interface {v4, v5, v14, v7}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x41380000    # 11.5f

    .line 1237
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1238
    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1239
    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 1240
    new-instance v5, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda37;

    invoke-direct {v5, v0, v1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda37;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1241
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x431e0000    # 158.0f

    invoke-virtual {v7, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    const/4 v14, -0x2

    invoke-direct {v5, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1242
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string v5, "\u0412\u0441\u0442\u0430\u0432\u0438\u0442\u044c"

    const/high16 v7, 0x42100000    # 36.0f

    const/4 v11, 0x0

    invoke-interface {v4, v5, v11, v7}, Lru/stalker/anomaly/ModsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x41380000    # 11.5f

    .line 1243
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v14, 0x1

    .line 1244
    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1245
    invoke-virtual {v4, v14}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 1246
    new-instance v5, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda38;

    invoke-direct {v5, v0, v1, v2}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda38;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Ljava/util/List;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1247
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x43080000    # 136.0f

    invoke-virtual {v5, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    const/4 v14, -0x2

    invoke-direct {v2, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x8

    invoke-virtual {v1, v2, v5}, Lru/stalker/anomaly/ModsPage;->withLeft(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v3, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1248
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v1, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1249
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v14, 0x41600000    # 14.0f

    invoke-virtual {v2, v14}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v15, 0x41200000    # 10.0f

    invoke-virtual {v4, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x41800000    # 16.0f

    invoke-virtual {v5, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v5

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {v7, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    invoke-virtual {v1, v2, v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1250
    invoke-virtual {v8, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v6
.end method

.method busy()Z
    .locals 1

    .line 118
    iget-boolean v0, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    return v0
.end method

.method catalogInstalled(Lru/stalker/anomaly/ModDownload$Mod;)Z
    .locals 1

    .line 2033
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 2034
    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method downloadCatalog(Lru/stalker/anomaly/ModDownload$Mod;Ljava/util/List;)V
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lru/stalker/anomaly/ModDownload$Mod;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModDownload$Mod;",
            ">;)V"
        }
    .end annotation

    .line 1860
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 1861
    iget-boolean v1, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    if-eqz v1, :cond_0

    goto/16 :goto_2

    .line 1862
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 1863
    iget-object v2, p1, Lru/stalker/anomaly/ModDownload$Mod;->requires:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 1864
    invoke-virtual {v0, v3}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object v4

    if-eqz v4, :cond_2

    goto :goto_0

    .line 1865
    :cond_2
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v6, v5, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v6, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1867
    :cond_4
    invoke-interface {v1, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1868
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->closeArchive()V

    const/4 p2, 0x1

    .line 1869
    iput-boolean p2, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    const/4 p2, 0x0

    .line 1870
    iput-boolean p2, p0, Lru/stalker/anomaly/ModManager;->importCancel:Z

    const/4 p2, 0x0

    .line 1871
    iput-object p2, p0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    .line 1872
    iput-object p2, p0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    .line 1873
    iget-object p2, p1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    .line 1874
    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/anomaly/ModManager;->host(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u043e\u0435\u0434\u0438\u043d\u044f\u044e\u0441\u044c \u0441 "

    invoke-direct {p2, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u2026"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->importStage:Ljava/lang/String;

    const-wide/16 p1, 0x0

    .line 1875
    iput-wide p1, p0, Lru/stalker/anomaly/ModManager;->importTotal:J

    iput-wide p1, p0, Lru/stalker/anomaly/ModManager;->importDone:J

    .line 1876
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    const-string p2, "add"

    invoke-interface {p1, p2}, Lru/stalker/anomaly/ModManager$Host;->openMode(Ljava/lang/String;)V

    .line 1877
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->io:Ljava/util/concurrent/ExecutorService;

    new-instance p2, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda42;

    invoke-direct {p2, p0, v1, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda42;-><init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;)V

    invoke-interface {p1, p2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_5
    :goto_2
    return-void
.end method

.method importForCatalog(Lru/stalker/anomaly/ModDownload$Mod;Landroid/net/Uri;)V
    .locals 3

    .line 1964
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 1965
    iget-boolean v1, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 1966
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->closeArchive()V

    const/4 v1, 0x1

    .line 1967
    iput-boolean v1, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    const/4 v1, 0x0

    .line 1968
    iput-boolean v1, p0, Lru/stalker/anomaly/ModManager;->importCancel:Z

    const/4 v1, 0x0

    .line 1969
    iput-object v1, p0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    .line 1970
    iput-object v1, p0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    .line 1971
    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    iput-object v1, p0, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    .line 1972
    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u044e \u0430\u0440\u0445\u0438\u0432\u2026"

    iput-object v1, p0, Lru/stalker/anomaly/ModManager;->importStage:Ljava/lang/String;

    const-wide/16 v1, 0x0

    .line 1973
    iput-wide v1, p0, Lru/stalker/anomaly/ModManager;->importTotal:J

    iput-wide v1, p0, Lru/stalker/anomaly/ModManager;->importDone:J

    .line 1974
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    const-string v2, "add"

    invoke-interface {v1, v2}, Lru/stalker/anomaly/ModManager$Host;->openMode(Ljava/lang/String;)V

    .line 1975
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, p2, p1, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/ModManager;Landroid/net/Uri;Lru/stalker/anomaly/ModDownload$Mod;Lru/stalker/anomaly/ModLibrary;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_1
    :goto_0
    return-void
.end method

.method importUri(Landroid/net/Uri;)V
    .locals 0

    .line 1645
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModManager;->opened(Landroid/net/Uri;)V

    return-void
.end method

.method synthetic lambda$add$36$ru-stalker-anomaly-ModManager()V
    .locals 2

    .line 1524
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    new-instance v1, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-interface {v0, v1}, Lru/stalker/anomaly/ModManager$Host;->pickArchive(Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$add$37$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 0

    .line 1524
    new-instance p1, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda34;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda34;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModManager;->ratingRules(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$add$38$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 1555
    iput-boolean p1, p0, Lru/stalker/anomaly/ModManager;->importCancel:Z

    return-void
.end method

.method synthetic lambda$buildCard$27$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Landroid/view/View;)V
    .locals 0

    .line 1295
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/ModManager;->switchTo(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;)V

    return-void
.end method

.method synthetic lambda$buildCard$28$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;ZLandroid/view/View;)Z
    .locals 0

    .line 1312
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/ModManager;->buildMenu(Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Z)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$buildCard$29$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;ZLandroid/view/View;)V
    .locals 0

    .line 1317
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/ModManager;->buildMenu(Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Z)V

    return-void
.end method

.method synthetic lambda$buildMenu$30$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary$Profile;Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1333
    iput-object p4, p1, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    .line 1334
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1, p2, p3}, Lru/stalker/anomaly/ModLibrary;->saveProfiles(Landroid/content/SharedPreferences;Ljava/util/List;Ljava/lang/String;)V

    .line 1335
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$buildMenu$31$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1349
    invoke-interface {p1, p2}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1350
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p2, p1, p3}, Lru/stalker/anomaly/ModLibrary;->saveProfiles(Landroid/content/SharedPreferences;Ljava/util/List;Ljava/lang/String;)V

    .line 1351
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$buildMenu$32$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Ljava/util/List;Ljava/lang/String;ZLandroid/content/DialogInterface;I)V
    .locals 0

    .line 1331
    invoke-interface {p1, p7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 1332
    const-string p6, "\u041f\u0435\u0440\u0435\u0438\u043c\u0435\u043d\u043e\u0432\u0430\u0442\u044c"

    invoke-virtual {p1, p6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p6

    if-eqz p6, :cond_0

    iget-object p1, p2, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    new-instance p5, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;

    invoke-direct {p5, p0, p2, p3, p4}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda35;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary$Profile;Ljava/util/List;Ljava/lang/String;)V

    const-string p2, "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0441\u0431\u043e\u0440\u043a\u0438"

    invoke-direct {p0, p2, p1, p5}, Lru/stalker/anomaly/ModManager;->askName(Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Consumer;)V

    return-void

    .line 1337
    :cond_0
    const-string p6, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u043e\u0431\u0449\u0438\u0435"

    invoke-virtual {p1, p6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p6

    if-nez p6, :cond_3

    const-string p6, "\u0421\u0432\u043e\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f"

    invoke-virtual {p1, p6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_1

    .line 1345
    :cond_1
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object p5, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const p6, 0x10302d1

    invoke-direct {p1, p5, p6}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    iget-object p5, p2, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    new-instance p6, Ljava/lang/StringBuilder;

    const-string p7, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u0441\u0431\u043e\u0440\u043a\u0443 \u00ab"

    invoke-direct {p6, p7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, "\u00bb?"

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    .line 1346
    invoke-virtual {p1, p5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1347
    iget-boolean p5, p2, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    if-eqz p5, :cond_2

    iget-object p5, p2, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    new-instance p6, Ljava/lang/StringBuilder;

    const-string p7, "\u041c\u043e\u0434\u044b \u043e\u0441\u0442\u0430\u043d\u0443\u0442\u0441\u044f. \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u044d\u0442\u043e\u0439 \u0441\u0431\u043e\u0440\u043a\u0438 \u043d\u0435 \u0443\u0434\u0430\u043b\u044f\u044e\u0442\u0441\u044f \u2014 \u043e\u043d\u0438 \u0432 \u043f\u0430\u043f\u043a\u0435 \u0438\u0433\u0440\u044b appdata/mod_profiles/"

    invoke-direct {p6, p7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p5, "."

    invoke-virtual {p6, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p5

    goto :goto_0

    :cond_2
    const-string p5, "\u041c\u043e\u0434\u044b \u043e\u0441\u0442\u0430\u043d\u0443\u0442\u0441\u044f \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435."

    :goto_0
    invoke-virtual {p1, p5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p5, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda36;

    invoke-direct {p5, p0, p3, p2, p4}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda36;-><init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary$Profile;Ljava/lang/String;)V

    .line 1348
    const-string p2, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    invoke-virtual {p1, p2, p5}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 p3, 0x0

    .line 1353
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_3
    :goto_1
    if-eqz p5, :cond_4

    .line 1339
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    const-string p2, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0434\u0440\u0443\u0433\u0443\u044e \u0441\u0431\u043e\u0440\u043a\u0443 \u2014 \u0443 \u0432\u043a\u043b\u044e\u0447\u0451\u043d\u043d\u043e\u0439 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0441\u0435\u0439\u0447\u0430\u0441 \u0432 \u0438\u0433\u0440\u0435"

    invoke-interface {p1, p2}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    return-void

    .line 1342
    :cond_4
    iget-boolean p1, p2, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p2, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    .line 1343
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-static {p1, p3, p4}, Lru/stalker/anomaly/ModLibrary;->saveProfiles(Landroid/content/SharedPreferences;Ljava/util/List;Ljava/lang/String;)V

    .line 1344
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$builds$24$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary;Landroid/view/View;)V
    .locals 0

    .line 1240
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->activeProfile()Lru/stalker/anomaly/ModLibrary$Profile;

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/ModManager;->shareCode(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Profile;)V

    return-void
.end method

.method synthetic lambda$builds$25$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 1246
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/ModManager;->importCode(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$builds$26$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Landroid/view/View;)V
    .locals 0

    .line 1246
    new-instance p3, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda22;

    invoke-direct {p3, p0, p1, p2}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda22;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Ljava/util/List;)V

    const-string p1, "\u041a\u043e\u0434 \u0441\u0431\u043e\u0440\u043a\u0438 \u043e\u0442 \u0434\u0440\u0443\u0433\u0430"

    const-string p2, ""

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/ModManager;->askName(Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$card$10$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Z)V
    .locals 0

    .line 596
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/ModManager;->toggle(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Z)V

    return-void
.end method

.method synthetic lambda$card$11$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary$Mod;Landroid/view/View;)V
    .locals 0

    .line 602
    iget-object p1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->detail:Ljava/lang/String;

    .line 603
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$compatCard$7$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 385
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/ModManager;->recheck(Z)V

    .line 386
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$confirmRemove$21$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary$Mod;Landroid/content/DialogInterface;I)V
    .locals 2

    .line 1046
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 1047
    invoke-virtual {p2, p1}, Lru/stalker/anomaly/ModLibrary;->remove(Lru/stalker/anomaly/ModLibrary$Mod;)Z

    move-result p2

    if-eqz p2, :cond_0

    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-virtual {p1}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u00ab"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\u00bb \u0443\u0434\u0430\u043b\u0451\u043d"

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 1048
    :cond_0
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object p3, p1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {p2, p3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 1049
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->reportStamp:Ljava/util/Map;

    iget-object p1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    .line 1050
    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->detail:Ljava/lang/String;

    .line 1051
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->rebuild()V

    .line 1052
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$crashBanner$22$ru-stalker-anomaly-ModManager(JLru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Landroid/view/View;)V
    .locals 1

    .line 1100
    iget-object p5, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p5

    const-string v0, "mods_crash_seen"

    invoke-interface {p5, v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 p1, 0x0

    .line 1101
    invoke-direct {p0, p3, p4, p1}, Lru/stalker/anomaly/ModManager;->toggle(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Z)V

    return-void
.end method

.method synthetic lambda$crashBanner$23$ru-stalker-anomaly-ModManager(JLandroid/view/View;)V
    .locals 1

    .line 1108
    iget-object p3, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    const-string v0, "mods_crash_seen"

    invoke-interface {p3, v0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1109
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$downloadCatalog$49$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModImport$Result;Lru/stalker/anomaly/ModLibrary;)V
    .locals 3

    .line 1934
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v1, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    iget-object v2, p1, Lru/stalker/anomaly/ModImport$Result;->report:Lru/stalker/anomaly/ModCheck$Report;

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1935
    iget-object v0, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    invoke-virtual {p2, v0}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object p2

    if-eqz p2, :cond_0

    .line 1937
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->reportStamp:Ljava/util/Map;

    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    invoke-static {p2}, Lru/stalker/anomaly/ModManager;->stamp(Lru/stalker/anomaly/ModLibrary$Mod;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    .line 1938
    iput-object p1, p2, Lru/stalker/anomaly/ModLibrary$Mod;->marker:Lorg/json/JSONObject;

    :cond_0
    return-void
.end method

.method synthetic lambda$downloadCatalog$50$ru-stalker-anomaly-ModManager(Ljava/lang/String;Lru/stalker/anomaly/ModImport$Result;Lru/stalker/anomaly/ModLibrary;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1952
    iput-boolean v0, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    const/4 v0, 0x0

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    move-object p2, v0

    .line 1953
    :goto_0
    iput-object p2, p0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    if-nez p1, :cond_1

    goto :goto_1

    .line 1954
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u041c\u043e\u0434 \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d \u2014 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_1
    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    .line 1955
    invoke-virtual {p3}, Lru/stalker/anomaly/ModLibrary;->reload()V

    .line 1956
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->rebuild()V

    .line 1957
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$downloadCatalog$51$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary;)V
    .locals 17

    .line 0
    move-object/from16 v1, p0

    move-object/from16 v5, p2

    .line 1878
    const-string v0, "/"

    .line 1880
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    const/4 v12, 0x0

    :goto_0
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lru/stalker/anomaly/ModDownload$Mod;

    .line 1881
    iget-object v2, v13, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    iput-object v2, v1, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    .line 1882
    new-instance v14, Ljava/io/File;

    new-instance v2, Ljava/io/File;

    iget-object v3, v5, Lru/stalker/anomaly/ModLibrary;->gameDir:Ljava/io/File;

    invoke-static {v3}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const-string v4, "mods_download"

    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v3, v13, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".archive"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v14, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1884
    :try_start_0
    iget-object v2, v13, Lru/stalker/anomaly/ModDownload$Mod;->download:Ljava/lang/String;

    new-instance v3, Lru/stalker/anomaly/ModManager$4;

    invoke-direct {v3, v1, v13}, Lru/stalker/anomaly/ModManager$4;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModDownload$Mod;)V

    invoke-static {v2, v14, v3}, Lru/stalker/anomaly/ModCatalog;->download(Ljava/lang/String;Ljava/io/File;Lru/stalker/anomaly/ModCatalog$Progress;)Ljava/io/File;

    .line 1894
    const-string v2, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u044e \u0430\u0440\u0445\u0438\u0432\u2026"

    iput-object v2, v1, Lru/stalker/anomaly/ModManager;->importStage:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 1895
    iput-wide v2, v1, Lru/stalker/anomaly/ModManager;->importTotal:J

    iput-wide v2, v1, Lru/stalker/anomaly/ModManager;->importDone:J

    .line 1896
    iget-object v2, v1, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-static {v14}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    invoke-static {v2, v3}, Lru/stalker/anomaly/ModImport;->open(Landroid/content/Context;Landroid/net/Uri;)Lru/stalker/anomaly/ModImport$Archive;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1897
    :try_start_1
    iget-object v2, v3, Lru/stalker/anomaly/ModImport$Archive;->unsupported:Ljava/lang/String;

    if-nez v2, :cond_a

    .line 1898
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1899
    iget-object v2, v13, Lru/stalker/anomaly/ModDownload$Mod;->installDirs:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v6, 0x0

    if-nez v2, :cond_4

    .line 1901
    iget-object v2, v3, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_4

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/anomaly/ModImport$Option;

    .line 1902
    iget-object v8, v7, Lru/stalker/anomaly/ModImport$Option;->folders:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_0

    const-string v8, ""

    goto :goto_2

    :cond_0
    iget-object v8, v7, Lru/stalker/anomaly/ModImport$Option;->folders:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/String;

    aget-object v8, v8, v6

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 1903
    :goto_2
    iget-object v9, v13, Lru/stalker/anomaly/ModDownload$Mod;->installDirs:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_3
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v15

    if-eqz v15, :cond_3

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Ljava/lang/String;

    .line 1904
    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v15, v11}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    const/16 v6, 0x5c

    move-object/from16 v16, v2

    const/16 v2, 0x2f

    invoke-virtual {v11, v6, v2}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    .line 1905
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v8, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, v7, Lru/stalker/anomaly/ModImport$Option;->title:Ljava/lang/String;

    invoke-virtual {v2, v15}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_4

    :cond_1
    move-object/from16 v2, v16

    const/4 v6, 0x0

    goto :goto_3

    .line 1906
    :cond_2
    :goto_4
    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    :cond_3
    move-object/from16 v16, v2

    :goto_5
    move-object/from16 v2, v16

    const/4 v6, 0x0

    goto/16 :goto_1

    .line 1912
    :cond_4
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, v3, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_5
    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/anomaly/ModImport$Option;

    iget-boolean v7, v6, Lru/stalker/anomaly/ModImport$Option;->def:Z

    if-nez v7, :cond_6

    iget-boolean v7, v6, Lru/stalker/anomaly/ModImport$Option;->required:Z

    if-eqz v7, :cond_5

    :cond_6
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 1913
    :cond_7
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, v3, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    iget-object v2, v3, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    const/4 v6, 0x0

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModImport$Option;

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1914
    :cond_8
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 1915
    const-string v2, "catalog"

    iget-object v6, v13, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v8, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1916
    const-string v2, "version"

    iget-object v6, v13, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-virtual {v8, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1917
    const-string v2, "author"

    iget-object v6, v13, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-virtual {v8, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1918
    const-string v2, "local"

    const/4 v6, 0x0

    invoke-virtual {v8, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1919
    const-string v2, "source"

    iget-object v6, v13, Lru/stalker/anomaly/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    invoke-virtual {v8, v2, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1920
    iget-object v2, v1, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    iget-object v6, v13, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    iget-object v7, v13, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    new-instance v9, Lru/stalker/anomaly/ModManager$5;

    invoke-direct {v9, v1}, Lru/stalker/anomaly/ModManager$5;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-static/range {v2 .. v9}, Lru/stalker/anomaly/ModImport;->install(Landroid/content/Context;Lru/stalker/anomaly/ModImport$Archive;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/ModImport$Progress;)Lru/stalker/anomaly/ModImport$Result;

    move-result-object v12
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_9

    .line 1929
    :try_start_2
    invoke-virtual {v3}, Lru/stalker/anomaly/ModImport$Archive;->close()V

    .line 1931
    :cond_9
    iget-object v2, v1, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    new-instance v3, Ljava/io/File;

    iget-object v4, v5, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    iget-object v6, v12, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    invoke-direct {v3, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lru/stalker/anomaly/ModTrust;->record(Landroid/content/Context;Ljava/io/File;)V

    .line 1933
    iget-object v2, v1, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    new-instance v3, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda5;

    invoke-direct {v3, v1, v12, v5}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModImport$Result;Lru/stalker/anomaly/ModLibrary;)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 1946
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    goto/16 :goto_0

    .line 1897
    :cond_a
    :try_start_3
    new-instance v0, Ljava/io/IOException;

    iget-object v2, v3, Lru/stalker/anomaly/ModImport$Archive;->unsupported:Ljava/lang/String;

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :catchall_0
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_b

    .line 1896
    :try_start_4
    invoke-virtual {v3}, Lru/stalker/anomaly/ModImport$Archive;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_7

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_7
    throw v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    .line 1942
    :try_start_6
    iget-object v2, v13, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_c

    invoke-virtual {v0}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_8

    :cond_c
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_8
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u00ab"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb: "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    .line 1946
    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    goto :goto_9

    :catchall_3
    move-exception v0

    invoke-virtual {v14}, Ljava/io/File;->delete()Z

    .line 1947
    throw v0

    :cond_d
    const/4 v11, 0x0

    .line 1951
    :goto_9
    iget-object v0, v1, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda6;

    invoke-direct {v2, v1, v11, v12, v5}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/ModManager;Ljava/lang/String;Lru/stalker/anomaly/ModImport$Result;Lru/stalker/anomaly/ModLibrary;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$emptyState$8$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 1

    .line 508
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    const-string v0, "shop"

    invoke-interface {p1, v0}, Lru/stalker/anomaly/ModManager$Host;->openMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$emptyState$9$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 1

    .line 512
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    const-string v0, "add"

    invoke-interface {p1, v0}, Lru/stalker/anomaly/ModManager$Host;->openMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$gameToggle$5$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary;Z)V
    .locals 0

    .line 0
    xor-int/lit8 p2, p2, 0x1

    .line 345
    :try_start_0
    invoke-virtual {p1, p2}, Lru/stalker/anomaly/ModLibrary;->setAllOff(Z)V

    .line 346
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->rebuild()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 348
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 350
    :goto_0
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$importForCatalog$52$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModImport$Result;Ljava/lang/String;Lru/stalker/anomaly/ModLibrary;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 2008
    iput-boolean v0, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    .line 2009
    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 2010
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041c\u043e\u0434 \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    iput-object p2, p0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    if-eqz p1, :cond_1

    .line 2012
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v0, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    iget-object v1, p1, Lru/stalker/anomaly/ModImport$Result;->report:Lru/stalker/anomaly/ModCheck$Report;

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2013
    iget-object p2, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    invoke-virtual {p3, p2}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 2014
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->reportStamp:Ljava/util/Map;

    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    invoke-static {p2}, Lru/stalker/anomaly/ModManager;->stamp(Lru/stalker/anomaly/ModLibrary$Mod;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 2016
    :cond_1
    invoke-virtual {p3}, Lru/stalker/anomaly/ModLibrary;->reload()V

    .line 2017
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->rebuild()V

    .line 2018
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$importForCatalog$53$ru-stalker-anomaly-ModManager(Landroid/net/Uri;Lru/stalker/anomaly/ModDownload$Mod;Lru/stalker/anomaly/ModLibrary;)V
    .locals 11

    .line 0
    const/4 v1, 0x0

    .line 1978
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/anomaly/ModImport;->open(Landroid/content/Context;Landroid/net/Uri;)Lru/stalker/anomaly/ModImport$Archive;

    move-result-object v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_7

    .line 1979
    :try_start_1
    iget-object p1, v3, Lru/stalker/anomaly/ModImport$Archive;->unsupported:Ljava/lang/String;

    if-nez p1, :cond_5

    .line 1980
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1981
    iget-object p1, v3, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    if-eqz v0, :cond_2

    :try_start_2
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModImport$Option;

    iget-boolean v2, v0, Lru/stalker/anomaly/ModImport$Option;->def:Z

    if-nez v2, :cond_1

    iget-boolean v2, v0, Lru/stalker/anomaly/ModImport$Option;->required:Z

    if-eqz v2, :cond_0

    :cond_1
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    move-object v5, p3

    goto/16 :goto_3

    .line 1982
    :cond_2
    :try_start_3
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_4

    const/4 v0, 0x0

    if-eqz p1, :cond_3

    :try_start_4
    iget-object p1, v3, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    iget-object p1, v3, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/ModImport$Option;

    invoke-interface {v4, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1983
    :cond_3
    :try_start_5
    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    .line 1984
    const-string p1, "catalog"

    iget-object v2, p2, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v8, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1985
    const-string p1, "version"

    iget-object v2, p2, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-virtual {v8, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1986
    const-string p1, "author"

    iget-object v2, p2, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    invoke-virtual {v8, p1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1987
    const-string p1, "local"

    invoke-virtual {v8, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 1988
    const-string p1, "source"

    iget-object v0, p2, Lru/stalker/anomaly/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    invoke-virtual {v8, p1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1989
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    iget-object v6, p2, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    iget-object v7, p2, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    new-instance v9, Lru/stalker/anomaly/ModManager$6;

    invoke-direct {v9, p0}, Lru/stalker/anomaly/ModManager$6;-><init>(Lru/stalker/anomaly/ModManager;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    move-object v5, p3

    :try_start_6
    invoke-static/range {v2 .. v9}, Lru/stalker/anomaly/ModImport;->install(Landroid/content/Context;Lru/stalker/anomaly/ModImport$Archive;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/ModImport$Progress;)Lru/stalker/anomaly/ModImport$Result;

    move-result-object p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    if-eqz p1, :cond_4

    .line 2000
    :try_start_7
    iget-object p3, p1, Lru/stalker/anomaly/ModImport$Result;->sizes:Ljava/util/Map;

    invoke-interface {p3}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p3

    iget v0, p1, Lru/stalker/anomaly/ModImport$Result;->rawDb:I

    invoke-static {p3, v0}, Lru/stalker/anomaly/ModTrust;->visualOnly(Ljava/util/Collection;I)Z

    move-result p3

    if-eqz p3, :cond_4

    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    new-instance p3, Ljava/io/File;

    iget-object v0, v5, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    iget-object v2, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    invoke-direct {p3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p2, p3}, Lru/stalker/anomaly/ModTrust;->record(Landroid/content/Context;Ljava/io/File;)V

    goto :goto_1

    .line 2001
    :cond_4
    iget-object p3, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    iget-object p2, p2, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-static {p3, p2}, Lru/stalker/anomaly/ModTrust;->forget(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :goto_1
    if-eqz v3, :cond_8

    .line 2002
    :try_start_8
    invoke-virtual {v3}, Lru/stalker/anomaly/ModImport$Archive;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_8

    :catchall_1
    move-exception v0

    move-object p2, v0

    move-object v1, p1

    goto :goto_6

    :catchall_2
    move-exception v0

    move-object p2, v0

    move-object v1, p1

    move-object p1, p2

    goto :goto_3

    :cond_5
    move-object v5, p3

    .line 1979
    :try_start_9
    new-instance p1, Ljava/io/IOException;

    iget-object p2, v3, Lru/stalker/anomaly/ModImport$Archive;->unsupported:Ljava/lang/String;

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_3

    :catchall_3
    move-exception v0

    goto :goto_2

    :catchall_4
    move-exception v0

    move-object v5, p3

    :goto_2
    move-object p1, v0

    :goto_3
    if-eqz v3, :cond_6

    .line 1978
    :try_start_a
    invoke-virtual {v3}, Lru/stalker/anomaly/ModImport$Archive;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_5

    goto :goto_4

    :catchall_5
    move-exception v0

    move-object p2, v0

    :try_start_b
    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_6
    :goto_4
    throw p1
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_6

    :catchall_6
    move-exception v0

    goto :goto_5

    :catchall_7
    move-exception v0

    move-object v5, p3

    :goto_5
    move-object p2, v0

    .line 2003
    :goto_6
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_7

    invoke-virtual {p2}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_7

    :cond_7
    invoke-virtual {p2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_7
    move-object v10, v1

    move-object v1, p1

    move-object p1, v10

    .line 2007
    :cond_8
    :goto_8
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    new-instance p3, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda13;

    invoke-direct {p3, p0, p1, v1, v5}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda13;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModImport$Result;Ljava/lang/String;Lru/stalker/anomaly/ModLibrary;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$install$44$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModImport$Result;Ljava/lang/String;Lru/stalker/anomaly/ModLibrary;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1794
    iput-boolean v0, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    .line 1795
    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    if-nez p2, :cond_0

    const/4 p2, 0x0

    goto :goto_0

    .line 1796
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041c\u043e\u0434 \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    iput-object p2, p0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    .line 1797
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->closeArchive()V

    if-eqz p1, :cond_2

    .line 1799
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v0, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    iget-object v1, p1, Lru/stalker/anomaly/ModImport$Result;->report:Lru/stalker/anomaly/ModCheck$Report;

    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1800
    iget-object p2, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    invoke-virtual {p3, p2}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object p2

    if-eqz p2, :cond_1

    .line 1801
    iget-object p3, p0, Lru/stalker/anomaly/ModManager;->reportStamp:Ljava/util/Map;

    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    invoke-static {p2}, Lru/stalker/anomaly/ModManager;->stamp(Lru/stalker/anomaly/ModLibrary$Mod;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-interface {p3, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1802
    :cond_1
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->rebuild()V

    .line 1804
    :cond_2
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$install$45$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModImport$Archive;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;)V
    .locals 9

    .line 0
    const/4 v1, 0x0

    .line 1779
    :try_start_0
    iget-object v2, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    new-instance v7, Lru/stalker/anomaly/ModManager$3;

    invoke-direct {v7, p0}, Lru/stalker/anomaly/ModManager$3;-><init>(Lru/stalker/anomaly/ModManager;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    move-object v6, p4

    :try_start_1
    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/ModImport;->install(Landroid/content/Context;Lru/stalker/anomaly/ModImport$Archive;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;Lru/stalker/anomaly/ModImport$Progress;)Lru/stalker/anomaly/ModImport$Result;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v8, v1

    move-object v1, p1

    move-object p1, v8

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_0

    :catchall_1
    move-exception v0

    move-object v5, p3

    :goto_0
    move-object p1, v0

    .line 1789
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_0

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    .line 1793
    :goto_1
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    new-instance p3, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda3;

    invoke-direct {p3, p0, v1, p1, v5}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModImport$Result;Ljava/lang/String;Lru/stalker/anomaly/ModLibrary;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$mine$3$ru-stalker-anomaly-ModManager()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 245
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/ModManager;->recheck(Z)V

    return-void
.end method

.method synthetic lambda$mine$4$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 293
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModManager;->ratingRules(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$modPage$12$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 0

    .line 802
    invoke-virtual {p0}, Lru/stalker/anomaly/ModManager;->back()Z

    return-void
.end method

.method synthetic lambda$modPage$13$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Z)V
    .locals 0

    .line 853
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/ModManager;->toggle(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Z)V

    return-void
.end method

.method synthetic lambda$modPage$15$ru-stalker-anomaly-ModManager(ILru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Landroid/view/View;)V
    .locals 0

    .line 0
    if-lez p1, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 864
    invoke-direct {p0, p2, p3, p1}, Lru/stalker/anomaly/ModManager;->move(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$modPage$16$ru-stalker-anomaly-ModManager(ILru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Landroid/view/View;)V
    .locals 0

    .line 869
    iget-object p4, p2, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {p4}, Ljava/util/List;->size()I

    move-result p4

    add-int/lit8 p4, p4, -0x1

    if-ge p1, p4, :cond_0

    add-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p2, p3, p1}, Lru/stalker/anomaly/ModManager;->move(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$modPage$17$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary$Mod;Landroid/view/View;)V
    .locals 0

    .line 874
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ModManager;->confirmRemove(Lru/stalker/anomaly/ModLibrary$Mod;)V

    return-void
.end method

.method synthetic lambda$modPage$20$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 1

    .line 965
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    const-string v0, "builds"

    invoke-interface {p1, v0}, Lru/stalker/anomaly/ModManager$Host;->openMode(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$newBuildCard$33$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Ljava/lang/String;)V
    .locals 9

    .line 1378
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->activeProfile()Lru/stalker/anomaly/ModLibrary$Profile;

    move-result-object v0

    .line 1379
    new-instance v1, Lru/stalker/anomaly/ModLibrary$Profile;

    invoke-direct {v1}, Lru/stalker/anomaly/ModLibrary$Profile;-><init>()V

    const/4 v2, 0x1

    move v3, v2

    .line 1383
    :goto_0
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    const/4 v5, 0x0

    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    const-string v7, "p"

    if-eqz v6, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/anomaly/ModLibrary$Profile;

    iget-object v6, v6, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    move v5, v2

    goto :goto_1

    :cond_1
    if-nez v5, :cond_4

    .line 1387
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v1, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    .line 1388
    iput-object p3, v1, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    .line 1389
    iput-boolean v2, v1, Lru/stalker/anomaly/ModLibrary$Profile;->ownSaves:Z

    .line 1390
    invoke-virtual {p2, v1}, Lru/stalker/anomaly/ModLibrary;->capture(Lru/stalker/anomaly/ModLibrary$Profile;)V

    .line 1391
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_2
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModLibrary$Profile;

    iget-object v4, v3, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    iget-object v5, v0, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-virtual {p2, v3}, Lru/stalker/anomaly/ModLibrary;->capture(Lru/stalker/anomaly/ModLibrary$Profile;)V

    goto :goto_2

    .line 1392
    :cond_3
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1393
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->prefs:Landroid/content/SharedPreferences;

    iget-object v0, v0, Lru/stalker/anomaly/ModLibrary$Profile;->key:Ljava/lang/String;

    invoke-static {p2, p1, v0}, Lru/stalker/anomaly/ModLibrary;->saveProfiles(Landroid/content/SharedPreferences;Ljava/util/List;Ljava/lang/String;)V

    .line 1394
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->host:Lru/stalker/anomaly/ModsPage$Host;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u0421\u0431\u043e\u0440\u043a\u0430 \u00ab"

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "\u00bb \u0441\u043e\u0437\u0434\u0430\u043d\u0430 \u2014 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0435\u0451, \u0447\u0442\u043e\u0431\u044b \u0438\u0433\u0440\u0430\u0442\u044c \u0441\u043e \u0441\u0432\u043e\u0438\u043c\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f\u043c\u0438"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lru/stalker/anomaly/ModsPage$Host;->toast(Ljava/lang/String;)V

    .line 1395
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_0
.end method

.method synthetic lambda$newBuildCard$34$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary;Landroid/view/View;)V
    .locals 2

    .line 1377
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p3

    add-int/lit8 p3, p3, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0421\u0431\u043e\u0440\u043a\u0430 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    new-instance v0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda16;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda16;-><init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;)V

    const-string p1, "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u043d\u043e\u0432\u043e\u0439 \u0441\u0431\u043e\u0440\u043a\u0438"

    invoke-direct {p0, p1, p3, v0}, Lru/stalker/anomaly/ModManager;->askName(Ljava/lang/String;Ljava/lang/String;Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$opened$39$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModImport$Archive;Ljava/lang/String;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 1667
    iput-boolean v0, p0, Lru/stalker/anomaly/ModManager;->importBusy:Z

    .line 1668
    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    .line 1669
    iput-object p2, p0, Lru/stalker/anomaly/ModManager;->importError:Ljava/lang/String;

    .line 1670
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_2

    .line 1672
    iget-object p2, p1, Lru/stalker/anomaly/ModImport$Archive;->title:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/anomaly/ModManager;->importTitle:Ljava/lang/String;

    .line 1673
    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/anomaly/ModImport$Option;

    iget-boolean v0, p2, Lru/stalker/anomaly/ModImport$Option;->def:Z

    if-nez v0, :cond_1

    iget-boolean v0, p2, Lru/stalker/anomaly/ModImport$Option;->required:Z

    if-eqz v0, :cond_0

    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1675
    :cond_2
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$opened$40$ru-stalker-anomaly-ModManager(Landroid/net/Uri;)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 1660
    :try_start_0
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-static {v1, p1}, Lru/stalker/anomaly/ModImport;->open(Landroid/content/Context;Landroid/net/Uri;)Lru/stalker/anomaly/ModImport$Archive;

    move-result-object p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v3, v0

    move-object v0, p1

    move-object p1, v3

    goto :goto_1

    :catchall_0
    move-exception p1

    .line 1662
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_0

    invoke-virtual {p1}, Ljava/lang/Throwable;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0410\u0440\u0445\u0438\u0432 \u043d\u0435 \u0447\u0438\u0442\u0430\u0435\u0442\u0441\u044f: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1666
    :goto_1
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda18;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda18;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModImport$Archive;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$optionsView$41$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModImport$Option;Landroid/widget/CompoundButton;Z)V
    .locals 1

    .line 1725
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    if-eqz p3, :cond_0

    .line 1726
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1729
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    if-nez p1, :cond_1

    return-void

    .line 1730
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1731
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->archive:Lru/stalker/anomaly/ModImport$Archive;

    iget-object p2, p2, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_2
    :goto_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_3

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lru/stalker/anomaly/ModImport$Option;

    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    invoke-interface {v0, p3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1732
    :cond_3
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 1733
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->chosen:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-void
.end method

.method synthetic lambda$optionsView$42$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 0

    .line 1747
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->install()V

    return-void
.end method

.method synthetic lambda$optionsView$43$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 1

    .line 1752
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->closeArchive()V

    .line 1753
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    new-instance v0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-interface {p1, v0}, Lru/stalker/anomaly/ModManager$Host;->pickArchive(Ljava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$recheck$0$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModLibrary$Mod;Lru/stalker/anomaly/ModCheck$Report;J)V
    .locals 2

    .line 169
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 170
    iget-object p2, p0, Lru/stalker/anomaly/ModManager;->reportStamp:Ljava/util/Map;

    iget-object p1, p1, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-interface {p2, p1, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method synthetic lambda$recheck$1$ru-stalker-anomaly-ModManager()V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 174
    iput-boolean v0, p0, Lru/stalker/anomaly/ModManager;->checking:Z

    .line 175
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->rebuild()V

    .line 176
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ModManager$Host;->rerender()V

    return-void
.end method

.method synthetic lambda$recheck$2$ru-stalker-anomaly-ModManager(Ljava/util/List;Lru/stalker/anomaly/ModLibrary;)V
    .locals 7

    .line 155
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lru/stalker/anomaly/ModLibrary$Mod;

    .line 156
    invoke-virtual {v3}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/ModManager;->checkingName:Ljava/lang/String;

    .line 157
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda31;

    invoke-direct {v2, v1}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda31;-><init>(Lru/stalker/anomaly/ModManager$Host;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 160
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-static {p2, v3}, Lru/stalker/anomaly/ModImport;->files(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;)Lru/stalker/anomaly/ModCheck$Files;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/ModCheck;->check(Landroid/content/Context;Lru/stalker/anomaly/ModCheck$Files;)Lru/stalker/anomaly/ModCheck$Report;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v4, v0

    goto :goto_1

    :catchall_0
    move-exception v0

    .line 162
    new-instance v1, Lru/stalker/anomaly/ModCheck$Report;

    invoke-direct {v1}, Lru/stalker/anomaly/ModCheck$Report;-><init>()V

    .line 163
    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x2

    const-string v4, "\u041c\u043e\u0434 \u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u0440\u043e\u0432\u0435\u0440\u0438\u0442\u044c"

    invoke-virtual {v1, v2, v4, v0}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    move-object v4, v1

    .line 165
    :goto_1
    iget-object v0, v3, Lru/stalker/anomaly/ModLibrary$Mod;->marker:Lorg/json/JSONObject;

    if-eqz v0, :cond_0

    iget-boolean v0, v3, Lru/stalker/anomaly/ModLibrary$Mod;->local:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    :goto_2
    iput-boolean v0, v4, Lru/stalker/anomaly/ModCheck$Report;->verified:Z

    .line 167
    invoke-static {v3}, Lru/stalker/anomaly/ModManager;->stamp(Lru/stalker/anomaly/ModLibrary$Mod;)J

    move-result-wide v5

    .line 168
    iget-object v0, p0, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda32;-><init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary$Mod;Lru/stalker/anomaly/ModCheck$Report;J)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_1
    move-object v2, p0

    .line 173
    iget-object p1, v2, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    new-instance p2, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda33;

    invoke-direct {p2, p0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda33;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$resultView$47$ru-stalker-anomaly-ModManager(Lru/stalker/anomaly/ModImport$Result;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 1837
    iput-object p2, p0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    .line 1838
    iget-object p1, p1, Lru/stalker/anomaly/ModImport$Result;->id:Ljava/lang/String;

    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->detail:Ljava/lang/String;

    .line 1839
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ModManager$Host;->openShop()V

    return-void
.end method

.method synthetic lambda$resultView$48$ru-stalker-anomaly-ModManager(Landroid/view/View;)V
    .locals 1

    .line 0
    const/4 p1, 0x0

    .line 1845
    iput-object p1, p0, Lru/stalker/anomaly/ModManager;->importResult:Lru/stalker/anomaly/ModImport$Result;

    .line 1846
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->mh:Lru/stalker/anomaly/ModManager$Host;

    new-instance v0, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-interface {p1, v0}, Lru/stalker/anomaly/ModManager$Host;->pickArchive(Ljava/util/function/Consumer;)V

    return-void
.end method

.method mine()Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 232
    invoke-direct {v0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v1

    .line 233
    const-string v2, "\u041c\u041e\u0418 \u041c\u041e\u0414\u042b"

    if-nez v1, :cond_0

    const-string v1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0433\u0440\u0443."

    invoke-direct {v0, v2, v1}, Lru/stalker/anomaly/ModManager;->simplePage(Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    return-object v1

    .line 234
    :cond_0
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->detail:Ljava/lang/String;

    if-eqz v3, :cond_2

    .line 235
    invoke-virtual {v1, v3}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object v3

    if-eqz v3, :cond_1

    .line 236
    invoke-direct {v0, v3}, Lru/stalker/anomaly/ModManager;->modPage(Lru/stalker/anomaly/ModLibrary$Mod;)Landroid/view/View;

    move-result-object v1

    return-object v1

    :cond_1
    const/4 v3, 0x0

    .line 237
    iput-object v3, v0, Lru/stalker/anomaly/ModManager;->detail:Ljava/lang/String;

    .line 239
    :cond_2
    iget-boolean v3, v0, Lru/stalker/anomaly/ModManager;->checking:Z

    if-nez v3, :cond_4

    .line 240
    iget-object v3, v1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    .line 241
    invoke-virtual {v1}, Lru/stalker/anomaly/ModLibrary;->reload()V

    .line 242
    iget-object v4, v1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-eq v4, v3, :cond_3

    invoke-direct {v0}, Lru/stalker/anomaly/ModManager;->rebuild()V

    .line 243
    :cond_3
    invoke-direct {v0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    .line 245
    :cond_4
    iget-boolean v3, v0, Lru/stalker/anomaly/ModManager;->checking:Z

    if-nez v3, :cond_5

    invoke-direct {v0, v1}, Lru/stalker/anomaly/ModManager;->needsCheck(Lru/stalker/anomaly/ModLibrary;)Z

    move-result v3

    if-eqz v3, :cond_5

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->main:Landroid/os/Handler;

    new-instance v4, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda23;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda23;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 247
    :cond_5
    new-instance v5, Landroid/widget/ScrollView;

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v5, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 248
    invoke-virtual {v5, v3}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 249
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 250
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 251
    invoke-virtual {v5, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 254
    new-instance v6, Landroid/widget/FrameLayout;

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 255
    new-instance v7, Lru/stalker/anomaly/ModArt$CoverView;

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    const-string v9, "banner_mine"

    invoke-static {v8, v9}, Lru/stalker/anomaly/ModArt;->get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lru/stalker/anomaly/ModArt$CoverView;-><init>(Landroid/content/Context;Landroid/graphics/Bitmap;)V

    .line 256
    iput v3, v7, Lru/stalker/anomaly/ModArt$CoverView;->fade:I

    const/high16 v8, 0x3f800000    # 1.0f

    .line 257
    iput v8, v7, Lru/stalker/anomaly/ModArt$CoverView;->focusX:F

    .line 258
    new-instance v9, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v9, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v9}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v7, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v9, 0x10

    .line 260
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 261
    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v11, 0x41800000    # 16.0f

    invoke-virtual {v9, v11}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x41200000    # 10.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    iget-object v14, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v15, 0x41400000    # 12.0f

    invoke-virtual {v14, v15}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v14

    iget-object v15, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v15, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v15

    invoke-virtual {v7, v9, v12, v14, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 262
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v9, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 263
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 265
    iget-object v12, v1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    const/4 v14, 0x0

    move v15, v14

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v11, v16

    check-cast v11, Lru/stalker/anomaly/ModLibrary$Mod;

    iget-boolean v11, v11, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-eqz v11, :cond_6

    add-int/lit8 v15, v15, 0x1

    :cond_6
    const/high16 v11, 0x41800000    # 16.0f

    goto :goto_0

    .line 266
    :cond_7
    invoke-direct {v0, v2}, Lru/stalker/anomaly/ModManager;->title(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 267
    iget-object v2, v1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget-object v11, v1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->size()I

    move-result v11

    int-to-long v11, v11

    const-string v13, "\u043c\u043e\u0434\u0430"

    const-string v3, "\u043c\u043e\u0434\u043e\u0432"

    const-string v10, "\u043c\u043e\u0434"

    invoke-static {v11, v12, v10, v13, v3}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 268
    invoke-direct {v0}, Lru/stalker/anomaly/ModManager;->activeProfile()Lru/stalker/anomaly/ModLibrary$Profile;

    move-result-object v10

    iget-object v10, v10, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043e "

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 \u0441\u0431\u043e\u0440\u043a\u0430 \u00ab"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb"

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 267
    invoke-direct {v0, v2}, Lru/stalker/anomaly/ModManager;->kicker(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/4 v10, 0x2

    .line 268
    invoke-virtual {v3, v10}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 267
    invoke-virtual {v9, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 269
    invoke-direct {v0, v1}, Lru/stalker/anomaly/ModManager;->gameToggle(Lru/stalker/anomaly/ModLibrary;)Landroid/view/View;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v11, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x43680000    # 232.0f

    invoke-virtual {v11, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v11

    iget-object v12, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v13, 0x42200000    # 40.0f

    invoke-virtual {v12, v13}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v12

    invoke-direct {v10, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v11, 0xa

    invoke-virtual {v3, v10, v11}, Lru/stalker/anomaly/ModsPage;->withTop(Landroid/widget/LinearLayout$LayoutParams;I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v9, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 270
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v14, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 271
    iget-object v2, v1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-direct {v0, v1}, Lru/stalker/anomaly/ModManager;->compatCard(Lru/stalker/anomaly/ModLibrary;)Landroid/view/View;

    move-result-object v2

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v10, 0x43760000    # 246.0f

    invoke-virtual {v9, v10}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v9

    iget-object v10, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v12, 0x42c80000    # 100.0f

    invoke-virtual {v10, v12}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 272
    :cond_8
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v2, v8, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 273
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x42f40000    # 122.0f

    invoke-virtual {v3, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    invoke-direct {v2, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    new-instance v2, Lru/stalker/anomaly/ModArt$Hazard;

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Lru/stalker/anomaly/ModArt$Hazard;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x40a00000    # 5.0f

    invoke-virtual {v6, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v6

    invoke-direct {v3, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v6, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 277
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 278
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-virtual {v3, v7}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    iget-object v7, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual {v7, v8}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v7

    iget-object v8, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v9, 0x41900000    # 18.0f

    invoke-virtual {v8, v9}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v8

    invoke-virtual {v6, v2, v3, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 279
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 281
    iget-object v2, v1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v3, 0x4

    if-eqz v2, :cond_9

    .line 282
    invoke-direct {v0}, Lru/stalker/anomaly/ModManager;->emptyState()Landroid/view/View;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v5

    .line 285
    :cond_9
    invoke-virtual {v1}, Lru/stalker/anomaly/ModLibrary;->allOff()Z

    move-result v2

    const v4, -0x1f80d0

    if-eqz v2, :cond_a

    const-string v2, "\u0412\u0441\u0435 \u043c\u043e\u0434\u044b \u0432\u044b\u043a\u043b\u044e\u0447\u0435\u043d\u044b"

    const-string v7, "\u0418\u0433\u0440\u0430 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f \u043a\u0430\u043a \u0431\u0435\u0437 \u043c\u043e\u0434\u043e\u0432. \u041f\u043e\u0440\u044f\u0434\u043e\u043a \u0438 \u0432\u044b\u0431\u043e\u0440 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u044b \u2014 \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u00ab\u041c\u043e\u0434\u044b \u0432 \u0438\u0433\u0440\u0435\u00bb, \u0447\u0442\u043e\u0431\u044b \u0432\u0435\u0440\u043d\u0443\u0442\u044c \u0438\u0445."

    invoke-direct {v0, v4, v2, v7}, Lru/stalker/anomaly/ModManager;->banner(ILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    .line 286
    invoke-virtual {v4, v3}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    .line 285
    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 287
    :cond_a
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    iget-object v7, v1, Lru/stalker/anomaly/ModLibrary;->root:Ljava/io/File;

    invoke-static {v2, v7}, Lru/stalker/anomaly/ModTrust;->onlyCatalog(Landroid/content/Context;Ljava/io/File;)Z

    move-result v2

    if-nez v2, :cond_b

    .line 289
    const-string v2, "\u0421 \u044d\u0442\u0438\u043c\u0438 \u043c\u043e\u0434\u0430\u043c\u0438 \u0438\u0433\u0440\u0430 \u043d\u0435 \u0438\u0434\u0451\u0442 \u0432 \u0440\u0435\u0439\u0442\u0438\u043d\u0433  \u24d8"

    const-string v7, "\u041e\u043f\u044b\u0442, \u0440\u0435\u0439\u0442\u0438\u043d\u0433, \u043c\u0435\u0434\u0430\u043b\u0438 \u0438 \u0441\u0435\u0437\u043e\u043d \u0437\u0430\u0441\u0447\u0438\u0442\u044b\u0432\u0430\u044e\u0442\u0441\u044f \u0441 \u043c\u043e\u0434\u0430\u043c\u0438 \u0438\u0437 \u043a\u0430\u0442\u0430\u043b\u043e\u0433\u0430 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u043b \u0441\u0430\u043c \u043b\u0430\u0443\u043d\u0447\u0435\u0440. \u0421\u0432\u043e\u0438 \u0430\u0440\u0445\u0438\u0432\u044b, \u043c\u043e\u0434\u044b, \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u044b\u0435 \u0432 \u0431\u0440\u0430\u0443\u0437\u0435\u0440\u0435, \u0438 \u043c\u043e\u0434\u044b \u043a\u0430\u0442\u0430\u043b\u043e\u0433\u0430, \u043f\u043e\u0441\u0442\u0430\u0432\u043b\u0435\u043d\u043d\u044b\u0435 \u0434\u043e 20.11, \u2014 \u043f\u0435\u0440\u0435\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u0438\u0437 \u043a\u0430\u0442\u0430\u043b\u043e\u0433\u0430 \u0438\u043b\u0438 \u0432\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435. \u041a\u0430\u0441\u0430\u043d\u0438\u0435 \u2014 \u0432\u0441\u0435 \u043f\u0440\u0430\u0432\u0438\u043b\u0430."

    invoke-direct {v0, v4, v2, v7}, Lru/stalker/anomaly/ModManager;->banner(ILjava/lang/String;Ljava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 293
    new-instance v4, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda24;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda24;-><init>(Lru/stalker/anomaly/ModManager;)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 294
    iget-object v4, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v4, v3}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    :cond_b
    :goto_1
    invoke-direct {v0, v1}, Lru/stalker/anomaly/ModManager;->crashBanner(Lru/stalker/anomaly/ModLibrary;)Landroid/view/View;

    move-result-object v2

    const/4 v7, 0x6

    if-eqz v2, :cond_c

    .line 297
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v3, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 298
    :cond_c
    invoke-direct {v0, v1}, Lru/stalker/anomaly/ModManager;->notesStrip(Lru/stalker/anomaly/ModLibrary;)Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_d

    .line 299
    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v3, v7}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 301
    :cond_d
    invoke-direct {v0}, Lru/stalker/anomaly/ModManager;->orderBar()Landroid/view/View;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/16 v8, 0x8

    invoke-virtual {v3, v8}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v6, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ctx:Landroid/content/Context;

    invoke-direct {v4, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 303
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v3, v14

    .line 304
    :goto_2
    iget-object v2, v1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v3, v2, :cond_f

    iget-object v2, v1, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModLibrary$Mod;

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ModManager;->card(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;ILandroid/widget/LinearLayout;Landroid/widget/ScrollView;)Landroid/view/View;

    move-result-object v2

    iget-object v9, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    if-nez v3, :cond_e

    move v10, v7

    goto :goto_3

    :cond_e
    move v10, v8

    :goto_3
    invoke-virtual {v9, v10}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v4, v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    .line 305
    :cond_f
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 306
    iget-object v1, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0x72655f

    const-string v4, "\u041d\u0438\u0436\u0435 \u0432 \u0441\u043f\u0438\u0441\u043a\u0435 \u2014 \u0433\u043b\u0430\u0432\u043d\u0435\u0435: \u0435\u0441\u043b\u0438 \u0434\u0432\u0430 \u043c\u043e\u0434\u0430 \u043c\u0435\u043d\u044f\u044e\u0442 \u043e\u0434\u043d\u0438 \u0438 \u0442\u0435 \u0436\u0435 \u0444\u0430\u0439\u043b\u044b, \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432\u0435\u0440\u0441\u0438\u044f \u043d\u0438\u0436\u043d\u0435\u0433\u043e, \u043a\u0430\u043a \u0432 Mod Organizer. \u0421\u0431\u043e\u0440\u043a\u0438 \u043e\u0440\u0443\u0436\u0438\u044f \u0438 \u0431\u043e\u043b\u044c\u0448\u0438\u0435 \u043f\u0435\u0440\u0435\u0440\u0430\u0431\u043e\u0442\u043a\u0438 \u043e\u0431\u044b\u0447\u043d\u043e \u0441\u0442\u0430\u0432\u044f\u0442 \u0432\u044b\u0448\u0435, \u043c\u0435\u043b\u043a\u0438\u0435 \u043f\u0440\u0430\u0432\u043a\u0438 \u2014 \u043d\u0438\u0436\u0435."

    invoke-virtual {v1, v4, v2, v3, v14}, Lru/stalker/anomaly/ModsPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x0

    const v3, 0x3f8ccccd    # 1.1f

    .line 308
    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 309
    iget-object v2, v0, Lru/stalker/anomaly/ModManager;->ui:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {v2, v11}, Lru/stalker/anomaly/ModsPage;->mlp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v5
.end method

.method railSummary()[Ljava/lang/String;
    .locals 4

    .line 122
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v0

    if-nez v0, :cond_0

    .line 123
    const-string v0, "\u041f\u0410\u041f\u041a\u0410 \u0418\u0413\u0420\u042b \u041d\u0415 \u0412\u042b\u0411\u0420\u0410\u041d\u0410"

    const-string v1, "\u0423\u043a\u0430\u0436\u0438\u0442\u0435 \u0435\u0451 \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 125
    :cond_0
    iget-object v1, v0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModLibrary$Mod;

    iget-boolean v3, v3, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 126
    :cond_2
    iget-object v1, v0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v0, "\u041c\u041e\u0414\u041e\u0412 \u041f\u041e\u041a\u0410 \u041d\u0415\u0422"

    const-string v1, "\u0412\u043e\u0437\u044c\u043c\u0438\u0442\u0435 \u043d\u0430 \u0432\u0438\u0442\u0440\u0438\u043d\u0435 \u0438\u043b\u0438 \u0434\u043e\u0431\u0430\u0432\u044c\u0442\u0435 \u0441\u0432\u043e\u0439"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 127
    :cond_3
    invoke-virtual {v0}, Lru/stalker/anomaly/ModLibrary;->allOff()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v0, "\u041c\u041e\u0414\u042b \u0412\u042b\u041a\u041b\u042e\u0427\u0415\u041d\u042b"

    const-string v1, "\u0418\u0433\u0440\u0430 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0441\u044f \u0431\u0435\u0437 \u043c\u043e\u0434\u043e\u0432"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 128
    :cond_4
    iget-object v0, v0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u0412\u041a\u041b\u042e\u0427\u0415\u041d\u041e: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0418\u0417 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->activeProfile()Lru/stalker/anomaly/ModLibrary$Profile;

    move-result-object v1

    iget-object v1, v1, Lru/stalker/anomaly/ModLibrary$Profile;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0431\u043e\u0440\u043a\u0430 \u00ab"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u00bb"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method recheck(Z)V
    .locals 7

    .line 141
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v0

    if-eqz v0, :cond_5

    .line 142
    iget-boolean v1, p0, Lru/stalker/anomaly/ModManager;->checking:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 143
    :cond_0
    invoke-virtual {v0}, Lru/stalker/anomaly/ModLibrary;->reload()V

    if-eqz p1, :cond_1

    .line 145
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 146
    iget-object p1, p0, Lru/stalker/anomaly/ModManager;->reportStamp:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->clear()V

    .line 148
    :cond_1
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 149
    iget-object v1, v0, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModLibrary$Mod;

    .line 150
    iget-object v3, p0, Lru/stalker/anomaly/ModManager;->reportStamp:Ljava/util/Map;

    iget-object v4, v2, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    if-eqz v3, :cond_3

    .line 151
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    invoke-static {v2}, Lru/stalker/anomaly/ModManager;->stamp(Lru/stalker/anomaly/ModLibrary$Mod;)J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-eqz v3, :cond_2

    :cond_3
    invoke-interface {p1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    .line 153
    iput-boolean v1, p0, Lru/stalker/anomaly/ModManager;->checking:Z

    .line 154
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda27;

    invoke-direct {v2, p0, p1, v0}, Lru/stalker/anomaly/ModManager$$ExternalSyntheticLambda27;-><init>(Lru/stalker/anomaly/ModManager;Ljava/util/List;Lru/stalker/anomaly/ModLibrary;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_5
    :goto_1
    return-void
.end method

.method removeCatalog(Lru/stalker/anomaly/ModDownload$Mod;)Z
    .locals 3

    .line 2038
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->lib()Lru/stalker/anomaly/ModLibrary;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    .line 2039
    :cond_0
    iget-object v1, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_1

    const/4 p1, 0x0

    return p1

    .line 2041
    :cond_1
    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ModLibrary;->remove(Lru/stalker/anomaly/ModLibrary$Mod;)Z

    move-result v0

    .line 2042
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->reports:Ljava/util/Map;

    iget-object v2, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2043
    iget-object v1, p0, Lru/stalker/anomaly/ModManager;->reportStamp:Ljava/util/Map;

    iget-object p1, p1, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 2044
    invoke-direct {p0}, Lru/stalker/anomaly/ModManager;->rebuild()V

    return v0
.end method
