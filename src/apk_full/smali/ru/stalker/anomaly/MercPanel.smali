.class final Lru/stalker/anomaly/MercPanel;
.super Landroid/widget/LinearLayout;
.source "MercPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/MercPanel$Host;,
        Lru/stalker/anomaly/MercPanel$Banner;,
        Lru/stalker/anomaly/MercPanel$Tiles;,
        Lru/stalker/anomaly/MercPanel$HireBg;,
        Lru/stalker/anomaly/MercPanel$Type;,
        Lru/stalker/anomaly/MercPanel$Weapon;,
        Lru/stalker/anomaly/MercPanel$WeaponTile;,
        Lru/stalker/anomaly/MercPanel$TypeCard;
    }
.end annotation


# static fields
.field private static final RED:I = -0x27bcd2

.field private static final RED_DEEP:I = -0xa5ebf4

.field private static final TYPE_ART:[I

.field private static final TYPE_IDS:[Ljava/lang/String;

.field private static final TYPE_VISUAL:[Ljava/lang/String;

.field private static bannerArt:Landroid/graphics/Bitmap;

.field private static final typeArt:[Landroid/graphics/Bitmap;


# instance fields
.field private final allWeapons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/MercPanel$Weapon;",
            ">;"
        }
    .end annotation
.end field

.field private final anim:Landroid/animation/ValueAnimator;

.field private final banner:Lru/stalker/anomaly/MercPanel$Banner;

.field private busy:Z

.field private final clip:Landroid/graphics/Path;

.field private final countText:Landroid/widget/TextView;

.field private final hireButton:Landroid/widget/TextView;

.field private final host:Lru/stalker/anomaly/MercPanel$Host;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private maxAlive:I

.field private maxQty:I

.field private final paint:Landroid/graphics/Paint;

.field private phase:F

.field private qty:I

.field private final rf:Landroid/graphics/RectF;

.field private final scroll:Landroid/widget/ScrollView;

.field private squad:I

.field private final squadPoll:Ljava/lang/Runnable;

.field private final squadText:Landroid/widget/TextView;

.field private final summary:Landroid/widget/TextView;

.field private final typeCards:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/MercPanel$TypeCard;",
            ">;"
        }
    .end annotation
.end field

.field private final typeDesc:Landroid/widget/TextView;

.field private final typeRow:Landroid/widget/LinearLayout;

.field private typeSel:I

.field private final types:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/MercPanel$Type;",
            ">;"
        }
    .end annotation
.end field

.field private final ui:Landroid/os/Handler;

.field private final weaponGrid:Lru/stalker/anomaly/MercPanel$Tiles;

.field private weaponSel:I

.field private final weaponTiles:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/MercPanel$WeaponTile;",
            ">;"
        }
    .end annotation
.end field

