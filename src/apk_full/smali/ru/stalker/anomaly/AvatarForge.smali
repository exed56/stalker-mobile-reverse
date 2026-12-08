.class final Lru/stalker/anomaly/AvatarForge;
.super Landroid/widget/FrameLayout;
.source "AvatarForge.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/AvatarForge$Done;,
        Lru/stalker/anomaly/AvatarForge$StyleChip;,
        Lru/stalker/anomaly/AvatarForge$Easel;
    }
.end annotation


# static fields
.field private static final IDEAS:[Ljava/lang/String;

.field static final STYLES:[Ljava/lang/String;

.field static final STYLE_NAMES:[Ljava/lang/String;


# instance fields
.field private busy:Z

.field private final chips:[Lru/stalker/anomaly/AvatarForge$StyleChip;

.field private final counter:Landroid/widget/TextView;

.field private final d:F

.field private final desc:Landroid/widget/EditText;

.field private descLabel:Landroid/widget/TextView;

.field private final done:Lru/stalker/anomaly/AvatarForge$Done;

.field private final draw:Lru/stalker/anomaly/LiveArt$Plate;

.field private final easel:Lru/stalker/anomaly/AvatarForge$Easel;

.field private final h:Landroid/os/Handler;

.field private final mine:Landroid/widget/LinearLayout;

.field private photo:Ljava/lang/String;

.field private photoBtn:Lru/stalker/anomaly/LiveArt$Plate;

.field private photoClear:Landroid/view/View;

.field private photoNote:Landroid/widget/TextView;

.field private photoView:Landroid/widget/ImageView;

.field private final picker:Ljava/util/function/Consumer;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/function/Consumer<",
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;>;"
        }
    .end annotation
.end field

.field private price:I

.field private shown:I

.field private final status:Landroid/widget/TextView;

.field private style:Ljava/lang/String;

.field private topMine:I

.field private final wear:Lru/stalker/anomaly/LiveArt$Plate;


# direct methods
.method static bridge synthetic -$$Nest$fgetcounter(Lru/stalker/anomaly/AvatarForge;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/AvatarForge;->counter:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetd(Lru/stalker/anomaly/AvatarForge;)F
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/AvatarForge;->d:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstyle(Lru/stalker/anomaly/AvatarForge;)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/AvatarForge;->style:Ljava/lang/String;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mpx(Lru/stalker/anomaly/AvatarForge;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 45
    const-string v8, "monolith"

    const-string v9, "exo"

    const-string v0, "loner"

    const-string v1, "duty"

    const-string v2, "freedom"

    const-string v3, "clearsky"

    const-string v4, "mercs"

    const-string v5, "scientists"

    const-string v6, "military"

    const-string v7, "bandits"

    filled-new-array/range {v0 .. v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/AvatarForge;->STYLES:[Ljava/lang/String;

    .line 46
    const-string v9, "\u041c\u043e\u043d\u043e\u043b\u0438\u0442"

    const-string v10, "\u042d\u043a\u0437\u043e\u0441\u043a\u0435\u043b\u0435\u0442"

    const-string v1, "\u041e\u0434\u0438\u043d\u043e\u0447\u043a\u0430"

    const-string v2, "\u0414\u043e\u043b\u0433"

    const-string v3, "\u0421\u0432\u043e\u0431\u043e\u0434\u0430"

    const-string v4, "\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e"

    const-string v5, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a"

    const-string v6, "\u0423\u0447\u0451\u043d\u044b\u0439"

    const-string v7, "\u0412\u043e\u0435\u043d\u043d\u044b\u0439"

    const-string v8, "\u0411\u0430\u043d\u0434\u0438\u0442"

    filled-new-array/range {v1 .. v10}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/AvatarForge;->STYLE_NAMES:[Ljava/lang/String;

    .line 47
    const-string v11, "\u0443\u0448\u0430\u043d\u043a\u0430"

    const-string v12, "\u0437\u043e\u043b\u043e\u0442\u043e\u0439 \u0437\u0443\u0431"

    const-string v1, "\u0448\u0440\u0430\u043c \u0447\u0435\u0440\u0435\u0437 \u0433\u043b\u0430\u0437"

    const-string v2, "\u043f\u0440\u043e\u0442\u0438\u0432\u043e\u0433\u0430\u0437"

    const-string v3, "\u0441\u0435\u0434\u0430\u044f \u0431\u043e\u0440\u043e\u0434\u0430"

    const-string v4, "\u0433\u043b\u0443\u0431\u043e\u043a\u0438\u0439 \u043a\u0430\u043f\u044e\u0448\u043e\u043d"

    const-string v5, "\u043e\u0447\u043a\u0438-\u0433\u043e\u0433\u0433\u043b\u044b"

    const-string v6, "\u0442\u0430\u0442\u0443\u0438\u0440\u043e\u0432\u043a\u0430 \u00ab\u0440\u0430\u0434\u0438\u0430\u0446\u0438\u044f\u00bb"

    const-string v7, "\u0440\u044b\u0436\u0438\u0435 \u0432\u043e\u043b\u043e\u0441\u044b"

    const-string v8, "\u0443\u0441\u0442\u0430\u043b\u0430\u044f \u0443\u043b\u044b\u0431\u043a\u0430"

    const-string v9, "\u043e\u0436\u043e\u0433\u0438 \u043d\u0430 \u0449\u0435\u043a\u0435"

    const-string v10, "\u0431\u0430\u043b\u0430\u043a\u043b\u0430\u0432\u0430"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/AvatarForge;->IDEAS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/function/Consumer;Lru/stalker/anomaly/AvatarForge$Done;)V
    .locals 17
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;>;",
            "Lru/stalker/anomaly/AvatarForge$Done;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    .line 83
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 50
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, v0, Lru/stalker/anomaly/AvatarForge;->h:Landroid/os/Handler;

    .line 65
    sget-object v3, Lru/stalker/anomaly/AvatarForge;->STYLES:[Ljava/lang/String;

    array-length v4, v3

    new-array v4, v4, [Lru/stalker/anomaly/AvatarForge$StyleChip;

    iput-object v4, v0, Lru/stalker/anomaly/AvatarForge;->chips:[Lru/stalker/anomaly/AvatarForge$StyleChip;

    .line 66
    const-string v4, "loner"

    iput-object v4, v0, Lru/stalker/anomaly/AvatarForge;->style:Ljava/lang/String;

    const/16 v4, 0x96

    .line 67
    iput v4, v0, Lru/stalker/anomaly/AvatarForge;->price:I

    move-object/from16 v4, p4

    .line 84
    iput-object v4, v0, Lru/stalker/anomaly/AvatarForge;->done:Lru/stalker/anomaly/AvatarForge$Done;

    .line 85
    iput-object v2, v0, Lru/stalker/anomaly/AvatarForge;->picker:Ljava/util/function/Consumer;

    .line 86
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->density:F

    iput v4, v0, Lru/stalker/anomaly/AvatarForge;->d:F

    const/4 v4, 0x1

    .line 87
    invoke-virtual {v0, v4}, Lru/stalker/anomaly/AvatarForge;->setClickable(Z)V

    .line 88
    array-length v5, v3

    const/4 v6, 0x0

    move v7, v6

    :goto_0
    if-ge v7, v5, :cond_1

    aget-object v8, v3, v7

    move-object/from16 v9, p2

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    iput-object v8, v0, Lru/stalker/anomaly/AvatarForge;->style:Ljava/lang/String;

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 89
    :cond_1
    new-instance v3, Lru/stalker/anomaly/LiveArt$Backdrop;

    const-string v5, "forge_bg"

    invoke-direct {v3, v1, v5}, Lru/stalker/anomaly/LiveArt$Backdrop;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Lru/stalker/anomaly/AvatarForge;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 90
    new-instance v3, Lru/stalker/anomaly/LiveArt$Embers;

    const/16 v5, -0x65b9

    invoke-direct {v3, v1, v5}, Lru/stalker/anomaly/LiveArt$Embers;-><init>(Landroid/content/Context;I)V

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Lru/stalker/anomaly/AvatarForge;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 92
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 93
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41800000    # 16.0f

    .line 94
    invoke-direct {v0, v5}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v8

    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v10

    invoke-direct {v0, v5}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v11

    invoke-direct {v0, v9}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v12

    invoke-virtual {v3, v8, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 95
    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v8}, Lru/stalker/anomaly/AvatarForge;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 98
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v10, 0x10

    .line 99
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 100
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 101
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 102
    const-string v12, "\u041c\u0410\u0421\u0422\u0415\u0420\u0421\u041a\u0410\u042f \u041e\u0411\u041b\u0418\u041a\u0410"

    const/high16 v13, 0x41b00000    # 22.0f

    const v14, -0xe1931

    invoke-direct {v0, v12, v13, v14, v4}, Lru/stalker/anomaly/AvatarForge;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    const v13, 0x3d75c28f    # 0.06f

    .line 103
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v13, 0x40c00000    # 6.0f

    .line 104
    invoke-direct {v0, v13}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v15

    int-to-float v15, v15

    const/high16 v14, -0x34000000    # -3.3554432E7f

    const/4 v9, 0x0

    invoke-virtual {v12, v15, v9, v9, v14}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 105
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    const-string v9, "\u041d\u0435\u0439\u0440\u043e\u0441\u0435\u0442\u044c \u043d\u0430\u0440\u0438\u0441\u0443\u0435\u0442 \u0442\u0432\u043e\u0435\u0433\u043e \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430. \u0422\u0430\u043a\u043e\u0439 \u0430\u0432\u0430\u0442\u0430\u0440 \u0431\u0443\u0434\u0435\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u0443 \u0442\u0435\u0431\u044f"

    const/high16 v12, 0x41400000    # 12.0f

    const v14, -0x58637a

    invoke-direct {v0, v9, v12, v14, v6}, Lru/stalker/anomaly/AvatarForge;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 107
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v9, v6, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 108
    new-instance v9, Lru/stalker/anomaly/LiveArt$Plate;

    const-string v11, "\u041d\u0410\u0417\u0410\u0414"

    const-string v13, "steel"

    invoke-direct {v9, v1, v13, v11}, Lru/stalker/anomaly/LiveArt$Plate;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v11, 0x41500000    # 13.0f

    invoke-virtual {v9, v11}, Lru/stalker/anomaly/LiveArt$Plate;->size(F)Lru/stalker/anomaly/LiveArt$Plate;

    move-result-object v9

    .line 109
    new-instance v11, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda5;

    invoke-direct {v11, v0}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/AvatarForge;)V

    invoke-virtual {v9, v11}, Lru/stalker/anomaly/LiveArt$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42d00000    # 104.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v10

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v5

    invoke-direct {v11, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 111
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 114
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 115
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v9, 0x41000000    # 8.0f

    .line 116
    invoke-direct {v0, v9}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v10

    iput v10, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 117
    invoke-virtual {v3, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 120
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 121
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 122
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 123
    new-instance v8, Lru/stalker/anomaly/AvatarForge$Easel;

    invoke-direct {v8, v0, v1}, Lru/stalker/anomaly/AvatarForge$Easel;-><init>(Lru/stalker/anomaly/AvatarForge;Landroid/content/Context;)V

    iput-object v8, v0, Lru/stalker/anomaly/AvatarForge;->easel:Lru/stalker/anomaly/AvatarForge$Easel;

    .line 124
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v6, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 125
    const-string v8, ""

    const/16 v10, -0x4cb9

    invoke-direct {v0, v8, v12, v10, v4}, Lru/stalker/anomaly/AvatarForge;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lru/stalker/anomaly/AvatarForge;->status:Landroid/widget/TextView;

    const/16 v11, 0x11

    .line 126
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v11, 0x2

    .line 127
    invoke-virtual {v8, v11}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 128
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v10, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x40800000    # 4.0f

    .line 129
    invoke-direct {v0, v9}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v15

    iput v15, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 130
    invoke-virtual {v3, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 131
    new-instance v8, Lru/stalker/anomaly/LiveArt$Plate;

    const-string v10, "\u041d\u0410\u0414\u0415\u0422\u042c"

    const-string v15, "amber"

    invoke-direct {v8, v1, v15, v10}, Lru/stalker/anomaly/LiveArt$Plate;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const-string v10, "star"

    invoke-virtual {v8, v10}, Lru/stalker/anomaly/LiveArt$Plate;->icon(Ljava/lang/String;)Lru/stalker/anomaly/LiveArt$Plate;

    move-result-object v8

    const/high16 v11, 0x41600000    # 14.0f

    invoke-virtual {v8, v11}, Lru/stalker/anomaly/LiveArt$Plate;->size(F)Lru/stalker/anomaly/LiveArt$Plate;

    move-result-object v8

    iput-object v8, v0, Lru/stalker/anomaly/AvatarForge;->wear:Lru/stalker/anomaly/LiveArt$Plate;

    const/16 v11, 0x8

    .line 132
    invoke-virtual {v8, v11}, Lru/stalker/anomaly/LiveArt$Plate;->setVisibility(I)V

    .line 133
    new-instance v11, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda6;

    invoke-direct {v11, v0}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/AvatarForge;)V

    invoke-virtual {v8, v11}, Lru/stalker/anomaly/LiveArt$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 134
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x433e0000    # 190.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v14

    const/high16 v12, 0x42380000    # 46.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v12

    invoke-direct {v11, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 135
    invoke-direct {v0, v9}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v12

    iput v12, v11, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 136
    invoke-virtual {v3, v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const v11, 0x3ed70a3d    # 0.42f

    invoke-direct {v8, v6, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 140
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 141
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 142
    new-instance v8, Lru/stalker/anomaly/LiveArt$PanelBg;

    invoke-direct {v8, v1}, Lru/stalker/anomaly/LiveArt$PanelBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v8, 0x41800000    # 16.0f

    .line 143
    invoke-direct {v0, v8}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v11

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v14

    invoke-direct {v0, v8}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v8

    invoke-direct {v0, v12}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v9

    invoke-virtual {v3, v11, v14, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 144
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const v9, 0x3f147ae1    # 0.58f

    invoke-direct {v8, v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 145
    invoke-direct {v0, v12}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v9

    iput v9, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 146
    invoke-virtual {v5, v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 148
    invoke-virtual {v5, v4}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 149
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 150
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 151
    invoke-virtual {v5, v8}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 152
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v9, v7, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v5, 0x40a00000    # 5.0f

    if-eqz v2, :cond_2

    .line 155
    const-string v2, "\u041f\u041e \u0421\u0412\u041e\u0415\u0419 \u0424\u041e\u0422\u041e\u0413\u0420\u0410\u0424\u0418\u0418"

    invoke-direct {v0, v2}, Lru/stalker/anomaly/AvatarForge;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v9, 0x10

    .line 157
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 158
    new-instance v9, Landroid/widget/ImageView;

    invoke-direct {v9, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v9, v0, Lru/stalker/anomaly/AvatarForge;->photoView:Landroid/widget/ImageView;

    .line 159
    sget-object v11, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 160
    new-instance v9, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v11, -0x19f1f4f9

    .line 161
    invoke-virtual {v9, v11}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v11, 0x3f800000    # 1.0f

    .line 162
    invoke-direct {v0, v11}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v12

    const v11, -0x770065b9

    invoke-virtual {v9, v12, v11}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v11, 0x40c00000    # 6.0f

    .line 163
    invoke-direct {v0, v11}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v12

    int-to-float v11, v12

    invoke-virtual {v9, v11}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 164
    iget-object v11, v0, Lru/stalker/anomaly/AvatarForge;->photoView:Landroid/widget/ImageView;

    invoke-virtual {v11, v9}, Landroid/widget/ImageView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 165
    iget-object v9, v0, Lru/stalker/anomaly/AvatarForge;->photoView:Landroid/widget/ImageView;

    invoke-virtual {v9, v4}, Landroid/widget/ImageView;->setClipToOutline(Z)V

    .line 166
    iget-object v9, v0, Lru/stalker/anomaly/AvatarForge;->photoView:Landroid/widget/ImageView;

    const v11, 0x1080037

    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 167
    iget-object v9, v0, Lru/stalker/anomaly/AvatarForge;->photoView:Landroid/widget/ImageView;

    new-instance v11, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda7;

    invoke-direct {v11, v0}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/AvatarForge;)V

    invoke-virtual {v9, v11}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    iget-object v9, v0, Lru/stalker/anomaly/AvatarForge;->photoView:Landroid/widget/ImageView;

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42680000    # 58.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v12

    const/high16 v14, 0x42680000    # 58.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v14

    invoke-direct {v11, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 170
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 171
    const-string v11, "\u041d\u0435\u0439\u0440\u043e\u0441\u0435\u0442\u044c \u043d\u0430\u0440\u0438\u0441\u0443\u0435\u0442 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0441 \u0442\u0432\u043e\u0438\u043c \u043b\u0438\u0446\u043e\u043c. \u0424\u043e\u0442\u043e \u043d\u0438\u043a\u0443\u0434\u0430 \u043d\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u0435\u0442\u0441\u044f"

    const/high16 v12, 0x41380000    # 11.5f

    const v14, -0x58637a

    invoke-direct {v0, v11, v12, v14, v6}, Lru/stalker/anomaly/AvatarForge;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lru/stalker/anomaly/AvatarForge;->photoNote:Landroid/widget/TextView;

    const/4 v12, 0x2

    .line 172
    invoke-virtual {v11, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 173
    iget-object v11, v0, Lru/stalker/anomaly/AvatarForge;->photoNote:Landroid/widget/TextView;

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 174
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 175
    new-instance v12, Lru/stalker/anomaly/LiveArt$Plate;

    const-string v14, "\u0412\u042b\u0411\u0420\u0410\u0422\u042c \u0424\u041e\u0422\u041e"

    invoke-direct {v12, v1, v13, v14}, Lru/stalker/anomaly/LiveArt$Plate;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v14, 0x41400000    # 12.0f

    invoke-virtual {v12, v14}, Lru/stalker/anomaly/LiveArt$Plate;->size(F)Lru/stalker/anomaly/LiveArt$Plate;

    move-result-object v12

    iput-object v12, v0, Lru/stalker/anomaly/AvatarForge;->photoBtn:Lru/stalker/anomaly/LiveArt$Plate;

    .line 176
    new-instance v14, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda8;

    invoke-direct {v14, v0}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/AvatarForge;)V

    invoke-virtual {v12, v14}, Lru/stalker/anomaly/LiveArt$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x43160000    # 150.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v14

    const/high16 v4, 0x42100000    # 36.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v4

    invoke-direct {v12, v14, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40800000    # 4.0f

    .line 178
    invoke-direct {v0, v4}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 179
    iget-object v4, v0, Lru/stalker/anomaly/AvatarForge;->photoBtn:Lru/stalker/anomaly/LiveArt$Plate;

    invoke-virtual {v11, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    new-instance v4, Lru/stalker/anomaly/LiveArt$Plate;

    const-string v12, "\u0423\u0411\u0420\u0410\u0422\u042c"

    invoke-direct {v4, v1, v13, v12}, Lru/stalker/anomaly/LiveArt$Plate;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/high16 v12, 0x41300000    # 11.0f

    invoke-virtual {v4, v12}, Lru/stalker/anomaly/LiveArt$Plate;->size(F)Lru/stalker/anomaly/LiveArt$Plate;

    move-result-object v4

    const/16 v12, 0x8

    .line 181
    invoke-virtual {v4, v12}, Lru/stalker/anomaly/LiveArt$Plate;->setVisibility(I)V

    .line 182
    new-instance v12, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda9;

    invoke-direct {v12, v0}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/AvatarForge;)V

    invoke-virtual {v4, v12}, Lru/stalker/anomaly/LiveArt$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 183
    iput-object v4, v0, Lru/stalker/anomaly/AvatarForge;->photoClear:Landroid/view/View;

    .line 184
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42c00000    # 96.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v13

    const/high16 v14, 0x42100000    # 36.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v14

    invoke-direct {v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x40800000    # 4.0f

    .line 185
    invoke-direct {v0, v13}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v13, 0x40c00000    # 6.0f

    .line 186
    invoke-direct {v0, v13}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v14

    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 187
    invoke-virtual {v11, v4, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 189
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x2

    invoke-direct {v4, v6, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v11, 0x41200000    # 10.0f

    .line 190
    invoke-direct {v0, v11}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v13

    iput v13, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 191
    invoke-virtual {v2, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 193
    invoke-direct {v0, v5}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 194
    invoke-direct {v0, v11}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v9

    iput v9, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 195
    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    :cond_2
    const-string v2, "\u041a\u0422\u041e \u0422\u042b \u0412 \u0417\u041e\u041d\u0415"

    invoke-direct {v0, v2}, Lru/stalker/anomaly/AvatarForge;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 198
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 199
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v4, v6

    :goto_1
    const/4 v12, 0x2

    if-ge v4, v12, :cond_5

    .line 201
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    move v11, v6

    :goto_2
    const/4 v13, 0x5

    if-ge v11, v13, :cond_4

    mul-int/lit8 v13, v4, 0x5

    add-int/2addr v13, v11

    .line 204
    new-instance v14, Lru/stalker/anomaly/AvatarForge$StyleChip;

    invoke-direct {v14, v0, v1, v13}, Lru/stalker/anomaly/AvatarForge$StyleChip;-><init>(Lru/stalker/anomaly/AvatarForge;Landroid/content/Context;I)V

    .line 205
    iget-object v12, v0, Lru/stalker/anomaly/AvatarForge;->chips:[Lru/stalker/anomaly/AvatarForge$StyleChip;

    aput-object v14, v12, v13

    .line 206
    new-instance v12, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda10;

    invoke-direct {v12, v0, v14}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/AvatarForge;Lru/stalker/anomaly/AvatarForge$StyleChip;)V

    invoke-virtual {v14, v12}, Lru/stalker/anomaly/AvatarForge$StyleChip;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 207
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42480000    # 50.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v13

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v12, v6, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v7, 0x4

    if-ge v11, v7, :cond_3

    .line 208
    invoke-direct {v0, v5}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v7

    goto :goto_3

    :cond_3
    move v7, v6

    :goto_3
    iput v7, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 209
    invoke-virtual {v9, v14, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v11, v11, 0x1

    const/4 v7, -0x1

    const/4 v12, 0x2

    goto :goto_2

    .line 211
    :cond_4
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v7, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 212
    invoke-direct {v0, v5}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v11

    iput v11, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 213
    invoke-virtual {v2, v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    const/4 v7, -0x1

    goto :goto_1

    .line 215
    :cond_5
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 217
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v4, 0x50

    .line 218
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 219
    const-string v4, "\u041e\u041f\u0418\u0428\u0418 \u0421\u0412\u041e\u0415\u0413\u041e \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    invoke-direct {v0, v4}, Lru/stalker/anomaly/AvatarForge;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/AvatarForge;->descLabel:Landroid/widget/TextView;

    .line 220
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v12, -0x2

    invoke-direct {v7, v6, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    const-string v4, "0/240"

    const/high16 v11, 0x41200000    # 10.0f

    const v14, -0x58637a

    invoke-direct {v0, v4, v11, v14, v6}, Lru/stalker/anomaly/AvatarForge;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/AvatarForge;->counter:Landroid/widget/TextView;

    .line 222
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 223
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v4, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 224
    invoke-direct {v0, v11}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 225
    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 226
    new-instance v2, Landroid/widget/EditText;

    invoke-direct {v2, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/AvatarForge;->desc:Landroid/widget/EditText;

    .line 227
    const-string v4, "\u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: \u0441\u0435\u0434\u043e\u0439 \u043e\u0434\u0438\u043d\u043e\u0447\u043a\u0430 \u0441\u043e \u0448\u0440\u0430\u043c\u043e\u043c \u0447\u0435\u0440\u0435\u0437 \u0433\u043b\u0430\u0437, \u0432 \u0441\u0442\u0430\u0440\u043e\u043c \u043f\u0440\u043e\u0442\u0438\u0432\u043e\u0433\u0430\u0437\u0435 \u043d\u0430 \u0448\u0435\u0435, \u0443\u0441\u0442\u0430\u043b\u044b\u0439 \u0432\u0437\u0433\u043b\u044f\u0434"

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const v4, 0x77f1e6cf

    .line 228
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setHintTextColor(I)V

    const v4, -0xe1931

    .line 229
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTextColor(I)V

    const/high16 v4, 0x41600000    # 14.0f

    const/4 v7, 0x1

    .line 230
    invoke-virtual {v2, v7, v4}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 231
    sget-object v4, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    const v4, 0x800033

    .line 232
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setGravity(I)V

    const/4 v4, 0x3

    .line 233
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setMinLines(I)V

    const/4 v4, 0x4

    .line 234
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setMaxLines(I)V

    const v4, 0x24001

    .line 235
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setInputType(I)V

    const/high16 v4, 0x12000000

    .line 236
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setImeOptions(I)V

    const/4 v4, 0x1

    .line 237
    new-array v7, v4, [Landroid/text/InputFilter;

    new-instance v4, Landroid/text/InputFilter$LengthFilter;

    const/16 v9, 0xf0

    invoke-direct {v4, v9}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v4, v7, v6

    invoke-virtual {v2, v7}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 238
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v7, -0x19f1f4f9

    .line 239
    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v11, 0x3f800000    # 1.0f

    .line 240
    invoke-direct {v0, v11}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v7

    const v9, -0x770065b9

    invoke-virtual {v4, v7, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v11, 0x40c00000    # 6.0f

    .line 241
    invoke-direct {v0, v11}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v4, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 242
    invoke-virtual {v2, v4}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v11, 0x41200000    # 10.0f

    .line 243
    invoke-direct {v0, v11}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v4

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v9

    invoke-direct {v0, v11}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v12

    invoke-direct {v0, v7}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v11

    invoke-virtual {v2, v4, v9, v12, v11}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 244
    new-instance v4, Lru/stalker/anomaly/AvatarForge$1;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/AvatarForge$1;-><init>(Lru/stalker/anomaly/AvatarForge;)V

    invoke-virtual {v2, v4}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 249
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/4 v12, -0x2

    invoke-direct {v4, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 250
    invoke-direct {v0, v5}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 251
    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 255
    invoke-virtual {v2, v6}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 256
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 257
    sget-object v7, Lru/stalker/anomaly/AvatarForge;->IDEAS:[Ljava/lang/String;

    array-length v9, v7

    move v11, v6

    :goto_4
    if-ge v11, v9, :cond_6

    aget-object v12, v7, v11

    .line 258
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "+ "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    const/4 v5, 0x1

    const/high16 v6, 0x41400000    # 12.0f

    const/16 v14, -0x4cb9

    invoke-direct {v0, v13, v6, v14, v5}, Lru/stalker/anomaly/AvatarForge;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    const/high16 v5, 0x41200000    # 10.0f

    .line 259
    invoke-direct {v0, v5}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v6

    move-object/from16 p3, v7

    const/high16 v14, 0x40a00000    # 5.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v7

    move/from16 v16, v9

    invoke-direct {v0, v5}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v9

    invoke-direct {v0, v14}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v5

    invoke-virtual {v13, v6, v7, v9, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 260
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v6, 0x44000000    # 512.0f

    .line 261
    invoke-virtual {v5, v6}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v7, 0x3f800000    # 1.0f

    .line 262
    invoke-direct {v0, v7}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v6

    const v9, 0x66ff9a47

    invoke-virtual {v5, v6, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 v6, 0x41600000    # 14.0f

    .line 263
    invoke-direct {v0, v6}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v5, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 264
    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 265
    new-instance v5, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda11;

    invoke-direct {v5, v0, v12}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda11;-><init>(Lru/stalker/anomaly/AvatarForge;Ljava/lang/String;)V

    invoke-virtual {v13, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v5, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 272
    invoke-direct {v0, v9}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v14

    iput v14, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 273
    invoke-virtual {v4, v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v7, p3

    move/from16 v9, v16

    const/high16 v5, 0x40a00000    # 5.0f

    const/4 v6, 0x0

    goto :goto_4

    :cond_6
    const/high16 v9, 0x40c00000    # 6.0f

    const/4 v12, -0x2

    .line 275
    invoke-virtual {v2, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 276
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v4, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 277
    invoke-direct {v0, v9}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 278
    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 279
    const-string v2, "\u0411\u0435\u0437 \u043f\u043e\u043b\u0438\u0442\u0438\u043a\u0438, \u0440\u0435\u043b\u0438\u0433\u0438\u0438, \u0444\u043b\u0430\u0433\u043e\u0432 \u0438 \u0441\u0438\u043c\u0432\u043e\u043b\u0438\u043a\u0438 \u2014 \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u0435 \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u0442 \u0441\u0435\u0440\u0432\u0435\u0440. \u041d\u0435 \u043d\u0430\u0440\u0438\u0441\u043e\u0432\u0430\u043b\u043e\u0441\u044c \u2014 \u0436\u0435\u0442\u043e\u043d\u044b \u0432\u0435\u0440\u043d\u0443\u0442\u0441\u044f"

    const/high16 v4, 0x41280000    # 10.5f

    const/4 v5, 0x0

    const v14, -0x58637a

    invoke-direct {v0, v2, v4, v14, v5}, Lru/stalker/anomaly/AvatarForge;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 281
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 282
    invoke-direct {v0, v9}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 283
    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 285
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 286
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v11, 0x41200000    # 10.0f

    .line 287
    invoke-direct {v0, v11}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 288
    const-string v5, "\u041c\u041e\u0418 \u0410\u0412\u0410\u0422\u0410\u0420\u042b"

    invoke-direct {v0, v5}, Lru/stalker/anomaly/AvatarForge;->label(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 289
    invoke-virtual {v8, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 290
    new-instance v2, Landroid/widget/HorizontalScrollView;

    invoke-direct {v2, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x0

    .line 291
    invoke-virtual {v2, v5}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 292
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/anomaly/AvatarForge;->mine:Landroid/widget/LinearLayout;

    .line 293
    invoke-virtual {v2, v4}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 294
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42800000    # 64.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v6

    const/4 v11, -0x1

    invoke-direct {v5, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x40a00000    # 5.0f

    .line 295
    invoke-direct {v0, v14}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 296
    invoke-virtual {v8, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 297
    const-string v2, "\u041f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u043e \u2014 \u043d\u0430\u0440\u0438\u0441\u0443\u0439 \u043f\u0435\u0440\u0432\u043e\u0433\u043e"

    const/4 v5, 0x0

    const/high16 v12, 0x41400000    # 12.0f

    const v14, -0x58637a

    invoke-direct {v0, v2, v12, v14, v5}, Lru/stalker/anomaly/AvatarForge;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 299
    new-instance v2, Lru/stalker/anomaly/LiveArt$Plate;

    const-string v4, "\u041d\u0410\u0420\u0418\u0421\u041e\u0412\u0410\u0422\u042c"

    invoke-direct {v2, v1, v15, v4}, Lru/stalker/anomaly/LiveArt$Plate;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2, v10}, Lru/stalker/anomaly/LiveArt$Plate;->icon(Ljava/lang/String;)Lru/stalker/anomaly/LiveArt$Plate;

    move-result-object v1

    const/high16 v2, 0x41880000    # 17.0f

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/LiveArt$Plate;->size(F)Lru/stalker/anomaly/LiveArt$Plate;

    move-result-object v1

    iget v2, v0, Lru/stalker/anomaly/AvatarForge;->price:I

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/LiveArt$Plate;->price(I)Lru/stalker/anomaly/LiveArt$Plate;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/AvatarForge;->draw:Lru/stalker/anomaly/LiveArt$Plate;

    const/4 v4, 0x1

    .line 300
    iput-boolean v4, v1, Lru/stalker/anomaly/LiveArt$Plate;->pulse:Z

    .line 301
    new-instance v2, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda12;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/AvatarForge;)V

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/LiveArt$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 302
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42580000    # 54.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v4

    const/4 v11, -0x1

    invoke-direct {v2, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 303
    invoke-direct {v0, v7}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 304
    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private fillMine(Lorg/json/JSONArray;)V
    .locals 6

    .line 431
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->mine:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    .line 432
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v0

    :goto_0
    iput v1, p0, Lru/stalker/anomaly/AvatarForge;->topMine:I

    if-eqz p1, :cond_5

    .line 433
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_1

    goto :goto_4

    :cond_1
    move v1, v0

    .line 437
    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 438
    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_2

    goto :goto_3

    .line 440
    :cond_2
    const-string v3, "portrait"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    .line 441
    new-instance v3, Lru/stalker/anomaly/LiveArt$Portrait;

    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lru/stalker/anomaly/LiveArt$Portrait;-><init>(Landroid/content/Context;)V

    .line 442
    iput v2, v3, Lru/stalker/anomaly/LiveArt$Portrait;->avatar:I

    .line 443
    iget v4, p0, Lru/stalker/anomaly/AvatarForge;->shown:I

    const/4 v5, 0x1

    if-ne v2, v4, :cond_3

    move v4, v5

    goto :goto_2

    :cond_3
    move v4, v0

    :goto_2
    iput-boolean v4, v3, Lru/stalker/anomaly/LiveArt$Portrait;->gold:Z

    .line 444
    invoke-virtual {v3, v5}, Lru/stalker/anomaly/LiveArt$Portrait;->setClickable(Z)V

    .line 445
    new-instance v4, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda19;

    invoke-direct {v4, p0, v2}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda19;-><init>(Lru/stalker/anomaly/AvatarForge;I)V

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/LiveArt$Portrait;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 449
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42800000    # 64.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v5

    invoke-direct {p0, v4}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v4

    invoke-direct {v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40c00000    # 6.0f

    .line 450
    invoke-direct {p0, v4}, Lru/stalker/anomaly/AvatarForge;->px(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 451
    iget-object v4, p0, Lru/stalker/anomaly/AvatarForge;->mine:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_3
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_4
    return-void

    .line 434
    :cond_5
    :goto_4
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->mine:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41400000    # 12.0f

    const v2, -0x58637a

    const-string v3, "\u041f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u043e \u2014 \u043d\u0430\u0440\u0438\u0441\u0443\u0439 \u043f\u0435\u0440\u0432\u043e\u0433\u043e"

    invoke-direct {p0, v3, v1, v2, v0}, Lru/stalker/anomaly/AvatarForge;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private generate()V
    .locals 6

    .line 456
    iget-boolean v0, p0, Lru/stalker/anomaly/AvatarForge;->busy:Z

    if-eqz v0, :cond_0

    return-void

    .line 457
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->desc:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\\s+"

    const-string v2, " "

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 458
    iget-object v1, p0, Lru/stalker/anomaly/AvatarForge;->photo:Ljava/lang/String;

    const/4 v2, 0x0

    if-nez v1, :cond_2

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v3, 0x3

    if-ge v1, v3, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->picker:Ljava/util/function/Consumer;

    if-eqz v0, :cond_1

    const-string v0, "\u041f\u0440\u0438\u043b\u043e\u0436\u0438 \u0444\u043e\u0442\u043e \u0438\u043b\u0438 \u043e\u043f\u0438\u0448\u0438 \u0441\u0432\u043e\u0435\u0433\u043e \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"

    goto :goto_0

    :cond_1
    const-string v0, "\u041e\u043f\u0438\u0448\u0438 \u0441\u0432\u043e\u0435\u0433\u043e \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u2014 \u0445\u043e\u0442\u044f \u0431\u044b \u043f\u0430\u0440\u0443 \u0441\u043b\u043e\u0432"

    :goto_0
    invoke-direct {p0, v0, v2}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->desc:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    .line 459
    :cond_2
    iget-object v1, p0, Lru/stalker/anomaly/AvatarForge;->photo:Ljava/lang/String;

    .line 460
    iget v3, p0, Lru/stalker/anomaly/AvatarForge;->topMine:I

    .line 461
    invoke-direct {p0}, Lru/stalker/anomaly/AvatarForge;->hideKeyboard()V

    const/4 v4, 0x1

    .line 462
    iput-boolean v4, p0, Lru/stalker/anomaly/AvatarForge;->busy:Z

    .line 463
    iget-object v5, p0, Lru/stalker/anomaly/AvatarForge;->draw:Lru/stalker/anomaly/LiveArt$Plate;

    invoke-virtual {v5, v2}, Lru/stalker/anomaly/LiveArt$Plate;->setEnabled(Z)V

    .line 464
    iget-object v2, p0, Lru/stalker/anomaly/AvatarForge;->draw:Lru/stalker/anomaly/LiveArt$Plate;

    const v5, 0x3f19999a    # 0.6f

    invoke-virtual {v2, v5}, Lru/stalker/anomaly/LiveArt$Plate;->setAlpha(F)V

    .line 465
    iget-object v2, p0, Lru/stalker/anomaly/AvatarForge;->wear:Lru/stalker/anomaly/LiveArt$Plate;

    const/16 v5, 0x8

    invoke-virtual {v2, v5}, Lru/stalker/anomaly/LiveArt$Plate;->setVisibility(I)V

    .line 466
    iget-object v2, p0, Lru/stalker/anomaly/AvatarForge;->easel:Lru/stalker/anomaly/AvatarForge$Easel;

    invoke-virtual {v2}, Lru/stalker/anomaly/AvatarForge$Easel;->start()V

    if-eqz v1, :cond_3

    .line 467
    const-string v2, "\u041d\u0435\u0439\u0440\u043e\u0441\u0435\u0442\u044c \u0440\u0438\u0441\u0443\u0435\u0442 \u0442\u0435\u0431\u044f \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u043c\u2026 \u043e\u0431\u044b\u0447\u043d\u043e \u043e\u043a\u043e\u043b\u043e \u043c\u0438\u043d\u0443\u0442\u044b"

    goto :goto_1

    :cond_3
    const-string v2, "\u041d\u0435\u0439\u0440\u043e\u0441\u0435\u0442\u044c \u0440\u0438\u0441\u0443\u0435\u0442\u2026 \u043e\u0431\u044b\u0447\u043d\u043e 15\u201340 \u0441\u0435\u043a\u0443\u043d\u0434"

    :goto_1
    invoke-direct {p0, v2, v4}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    .line 468
    new-instance v2, Ljava/lang/Thread;

    new-instance v4, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda16;

    invoke-direct {v4, p0, v0, v1, v3}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda16;-><init>(Lru/stalker/anomaly/AvatarForge;Ljava/lang/String;Ljava/lang/String;I)V

    invoke-direct {v2, v4}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 503
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private hideKeyboard()V
    .locals 3

    .line 538
    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v0, :cond_0

    .line 539
    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 540
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->desc:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->clearFocus()V

    return-void
.end method

.method private label(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const/16 v0, -0x4cb9

    const/4 v1, 0x1

    const/high16 v2, 0x41200000    # 10.0f

    .line 562
    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/anomaly/AvatarForge;->tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v0, 0x3e4ccccd    # 0.2f

    .line 563
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    return-object p1
.end method

.method private load()V
    .locals 2

    .line 381
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda13;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda13;-><init>(Lru/stalker/anomaly/AvatarForge;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 394
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static open(Landroid/content/Context;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/util/function/Consumer;Lru/stalker/anomaly/AvatarForge$Done;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/String;",
            "Ljava/util/function/Consumer<",
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;>;",
            "Lru/stalker/anomaly/AvatarForge$Done;",
            ")V"
        }
    .end annotation

    .line 75
    new-instance v0, Lru/stalker/anomaly/AvatarForge;

    invoke-direct {v0, p0, p2, p3, p4}, Lru/stalker/anomaly/AvatarForge;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/util/function/Consumer;Lru/stalker/anomaly/AvatarForge$Done;)V

    .line 76
    new-instance p0, Landroid/view/ViewGroup$LayoutParams;

    const/4 p2, -0x1

    invoke-direct {p0, p2, p2}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, p0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p0, 0x0

    .line 77
    invoke-virtual {v0, p0}, Lru/stalker/anomaly/AvatarForge;->setAlpha(F)V

    .line 78
    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 p1, 0xdc

    invoke-virtual {p0, p1, p2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 79
    invoke-direct {v0}, Lru/stalker/anomaly/AvatarForge;->load()V

    return-void
.end method

.method static open(Landroid/content/Context;Landroid/view/ViewGroup;Ljava/lang/String;Lru/stalker/anomaly/AvatarForge$Done;)V
    .locals 1

    const/4 v0, 0x0

    .line 71
    invoke-static {p0, p1, p2, v0, p3}, Lru/stalker/anomaly/AvatarForge;->open(Landroid/content/Context;Landroid/view/ViewGroup;Ljava/lang/String;Ljava/util/function/Consumer;Lru/stalker/anomaly/AvatarForge$Done;)V

    return-void
.end method

.method private pickPhoto()V
    .locals 2

    .line 310
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->picker:Ljava/util/function/Consumer;

    if-eqz v0, :cond_1

    iget-boolean v1, p0, Lru/stalker/anomaly/AvatarForge;->busy:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 311
    :cond_0
    new-instance v1, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda20;-><init>(Lru/stalker/anomaly/AvatarForge;)V

    invoke-interface {v0, v1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private px(F)I
    .locals 1

    .line 576
    iget v0, p0, Lru/stalker/anomaly/AvatarForge;->d:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static readPhoto(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;
    .locals 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 353
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 354
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 355
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 356
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    const/4 v3, 0x0

    :try_start_0
    invoke-static {v2, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    if-eqz v2, :cond_0

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    .line 357
    :cond_0
    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v2, :cond_c

    iget v2, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v2, :cond_1

    goto/16 :goto_6

    :cond_1
    move v2, v1

    .line 359
    :goto_0
    iget v4, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    iget v5, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    mul-int/lit8 v5, v2, 0x2

    div-int/2addr v4, v5

    if-lt v4, p2, :cond_2

    move v2, v5

    goto :goto_0

    .line 360
    :cond_2
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 361
    iput v2, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 363
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object v2

    :try_start_1
    invoke-static {v2, v3, v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    if-eqz v2, :cond_3

    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    :cond_3
    if-nez v4, :cond_4

    return-object v3

    :cond_4
    const/4 v2, 0x0

    .line 366
    :try_start_2
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 367
    :try_start_3
    new-instance p1, Landroid/media/ExifInterface;

    invoke-direct {p1, p0}, Landroid/media/ExifInterface;-><init>(Ljava/io/InputStream;)V

    const-string v0, "Orientation"

    invoke-virtual {p1, v0, v1}, Landroid/media/ExifInterface;->getAttributeInt(Ljava/lang/String;I)I

    move-result p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    const/4 v0, 0x6

    if-ne p1, v0, :cond_5

    const/16 p1, 0x5a

    :goto_1
    move v2, p1

    goto :goto_2

    :cond_5
    const/4 v0, 0x3

    if-ne p1, v0, :cond_6

    const/16 p1, 0xb4

    goto :goto_1

    :cond_6
    const/16 v0, 0x8

    if-ne p1, v0, :cond_7

    const/16 p1, 0x10e

    goto :goto_1

    :cond_7
    :goto_2
    if-eqz p0, :cond_9

    .line 370
    :try_start_4
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object p1, v0

    if-eqz p0, :cond_8

    .line 366
    :try_start_5
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v0

    move-object p0, v0

    :try_start_6
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_3
    throw p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    :cond_9
    :goto_4
    int-to-float p0, p2

    .line 371
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p0, p1

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    .line 372
    new-instance v9, Landroid/graphics/Matrix;

    invoke-direct {v9}, Landroid/graphics/Matrix;-><init>()V

    .line 373
    invoke-virtual {v9, p0, p0}, Landroid/graphics/Matrix;->postScale(FF)Z

    if-eqz v2, :cond_a

    int-to-float p0, v2

    .line 374
    invoke-virtual {v9, p0}, Landroid/graphics/Matrix;->postRotate(F)Z

    .line 375
    :cond_a
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    const/4 v10, 0x1

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v4 .. v10}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIIILandroid/graphics/Matrix;Z)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :catchall_3
    move-exception v0

    move-object p0, v0

    if-eqz v2, :cond_b

    .line 363
    :try_start_7
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_4

    goto :goto_5

    :catchall_4
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_b
    :goto_5
    throw p0

    :cond_c
    :goto_6
    return-object v3

    :catchall_5
    move-exception v0

    move-object p0, v0

    if-eqz v2, :cond_d

    .line 356
    :try_start_8
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    goto :goto_7

    :catchall_6
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_d
    :goto_7
    throw p0
.end method

.method private recover(I)V
    .locals 4

    .line 401
    const-string v0, "\u0421\u0432\u044f\u0437\u044c \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0430\u0441\u044c. \u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e, \u0443\u0441\u043f\u0435\u043b \u043b\u0438 \u043d\u0430\u0440\u0438\u0441\u043e\u0432\u0430\u0442\u044c\u0441\u044f \u043f\u043e\u0440\u0442\u0440\u0435\u0442\u2026"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    .line 402
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x2bf20

    add-long/2addr v0, v2

    .line 403
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0, v0, v1, p1}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda17;-><init>(Lru/stalker/anomaly/AvatarForge;JI)V

    invoke-direct {v2, v3}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 427
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private say(Ljava/lang/String;Z)V
    .locals 1

    .line 533
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->status:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 534
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->status:Landroid/widget/TextView;

    if-eqz p2, :cond_0

    const/16 p2, -0x4cb9

    goto :goto_0

    :cond_0
    const p2, -0xa5b8

    :goto_0
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private setPhoto(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 340
    iput-object p1, p0, Lru/stalker/anomaly/AvatarForge;->photo:Ljava/lang/String;

    .line 341
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->photoView:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p2, :cond_1

    .line 342
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    goto :goto_0

    :cond_1
    const p2, 0x1080037

    .line 343
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 344
    :goto_0
    iget-object p2, p0, Lru/stalker/anomaly/AvatarForge;->photoBtn:Lru/stalker/anomaly/LiveArt$Plate;

    if-eqz p1, :cond_2

    const-string v0, "\u0414\u0420\u0423\u0413\u041e\u0415 \u0424\u041e\u0422\u041e"

    goto :goto_1

    :cond_2
    const-string v0, "\u0412\u042b\u0411\u0420\u0410\u0422\u042c \u0424\u041e\u0422\u041e"

    :goto_1
    iput-object v0, p2, Lru/stalker/anomaly/LiveArt$Plate;->label:Ljava/lang/String;

    .line 345
    iget-object p2, p0, Lru/stalker/anomaly/AvatarForge;->photoBtn:Lru/stalker/anomaly/LiveArt$Plate;

    invoke-virtual {p2}, Lru/stalker/anomaly/LiveArt$Plate;->invalidate()V

    .line 346
    iget-object p2, p0, Lru/stalker/anomaly/AvatarForge;->photoClear:Landroid/view/View;

    if-eqz p1, :cond_3

    const/4 v0, 0x0

    goto :goto_2

    :cond_3
    const/16 v0, 0x8

    :goto_2
    invoke-virtual {p2, v0}, Landroid/view/View;->setVisibility(I)V

    .line 347
    iget-object p2, p0, Lru/stalker/anomaly/AvatarForge;->photoNote:Landroid/widget/TextView;

    if-eqz p1, :cond_4

    const-string v0, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440 \u0431\u0443\u0434\u0435\u0442 \u0441 \u0442\u0432\u043e\u0438\u043c \u043b\u0438\u0446\u043e\u043c. \u0424\u043e\u0442\u043e \u043d\u0438\u043a\u0443\u0434\u0430 \u043d\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u0435\u0442\u0441\u044f"

    goto :goto_3

    :cond_4
    const-string v0, "\u041d\u0435\u0439\u0440\u043e\u0441\u0435\u0442\u044c \u043d\u0430\u0440\u0438\u0441\u0443\u0435\u0442 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0441 \u0442\u0432\u043e\u0438\u043c \u043b\u0438\u0446\u043e\u043c. \u0424\u043e\u0442\u043e \u043d\u0438\u043a\u0443\u0434\u0430 \u043d\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u044f\u0435\u0442\u0441\u044f"

    :goto_3
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 348
    iget-object p2, p0, Lru/stalker/anomaly/AvatarForge;->descLabel:Landroid/widget/TextView;

    if-eqz p1, :cond_5

    const-string p1, "\u0427\u0422\u041e \u0414\u041e\u0411\u0410\u0412\u0418\u0422\u042c (\u041d\u0415\u041e\u0411\u042f\u0417\u0410\u0422\u0415\u041b\u042c\u041d\u041e)"

    goto :goto_4

    :cond_5
    const-string p1, "\u041e\u041f\u0418\u0428\u0418 \u0421\u0412\u041e\u0415\u0413\u041e \u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410"

    :goto_4
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private show(ILjava/lang/String;)V
    .locals 1

    .line 525
    iput p1, p0, Lru/stalker/anomaly/AvatarForge;->shown:I

    .line 526
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->easel:Lru/stalker/anomaly/AvatarForge$Easel;

    iput p1, v0, Lru/stalker/anomaly/AvatarForge$Easel;->portrait:I

    .line 527
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->easel:Lru/stalker/anomaly/AvatarForge$Easel;

    invoke-virtual {p1}, Lru/stalker/anomaly/AvatarForge$Easel;->invalidate()V

    .line 528
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->wear:Lru/stalker/anomaly/LiveArt$Plate;

    if-eqz p2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    const/16 v0, 0x8

    :goto_0
    invoke-virtual {p1, v0}, Lru/stalker/anomaly/LiveArt$Plate;->setVisibility(I)V

    if-eqz p2, :cond_1

    const/4 p1, 0x1

    .line 529
    invoke-direct {p0, p2, p1}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    :cond_1
    return-void
.end method

.method private tv(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 568
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 569
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    .line 570
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 571
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 572
    sget-object p1, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/anomaly/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    return-object v0
.end method

.method private use(I)V
    .locals 2

    if-gtz p1, :cond_0

    return-void

    .line 508
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->wear:Lru/stalker/anomaly/LiveArt$Plate;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/LiveArt$Plate;->setEnabled(Z)V

    .line 509
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/AvatarForge;I)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 521
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method close()V
    .locals 3

    .line 544
    invoke-direct {p0}, Lru/stalker/anomaly/AvatarForge;->hideKeyboard()V

    .line 545
    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda15;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda15;-><init>(Lru/stalker/anomaly/AvatarForge;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 548
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 2

    .line 552
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1

    .line 553
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    iget-boolean p1, p0, Lru/stalker/anomaly/AvatarForge;->busy:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->close()V

    :cond_0
    return v0

    .line 556
    :cond_1
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method

.method synthetic lambda$close$20$ru-stalker-anomaly-AvatarForge()V
    .locals 1

    .line 546
    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 547
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$fillMine$15$ru-stalker-anomaly-AvatarForge(ILandroid/view/View;)V
    .locals 4

    .line 445
    const-string p2, "\u0422\u0432\u043e\u0439 \u0430\u0432\u0430\u0442\u0430\u0440"

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/AvatarForge;->show(ILjava/lang/String;)V

    const/4 p2, 0x0

    move v0, p2

    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/AvatarForge;->mine:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 446
    iget-object v1, p0, Lru/stalker/anomaly/AvatarForge;->mine:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 447
    instance-of v2, v1, Lru/stalker/anomaly/LiveArt$Portrait;

    if-eqz v2, :cond_1

    move-object v2, v1

    check-cast v2, Lru/stalker/anomaly/LiveArt$Portrait;

    iget v3, v2, Lru/stalker/anomaly/LiveArt$Portrait;->avatar:I

    if-ne v3, p1, :cond_0

    const/4 v3, 0x1

    goto :goto_1

    :cond_0
    move v3, p2

    :goto_1
    iput-boolean v3, v2, Lru/stalker/anomaly/LiveArt$Portrait;->gold:Z

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method synthetic lambda$generate$16$ru-stalker-anomaly-AvatarForge(Ljava/lang/String;III)V
    .locals 4

    .line 0
    const/4 v0, 0x0

    .line 490
    iput-boolean v0, p0, Lru/stalker/anomaly/AvatarForge;->busy:Z

    .line 491
    iget-object v1, p0, Lru/stalker/anomaly/AvatarForge;->draw:Lru/stalker/anomaly/LiveArt$Plate;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/LiveArt$Plate;->setEnabled(Z)V

    .line 492
    iget-object v1, p0, Lru/stalker/anomaly/AvatarForge;->draw:Lru/stalker/anomaly/LiveArt$Plate;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/LiveArt$Plate;->setAlpha(F)V

    .line 493
    iget-object v1, p0, Lru/stalker/anomaly/AvatarForge;->easel:Lru/stalker/anomaly/AvatarForge$Easel;

    invoke-virtual {v1}, Lru/stalker/anomaly/AvatarForge$Easel;->stop()V

    if-eqz p1, :cond_0

    .line 494
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-direct {p0, p2}, Lru/stalker/anomaly/AvatarForge;->recover(I)V

    return-void

    :cond_0
    if-eqz p1, :cond_1

    .line 495
    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    return-void

    :cond_1
    const/4 p1, 0x0

    .line 496
    invoke-direct {p0, p3, p1}, Lru/stalker/anomaly/AvatarForge;->show(ILjava/lang/String;)V

    .line 497
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->wear:Lru/stalker/anomaly/LiveArt$Plate;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Lru/stalker/anomaly/LiveArt$Plate;->setVisibility(I)V

    if-ltz p4, :cond_2

    int-to-long p1, p4

    .line 498
    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, " \u00b7 \u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c "

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const-string p1, ""

    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p4, "\u0413\u043e\u0442\u043e\u0432\u043e \u2014 \u0443\u0436\u0435 \u043d\u0430 \u0442\u0435\u0431\u0435"

    invoke-direct {p2, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1, v2}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    .line 499
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->easel:Lru/stalker/anomaly/AvatarForge$Easel;

    invoke-virtual {p1}, Lru/stalker/anomaly/AvatarForge$Easel;->reveal()V

    .line 500
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->done:Lru/stalker/anomaly/AvatarForge$Done;

    if-eqz p1, :cond_3

    invoke-interface {p1, p3}, Lru/stalker/anomaly/AvatarForge$Done;->wear(I)V

    .line 501
    :cond_3
    invoke-direct {p0}, Lru/stalker/anomaly/AvatarForge;->load()V

    return-void
.end method

.method synthetic lambda$generate$17$ru-stalker-anomaly-AvatarForge(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 9

    .line 0
    const/4 v0, 0x0

    .line 471
    :try_start_0
    const-string v1, "prompt"

    const-string v3, "style"

    iget-object v4, p0, Lru/stalker/anomaly/AvatarForge;->style:Ljava/lang/String;

    const-string v5, "wear"

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    move-object v2, p1

    filled-new-array/range {v1 .. v6}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p2, :cond_0

    .line 472
    const-string v1, "photo"

    invoke-virtual {p1, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 473
    :cond_0
    const-string p2, "avatar"

    const v1, 0x30d40

    invoke-static {p2, p1, v1}, Lru/stalker/anomaly/SocialApi;->postSlow(Ljava/lang/String;Lorg/json/JSONObject;I)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-object p1, v0

    :goto_0
    const/4 p2, -0x1

    if-eqz p1, :cond_1

    .line 477
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 478
    iget-object v1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    .line 479
    iget-object v2, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "portrait"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    .line 480
    iget-object p1, p1, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v3, "balance"

    invoke-virtual {p1, v3, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p2

    .line 481
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v3, "avatar/"

    invoke-direct {p1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->bytes(Ljava/lang/String;)[B

    move-result-object p1

    if-eqz p1, :cond_3

    .line 482
    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v1, p1}, Lru/stalker/anomaly/SocialArt;->putCustom(Landroid/content/Context;I[B)V

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    if-nez p1, :cond_2

    .line 485
    const-string v0, ""

    goto :goto_1

    .line 486
    :cond_2
    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

    move-result-object v0

    :cond_3
    :goto_1
    move v8, p2

    move-object v5, v0

    move v7, v2

    .line 489
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->h:Landroid/os/Handler;

    new-instance v3, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;

    move-object v4, p0

    move v6, p3

    invoke-direct/range {v3 .. v8}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/AvatarForge;Ljava/lang/String;III)V

    invoke-virtual {p1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$load$11$ru-stalker-anomaly-AvatarForge(Lorg/json/JSONObject;)V
    .locals 2

    .line 0
    if-nez p1, :cond_0

    return-void

    .line 390
    :cond_0
    const-string v0, "price"

    iget v1, p0, Lru/stalker/anomaly/AvatarForge;->price:I

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/AvatarForge;->price:I

    .line 391
    iget-object v1, p0, Lru/stalker/anomaly/AvatarForge;->draw:Lru/stalker/anomaly/LiveArt$Plate;

    invoke-virtual {v1, v0}, Lru/stalker/anomaly/LiveArt$Plate;->price(I)Lru/stalker/anomaly/LiveArt$Plate;

    .line 392
    const-string v0, "list"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/anomaly/AvatarForge;->fillMine(Lorg/json/JSONArray;)V

    return-void
.end method

.method synthetic lambda$load$12$ru-stalker-anomaly-AvatarForge()V
    .locals 4

    .line 0
    const-string v0, "avatar?me="

    const/4 v1, 0x0

    .line 384
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 385
    invoke-virtual {v0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 388
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->h:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/AvatarForge;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-AvatarForge(Landroid/view/View;)V
    .locals 0

    .line 109
    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->close()V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-anomaly-AvatarForge(Landroid/view/View;)V
    .locals 0

    .line 133
    iget p1, p0, Lru/stalker/anomaly/AvatarForge;->shown:I

    invoke-direct {p0, p1}, Lru/stalker/anomaly/AvatarForge;->use(I)V

    return-void
.end method

.method synthetic lambda$new$2$ru-stalker-anomaly-AvatarForge(Landroid/view/View;)V
    .locals 0

    .line 167
    invoke-direct {p0}, Lru/stalker/anomaly/AvatarForge;->pickPhoto()V

    return-void
.end method

.method synthetic lambda$new$3$ru-stalker-anomaly-AvatarForge(Landroid/view/View;)V
    .locals 0

    .line 176
    invoke-direct {p0}, Lru/stalker/anomaly/AvatarForge;->pickPhoto()V

    return-void
.end method

.method synthetic lambda$new$4$ru-stalker-anomaly-AvatarForge(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 182
    invoke-direct {p0, p1, p1}, Lru/stalker/anomaly/AvatarForge;->setPhoto(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method

.method synthetic lambda$new$5$ru-stalker-anomaly-AvatarForge(Lru/stalker/anomaly/AvatarForge$StyleChip;Landroid/view/View;)V
    .locals 2

    .line 206
    sget-object p2, Lru/stalker/anomaly/AvatarForge;->STYLES:[Ljava/lang/String;

    iget p1, p1, Lru/stalker/anomaly/AvatarForge$StyleChip;->i:I

    aget-object p1, p2, p1

    iput-object p1, p0, Lru/stalker/anomaly/AvatarForge;->style:Ljava/lang/String;

    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->chips:[Lru/stalker/anomaly/AvatarForge$StyleChip;

    array-length p2, p1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p2, :cond_0

    aget-object v1, p1, v0

    invoke-virtual {v1}, Lru/stalker/anomaly/AvatarForge$StyleChip;->invalidate()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->easel:Lru/stalker/anomaly/AvatarForge$Easel;

    invoke-virtual {p1}, Lru/stalker/anomaly/AvatarForge$Easel;->invalidate()V

    return-void
.end method

.method synthetic lambda$new$6$ru-stalker-anomaly-AvatarForge(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 266
    iget-object p2, p0, Lru/stalker/anomaly/AvatarForge;->desc:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    .line 267
    invoke-virtual {p2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 268
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 269
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/16 v0, 0xf0

    if-gt p2, v0, :cond_2

    iget-object p2, p0, Lru/stalker/anomaly/AvatarForge;->desc:Landroid/widget/EditText;

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    iget-object p2, p0, Lru/stalker/anomaly/AvatarForge;->desc:Landroid/widget/EditText;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setSelection(I)V

    :cond_2
    :goto_1
    return-void
.end method

.method synthetic lambda$new$7$ru-stalker-anomaly-AvatarForge(Landroid/view/View;)V
    .locals 0

    .line 301
    invoke-direct {p0}, Lru/stalker/anomaly/AvatarForge;->generate()V

    return-void
.end method

.method synthetic lambda$pickPhoto$10$ru-stalker-anomaly-AvatarForge(Landroid/net/Uri;)V
    .locals 3

    .line 0
    if-nez p1, :cond_0

    return-void

    .line 313
    :cond_0
    const-string v0, "\u0413\u043e\u0442\u043e\u0432\u043b\u044e \u0444\u043e\u0442\u043e\u2026"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    .line 314
    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 315
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/AvatarForge;Landroid/content/Context;Landroid/net/Uri;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 335
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$pickPhoto$8$ru-stalker-anomaly-AvatarForge(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    if-nez p1, :cond_0

    .line 331
    const-string p1, "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c \u043e\u0442\u043a\u0440\u044b\u0442\u044c \u0444\u043e\u0442\u043e \u2014 \u0432\u044b\u0431\u0435\u0440\u0438 \u0434\u0440\u0443\u0433\u043e\u0435"

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    return-void

    .line 332
    :cond_0
    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/AvatarForge;->setPhoto(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    .line 333
    const-string p1, "\u0424\u043e\u0442\u043e \u0433\u043e\u0442\u043e\u0432\u043e \u2014 \u0436\u043c\u0438 \u00ab\u041d\u0430\u0440\u0438\u0441\u043e\u0432\u0430\u0442\u044c\u00bb. \u041c\u043e\u0436\u043d\u043e \u0434\u043e\u043f\u0438\u0441\u0430\u0442\u044c \u043f\u043e\u0436\u0435\u043b\u0430\u043d\u0438\u044f"

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$pickPhoto$9$ru-stalker-anomaly-AvatarForge(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 5

    .line 0
    const/16 v0, 0x400

    const/4 v1, 0x0

    .line 319
    :try_start_0
    invoke-static {p1, p2, v0}, Lru/stalker/anomaly/AvatarForge;->readPhoto(Landroid/content/Context;Landroid/net/Uri;I)Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 321
    new-instance p2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 322
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v2, 0x56

    invoke-virtual {p1, v0, v2, p2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 323
    invoke-virtual {p2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p2

    const/4 v0, 0x2

    invoke-static {p2, v0}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 324
    :try_start_1
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 325
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    sub-int/2addr v3, v2

    div-int/2addr v3, v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    sub-int/2addr v4, v2

    div-int/2addr v4, v0

    invoke-static {p1, v3, v4, v2, v2}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 v0, 0x1

    const/16 v2, 0xa0

    invoke-static {p1, v2, v2, v0}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_0

    :cond_0
    move-object p1, v1

    goto :goto_1

    :catchall_0
    move-object p2, v1

    :catchall_1
    move-object p1, v1

    :goto_0
    move-object v1, p2

    .line 330
    :goto_1
    iget-object p2, p0, Lru/stalker/anomaly/AvatarForge;->h:Landroid/os/Handler;

    new-instance v0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0, v1, p1}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/AvatarForge;Ljava/lang/String;Landroid/graphics/Bitmap;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$recover$13$ru-stalker-anomaly-AvatarForge(I)V
    .locals 2

    .line 0
    if-nez p1, :cond_0

    .line 420
    const-string p1, "\u041f\u043e\u0440\u0442\u0440\u0435\u0442 \u043d\u0435 \u043f\u0440\u0438\u0448\u0451\u043b. \u0415\u0441\u043b\u0438 \u0436\u0435\u0442\u043e\u043d\u044b \u0441\u043f\u0438\u0441\u0430\u043b\u0438\u0441\u044c, \u0430 \u0430\u0432\u0430\u0442\u0430\u0440\u0430 \u043d\u0435\u0442 \u2014 \u043e\u043d\u0438 \u0432\u0435\u0440\u043d\u0443\u0442\u0441\u044f \u0441\u0430\u043c\u0438"

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 421
    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/AvatarForge;->show(ILjava/lang/String;)V

    .line 422
    const-string v0, "\u0413\u043e\u0442\u043e\u0432\u043e \u2014 \u0443\u0436\u0435 \u043d\u0430 \u0442\u0435\u0431\u0435"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    .line 423
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->easel:Lru/stalker/anomaly/AvatarForge$Easel;

    invoke-virtual {v0}, Lru/stalker/anomaly/AvatarForge$Easel;->reveal()V

    .line 424
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->done:Lru/stalker/anomaly/AvatarForge$Done;

    if-eqz v0, :cond_1

    invoke-interface {v0, p1}, Lru/stalker/anomaly/AvatarForge$Done;->wear(I)V

    .line 425
    :cond_1
    invoke-direct {p0}, Lru/stalker/anomaly/AvatarForge;->load()V

    return-void
.end method

.method synthetic lambda$recover$14$ru-stalker-anomaly-AvatarForge(JI)V
    .locals 7

    .line 404
    const-string v0, "id"

    const/4 v1, 0x0

    move v2, v1

    :cond_0
    :goto_0
    if-nez v2, :cond_4

    .line 405
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    cmp-long v3, v3, p1

    if-gez v3, :cond_4

    .line 407
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "avatar?me="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_1

    .line 408
    invoke-virtual {v3}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v5

    if-eqz v5, :cond_1

    iget-object v3, v3, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v5, "list"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    goto :goto_1

    :cond_1
    move-object v3, v4

    :goto_1
    if-eqz v3, :cond_2

    .line 409
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-lez v5, :cond_2

    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    :cond_2
    if-eqz v4, :cond_3

    .line 410
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    if-le v3, p3, :cond_3

    .line 411
    const-string v3, "portrait"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    .line 412
    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "avatar/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/SocialApi;->bytes(Ljava/lang/String;)[B

    move-result-object v3

    if-eqz v3, :cond_3

    .line 413
    invoke-virtual {p0}, Lru/stalker/anomaly/AvatarForge;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v4, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v5, v4, v3}, Lru/stalker/anomaly/SocialArt;->putCustom(Landroid/content/Context;I[B)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_3
    if-nez v2, :cond_0

    const-wide/16 v3, 0x2710

    .line 416
    invoke-static {v3, v4}, Landroid/os/SystemClock;->sleep(J)V

    goto/16 :goto_0

    .line 419
    :cond_4
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->h:Landroid/os/Handler;

    new-instance p2, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda18;

    invoke-direct {p2, p0, v2}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda18;-><init>(Lru/stalker/anomaly/AvatarForge;I)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$use$18$ru-stalker-anomaly-AvatarForge(Lru/stalker/anomaly/ShopApi$Reply;I)V
    .locals 2

    .line 514
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge;->wear:Lru/stalker/anomaly/LiveArt$Plate;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/LiveArt$Plate;->setEnabled(Z)V

    if-eqz p1, :cond_1

    .line 515
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 516
    const-string p1, "\u041d\u0430\u0434\u0435\u0442"

    invoke-direct {p0, p1, v1}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    .line 517
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->wear:Lru/stalker/anomaly/LiveArt$Plate;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lru/stalker/anomaly/LiveArt$Plate;->setVisibility(I)V

    .line 518
    iget-object p1, p0, Lru/stalker/anomaly/AvatarForge;->done:Lru/stalker/anomaly/AvatarForge$Done;

    if-eqz p1, :cond_0

    invoke-interface {p1, p2}, Lru/stalker/anomaly/AvatarForge$Done;->wear(I)V

    :cond_0
    return-void

    :cond_1
    if-nez p1, :cond_2

    .line 519
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_0

    :cond_2
    invoke-static {p1}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/AvatarForge;->say(Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$use$19$ru-stalker-anomaly-AvatarForge(I)V
    .locals 3

    .line 511
    :try_start_0
    const-string v0, "avatar"

    const-string v1, "use"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    .line 513
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/AvatarForge;->h:Landroid/os/Handler;

    new-instance v2, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda14;-><init>(Lru/stalker/anomaly/AvatarForge;Lru/stalker/anomaly/ShopApi$Reply;I)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