.field private final weapons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/MercPanel$Weapon;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static bridge synthetic -$$Nest$fgetbanner(Lru/stalker/anomaly/MercPanel;)Lru/stalker/anomaly/MercPanel$Banner;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MercPanel;->banner:Lru/stalker/anomaly/MercPanel$Banner;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetclip(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Path;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MercPanel;->clip:Landroid/graphics/Path;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethireButton(Lru/stalker/anomaly/MercPanel;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MercPanel;->hireButton:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lru/stalker/anomaly/MercPanel;)Lru/stalker/anomaly/MercPanel$Host;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmaxAlive(Lru/stalker/anomaly/MercPanel;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/MercPanel;->maxAlive:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpaint(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/Paint;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MercPanel;->paint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetphase(Lru/stalker/anomaly/MercPanel;)F
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/MercPanel;->phase:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrf(Lru/stalker/anomaly/MercPanel;)Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MercPanel;->rf:Landroid/graphics/RectF;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetsquad(Lru/stalker/anomaly/MercPanel;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/MercPanel;->squad:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgettypes(Lru/stalker/anomaly/MercPanel;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/anomaly/MercPanel;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MercPanel;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetweapons(Lru/stalker/anomaly/MercPanel;)Ljava/util/List;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmaxAlive(Lru/stalker/anomaly/MercPanel;I)V
    .locals 0

    iput p1, p0, Lru/stalker/anomaly/MercPanel;->maxAlive:I

    return-void
.end method

.method static bridge synthetic -$$Nest$fputsquad(Lru/stalker/anomaly/MercPanel;I)V
    .locals 0

    iput p1, p0, Lru/stalker/anomaly/MercPanel;->squad:I

    return-void
.end method

.method static bridge synthetic -$$Nest$martFor(Lru/stalker/anomaly/MercPanel;Lru/stalker/anomaly/MercPanel$Type;)Landroid/graphics/Bitmap;
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel;->artFor(Lru/stalker/anomaly/MercPanel$Type;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdrawCover(Lru/stalker/anomaly/MercPanel;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFF)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lru/stalker/anomaly/MercPanel;->drawCover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFF)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpx(Lru/stalker/anomaly/MercPanel;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msp(Lru/stalker/anomaly/MercPanel;F)F
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel;->sp(F)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mupdateSummary(Lru/stalker/anomaly/MercPanel;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mweaponName(Lru/stalker/anomaly/MercPanel;Lru/stalker/anomaly/MercPanel$Weapon;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel;->weaponName(Lru/stalker/anomaly/MercPanel$Weapon;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetbannerArt()Landroid/graphics/Bitmap;
    .locals 1

    sget-object v0, Lru/stalker/anomaly/MercPanel;->bannerArt:Landroid/graphics/Bitmap;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 4

    const v0, 0x7f0100c5

    const v1, 0x7f0100c3

    const v2, 0x7f0100c4

    const v3, 0x7f0100c2

    .line 85
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/MercPanel;->TYPE_ART:[I

    .line 86
    const-string v0, "veteran"

    const-string v1, "master"

    const-string v2, "rookie"

    const-string v3, "fighter"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/MercPanel;->TYPE_IDS:[Ljava/lang/String;

    const/4 v0, 0x4

    .line 109
    new-array v0, v0, [Landroid/graphics/Bitmap;

    sput-object v0, Lru/stalker/anomaly/MercPanel;->typeArt:[Landroid/graphics/Bitmap;

    .line 292
    const-string v0, "actors\\stalker_merc\\stalker_merc_4"

    const-string v1, "actors\\stalker_merc\\stalker_mercexo_4"

    const-string v2, "actors\\stalker_merc\\stalker_merc_sun1"

    const-string v3, "actors\\stalker_merc\\stalker_merc_2"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/MercPanel;->TYPE_VISUAL:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/MercPanel$Host;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 127
    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 90
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->ui:Landroid/os/Handler;

    .line 91
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->io:Ljava/util/concurrent/ExecutorService;

    .line 92
    new-instance v2, Landroid/graphics/Paint;

    const/4 v3, 0x3

    invoke-direct {v2, v3}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->paint:Landroid/graphics/Paint;

    .line 93
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->rf:Landroid/graphics/RectF;

    .line 94
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->clip:Landroid/graphics/Path;

    .line 95
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    .line 96
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->allWeapons:Ljava/util/List;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    .line 97
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->typeCards:Ljava/util/List;

    .line 98
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->weaponTiles:Ljava/util/List;

    const/4 v2, 0x6

    .line 106
    iput v2, v0, Lru/stalker/anomaly/MercPanel;->maxAlive:I

    const/4 v2, 0x4

    iput v2, v0, Lru/stalker/anomaly/MercPanel;->maxQty:I

    const/4 v2, 0x1

    iput v2, v0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    iput v3, v0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    iput v2, v0, Lru/stalker/anomaly/MercPanel;->qty:I

    const/4 v4, -0x1

    iput v4, v0, Lru/stalker/anomaly/MercPanel;->squad:I

    .line 111
    new-instance v5, Lru/stalker/anomaly/MercPanel$1;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/MercPanel$1;-><init>(Lru/stalker/anomaly/MercPanel;)V

    iput-object v5, v0, Lru/stalker/anomaly/MercPanel;->squadPoll:Ljava/lang/Runnable;

    move-object/from16 v5, p2

    .line 128
    iput-object v5, v0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    .line 129
    invoke-virtual {v0, v2}, Lru/stalker/anomaly/MercPanel;->setOrientation(I)V

    .line 131
    new-instance v5, Lru/stalker/anomaly/SocialViews$Scroll;

    invoke-direct {v5, v1}, Lru/stalker/anomaly/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/anomaly/MercPanel;->scroll:Landroid/widget/ScrollView;

    const/4 v6, 0x0

    .line 132
    invoke-virtual {v5, v6}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 133
    invoke-virtual {v5, v6}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 134
    invoke-direct {v0, v7}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v8

    const/high16 v9, 0x41400000    # 12.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v10

    invoke-virtual {v5, v6, v8, v6, v10}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 135
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 136
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 137
    new-instance v10, Landroid/view/ViewGroup$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v10, v4, v11}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v8, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 138
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v4, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v10}, Lru/stalker/anomaly/MercPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    new-instance v5, Lru/stalker/anomaly/MercPanel$Banner;

    invoke-direct {v5, v0, v1}, Lru/stalker/anomaly/MercPanel$Banner;-><init>(Lru/stalker/anomaly/MercPanel;Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/anomaly/MercPanel;->banner:Lru/stalker/anomaly/MercPanel$Banner;

    .line 141
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42f80000    # 124.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v13

    invoke-direct {v10, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    const-string v5, "\u0422\u0418\u041f \u0411\u041e\u0419\u0426\u0410"

    invoke-direct {v0, v5}, Lru/stalker/anomaly/MercPanel;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-direct {v0}, Lru/stalker/anomaly/MercPanel;->headerParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v8, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 144
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/anomaly/MercPanel;->typeRow:Landroid/widget/LinearLayout;

    .line 145
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 146
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x43360000    # 182.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v13

    invoke-direct {v10, v4, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v5, 0x41480000    # 12.5f

    const v10, -0x231b19

    .line 147
    const-string v13, ""

    invoke-direct {v0, v13, v5, v10, v6}, Lru/stalker/anomaly/MercPanel;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/MercPanel;->typeDesc:Landroid/widget/TextView;

    const/4 v10, 0x0

    const v14, 0x3f8ccccd    # 1.1f

    .line 148
    invoke-virtual {v5, v10, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 149
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 150
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 151
    invoke-direct {v0, v7}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v15

    iput v15, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 152
    invoke-virtual {v8, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    const-string v3, "\u041e\u0420\u0423\u0416\u0418\u0415"

    invoke-direct {v0, v3}, Lru/stalker/anomaly/MercPanel;->header(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-direct {v0}, Lru/stalker/anomaly/MercPanel;->headerParams()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    invoke-virtual {v8, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    new-instance v3, Lru/stalker/anomaly/MercPanel$Tiles;

    invoke-direct {v3, v0, v1}, Lru/stalker/anomaly/MercPanel$Tiles;-><init>(Lru/stalker/anomaly/MercPanel;Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/anomaly/MercPanel;->weaponGrid:Lru/stalker/anomaly/MercPanel$Tiles;

    .line 156
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    iget v3, v0, Lru/stalker/anomaly/MercPanel;->maxAlive:I

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v15, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438 \u0438\u0434\u0443\u0442 \u0437\u0430 \u0432\u0430\u043c\u0438, \u0441\u0430\u043c\u0438 \u0432\u0441\u0442\u0443\u043f\u0430\u044e\u0442 \u0432 \u0431\u043e\u0439 \u0441 \u0432\u0430\u0448\u0438\u043c\u0438 \u0432\u0440\u0430\u0433\u0430\u043c\u0438 \u0438 \u043f\u0435\u0440\u0435\u0445\u043e\u0434\u044f\u0442 \u0441 \u0432\u0430\u043c\u0438 \u043d\u0430 \u0434\u0440\u0443\u0433\u0438\u0435 \u0443\u0440\u043e\u0432\u043d\u0438. \u041f\u043e\u0433\u0438\u0431\u0448\u0438\u0439 \u0431\u043e\u0435\u0446 \u043d\u0435 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0430\u0435\u0442\u0441\u044f. \u0412 \u043e\u0442\u0440\u044f\u0434\u0435 \u043e\u0434\u043d\u043e\u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u2014 \u043d\u0435 \u0431\u043e\u043b\u044c\u0448\u0435 "

    invoke-direct {v5, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ", \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u044b\u0435 \u0436\u0434\u0443\u0442, \u043f\u043e\u043a\u0430 \u043e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0441\u044f \u043c\u0435\u0441\u0442\u043e."

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v5, 0x41380000    # 11.5f

    const v15, -0x72655f

    invoke-direct {v0, v3, v5, v15, v6}, Lru/stalker/anomaly/MercPanel;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 161
    invoke-virtual {v3, v10, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 162
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 163
    invoke-direct {v0, v9}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v14

    iput v14, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 164
    invoke-virtual {v8, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 167
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 168
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 169
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v10, 0x40c00000    # 6.0f

    .line 170
    invoke-direct {v0, v10}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v10

    invoke-direct {v0, v7}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v7

    invoke-virtual {v3, v6, v10, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 171
    new-instance v7, Lru/stalker/anomaly/MercPanel$2;

    invoke-direct {v7, v0}, Lru/stalker/anomaly/MercPanel$2;-><init>(Lru/stalker/anomaly/MercPanel;)V

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 182
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 183
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 184
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 185
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v10, 0x41a00000    # 20.0f

    .line 186
    invoke-direct {v0, v10}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v10, -0xeaebf1

    .line 187
    invoke-virtual {v8, v10}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 188
    invoke-direct {v0, v12}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v10

    const v14, -0xc5c7d4

    invoke-virtual {v8, v10, v14}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 189
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 190
    const-string v8, "\u2212"

    invoke-direct {v0, v8}, Lru/stalker/anomaly/MercPanel;->stepButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v8

    .line 191
    new-instance v10, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda0;

    invoke-direct {v10, v0}, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/MercPanel;)V

    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 192
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x42180000    # 38.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v4

    invoke-direct {v0, v14}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v9

    invoke-direct {v10, v4, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    const-string v4, "1"

    const/high16 v8, 0x41900000    # 18.0f

    const v9, -0x161d13

    invoke-direct {v0, v4, v8, v9, v2}, Lru/stalker/anomaly/MercPanel;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/MercPanel;->countText:Landroid/widget/TextView;

    const/16 v10, 0x11

    .line 194
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 195
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42080000    # 34.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v10

    invoke-direct {v0, v14}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v12

    invoke-direct {v8, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    const-string v4, "+"

    invoke-direct {v0, v4}, Lru/stalker/anomaly/MercPanel;->stepButton(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    .line 197
    new-instance v8, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda1;

    invoke-direct {v8, v0}, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/MercPanel;)V

    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 198
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v10

    invoke-direct {v0, v14}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v12

    invoke-direct {v8, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 199
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v8

    invoke-direct {v4, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 201
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 202
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v7, 0x41580000    # 13.5f

    .line 203
    invoke-direct {v0, v13, v7, v9, v2}, Lru/stalker/anomaly/MercPanel;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lru/stalker/anomaly/MercPanel;->summary:Landroid/widget/TextView;

    .line 204
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 205
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 206
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 207
    invoke-direct {v0, v13, v5, v15, v6}, Lru/stalker/anomaly/MercPanel;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/MercPanel;->squadText:Landroid/widget/TextView;

    .line 208
    invoke-virtual {v5, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 209
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 210
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 211
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v11, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 212
    invoke-direct {v0, v7}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v7, 0x41200000    # 10.0f

    .line 213
    invoke-direct {v0, v7}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 214
    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x41800000    # 16.0f

    const v5, -0xefe8e4

    .line 216
    invoke-direct {v0, v13, v4, v5, v2}, Lru/stalker/anomaly/MercPanel;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->hireButton:Landroid/widget/TextView;

    const v4, 0x3da3d70a    # 0.08f

    .line 217
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v4, 0x11

    .line 218
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v4, 0x41900000    # 18.0f

    .line 219
    invoke-direct {v0, v4}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v5

    invoke-direct {v0, v4}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v4

    invoke-virtual {v2, v5, v6, v4, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v4, 0x43160000    # 150.0f

    .line 220
    invoke-direct {v0, v4}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 221
    new-instance v4, Lru/stalker/anomaly/MercPanel$HireBg;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5}, Lru/stalker/anomaly/MercPanel$HireBg;-><init>(Lru/stalker/anomaly/MercPanel;Lru/stalker/anomaly/MercPanel-IA;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 222
    new-instance v4, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/MercPanel;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 223
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42280000    # 42.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v6

    invoke-direct {v4, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 224
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v2, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v2}, Lru/stalker/anomaly/MercPanel;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x2

    .line 226
    new-array v2, v2, [F

    fill-array-data v2, :array_0

    invoke-static {v2}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/MercPanel;->anim:Landroid/animation/ValueAnimator;

    const-wide/16 v6, 0x36b0

    .line 227
    invoke-virtual {v2, v6, v7}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 228
    invoke-virtual {v2, v4}, Landroid/animation/ValueAnimator;->setRepeatCount(I)V

    .line 229
    invoke-virtual {v2, v5}, Landroid/animation/ValueAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 230
    new-instance v3, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda3;

    invoke-direct {v3, v0}, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/MercPanel;)V

    invoke-virtual {v2, v3}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 236
    invoke-static {v1}, Lru/stalker/anomaly/MercPanel;->loadArt(Landroid/content/Context;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private artFor(Lru/stalker/anomaly/MercPanel$Type;)Landroid/graphics/Bitmap;
    .locals 3

    const/4 v0, 0x0

    .line 548
    :goto_0
    sget-object v1, Lru/stalker/anomaly/MercPanel;->TYPE_IDS:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    aget-object v1, v1, v0

    iget-object v2, p1, Lru/stalker/anomaly/MercPanel$Type;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object p1, Lru/stalker/anomaly/MercPanel;->typeArt:[Landroid/graphics/Bitmap;

    aget-object p1, p1, v0

    return-object p1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 549
    :cond_1
    sget-object v0, Lru/stalker/anomaly/MercPanel;->typeArt:[Landroid/graphics/Bitmap;

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    iget-object v2, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    aget-object p1, v0, p1

    return-object p1
.end method

.method static artIndex(Ljava/lang/String;)I
    .locals 3

    const/4 v0, 0x0

    .line 301
    :goto_0
    sget-object v1, Lru/stalker/anomaly/MercPanel;->TYPE_IDS:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x1

    return p0
.end method

.method private build()V
    .locals 6

    .line 360
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->typeRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 361
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->typeCards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    move v1, v0

    .line 362
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 363
    new-instance v2, Lru/stalker/anomaly/MercPanel$TypeCard;

    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, p0, v3, v1}, Lru/stalker/anomaly/MercPanel$TypeCard;-><init>(Lru/stalker/anomaly/MercPanel;Landroid/content/Context;I)V

    .line 365
    new-instance v3, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda6;

    invoke-direct {v3, p0, v1}, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/MercPanel;I)V

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/MercPanel$TypeCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 366
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v1, :cond_0

    const/high16 v4, 0x41000000    # 8.0f

    .line 367
    invoke-direct {p0, v4}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 368
    :cond_0
    iget-object v4, p0, Lru/stalker/anomaly/MercPanel;->typeRow:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    iget-object v3, p0, Lru/stalker/anomaly/MercPanel;->typeCards:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 371
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weaponGrid:Lru/stalker/anomaly/MercPanel$Tiles;

    invoke-virtual {v1}, Lru/stalker/anomaly/MercPanel$Tiles;->removeAllViews()V

    .line 372
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weaponTiles:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 373
    :goto_1
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 374
    new-instance v1, Lru/stalker/anomaly/MercPanel$WeaponTile;

    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, p0, v2, v0}, Lru/stalker/anomaly/MercPanel$WeaponTile;-><init>(Lru/stalker/anomaly/MercPanel;Landroid/content/Context;I)V

    .line 376
    new-instance v2, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0}, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/MercPanel;I)V

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/MercPanel$WeaponTile;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 377
    iget-object v2, p0, Lru/stalker/anomaly/MercPanel;->weaponGrid:Lru/stalker/anomaly/MercPanel$Tiles;

    invoke-virtual {v2, v1}, Lru/stalker/anomaly/MercPanel$Tiles;->addView(Landroid/view/View;)V

    .line 378
    iget-object v2, p0, Lru/stalker/anomaly/MercPanel;->weaponTiles:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 380
    :cond_2
    iget v0, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MercPanel;->selectType(I)V

    .line 381
    iget v0, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    invoke-direct {p0, v0}, Lru/stalker/anomaly/MercPanel;->selectWeapon(I)V

    return-void
.end method

.method private celebrate()V
    .locals 4

    .line 519
    iget v0, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    if-ltz v0, :cond_1

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->typeCards:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-lt v0, v1, :cond_0

    goto :goto_0

    .line 520
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->typeCards:Ljava/util/List;

    iget v1, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/MercPanel$TypeCard;

    const/4 v1, 0x2

    .line 521
    new-array v1, v1, [F

    fill-array-data v1, :array_0

    invoke-static {v1}, Landroid/animation/ValueAnimator;->ofFloat([F)Landroid/animation/ValueAnimator;

    move-result-object v1

    const-wide/16 v2, 0x384

    .line 522
    invoke-virtual {v1, v2, v3}, Landroid/animation/ValueAnimator;->setDuration(J)Landroid/animation/ValueAnimator;

    .line 523
    new-instance v2, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/MercPanel$TypeCard;)V

    invoke-virtual {v1, v2}, Landroid/animation/ValueAnimator;->addUpdateListener(Landroid/animation/ValueAnimator$AnimatorUpdateListener;)V

    .line 524
    invoke-virtual {v1}, Landroid/animation/ValueAnimator;->start()V

    .line 525
    invoke-virtual {v0}, Lru/stalker/anomaly/MercPanel$TypeCard;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const v2, 0x3f87ae14    # 1.06f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x8c

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/MercPanel$TypeCard;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 526
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_1
    :goto_0
    return-void

    nop

    :array_0
    .array-data 4
        0x3f800000    # 1.0f
        0x0
    .end array-data
.end method

.method private drawCover(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;FFF)V
    .locals 4

    if-nez p2, :cond_0

    return-void

    .line 555
    :cond_0
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 556
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v2, v0

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v3, v1

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    mul-float/2addr v2, p5

    .line 557
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p5

    div-float/2addr p5, v2

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v3, v2

    sub-float/2addr v0, p5

    const/high16 v2, 0x3f000000    # 0.5f

    add-float/2addr p6, v2

    mul-float/2addr p6, v0

    sub-float/2addr v1, v3

    mul-float/2addr p4, v1

    .line 559
    invoke-static {v0, p6}, Ljava/lang/Math;->min(FF)F

    move-result p6

    const/4 v0, 0x0

    invoke-static {v0, p6}, Ljava/lang/Math;->max(FF)F

    move-result p6

    .line 560
    invoke-static {v1, p4}, Ljava/lang/Math;->min(FF)F

    move-result p4

    invoke-static {v0, p4}, Ljava/lang/Math;->max(FF)F

    move-result p4

    .line 561
    new-instance v0, Landroid/graphics/Rect;

    invoke-static {p6}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result v2

    add-float/2addr p6, p5

    invoke-static {p6}, Ljava/lang/Math;->round(F)I

    move-result p5

    add-float/2addr p4, v3

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    invoke-direct {v0, v1, v2, p5, p4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 562
    iget-object p4, p0, Lru/stalker/anomaly/MercPanel;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v0, p3, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private filterWeapons()V
    .locals 8

    .line 310
    iget v0, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    if-ltz v0, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    iget v1, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/MercPanel$Weapon;

    iget-object v0, v0, Lru/stalker/anomaly/MercPanel$Weapon;->id:Ljava/lang/String;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 311
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 313
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->allWeapons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/MercPanel$Weapon;

    iget-object v6, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    iget-object v4, v4, Lru/stalker/anomaly/MercPanel$Weapon;->section:Ljava/lang/String;

    invoke-interface {v6, v4}, Lru/stalker/anomaly/MercPanel$Host;->item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object v4

    if-eqz v4, :cond_1

    goto :goto_2

    :cond_1
    move v5, v2

    :goto_2
    or-int/2addr v3, v5

    goto :goto_1

    .line 314
    :cond_2
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->allWeapons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/MercPanel$Weapon;

    if-eqz v3, :cond_4

    iget-object v6, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    iget-object v7, v4, Lru/stalker/anomaly/MercPanel$Weapon;->section:Ljava/lang/String;

    invoke-interface {v6, v7}, Lru/stalker/anomaly/MercPanel$Host;->item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object v6

    if-eqz v6, :cond_3

    :cond_4
    iget-object v6, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 315
    :cond_5
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    iget-object v3, p0, Lru/stalker/anomaly/MercPanel;->allWeapons:Ljava/util/List;

    invoke-interface {v1, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 316
    :cond_6
    iget v1, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget-object v3, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v5

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    iput v1, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    if-eqz v0, :cond_8

    .line 317
    :goto_4
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_8

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MercPanel$Weapon;

    iget-object v1, v1, Lru/stalker/anomaly/MercPanel$Weapon;->id:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    iput v2, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    :cond_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_8
    return-void
.end method

.method private header(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const v0, -0x267fc9

    const/4 v1, 0x1

    const/high16 v2, 0x41400000    # 12.0f

    .line 937
    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/anomaly/MercPanel;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3e6147ae    # 0.22f

    .line 938
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    return-object p1
.end method

.method private headerParams()Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 943
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 944
    invoke-direct {p0, v1}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v1, 0x40c00000    # 6.0f

    .line 945
    invoke-direct {p0, v1}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-object v0
.end method

.method private hire()V
    .locals 11

    .line 450
    iget-boolean v0, p0, Lru/stalker/anomaly/MercPanel;->busy:Z

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel;->ready()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    .line 451
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->unitPrice()I

    move-result v6

    .line 452
    iget v5, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    int-to-long v0, v6

    int-to-long v2, v5

    mul-long v8, v0, v2

    .line 454
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/MercPanel$Host;->balance()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-gez v2, :cond_1

    .line 456
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    const-string v1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0438 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043c\u0430\u0433\u0430\u0437\u0438\u043d \u0435\u0449\u0451 \u0440\u0430\u0437"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Lru/stalker/anomaly/MercPanel$Host;->toast(Ljava/lang/String;Z)V

    return-void

    :cond_1
    cmp-long v0, v8, v0

    if-lez v0, :cond_2

    .line 460
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/MercPanel$Host;->topup()V

    return-void

    .line 463
    :cond_2
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->section()Ljava/lang/String;

    move-result-object v4

    .line 464
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    iget v1, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/MercPanel$Type;

    iget-object v0, v0, Lru/stalker/anomaly/MercPanel$Type;->name:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    iget v2, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MercPanel$Weapon;

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MercPanel;->weaponName(Lru/stalker/anomaly/MercPanel$Weapon;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v0, 0x1

    .line 465
    iput-boolean v0, p0, Lru/stalker/anomaly/MercPanel;->busy:Z

    .line 466
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->hireButton:Landroid/widget/TextView;

    const/high16 v1, 0x3f400000    # 0.75f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 467
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    .line 468
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/MercPanel$Host;->shopDir()Ljava/io/File;

    move-result-object v7

    .line 469
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/MercPanel$Host;->wallet()Ljava/lang/String;

    move-result-object v3

    .line 470
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda9;

    move-object v2, p0

    invoke-direct/range {v1 .. v10}, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/MercPanel;Ljava/lang/String;Ljava/lang/String;IILjava/io/File;JLjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_3
    :goto_0
    return-void
.end method

.method static synthetic lambda$celebrate$8(Lru/stalker/anomaly/MercPanel$TypeCard;Landroid/animation/ValueAnimator;)V
    .locals 0

    .line 523
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MercPanel$TypeCard;->flash:F

    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel$TypeCard;->invalidate()V

    return-void
.end method

.method static synthetic lambda$celebrate$9(Lru/stalker/anomaly/MercPanel$TypeCard;)V
    .locals 2

    .line 526
    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel$TypeCard;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x104

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private static loadArt(Landroid/content/Context;)V
    .locals 5

    .line 532
    sget-object v0, Lru/stalker/anomaly/MercPanel;->bannerArt:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_0

    goto :goto_1

    .line 533
    :cond_0
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 534
    sget-object v1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    iput-object v1, v0, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 536
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0100c1

    invoke-static {v1, v2, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v1

    sput-object v1, Lru/stalker/anomaly/MercPanel;->bannerArt:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    .line 537
    :goto_0
    sget-object v2, Lru/stalker/anomaly/MercPanel;->typeArt:[Landroid/graphics/Bitmap;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget-object v4, Lru/stalker/anomaly/MercPanel;->TYPE_ART:[I

    aget v4, v4, v1

    invoke-static {v3, v4, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v3

    aput-object v3, v2, v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :catchall_0
    :cond_1
    :goto_1
    return-void
.end method

.method static portrait(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 1

    .line 543
    invoke-static {p0}, Lru/stalker/anomaly/MercPanel;->loadArt(Landroid/content/Context;)V

    .line 544
    sget-object p0, Lru/stalker/anomaly/MercPanel;->typeArt:[Landroid/graphics/Bitmap;

    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    aget-object p0, p0, p1

    return-object p0
.end method

.method private px(F)I
    .locals 2

    .line 969
    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel;->getResources()Landroid/content/res/Resources;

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

.method private section()Ljava/lang/String;
    .locals 4

    .line 414
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    iget v1, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/MercPanel$Type;

    iget-object v0, v0, Lru/stalker/anomaly/MercPanel$Type;->id:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    iget v2, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MercPanel$Weapon;

    iget-object v1, v1, Lru/stalker/anomaly/MercPanel$Weapon;->id:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "merc:"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private selectType(I)V
    .locals 3

    .line 385
    iput p1, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    .line 386
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->typeCards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MercPanel$TypeCard;

    iget v2, v1, Lru/stalker/anomaly/MercPanel$TypeCard;->idx:I

    if-ne v2, p1, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v1, v2}, Lru/stalker/anomaly/MercPanel$TypeCard;->setSel(Z)V

    goto :goto_0

    .line 387
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->typeDesc:Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/MercPanel$Type;

    iget-object p1, p1, Lru/stalker/anomaly/MercPanel$Type;->desc:Ljava/lang/String;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 388
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    return-void
.end method

.method private selectWeapon(I)V
    .locals 3

    .line 392
    iput p1, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    .line 393
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->weaponTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MercPanel$WeaponTile;

    iget v2, v1, Lru/stalker/anomaly/MercPanel$WeaponTile;->idx:I

    if-ne v2, p1, :cond_0

    const/4 v2, 0x1

    goto :goto_1

    :cond_0
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v1, v2}, Lru/stalker/anomaly/MercPanel$WeaponTile;->setSel(Z)V

    goto :goto_0

    .line 394
    :cond_1
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    return-void
.end method

.method private setQty(I)V
    .locals 2

    .line 398
    iget v0, p0, Lru/stalker/anomaly/MercPanel;->maxQty:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 399
    iget v0, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    if-ne p1, v0, :cond_0

    return-void

    .line 400
    :cond_0
    iput p1, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    .line 401
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->countText:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 402
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->countText:Landroid/widget/TextView;

    const/high16 v0, 0x3fa00000    # 1.25f

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleX(F)V

    .line 403
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->countText:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setScaleY(F)V

    .line 404
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->countText:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xdc

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/OvershootInterpolator;

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Landroid/view/animation/OvershootInterpolator;-><init>(F)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 405
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    return-void
.end method

.method private sp(F)F
    .locals 2

    .line 973
    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method private stepButton(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    const/high16 v0, 0x41a00000    # 20.0f

    const v1, -0x1361a2

    const/4 v2, 0x1

    .line 950
    invoke-direct {p0, p1, v0, v1, v2}, Lru/stalker/anomaly/MercPanel;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 951
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 952
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 953
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    const/4 v1, -0x1

    .line 954
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 955
    new-instance v1, Landroid/graphics/drawable/RippleDrawable;

    const v2, 0x40e07f30

    invoke-static {v2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v2

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3, v0}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 960
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 961
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 962
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 963
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 964
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private unitPrice()I
    .locals 3

    .line 409
    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel;->ready()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return v0

    .line 410
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    iget v1, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/MercPanel$Type;

    iget v0, v0, Lru/stalker/anomaly/MercPanel$Type;->price:I

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    iget v2, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MercPanel$Weapon;

    iget v1, v1, Lru/stalker/anomaly/MercPanel$Weapon;->price:I

    add-int/2addr v0, v1

    return v0
.end method

.method private updateSummary()V
    .locals 7

    .line 423
    invoke-virtual {p0}, Lru/stalker/anomaly/MercPanel;->ready()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 424
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->countText:Landroid/widget/TextView;

    iget v1, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 425
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    iget v1, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/MercPanel$Type;

    .line 426
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    iget v2, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MercPanel$Weapon;

    .line 427
    iget-object v2, p0, Lru/stalker/anomaly/MercPanel;->summary:Landroid/widget/TextView;

    iget-object v0, v0, Lru/stalker/anomaly/MercPanel$Type;->name:Ljava/lang/String;

    invoke-direct {p0, v1}, Lru/stalker/anomaly/MercPanel;->weaponName(Lru/stalker/anomaly/MercPanel$Weapon;)Ljava/lang/String;

    move-result-object v1

    iget v3, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    const/4 v4, 0x1

    if-le v3, v4, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, " \u00d7"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_1
    const-string v3, ""

    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 428
    iget v0, p0, Lru/stalker/anomaly/MercPanel;->squad:I

    if-ltz v0, :cond_3

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->squadText:Landroid/widget/TextView;

    iget v2, p0, Lru/stalker/anomaly/MercPanel;->maxAlive:I

    .line 429
    iget v3, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    add-int/2addr v3, v0

    if-le v3, v2, :cond_2

    const-string v3, " \u2014 \u043d\u043e\u0432\u044b\u0435 \u043f\u0440\u0438\u0434\u0443\u0442, \u043a\u043e\u0433\u0434\u0430 \u043e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0441\u044f \u043c\u0435\u0441\u0442\u043e"

    goto :goto_1

    :cond_2
    const-string v3, " \u2014 \u043f\u0440\u0438\u0431\u0443\u0434\u0443\u0442 \u0447\u0435\u0440\u0435\u0437 \u043f\u0430\u0440\u0443 \u0441\u0435\u043a\u0443\u043d\u0434"

    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0412 \u043e\u0442\u0440\u044f\u0434\u0435 \u0441\u0435\u0439\u0447\u0430\u0441 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u0438\u0437 "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 428
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_3

    .line 430
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->squadText:Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {v1}, Lru/stalker/anomaly/MercPanel$Host;->inGame()Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "\u041f\u0440\u0438\u0431\u0443\u0434\u0443\u0442 \u043a \u0432\u0430\u043c \u0447\u0435\u0440\u0435\u0437 \u043f\u0430\u0440\u0443 \u0441\u0435\u043a\u0443\u043d\u0434"

    goto :goto_2

    :cond_4
    const-string v1, "\u041f\u0440\u0438\u0431\u0443\u0434\u0443\u0442 \u043a \u0432\u0430\u043c, \u043a\u0430\u043a \u0442\u043e\u043b\u044c\u043a\u043e \u0432\u044b \u0432\u043e\u0439\u0434\u0451\u0442\u0435 \u0432 \u0438\u0433\u0440\u0443"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 431
    :goto_3
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->unitPrice()I

    move-result v0

    int-to-long v0, v0

    iget v2, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    int-to-long v2, v2

    mul-long/2addr v0, v2

    .line 432
    iget-object v2, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/MercPanel$Host;->balance()J

    move-result-wide v2

    .line 433
    iget-boolean v4, p0, Lru/stalker/anomaly/MercPanel;->busy:Z

    if-eqz v4, :cond_5

    const-string v2, "\u041d\u0410\u041d\u0418\u041c\u0410\u0415\u041c\u2026"

    goto :goto_4

    :cond_5
    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-ltz v4, :cond_6

    cmp-long v2, v0, v2

    if-lez v2, :cond_6

    const-string v2, "\u041f\u041e\u041f\u041e\u041b\u041d\u0418\u0422\u042c  "

    goto :goto_4

    :cond_6
    const-string v2, "\u041d\u0410\u041d\u042f\u0422\u042c  "

    .line 434
    :goto_4
    new-instance v3, Landroid/text/SpannableStringBuilder;

    invoke-direct {v3, v2}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 435
    iget-boolean v2, p0, Lru/stalker/anomaly/MercPanel;->busy:Z

    if-nez v2, :cond_7

    .line 436
    invoke-virtual {v3}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    .line 437
    const-string v4, "\u25cf"

    invoke-virtual {v3, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 438
    new-instance v4, Lru/stalker/anomaly/ShopPage$TokenDrawable;

    invoke-direct {v4}, Lru/stalker/anomaly/ShopPage$TokenDrawable;-><init>()V

    .line 439
    iget-object v5, p0, Lru/stalker/anomaly/MercPanel;->hireButton:Landroid/widget/TextView;

    invoke-virtual {v5}, Landroid/widget/TextView;->getTextSize()F

    move-result v5

    const v6, 0x3f733333    # 0.95f

    mul-float/2addr v5, v6

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/4 v6, 0x0

    .line 440
    invoke-virtual {v4, v6, v6, v5, v5}, Lru/stalker/anomaly/ShopPage$TokenDrawable;->setBounds(IIII)V

    .line 441
    new-instance v5, Lru/stalker/anomaly/ShopPage$CenteredImageSpan;

    invoke-direct {v5, v4}, Lru/stalker/anomaly/ShopPage$CenteredImageSpan;-><init>(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v4, v2, 0x1

    const/16 v6, 0x21

    invoke-virtual {v3, v5, v2, v4, v6}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 442
    const-string v2, " "

    invoke-virtual {v3, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object v2

    invoke-static {v0, v1}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 444
    :cond_7
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->hireButton:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static visualFor(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    .line 295
    :goto_0
    sget-object v1, Lru/stalker/anomaly/MercPanel;->TYPE_IDS:[Ljava/lang/String;

    array-length v2, v1

    if-ge v0, v2, :cond_1

    aget-object v1, v1, v0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-object p0, Lru/stalker/anomaly/MercPanel;->TYPE_VISUAL:[Ljava/lang/String;

    aget-object p0, p0, v0

    return-object p0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private weaponName(Lru/stalker/anomaly/MercPanel$Weapon;)Ljava/lang/String;
    .locals 2

    .line 418
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    iget-object v1, p1, Lru/stalker/anomaly/MercPanel$Weapon;->section:Ljava/lang/String;

    invoke-interface {v0, v1}, Lru/stalker/anomaly/MercPanel$Host;->item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 419
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$Item;->name:Ljava/lang/String;

    if-eqz v1, :cond_0

    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$Item;->name:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    iget-object p1, v0, Lru/stalker/anomaly/ShopPage$Item;->name:Ljava/lang/String;

    return-object p1

    :cond_0
    iget-object p1, p1, Lru/stalker/anomaly/MercPanel$Weapon;->name:Ljava/lang/String;

    return-object p1
.end method


# virtual methods
.method balanceUpdated()V
    .locals 0

    .line 355
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    return-void
.end method

.method defaultWeapon()I
    .locals 1

    .line 288
    iget v0, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    return v0
.end method

.method itemsChanged()V
    .locals 2

    .line 322
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->allWeapons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 323
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 324
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->filterWeapons()V

    .line 325
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ne v1, v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->weaponTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-eq v0, v1, :cond_1

    goto :goto_1

    .line 327
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->weaponTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MercPanel$WeaponTile;

    invoke-virtual {v1}, Lru/stalker/anomaly/MercPanel$WeaponTile;->invalidate()V

    goto :goto_0

    .line 328
    :cond_2
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    return-void

    .line 325
    :cond_3
    :goto_1
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->build()V

    return-void
.end method

.method synthetic lambda$build$4$ru-stalker-anomaly-MercPanel(ILandroid/view/View;)V
    .locals 0

    .line 365
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel;->selectType(I)V

    return-void
.end method

.method synthetic lambda$build$5$ru-stalker-anomaly-MercPanel(ILandroid/view/View;)V
    .locals 0

    .line 376
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel;->selectWeapon(I)V

    return-void
.end method

.method synthetic lambda$hire$6$ru-stalker-anomaly-MercPanel(Lru/stalker/anomaly/ShopApi$Reply;JILjava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 0
    const/4 v0, 0x0

    .line 482
    iput-boolean v0, p0, Lru/stalker/anomaly/MercPanel;->busy:Z

    .line 483
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->hireButton:Landroid/widget/TextView;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    if-nez p1, :cond_0

    .line 485
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    .line 486
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c \u2014 \u0436\u0435\u0442\u043e\u043d\u044b \u043d\u0435 \u0441\u043f\u0438\u0441\u0430\u043d\u044b"

    invoke-interface {p1, p2, v0}, Lru/stalker/anomaly/MercPanel$Host;->toast(Ljava/lang/String;Z)V

    return-void

    .line 489
    :cond_0
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v1

    const-string v2, "balance"

    if-eqz v1, :cond_4

    .line 490
    iget-object v0, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "order"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 491
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {v1}, Lru/stalker/anomaly/MercPanel$Host;->balance()J

    move-result-wide v3

    .line 492
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    sub-long p2, v3, p2

    invoke-virtual {p1, v2, p2, p3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    invoke-interface {v1, v3, v4, p1, p2}, Lru/stalker/anomaly/MercPanel$Host;->balanceChanged(JJ)V

    .line 493
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    const/4 p1, 0x1

    .line 494
    new-instance p2, Ljava/lang/StringBuilder;

    if-le p4, p1, :cond_1

    const-string p3, "\u041e\u0442\u0440\u044f\u0434 \u043d\u0430\u043d\u044f\u0442: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " \u00d7"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    const-string p3, "\u041d\u0430\u043d\u044f\u0442: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 495
    iget-object p3, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {p3}, Lru/stalker/anomaly/MercPanel$Host;->inGame()Z

    move-result p5

    if-eqz p5, :cond_2

    const-string p5, " \u2014 \u0443\u0436\u0435 \u0432 \u043f\u0443\u0442\u0438"

    goto :goto_1

    :cond_2
    const-string p5, " \u2014 \u0432\u0441\u0442\u0440\u0435\u0442\u0438\u0442 \u0432\u0430\u0441 \u0432 \u0438\u0433\u0440\u0435"

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p3, p2, p1}, Lru/stalker/anomaly/MercPanel$Host;->toast(Ljava/lang/String;Z)V

    if-eqz v0, :cond_3

    .line 496
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    const-string p2, "id"

    invoke-virtual {v0, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string p3, "s"

    invoke-virtual {v0, p3, p6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const-string p5, "n"

    invoke-virtual {v0, p5, p4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p4

    invoke-interface {p1, p2, p3, p4}, Lru/stalker/anomaly/MercPanel$Host;->bought(Ljava/lang/String;Ljava/lang/String;I)V

    .line 497
    :cond_3
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->celebrate()V

    return-void

    .line 498
    :cond_4
    iget p2, p1, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 p3, 0x192

    if-ne p2, p3, :cond_5

    .line 499
    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iget-object p2, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {p2}, Lru/stalker/anomaly/MercPanel$Host;->balance()J

    move-result-wide p2

    invoke-virtual {p1, v2, p2, p3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide p1

    .line 500
    iget-object p3, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {p3}, Lru/stalker/anomaly/MercPanel$Host;->balance()J

    move-result-wide p4

    invoke-interface {p3, p4, p5, p1, p2}, Lru/stalker/anomaly/MercPanel$Host;->balanceChanged(JJ)V

    .line 501
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    .line 502
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/MercPanel$Host;->topup()V

    return-void

    .line 503
    :cond_5
    iget p2, p1, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 p3, 0x193

    if-ne p2, p3, :cond_6

    .line 504
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    .line 505
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    const-string p2, "\u041a\u043e\u0448\u0435\u043b\u0451\u043a \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u0443\u0441\u0442\u0440\u043e\u0439\u0441\u0442\u0432\u0443 \u2014 \u043d\u0430\u043f\u0438\u0448\u0438\u0442\u0435 \u0432 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0443"

    invoke-interface {p1, p2, v0}, Lru/stalker/anomaly/MercPanel$Host;->toast(Ljava/lang/String;Z)V

    return-void

    .line 506
    :cond_6
    iget p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 p2, 0x1ad

    if-ne p1, p2, :cond_7

    .line 507
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    .line 508
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    const-string p2, "\u0421\u043b\u0438\u0448\u043a\u043e\u043c \u0447\u0430\u0441\u0442\u043e \u2014 \u043f\u043e\u0434\u043e\u0436\u0434\u0438\u0442\u0435 \u043c\u0438\u043d\u0443\u0442\u0443"

    invoke-interface {p1, p2, v0}, Lru/stalker/anomaly/MercPanel$Host;->toast(Ljava/lang/String;Z)V

    return-void

    .line 510
    :cond_7
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    .line 511
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    const-string p2, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u043d\u044b \u2014 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0435 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0438\u043b\u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043f\u043e\u0437\u0436\u0435"

    invoke-interface {p1, p2, v0}, Lru/stalker/anomaly/MercPanel$Host;->toast(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$hire$7$ru-stalker-anomaly-MercPanel(Ljava/lang/String;Ljava/lang/String;IILjava/io/File;JLjava/lang/String;)V
    .locals 8

    .line 473
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 474
    const-string v1, "w"

    invoke-virtual {v0, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 475
    const-string p1, "s"

    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 476
    const-string p1, "n"

    invoke-virtual {v0, p1, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 477
    const-string p1, "p"

    invoke-virtual {v0, p1, p4}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 478
    const-string p1, "buy"

    invoke-static {p5, p1, v0}, Lru/stalker/anomaly/ShopApi;->post(Ljava/io/File;Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    :goto_0
    move-object v2, p1

    .line 481
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;

    move-object v1, p0

    move-object v7, p2

    move v5, p3

    move-wide v3, p6

    move-object/from16 v6, p8

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/MercPanel;Lru/stalker/anomaly/ShopApi$Reply;JILjava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-MercPanel(Landroid/view/View;)V
    .locals 0

    .line 191
    iget p1, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    add-int/lit8 p1, p1, -0x1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel;->setQty(I)V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-anomaly-MercPanel(Landroid/view/View;)V
    .locals 0

    .line 197
    iget p1, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    add-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel;->setQty(I)V

    return-void
.end method

.method synthetic lambda$new$2$ru-stalker-anomaly-MercPanel(Landroid/view/View;)V
    .locals 0

    .line 222
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->hire()V

    return-void
.end method

.method synthetic lambda$new$3$ru-stalker-anomaly-MercPanel(Landroid/animation/ValueAnimator;)V
    .locals 1

    .line 231
    invoke-virtual {p1}, Landroid/animation/ValueAnimator;->getAnimatedValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MercPanel;->phase:F

    .line 232
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->banner:Lru/stalker/anomaly/MercPanel$Banner;

    invoke-virtual {p1}, Lru/stalker/anomaly/MercPanel$Banner;->invalidate()V

    .line 233
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->hireButton:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->invalidate()V

    .line 234
    iget p1, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    if-ltz p1, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->typeCards:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->typeCards:Ljava/util/List;

    iget v0, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/MercPanel$TypeCard;

    invoke-virtual {p1}, Lru/stalker/anomaly/MercPanel$TypeCard;->invalidate()V

    :cond_0
    return-void
.end method

.method maxAlive()I
    .locals 1

    .line 287
    iget v0, p0, Lru/stalker/anomaly/MercPanel;->maxAlive:I

    return v0
.end method

.method maxQty()I
    .locals 1

    .line 286
    iget v0, p0, Lru/stalker/anomaly/MercPanel;->maxQty:I

    return v0
.end method

.method onHide()V
    .locals 2

    .line 350
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->cancel()V

    .line 351
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->squadPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method onShow()V
    .locals 7

    .line 333
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->isStarted()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->anim:Landroid/animation/ValueAnimator;

    invoke-virtual {v0}, Landroid/animation/ValueAnimator;->start()V

    .line 334
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->squadPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 335
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->host:Lru/stalker/anomaly/MercPanel$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/MercPanel$Host;->inGame()Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->squadPoll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 336
    :cond_1
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->updateSummary()V

    .line 337
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->weaponTiles:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/MercPanel$WeaponTile;

    invoke-virtual {v1}, Lru/stalker/anomaly/MercPanel$WeaponTile;->invalidate()V

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    move v1, v0

    .line 339
    :goto_1
    iget-object v2, p0, Lru/stalker/anomaly/MercPanel;->typeCards:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 340
    iget-object v2, p0, Lru/stalker/anomaly/MercPanel;->typeCards:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    const/4 v3, 0x0

    .line 341
    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    const/high16 v4, 0x41900000    # 18.0f

    .line 342
    invoke-direct {p0, v4}, Lru/stalker/anomaly/MercPanel;->px(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v2, v4}, Landroid/view/View;->setTranslationY(F)V

    .line 343
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-virtual {v2, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    int-to-long v3, v1

    const-wide/16 v5, 0x37

    mul-long/2addr v3, v5

    const-wide/16 v5, 0x3c

    add-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    const-wide/16 v3, 0x140

    invoke-virtual {v2, v3, v4}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    new-instance v3, Landroid/view/animation/DecelerateInterpolator;

    const v4, 0x3fcccccd    # 1.6f

    invoke-direct {v3, v4}, Landroid/view/animation/DecelerateInterpolator;-><init>(F)V

    .line 344
    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 346
    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v0, v0}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method ready()Z
    .locals 1

    .line 281
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method setCatalog(Lorg/json/JSONObject;)Z
    .locals 10

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return v0

    .line 242
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 243
    iget-object v1, p0, Lru/stalker/anomaly/MercPanel;->allWeapons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 244
    const-string v1, "max"

    const/4 v2, 0x6

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lru/stalker/anomaly/MercPanel;->maxAlive:I

    .line 245
    const-string v1, "q"

    const/4 v2, 0x4

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, p0, Lru/stalker/anomaly/MercPanel;->maxQty:I

    .line 246
    const-string v1, "types"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    const-string v3, "weapons"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    if-eqz v1, :cond_7

    if-nez p1, :cond_1

    goto/16 :goto_4

    :cond_1
    move v3, v0

    .line 248
    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    const-string v5, "p"

    const-string v6, "n"

    const-string v7, "id"

    const/4 v8, 0x3

    if-ge v3, v4, :cond_3

    .line 249
    invoke-virtual {v1, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_2

    goto :goto_1

    .line 251
    :cond_2
    new-instance v9, Lru/stalker/anomaly/MercPanel$Type;

    invoke-direct {v9}, Lru/stalker/anomaly/MercPanel$Type;-><init>()V

    .line 252
    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v9, Lru/stalker/anomaly/MercPanel$Type;->id:Ljava/lang/String;

    .line 253
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v9, Lru/stalker/anomaly/MercPanel$Type;->name:Ljava/lang/String;

    .line 254
    const-string v6, "d"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v9, Lru/stalker/anomaly/MercPanel$Type;->desc:Ljava/lang/String;

    .line 255
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    iput v5, v9, Lru/stalker/anomaly/MercPanel$Type;->price:I

    .line 256
    const-string v5, "aim"

    invoke-virtual {v4, v5, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    iput v5, v9, Lru/stalker/anomaly/MercPanel$Type;->aim:I

    .line 257
    const-string v5, "hp"

    invoke-virtual {v4, v5, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    iput v4, v9, Lru/stalker/anomaly/MercPanel$Type;->hp:I

    .line 258
    iget-object v4, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    move v1, v0

    .line 260
    :goto_2
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_5

    .line 261
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_4

    goto :goto_3

    .line 263
    :cond_4
    new-instance v4, Lru/stalker/anomaly/MercPanel$Weapon;

    invoke-direct {v4}, Lru/stalker/anomaly/MercPanel$Weapon;-><init>()V

    .line 264
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v4, Lru/stalker/anomaly/MercPanel$Weapon;->id:Ljava/lang/String;

    .line 265
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v4, Lru/stalker/anomaly/MercPanel$Weapon;->name:Ljava/lang/String;

    .line 266
    const-string v9, "s"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    iput-object v9, v4, Lru/stalker/anomaly/MercPanel$Weapon;->section:Ljava/lang/String;

    .line 267
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    iput v9, v4, Lru/stalker/anomaly/MercPanel$Weapon;->price:I

    .line 268
    const-string v9, "dmg"

    invoke-virtual {v3, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    iput v9, v4, Lru/stalker/anomaly/MercPanel$Weapon;->dmg:I

    .line 269
    const-string v9, "range"

    invoke-virtual {v3, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    iput v3, v4, Lru/stalker/anomaly/MercPanel$Weapon;->range:I

    .line 270
    iget-object v3, p0, Lru/stalker/anomaly/MercPanel;->allWeapons:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 272
    :cond_5
    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_7

    iget-object p1, p0, Lru/stalker/anomaly/MercPanel;->allWeapons:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_6

    goto :goto_4

    .line 273
    :cond_6
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->filterWeapons()V

    .line 274
    iget p1, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MercPanel;->typeSel:I

    .line 275
    iget p1, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MercPanel;->weaponSel:I

    .line 276
    iget p1, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    iget v0, p0, Lru/stalker/anomaly/MercPanel;->maxQty:I

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/MercPanel;->qty:I

    .line 277
    invoke-direct {p0}, Lru/stalker/anomaly/MercPanel;->build()V

    return v2

    :cond_7
    :goto_4
    return v0
.end method

.method typeList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/MercPanel$Type;",
            ">;"
        }
    .end annotation

    .line 284
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->types:Ljava/util/List;

    return-object v0
.end method

.method weaponLabel(Lru/stalker/anomaly/MercPanel$Weapon;)Ljava/lang/String;
    .locals 0

    .line 289
    invoke-direct {p0, p1}, Lru/stalker/anomaly/MercPanel;->weaponName(Lru/stalker/anomaly/MercPanel$Weapon;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method weaponList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/MercPanel$Weapon;",
            ">;"
        }
    .end annotation

    .line 285
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel;->weapons:Ljava/util/List;

    return-object v0
.end method
