.class final Lru/stalker/anomaly/TalkOverlay;
.super Landroid/widget/FrameLayout;
.source "TalkOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/TalkOverlay$Listener;,
        Lru/stalker/anomaly/TalkOverlay$AvatarView;,
        Lru/stalker/anomaly/TalkOverlay$PanelBg;,
        Lru/stalker/anomaly/TalkOverlay$Icons;,
        Lru/stalker/anomaly/TalkOverlay$IconView;
    }
.end annotation


# static fields
.field private static final AMBER:I = -0x174dc6

.field private static final COND:Landroid/graphics/Typeface;

.field private static final COND_REG:Landroid/graphics/Typeface;

.field private static final CREAM:I = -0xd1528

.field private static final DIM:I = -0x838b9a

.field private static final GREY:I = -0x4f5768

.field static final PREF:Ljava/lang/String; = "touch_windows_on"


# instance fields
.field private final answers:Landroid/widget/LinearLayout;

.field private final answersScroll:Landroid/widget/ScrollView;

.field private final avatar:Lru/stalker/anomaly/TalkOverlay$AvatarView;

.field private final d:F

.field private final events:Landroid/widget/LinearLayout;

.field private eventsShown:I

.field private final faction:Landroid/widget/TextView;

.field private final h:Landroid/os/Handler;

.field private final history:Landroid/widget/LinearLayout;

.field private final historyScroll:Landroid/widget/ScrollView;

.field private final journal:Landroid/widget/FrameLayout;

.field private final journalBtn:Landroid/widget/TextView;

.field private lastLineKey:Ljava/lang/String;

.field private final leave:Landroid/widget/TextView;

.field private final line:Landroid/widget/TextView;

.field private final lineScroll:Landroid/widget/ScrollView;

.field private final lines:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final listener:Lru/stalker/anomaly/TalkOverlay$Listener;

.field private final name:Landroid/widget/TextView;

.field private ourName:Ljava/lang/String;

.field private final poll:Ljava/lang/Runnable;

.field private final prev:Landroid/widget/TextView;

.field private running:Z

.field private final shade:Landroid/graphics/Paint;

.field private shown:Z

.field private shownQuestions:Ljava/lang/String;

.field private final subtitle:Landroid/widget/LinearLayout;

.field private final topRight:Landroid/widget/LinearLayout;

.field private final trade:Landroid/widget/TextView;

.field private final upgrade:Landroid/widget/TextView;

.field private version:I


# direct methods
.method public static synthetic $r8$lambda$KS60UYJaGtbvkyVsiSlYtzKBvJ8(Lru/stalker/anomaly/TalkOverlay;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/TalkOverlay;->toggleJournal()V

    return-void
.end method

.method public static synthetic $r8$lambda$qUYiaVuiHhzSgEmytCAueC51YqI(Lru/stalker/anomaly/TalkOverlay;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/TalkOverlay;->place()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/anomaly/TalkOverlay;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/TalkOverlay;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Lru/stalker/anomaly/TalkOverlay;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/TalkOverlay;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lru/stalker/anomaly/TalkOverlay;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/TalkOverlay;->shown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetversion(Lru/stalker/anomaly/TalkOverlay;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/TalkOverlay;->version:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mapply(Lru/stalker/anomaly/TalkOverlay;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/TalkOverlay;->apply(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdp(Lru/stalker/anomaly/TalkOverlay;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetCOND()Landroid/graphics/Typeface;
    .locals 1

    sget-object v0, Lru/stalker/anomaly/TalkOverlay;->COND:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smcrop([Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 0

    invoke-static {p0, p1}, Lru/stalker/anomaly/TalkOverlay;->crop([Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 52
    sget-object v0, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/anomaly/TalkOverlay;->COND:Landroid/graphics/Typeface;

    sget-object v0, Lru/stalker/anomaly/CsHome;->COND_REG:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/anomaly/TalkOverlay;->COND_REG:Landroid/graphics/Typeface;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/TalkOverlay$Listener;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 81
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 54
    new-instance v2, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->h:Landroid/os/Handler;

    const/4 v2, -0x1

    .line 57
    iput v2, v0, Lru/stalker/anomaly/TalkOverlay;->version:I

    .line 77
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->lines:Ljava/util/List;

    .line 78
    const-string v3, ""

    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->ourName:Ljava/lang/String;

    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->shownQuestions:Ljava/lang/String;

    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->lastLineKey:Ljava/lang/String;

    .line 231
    new-instance v3, Lru/stalker/anomaly/TalkOverlay$3;

    invoke-direct {v3, v0}, Lru/stalker/anomaly/TalkOverlay$3;-><init>(Lru/stalker/anomaly/TalkOverlay;)V

    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->poll:Ljava/lang/Runnable;

    .line 506
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->shade:Landroid/graphics/Paint;

    move-object/from16 v3, p2

    .line 82
    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->listener:Lru/stalker/anomaly/TalkOverlay$Listener;

    .line 83
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iput v3, v0, Lru/stalker/anomaly/TalkOverlay;->d:F

    const/16 v3, 0x8

    .line 84
    invoke-virtual {v0, v3}, Lru/stalker/anomaly/TalkOverlay;->setVisibility(I)V

    const/4 v4, 0x0

    .line 85
    invoke-virtual {v0, v4}, Lru/stalker/anomaly/TalkOverlay;->setWillNotDraw(Z)V

    const/4 v5, 0x1

    .line 86
    invoke-virtual {v0, v5}, Lru/stalker/anomaly/TalkOverlay;->setClickable(Z)V

    .line 88
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, v0, Lru/stalker/anomaly/TalkOverlay;->subtitle:Landroid/widget/LinearLayout;

    .line 89
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 90
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 91
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x50

    .line 92
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 93
    new-instance v8, Lru/stalker/anomaly/TalkOverlay$AvatarView;

    invoke-direct {v8, v0, v1}, Lru/stalker/anomaly/TalkOverlay$AvatarView;-><init>(Lru/stalker/anomaly/TalkOverlay;Landroid/content/Context;)V

    iput-object v8, v0, Lru/stalker/anomaly/TalkOverlay;->avatar:Lru/stalker/anomaly/TalkOverlay$AvatarView;

    .line 94
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42a00000    # 80.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v10

    const/high16 v11, 0x42640000    # 57.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v11

    invoke-direct {v9, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 95
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 96
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v9, 0x41200000    # 10.0f

    .line 97
    invoke-direct {v0, v9}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v11

    invoke-virtual {v8, v9, v4, v4, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 98
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    invoke-direct {v9, v4, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 100
    sget-object v7, Lru/stalker/anomaly/TalkOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v9, 0x41300000    # 11.0f

    const v12, -0x4f5768

    invoke-direct {v0, v1, v9, v12, v7}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v9

    iput-object v9, v0, Lru/stalker/anomaly/TalkOverlay;->prev:Landroid/widget/TextView;

    const/4 v12, 0x2

    .line 101
    invoke-virtual {v9, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 102
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 103
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 104
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 105
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    .line 106
    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v14, 0x40000000    # 2.0f

    .line 107
    invoke-direct {v0, v14}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v15

    invoke-virtual {v9, v4, v15, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 108
    sget-object v15, Lru/stalker/anomaly/TalkOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v3, 0x41800000    # 16.0f

    const v13, -0x174dc6

    invoke-direct {v0, v1, v3, v13, v15}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->name:Landroid/widget/TextView;

    const/high16 v13, 0x41000000    # 8.0f

    .line 109
    invoke-direct {v0, v13}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    invoke-virtual {v3, v4, v4, v5, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v5, 0x40800000    # 4.0f

    .line 110
    invoke-direct {v0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v0, v10}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v13

    int-to-float v13, v13

    const/high16 v2, -0x34000000    # -3.3554432E7f

    const/4 v11, 0x0

    invoke-virtual {v3, v5, v11, v13, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 111
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v2, 0x41100000    # 9.0f

    const v3, -0xd1528

    .line 112
    invoke-direct {v0, v1, v2, v3, v15}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->faction:Landroid/widget/TextView;

    const v5, 0x3da3d70a    # 0.08f

    .line 113
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v5, 0x40e00000    # 7.0f

    .line 114
    invoke-direct {v0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v13

    const/high16 v15, 0x40400000    # 3.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    invoke-direct {v0, v15}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v12

    invoke-virtual {v2, v13, v4, v5, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 115
    invoke-direct {v0, v10}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v12

    const/high16 v13, -0x50000000

    const v15, -0x77174dc6

    invoke-direct {v0, v13, v15, v4, v12}, Lru/stalker/anomaly/TalkOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 116
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v2, 0x41700000    # 15.0f

    .line 118
    invoke-direct {v0, v1, v2, v3, v7}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->line:Landroid/widget/TextView;

    .line 119
    invoke-direct {v0, v14}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v3, 0x40a00000    # 5.0f

    .line 120
    invoke-direct {v0, v3}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-direct {v0, v10}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v7, -0x12000000

    invoke-virtual {v2, v3, v11, v4, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 121
    new-instance v3, Lru/stalker/anomaly/TalkOverlay$1;

    invoke-direct {v3, v0, v1}, Lru/stalker/anomaly/TalkOverlay$1;-><init>(Lru/stalker/anomaly/TalkOverlay;Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->lineScroll:Landroid/widget/ScrollView;

    const/4 v4, 0x2

    .line 128
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    const/4 v4, 0x0

    .line 129
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 130
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 131
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    const/4 v8, -0x2

    invoke-direct {v2, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 132
    invoke-direct {v0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    iput v5, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 133
    invoke-virtual {v6, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 134
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const v3, 0x800053

    invoke-direct {v2, v4, v8, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v6, v2}, Lru/stalker/anomaly/TalkOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 136
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->answers:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    .line 137
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 138
    new-instance v3, Lru/stalker/anomaly/TalkOverlay$2;

    invoke-direct {v3, v0, v1}, Lru/stalker/anomaly/TalkOverlay$2;-><init>(Lru/stalker/anomaly/TalkOverlay;Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->answersScroll:Landroid/widget/ScrollView;

    const/4 v5, 0x2

    .line 145
    invoke-virtual {v3, v5}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 146
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 147
    invoke-virtual {v3, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 148
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const v5, 0x800055

    const/4 v8, -0x2

    invoke-direct {v2, v4, v8, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v3, v2}, Lru/stalker/anomaly/TalkOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->topRight:Landroid/widget/LinearLayout;

    .line 151
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 152
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 153
    new-instance v3, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda9;

    invoke-direct {v3, v0}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/TalkOverlay;)V

    const-string v5, "\u0422\u041e\u0420\u0413\u041e\u0412\u041b\u042f"

    const/4 v6, 0x1

    invoke-direct {v0, v1, v5, v6, v3}, Lru/stalker/anomaly/TalkOverlay;->actionButton(Landroid/content/Context;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->trade:Landroid/widget/TextView;

    .line 154
    new-instance v5, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda10;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/TalkOverlay;)V

    const-string v6, "\u0423\u041b\u0423\u0427\u0428\u0415\u041d\u0418\u0415"

    invoke-direct {v0, v1, v6, v4, v5}, Lru/stalker/anomaly/TalkOverlay;->actionButton(Landroid/content/Context;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/TalkOverlay;->upgrade:Landroid/widget/TextView;

    .line 155
    new-instance v4, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda11;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda11;-><init>(Lru/stalker/anomaly/TalkOverlay;)V

    const-string v6, "\u2715"

    const/4 v7, 0x2

    invoke-direct {v0, v1, v6, v7, v4}, Lru/stalker/anomaly/TalkOverlay;->actionButton(Landroid/content/Context;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/TalkOverlay;->leave:Landroid/widget/TextView;

    .line 156
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x43080000    # 136.0f

    invoke-direct {v0, v7}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v8

    const/high16 v9, 0x42100000    # 36.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v10

    invoke-direct {v6, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 157
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v6

    invoke-direct {v0, v9}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v7

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 158
    invoke-direct {v0, v6}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 159
    invoke-virtual {v2, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 160
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v9}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    invoke-direct {v0, v9}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v7

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 161
    invoke-direct {v0, v6}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 162
    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 163
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const v4, 0x800035

    const/4 v8, -0x2

    invoke-direct {v3, v8, v8, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Lru/stalker/anomaly/TalkOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->events:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    .line 166
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 167
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 168
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x31

    invoke-direct {v3, v8, v8, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Lru/stalker/anomaly/TalkOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance v2, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda12;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/TalkOverlay;)V

    const-string v3, "\u0416\u0423\u0420\u041d\u0410\u041b"

    const/4 v4, 0x0

    invoke-direct {v0, v1, v3, v4, v2}, Lru/stalker/anomaly/TalkOverlay;->actionButton(Landroid/content/Context;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->journalBtn:Landroid/widget/TextView;

    .line 171
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x42d00000    # 104.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    const/high16 v5, 0x42080000    # 34.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    const v6, 0x800033

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Lru/stalker/anomaly/TalkOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 173
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->journal:Landroid/widget/FrameLayout;

    const/16 v3, 0x8

    .line 174
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 175
    new-instance v3, Lru/stalker/anomaly/TalkOverlay$PanelBg;

    invoke-direct {v3, v1}, Lru/stalker/anomaly/TalkOverlay$PanelBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x1

    .line 176
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 177
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/anomaly/TalkOverlay;->history:Landroid/widget/LinearLayout;

    .line 178
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x40400000    # 3.0f

    .line 179
    invoke-direct {v0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v6

    invoke-direct {v0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v7

    invoke-direct {v0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v8

    invoke-virtual {v4, v6, v7, v5, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 180
    new-instance v5, Landroid/widget/ScrollView;

    invoke-direct {v5, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/anomaly/TalkOverlay;->historyScroll:Landroid/widget/ScrollView;

    const/4 v7, 0x2

    .line 181
    invoke-virtual {v5, v7}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    .line 182
    invoke-virtual {v5, v3}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v1, 0x41c00000    # 24.0f

    .line 183
    invoke-direct {v0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v3

    invoke-virtual {v5, v3}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 184
    invoke-virtual {v5, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 185
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v3, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41d00000    # 26.0f

    .line 186
    invoke-direct {v0, v4}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v6

    invoke-direct {v0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v8

    invoke-direct {v0, v4}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v1

    invoke-virtual {v3, v6, v8, v4, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 187
    invoke-virtual {v2, v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 188
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const v3, 0x800003

    const/4 v4, 0x0

    invoke-direct {v1, v4, v7, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v1}, Lru/stalker/anomaly/TalkOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private act(ILjava/lang/String;)V
    .locals 0

    .line 351
    :try_start_0
    invoke-static {p1, p2}, Lru/stalker/anomaly/GameActivity;->nativeTalkAction(ILjava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 p1, 0x1

    .line 352
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/TalkOverlay;->performHapticFeedback(I)Z

    return-void
.end method

.method private actionButton(Landroid/content/Context;Ljava/lang/String;ILjava/lang/Runnable;)Landroid/widget/TextView;
    .locals 5

    const/4 v0, 0x2

    if-ne p3, v0, :cond_0

    const/high16 v1, 0x41800000    # 16.0f

    goto :goto_0

    :cond_0
    const/high16 v1, 0x41400000    # 12.0f

    :goto_0
    const/4 v2, 0x1

    if-ne p3, v2, :cond_1

    const v3, -0xe5ebf6

    goto :goto_1

    :cond_1
    const v3, -0xd1528

    .line 522
    :goto_1
    sget-object v4, Lru/stalker/anomaly/TalkOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {p0, p1, v1, v3, v4}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 523
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p2, 0x11

    .line 524
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setGravity(I)V

    if-ne p3, v0, :cond_2

    const/4 p2, 0x0

    goto :goto_2

    :cond_2
    const p2, 0x3da3d70a    # 0.08f

    .line 525
    :goto_2
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    if-ne p3, v2, :cond_3

    .line 526
    new-instance p2, Lru/stalker/anomaly/ShopHome$FrameBg;

    sget-object p3, Lru/stalker/anomaly/ShopHome;->BUY:Lru/stalker/anomaly/ShopHome$Frame;

    const/high16 v0, 0x41200000    # 10.0f

    invoke-direct {p2, p1, p3, v0}, Lru/stalker/anomaly/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Frame;F)V

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    :cond_3
    const p1, -0x33ebeef4    # -3.8814768E7f

    if-ne p3, v0, :cond_4

    const/high16 p2, 0x40000000    # 2.0f

    .line 527
    invoke-direct {p0, p2}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result p2

    const/high16 p3, 0x41900000    # 18.0f

    invoke-direct {p0, p3}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result p3

    const v0, -0x55174dc6

    invoke-direct {p0, p1, v0, p2, p3}, Lru/stalker/anomaly/TalkOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_3

    :cond_4
    const/high16 p2, 0x3f800000    # 1.0f

    .line 528
    invoke-direct {p0, p2}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result p2

    const/high16 p3, 0x41000000    # 8.0f

    invoke-direct {p0, p3}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result p3

    const v0, -0x66174dc6

    invoke-direct {p0, p1, v0, p2, p3}, Lru/stalker/anomaly/TalkOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 529
    :goto_3
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setClickable(Z)V

    .line 530
    new-instance p1, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda8;

    invoke-direct {p1, p4}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private addHistory([Ljava/lang/String;)V
    .locals 11

    const/4 v0, 0x0

    .line 358
    aget-object v1, p1, v0

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    move v1, v0

    goto :goto_0

    :cond_0
    aget-object v1, p1, v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    add-int/lit8 v1, v1, -0x30

    :goto_0
    const/4 v2, 0x1

    .line 359
    aget-object v3, p1, v2

    invoke-static {v3}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x2

    aget-object v5, p1, v4

    invoke-static {v5}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 360
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    return-void

    .line 361
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 362
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v7, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x41200000    # 10.0f

    .line 363
    invoke-direct {p0, v8}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v9

    iput v9, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    if-ne v1, v4, :cond_2

    const/16 v0, 0x22

    const/16 v1, 0xc

    .line 365
    invoke-direct {p0, p1, v0, v1}, Lru/stalker/anomaly/TalkOverlay;->eventCard([Ljava/lang/String;II)Landroid/view/View;

    move-result-object p1

    .line 366
    iput v2, v7, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 367
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->history:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void

    :cond_2
    if-ne v1, v2, :cond_3

    move v0, v2

    .line 371
    :cond_3
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 372
    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41300000    # 11.0f

    .line 373
    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v2

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v1

    const/high16 v9, 0x41000000    # 8.0f

    invoke-direct {p0, v9}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v9

    invoke-virtual {p1, v2, v4, v1, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v1, 0x41400000    # 12.0f

    const/high16 v2, 0x3f800000    # 1.0f

    .line 374
    invoke-direct {p0, v2}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v1

    if-eqz v0, :cond_4

    const v9, -0xfc5d3ee

    const v10, -0x7595da

    goto :goto_1

    :cond_4
    const v9, -0xfdfe2e9

    const v10, -0xb5bdce

    :goto_1
    invoke-direct {p0, v9, v10, v4, v1}, Lru/stalker/anomaly/TalkOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v0, :cond_5

    const v1, -0x174dc6

    goto :goto_2

    :cond_5
    const v1, -0x265bbf

    .line 375
    :goto_2
    sget-object v4, Lru/stalker/anomaly/TalkOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {p0, v6, v8, v1, v4}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v0, :cond_7

    .line 376
    iget-object v3, p0, Lru/stalker/anomaly/TalkOverlay;->ourName:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_6

    const-string v3, "\u0412\u042b"

    goto :goto_3

    :cond_6
    iget-object v3, p0, Lru/stalker/anomaly/TalkOverlay;->ourName:Ljava/lang/String;

    :cond_7
    :goto_3
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, 0x3d75c28f    # 0.06f

    .line 377
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const v3, -0xd1528

    .line 378
    sget-object v4, Lru/stalker/anomaly/TalkOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v8, 0x41500000    # 13.0f

    invoke-direct {p0, v6, v8, v3, v4}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 379
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v4, 0x40000000    # 2.0f

    .line 380
    invoke-direct {p0, v4}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 381
    invoke-direct {p0}, Lru/stalker/anomaly/TalkOverlay;->journalWidth()I

    move-result v2

    int-to-float v2, v2

    const v4, 0x3f51eb85    # 0.82f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 382
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 383
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v0, :cond_8

    const v0, 0x800005

    goto :goto_4

    :cond_8
    const v0, 0x800003

    .line 384
    :goto_4
    iput v0, v7, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 385
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->history:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private addQuestion(I[Ljava/lang/String;I)V
    .locals 16

    move-object/from16 v0, p0

    move/from16 v1, p3

    .line 433
    invoke-virtual {v0}, Lru/stalker/anomaly/TalkOverlay;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    .line 434
    aget-object v4, p2, v3

    const-string v5, "1"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x1

    .line 435
    aget-object v6, p2, v5

    .line 436
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 437
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 438
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v8, 0x5

    if-le v1, v8, :cond_0

    const/high16 v9, 0x42000000    # 32.0f

    goto :goto_0

    :cond_0
    const/high16 v9, 0x42100000    # 36.0f

    .line 439
    :goto_0
    invoke-direct {v0, v9}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v9

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/high16 v9, 0x41000000    # 8.0f

    .line 440
    invoke-direct {v0, v9}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v9

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v11

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v13

    invoke-direct {v0, v10}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v14

    invoke-virtual {v7, v9, v11, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 441
    new-instance v9, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v9}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v11, 0x10100a7

    .line 442
    filled-new-array {v11}, [I

    move-result-object v11

    const/high16 v13, 0x40000000    # 2.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v13

    invoke-direct {v0, v12}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v14

    const v15, -0xfa5bce8

    const v10, -0x174dc6

    invoke-direct {v0, v15, v10, v13, v14}, Lru/stalker/anomaly/TalkOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v9, v11, v13}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 443
    new-array v11, v3, [I

    if-eqz v4, :cond_1

    const v13, -0x3feff1f5

    goto :goto_1

    :cond_1
    const v13, -0x27e7eaf0

    :goto_1
    if-eqz v4, :cond_2

    const v14, 0x66807060

    goto :goto_2

    :cond_2
    const v14, -0x3395abd8    # -6.1427872E7f

    :goto_2
    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    invoke-direct {v0, v12}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v12

    invoke-direct {v0, v13, v14, v5, v12}, Lru/stalker/anomaly/TalkOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v9, v11, v5}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    .line 444
    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const v5, -0x4f5768

    if-eqz v4, :cond_3

    move v9, v5

    goto :goto_3

    :cond_3
    const v9, -0xe5ebf6

    .line 445
    :goto_3
    sget-object v11, Lru/stalker/anomaly/TalkOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v12, 0x41300000    # 11.0f

    invoke-direct {v0, v2, v12, v9, v11}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v9

    const/16 v11, 0x11

    .line 446
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setGravity(I)V

    if-eqz v4, :cond_4

    .line 447
    const-string v11, "\u2715"

    goto :goto_4

    :cond_4
    invoke-static/range {p1 .. p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    :goto_4
    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v11, 0x40c00000    # 6.0f

    if-eqz v4, :cond_5

    .line 448
    invoke-direct {v0, v15}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v10

    invoke-direct {v0, v11}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v11

    const v12, -0x557f8fa0

    invoke-direct {v0, v3, v12, v10, v11}, Lru/stalker/anomaly/TalkOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    goto :goto_5

    :cond_5
    invoke-direct {v0, v11}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v11

    invoke-direct {v0, v10, v3, v3, v11}, Lru/stalker/anomaly/TalkOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    :goto_5
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 449
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41a80000    # 21.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v12

    invoke-direct {v0, v11}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v11

    invoke-direct {v10, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-le v1, v8, :cond_6

    const/high16 v1, 0x41400000    # 12.0f

    goto :goto_6

    :cond_6
    const/high16 v1, 0x41500000    # 13.0f

    :goto_6
    if-eqz v4, :cond_7

    goto :goto_7

    :cond_7
    const v5, -0xd1528

    .line 450
    :goto_7
    sget-object v4, Lru/stalker/anomaly/TalkOverlay;->COND_REG:Landroid/graphics/Typeface;

    invoke-direct {v0, v2, v1, v5, v4}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    const/4 v2, 0x2

    .line 451
    aget-object v2, p2, v2

    invoke-static {v2}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v2, 0x41100000    # 9.0f

    .line 452
    invoke-direct {v0, v2}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v2

    invoke-virtual {v1, v2, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/4 v2, 0x3

    .line 453
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 454
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 455
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v3, v4, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v1, 0x1

    .line 456
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 457
    new-instance v1, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0, v6}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/TalkOverlay;Ljava/lang/String;)V

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 461
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40a00000    # 5.0f

    .line 462
    invoke-direct {v0, v2}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 463
    iget-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->answers:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private apply(Ljava/lang/String;)V
    .locals 16

    move-object/from16 v0, p0

    .line 242
    const-string v1, "\u001e"

    const/4 v2, -0x1

    move-object/from16 v3, p1

    invoke-virtual {v3, v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    .line 243
    aget-object v4, v1, v3

    const-string v5, "\u001f"

    invoke-virtual {v4, v5, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 244
    array-length v6, v4

    const/16 v7, 0x9

    if-ge v6, v7, :cond_0

    goto/16 :goto_6

    .line 245
    :cond_0
    :try_start_0
    aget-object v6, v4, v3

    invoke-static {v6}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    iput v6, v0, Lru/stalker/anomaly/TalkOverlay;->version:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v6, 0x1

    .line 246
    aget-object v7, v4, v6

    const-string v8, "1"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 247
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 248
    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    move v11, v6

    .line 249
    :goto_0
    array-length v12, v1

    const/4 v13, 0x3

    if-ge v11, v12, :cond_4

    .line 250
    aget-object v12, v1, v11

    .line 251
    invoke-virtual {v12}, Ljava/lang/String;->isEmpty()Z

    move-result v14

    if-eqz v14, :cond_1

    goto :goto_1

    .line 252
    :cond_1
    invoke-virtual {v12, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v14, v5, v2}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v14

    .line 253
    invoke-virtual {v12, v3}, Ljava/lang/String;->charAt(I)C

    move-result v15

    const/16 v2, 0x4c

    if-ne v15, v2, :cond_2

    array-length v2, v14

    if-lt v2, v13, :cond_2

    invoke-interface {v9, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 254
    :cond_2
    invoke-virtual {v12, v3}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v12, 0x51

    if-ne v2, v12, :cond_3

    array-length v2, v14

    if-lt v2, v13, :cond_3

    invoke-interface {v10, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_1
    add-int/lit8 v11, v11, 0x1

    const/4 v2, -0x1

    goto :goto_0

    :cond_4
    if-nez v7, :cond_5

    .line 257
    invoke-direct {v0, v3}, Lru/stalker/anomaly/TalkOverlay;->setShown(Z)V

    return-void

    :cond_5
    const/4 v1, 0x6

    .line 260
    aget-object v1, v4, v1

    invoke-static {v1}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->ourName:Ljava/lang/String;

    .line 261
    iget-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->name:Landroid/widget/TextView;

    const/4 v2, 0x5

    aget-object v5, v4, v2

    invoke-static {v5}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 262
    iget-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->faction:Landroid/widget/TextView;

    const/4 v5, 0x7

    aget-object v7, v4, v5

    invoke-static {v7}, Lru/stalker/anomaly/TalkOverlay;->factionName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    sget-object v11, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v11}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 263
    iget-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->avatar:Lru/stalker/anomaly/TalkOverlay$AvatarView;

    aget-object v5, v4, v5

    aget-object v2, v4, v2

    invoke-static {v2}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->setCommunity(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v1, 0x8

    .line 264
    aget-object v2, v4, v1

    .line 265
    iget-object v5, v0, Lru/stalker/anomaly/TalkOverlay;->avatar:Lru/stalker/anomaly/TalkOverlay$AvatarView;

    iget-object v5, v5, Lru/stalker/anomaly/TalkOverlay$AvatarView;->spec:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    .line 266
    iget-object v5, v0, Lru/stalker/anomaly/TalkOverlay;->avatar:Lru/stalker/anomaly/TalkOverlay$AvatarView;

    iput-object v2, v5, Lru/stalker/anomaly/TalkOverlay$AvatarView;->spec:Ljava/lang/String;

    .line 267
    iget-object v5, v0, Lru/stalker/anomaly/TalkOverlay;->avatar:Lru/stalker/anomaly/TalkOverlay$AvatarView;

    const/4 v7, 0x0

    invoke-virtual {v5, v7}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->setPortrait(Landroid/graphics/Bitmap;)V

    .line 268
    new-instance v5, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v5, v0, v2}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/TalkOverlay;Ljava/lang/String;)V

    invoke-static {v2, v5}, Lru/stalker/anomaly/TalkOverlay$Icons;->load(Ljava/lang/String;Lru/stalker/anomaly/TalkOverlay$Icons$Done;)V

    .line 270
    :cond_6
    iget-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->trade:Landroid/widget/TextView;

    const/4 v5, 0x2

    aget-object v7, v4, v5

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    move v7, v3

    goto :goto_2

    :cond_7
    move v7, v1

    :goto_2
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 271
    iget-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->upgrade:Landroid/widget/TextView;

    aget-object v7, v4, v13

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_8

    move v7, v3

    goto :goto_3

    :cond_8
    move v7, v1

    :goto_3
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 272
    iget-object v2, v0, Lru/stalker/anomaly/TalkOverlay;->leave:Landroid/widget/TextView;

    const/4 v7, 0x4

    aget-object v4, v4, v7

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_9

    move v1, v3

    :cond_9
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 273
    invoke-direct {v0, v9}, Lru/stalker/anomaly/TalkOverlay;->setLines(Ljava/util/List;)V

    .line 274
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 275
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_4
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    aget-object v7, v4, v6

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    aget-object v4, v4, v5

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 276
    :cond_a
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v4, v0, Lru/stalker/anomaly/TalkOverlay;->shownQuestions:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_c

    .line 277
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->shownQuestions:Ljava/lang/String;

    .line 278
    iget-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->answers:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 280
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move v2, v3

    :goto_5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/String;

    add-int/2addr v2, v6

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v5

    invoke-direct {v0, v2, v4, v5}, Lru/stalker/anomaly/TalkOverlay;->addQuestion(I[Ljava/lang/String;I)V

    goto :goto_5

    .line 281
    :cond_b
    iget-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->answersScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1, v3, v3}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 282
    iget-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->answers:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 283
    iget-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->answers:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setTranslationX(F)V

    .line 284
    iget-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->answers:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v1, v3}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xdc

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 286
    :cond_c
    invoke-direct {v0, v6}, Lru/stalker/anomaly/TalkOverlay;->setShown(Z)V

    :catch_0
    :goto_6
    return-void
.end method

.method static clean(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 565
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 566
    :cond_0
    const-string v1, "%c\\[[^\\]]*\\]"

    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\n"

    const-string v1, "\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0xd

    const/16 v1, 0xa

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    .line 567
    const-string v0, "[ \\t]+"

    const-string v1, " "

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "\\n{3,}"

    const-string v1, "\n\n"

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static crop([Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 736
    invoke-static {}, Lru/stalker/anomaly/TalkOverlay$Icons;->-$$Nest$sfgetatlases()Landroid/util/LruCache;

    move-result-object v0

    aget-object v1, p0, p1

    invoke-virtual {v0, v1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ShopPage$Atlas;

    if-nez v0, :cond_0

    .line 738
    new-instance v0, Ljava/io/File;

    aget-object v1, p0, p1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lru/stalker/anomaly/ShopPage$Atlas;->read(Ljava/io/File;)Lru/stalker/anomaly/ShopPage$Atlas;

    move-result-object v0

    .line 739
    invoke-static {}, Lru/stalker/anomaly/TalkOverlay$Icons;->-$$Nest$sfgetatlases()Landroid/util/LruCache;

    move-result-object v1

    aget-object v2, p0, p1

    invoke-virtual {v1, v2, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 742
    :cond_0
    array-length v1, p0

    add-int/lit8 v2, p1, 0x5

    const/4 v3, 0x0

    if-lt v1, v2, :cond_1

    add-int/lit8 v1, p1, 0x1

    .line 743
    aget-object v1, p0, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v2, p1, 0x2

    aget-object v2, p0, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v4, p1, 0x3

    .line 744
    aget-object v4, p0, v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    add-int/lit8 p1, p1, 0x4

    aget-object p0, p0, p1

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    goto :goto_0

    :cond_1
    move p0, v3

    move v1, p0

    move v2, v1

    move v4, v2

    :goto_0
    if-le v4, v1, :cond_2

    if-gt p0, v2, :cond_3

    .line 746
    :cond_2
    iget v4, v0, Lru/stalker/anomaly/ShopPage$Atlas;->w:I

    iget p0, v0, Lru/stalker/anomaly/ShopPage$Atlas;->h:I

    move v1, v3

    move v2, v1

    .line 747
    :cond_3
    iget p1, v0, Lru/stalker/anomaly/ShopPage$Atlas;->w:I

    add-int/lit8 p1, p1, -0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 748
    iget v1, v0, Lru/stalker/anomaly/ShopPage$Atlas;->h:I

    add-int/lit8 v1, v1, -0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v2, p1, 0x1

    .line 749
    iget v3, v0, Lru/stalker/anomaly/ShopPage$Atlas;->w:I

    invoke-static {v4, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v3, v1, 0x1

    .line 750
    iget v4, v0, Lru/stalker/anomaly/ShopPage$Atlas;->h:I

    invoke-static {p0, v4}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    sub-int/2addr v2, p1

    sub-int/2addr p0, v1

    .line 751
    invoke-virtual {v0, p1, v1, v2, p0}, Lru/stalker/anomaly/ShopPage$Atlas;->crop(IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method private divider(Landroid/content/Context;)Landroid/view/View;
    .locals 4

    .line 538
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 539
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, 0xe8b23a

    const v3, -0x55174dc6

    filled-new-array {v2, v3, v2}, [I

    move-result-object v2

    invoke-direct {p1, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 540
    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private dp(F)I
    .locals 1

    .line 561
    iget v0, p0, Lru/stalker/anomaly/TalkOverlay;->d:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private eventCard([Ljava/lang/String;II)Landroid/view/View;
    .locals 10

    .line 390
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 391
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 392
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 393
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x41100000    # 9.0f

    .line 394
    invoke-direct {p0, v3}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v7

    invoke-direct {p0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    invoke-virtual {v1, v4, v6, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 395
    invoke-direct {p0, v4}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    const/high16 v5, 0x41400000    # 12.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v5

    const v6, -0xfeaedf7

    const v7, -0x33174dc6    # -1.21999824E8f

    invoke-direct {p0, v6, v7, v4, v5}, Lru/stalker/anomaly/TalkOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 396
    new-instance v4, Lru/stalker/anomaly/TalkOverlay$IconView;

    invoke-direct {v4, p0, v0}, Lru/stalker/anomaly/TalkOverlay$IconView;-><init>(Lru/stalker/anomaly/TalkOverlay;Landroid/content/Context;)V

    .line 397
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p2, p2

    const/high16 v6, 0x3fc00000    # 1.5f

    mul-float/2addr v6, p2

    invoke-direct {p0, v6}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v6

    invoke-direct {p0, p2}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result p2

    invoke-direct {v5, v6, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 p2, 0x2

    .line 398
    aget-object p2, p1, p2

    invoke-static {p2}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/16 v5, 0xa

    .line 399
    invoke-virtual {p2, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    .line 400
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 401
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 402
    invoke-direct {p0, v3}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v3

    invoke-virtual {v6, v3, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    add-int/lit8 v3, p3, 0x1

    int-to-float v3, v3

    const v8, -0x174dc6

    .line 403
    sget-object v9, Lru/stalker/anomaly/TalkOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {p0, v0, v3, v8, v9}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    if-gez v5, :cond_0

    move-object v2, p2

    goto :goto_0

    .line 404
    :cond_0
    invoke-virtual {p2, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :goto_0
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-ltz v5, :cond_1

    int-to-float p3, p3

    const v2, -0xd1528

    .line 407
    sget-object v3, Lru/stalker/anomaly/TalkOverlay;->COND_REG:Landroid/graphics/Typeface;

    invoke-direct {p0, v0, p3, v2, v3}, Lru/stalker/anomaly/TalkOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p3

    add-int/2addr v5, v7

    .line 408
    invoke-virtual {p2, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 409
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay;->getWidth()I

    move-result p2

    int-to-float p2, p2

    const v0, 0x3ecccccd    # 0.4f

    mul-float/2addr p2, v0

    float-to-int p2, p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 410
    invoke-virtual {v6, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 412
    :cond_1
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 413
    aget-object p1, p1, v7

    .line 414
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_2

    const/16 p1, 0x8

    invoke-virtual {v4, p1}, Lru/stalker/anomaly/TalkOverlay$IconView;->setVisibility(I)V

    return-object v1

    .line 415
    :cond_2
    new-instance p2, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda2;

    invoke-direct {p2, v4}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/TalkOverlay$IconView;)V

    invoke-static {p1, p2}, Lru/stalker/anomaly/TalkOverlay$Icons;->load(Ljava/lang/String;Lru/stalker/anomaly/TalkOverlay$Icons$Done;)V

    return-object v1
.end method

.method static factionName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 571
    const-string p0, ""

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "dolg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v1, 0xc

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "csky"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v1, 0xb

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "army"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v1, 0xa

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "zombied"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto/16 :goto_0

    :cond_4
    const/16 v1, 0x9

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "monolith"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto/16 :goto_0

    :cond_5
    const/16 v1, 0x8

    goto/16 :goto_0

    :sswitch_5
    const-string v0, "renegade"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v1, 0x7

    goto :goto_0

    :sswitch_6
    const-string v0, "freedom"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_7
    const-string v0, "trader"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_8
    const-string v0, "killer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_0

    :cond_9
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_9
    const-string v0, "ecolog"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto :goto_0

    :cond_a
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_a
    const-string v0, "bandit"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_0

    :cond_b
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_b
    const-string v0, "military"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_c

    goto :goto_0

    :cond_c
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_c
    const-string v0, "stalker"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d

    goto :goto_0

    :cond_d
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 584
    const-string p0, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440"

    return-object p0

    .line 572
    :pswitch_0
    const-string p0, "\u0414\u043e\u043b\u0433"

    return-object p0

    .line 578
    :pswitch_1
    const-string p0, "\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e"

    return-object p0

    .line 582
    :pswitch_2
    const-string p0, "\u0417\u043e\u043c\u0431\u0438\u0440\u043e\u0432\u0430\u043d\u043d\u044b\u0435"

    return-object p0

    .line 579
    :pswitch_3
    const-string p0, "\u041c\u043e\u043d\u043e\u043b\u0438\u0442"

    return-object p0

    .line 581
    :pswitch_4
    const-string p0, "\u0420\u0435\u043d\u0435\u0433\u0430\u0442\u044b"

    return-object p0

    .line 573
    :pswitch_5
    const-string p0, "\u0421\u0432\u043e\u0431\u043e\u0434\u0430"

    return-object p0

    .line 583
    :pswitch_6
    const-string p0, "\u0422\u043e\u0440\u0433\u043e\u0432\u0446\u044b"

    return-object p0

    .line 575
    :pswitch_7
    const-string p0, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438"

    return-object p0

    .line 580
    :pswitch_8
    const-string p0, "\u0423\u0447\u0451\u043d\u044b\u0435"

    return-object p0

    .line 574
    :pswitch_9
    const-string p0, "\u0411\u0430\u043d\u0434\u0438\u0442\u044b"

    return-object p0

    .line 576
    :pswitch_a
    const-string p0, "\u0412\u043e\u0435\u043d\u043d\u044b\u0435"

    return-object p0

    .line 577
    :pswitch_b
    const-string p0, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u044b"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x71179b74 -> :sswitch_c
        -0x54685af3 -> :sswitch_b
        -0x533aa5e0 -> :sswitch_a
        -0x4dff59ed -> :sswitch_9
        -0x436f1775 -> :sswitch_8
        -0x3399c472 -> :sswitch_7
        -0x23fd38aa -> :sswitch_6
        -0x1d6ffefb -> :sswitch_5
        -0x13483dec -> :sswitch_4
        -0x6afb102 -> :sswitch_3
        0x2dd19d -> :sswitch_2
        0x2ebdde -> :sswitch_1
        0x2f2346 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_a
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private journalWidth()I
    .locals 2

    .line 502
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay;->getWidth()I

    move-result v0

    if-lez v0, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_0
    int-to-float v0, v0

    const v1, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method static synthetic lambda$actionButton$8(Landroid/view/View;)V
    .locals 2

    .line 531
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x6e

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method static synthetic lambda$actionButton$9(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 3

    .line 531
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f6e147b    # 0.93f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x46

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda6;

    invoke-direct {v1, p1}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda6;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 532
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private place()V
    .locals 9

    .line 474
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay;->getWidth()I

    move-result v0

    if-gtz v0, :cond_0

    return-void

    .line 476
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->subtitle:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    int-to-float v2, v0

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    .line 477
    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/high16 v3, 0x41c00000    # 24.0f

    .line 478
    invoke-direct {p0, v3}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v4

    const/high16 v5, 0x41800000    # 16.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v1, v4, v7, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 479
    iget-object v4, p0, Lru/stalker/anomaly/TalkOverlay;->subtitle:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 480
    iget-object v4, p0, Lru/stalker/anomaly/TalkOverlay;->answersScroll:Landroid/widget/ScrollView;

    invoke-virtual {v4}, Landroid/widget/ScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/FrameLayout$LayoutParams;

    const v6, 0x3ec28f5c    # 0.38f

    mul-float/2addr v2, v6

    const/high16 v6, 0x43dc0000    # 440.0f

    .line 481
    invoke-direct {p0, v6}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-static {v2, v6}, Ljava/lang/Math;->min(FF)F

    move-result v2

    float-to-int v2, v2

    iput v2, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 482
    iget v2, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iget v6, v4, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sub-int/2addr v0, v6

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {p0, v6}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v8

    sub-int/2addr v0, v8

    invoke-direct {p0, v3}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v3

    sub-int/2addr v0, v3

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v3

    sub-int/2addr v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, v1, Landroid/widget/FrameLayout$LayoutParams;->width:I

    .line 483
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->subtitle:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    invoke-direct {p0, v6}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v0

    invoke-direct {p0, v5}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v1

    invoke-virtual {v4, v7, v7, v0, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 485
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->answersScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 486
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->topRight:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v1, 0x41400000    # 12.0f

    .line 487
    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v2

    invoke-direct {p0, v6}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v3

    invoke-virtual {v0, v7, v2, v3, v7}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 488
    iget-object v2, p0, Lru/stalker/anomaly/TalkOverlay;->topRight:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 489
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->events:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x42600000    # 56.0f

    .line 490
    invoke-direct {p0, v2}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v2

    invoke-virtual {v0, v7, v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 491
    iget-object v2, p0, Lru/stalker/anomaly/TalkOverlay;->events:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 492
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->journalBtn:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 493
    invoke-direct {p0, v6}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 494
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->journalBtn:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->journal:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 496
    invoke-direct {p0}, Lru/stalker/anomaly/TalkOverlay;->journalWidth()I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->width:I

    const/high16 v1, 0x41600000    # 14.0f

    .line 497
    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v2

    const/high16 v3, 0x42580000    # 54.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v1

    invoke-virtual {v0, v2, v3, v7, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 498
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->journal:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 554
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 555
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p4

    .line 556
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-lez p3, :cond_0

    .line 557
    invoke-virtual {v0, p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private setLines(Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 291
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->lines:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->history:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 292
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    if-ge v0, v1, :cond_2

    .line 293
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->addHistory([Ljava/lang/String;)V

    .line 294
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    aget-object v1, v1, v2

    const-string v2, "2"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-boolean v1, p0, Lru/stalker/anomaly/TalkOverlay;->shown:Z

    if-eqz v1, :cond_1

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->showEvent([Ljava/lang/String;)V

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 296
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 297
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->lines:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 300
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    const/4 v3, -0x1

    move-object v4, v1

    :goto_1
    const-string v5, "0"

    if-ltz v0, :cond_4

    if-nez v4, :cond_4

    .line 301
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, [Ljava/lang/String;

    move v3, v0

    :cond_3
    add-int/lit8 v0, v0, -0x1

    goto :goto_1

    :cond_4
    if-gez v3, :cond_5

    .line 302
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    :cond_5
    add-int/lit8 v3, v3, -0x1

    :goto_2
    if-ltz v3, :cond_8

    if-nez v1, :cond_8

    .line 303
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v2

    const-string v6, "1"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    move-object v1, v0

    goto :goto_3

    .line 304
    :cond_6
    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    aget-object v0, v0, v2

    invoke-virtual {v5, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_4

    :cond_7
    :goto_3
    add-int/lit8 v3, v3, -0x1

    goto :goto_2

    .line 306
    :cond_8
    :goto_4
    const-string p1, ""

    const/4 v0, 0x2

    if-nez v4, :cond_9

    move-object v3, p1

    goto :goto_5

    :cond_9
    aget-object v3, v4, v0

    :goto_5
    if-nez v1, :cond_a

    move-object v5, p1

    goto :goto_6

    :cond_a
    aget-object v5, v1, v0

    :goto_6
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u0001"

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 307
    iget-object v5, p0, Lru/stalker/anomaly/TalkOverlay;->lastLineKey:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_b

    return-void

    .line 308
    :cond_b
    iput-object v3, p0, Lru/stalker/anomaly/TalkOverlay;->lastLineKey:Ljava/lang/String;

    .line 309
    iget-object v3, p0, Lru/stalker/anomaly/TalkOverlay;->prev:Landroid/widget/TextView;

    if-nez v1, :cond_c

    move-object v5, p1

    goto :goto_7

    :cond_c
    aget-object v5, v1, v0

    invoke-static {v5}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0412\u042b:  "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_7
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    iget-object v3, p0, Lru/stalker/anomaly/TalkOverlay;->prev:Landroid/widget/TextView;

    if-nez v1, :cond_d

    const/16 v1, 0x8

    goto :goto_8

    :cond_d
    move v1, v2

    :goto_8
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 311
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->line:Landroid/widget/TextView;

    if-nez v4, :cond_e

    goto :goto_9

    :cond_e
    aget-object p1, v4, v0

    invoke-static {p1}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_9
    invoke-virtual {v1, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 312
    iget-object p1, p0, Lru/stalker/anomaly/TalkOverlay;->lineScroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v2, v2}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 313
    iget-object p1, p0, Lru/stalker/anomaly/TalkOverlay;->line:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 314
    iget-object p1, p0, Lru/stalker/anomaly/TalkOverlay;->line:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 315
    iget-object p1, p0, Lru/stalker/anomaly/TalkOverlay;->line:Landroid/widget/TextView;

    invoke-virtual {p1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x104

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private setShown(Z)V
    .locals 3

    .line 332
    iget-boolean v0, p0, Lru/stalker/anomaly/TalkOverlay;->shown:Z

    if-ne p1, v0, :cond_0

    goto :goto_1

    .line 333
    :cond_0
    iput-boolean p1, p0, Lru/stalker/anomaly/TalkOverlay;->shown:Z

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 335
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/TalkOverlay;->setVisibility(I)V

    const/4 v0, 0x0

    .line 336
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/TalkOverlay;->setAlpha(F)V

    .line 337
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 339
    :cond_1
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/16 v0, 0x8

    .line 340
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/TalkOverlay;->setVisibility(I)V

    .line 341
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->journal:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2

    invoke-direct {p0}, Lru/stalker/anomaly/TalkOverlay;->toggleJournal()V

    .line 342
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->lines:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 343
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->history:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 344
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->shownQuestions:Ljava/lang/String;

    .line 345
    iput-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->lastLineKey:Ljava/lang/String;

    .line 347
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->listener:Lru/stalker/anomaly/TalkOverlay$Listener;

    if-eqz v0, :cond_3

    invoke-interface {v0, p1}, Lru/stalker/anomaly/TalkOverlay$Listener;->onTalkVisible(Z)V

    :cond_3
    :goto_1
    return-void
.end method

.method private showEvent([Ljava/lang/String;)V
    .locals 4

    const/16 v0, 0x2a

    const/16 v1, 0xd

    .line 420
    invoke-direct {p0, p1, v0, v1}, Lru/stalker/anomaly/TalkOverlay;->eventCard([Ljava/lang/String;II)Landroid/view/View;

    move-result-object p1

    .line 421
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 422
    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 423
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->events:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    .line 424
    invoke-virtual {p1, v0}, Landroid/view/View;->setAlpha(F)V

    const/high16 v1, 0x42200000    # 40.0f

    .line 425
    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 426
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x140

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/DecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/DecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 427
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->h:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/TalkOverlay;Landroid/view/View;)V

    const-wide/16 v2, 0x1068

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    .locals 1

    .line 545
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x2

    .line 546
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 547
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 548
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 549
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private toggleJournal()V
    .locals 4

    .line 319
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->journal:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 320
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/TalkOverlay;->journal:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_1

    move v3, v1

    goto :goto_1

    :cond_1
    const/16 v3, 0x8

    :goto_1
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 321
    iget-object v2, p0, Lru/stalker/anomaly/TalkOverlay;->subtitle:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_2

    const/4 v1, 0x4

    :cond_2
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 322
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->journalBtn:Landroid/widget/TextView;

    if-eqz v0, :cond_3

    const-string v2, "\u041d\u0410\u0417\u0410\u0414"

    goto :goto_2

    :cond_3
    const-string v2, "\u0416\u0423\u0420\u041d\u0410\u041b"

    :goto_2
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 323
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->journalBtn:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->bringToFront()V

    if-eqz v0, :cond_4

    .line 325
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->journal:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 326
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->journal:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xb4

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 327
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->historyScroll:Landroid/widget/ScrollView;

    new-instance v1, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/TalkOverlay;)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_4
    return-void
.end method

.method static trim(Landroid/graphics/Bitmap;)Landroid/graphics/Bitmap;
    .locals 12

    .line 759
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    const/16 v0, 0x8

    if-lt v3, v0, :cond_9

    if-lt v7, v0, :cond_9

    .line 760
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    mul-int v0, v3, v7

    .line 761
    new-array v1, v0, [I

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v2, 0x0

    move v6, v3

    move-object v0, p0

    .line 762
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 p0, -0x1

    move v4, p0

    move v8, v2

    move v5, v3

    move v6, v7

    :goto_0
    if-ge v8, v7, :cond_6

    move v9, v2

    :goto_1
    if-ge v9, v3, :cond_5

    mul-int v10, v8, v3

    add-int/2addr v10, v9

    .line 766
    aget v10, v1, v10

    const/16 v11, 0x18

    ushr-int/2addr v10, v11

    if-le v10, v11, :cond_4

    if-ge v9, v5, :cond_1

    move v5, v9

    :cond_1
    if-le v9, p0, :cond_2

    move p0, v9

    :cond_2
    if-ge v8, v6, :cond_3

    move v6, v8

    :cond_3
    if-le v8, v4, :cond_4

    move v4, v8

    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_5
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_6
    if-gez p0, :cond_7

    goto :goto_3

    .line 773
    :cond_7
    invoke-static {v3, v7}, Ljava/lang/Math;->min(II)I

    move-result v1

    div-int/lit8 v1, v1, 0x19

    const/4 v8, 0x1

    invoke-static {v8, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    sub-int/2addr v5, v1

    .line 774
    invoke-static {v2, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    sub-int/2addr v6, v1

    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    add-int/lit8 v6, v3, -0x1

    add-int/2addr p0, v1

    invoke-static {v6, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    add-int/lit8 v6, v7, -0x1

    add-int/2addr v4, v1

    invoke-static {v6, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    sub-int/2addr p0, v5

    add-int/2addr p0, v8

    int-to-float v4, p0

    int-to-float v3, v3

    const v6, 0x3f70a3d7    # 0.94f

    mul-float/2addr v3, v6

    cmpl-float v3, v4, v3

    if-ltz v3, :cond_8

    sub-int v3, v1, v2

    add-int/2addr v3, v8

    int-to-float v3, v3

    int-to-float v4, v7

    mul-float/2addr v4, v6

    cmpl-float v3, v3, v4

    if-ltz v3, :cond_8

    goto :goto_3

    :cond_8
    sub-int/2addr v1, v2

    add-int/2addr v1, v8

    .line 776
    invoke-static {v0, v5, v2, p0, v1}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0

    :cond_9
    :goto_2
    move-object v0, p0

    :goto_3
    return-object v0
.end method


# virtual methods
.method demo(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 214
    iput-boolean v0, p0, Lru/stalker/anomaly/TalkOverlay;->running:Z

    .line 215
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 217
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/ui_cache/ui_ui_actor_portrets.dds|0|0|123|87"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 218
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/shop/ui_icon_equipment.dds|300|700|350|750"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 219
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "100000\u001f1\u001f1\u001f1\u001f1\u001f\u0411\u043e\u0440\u043e\u0434\u0430\u001f\u0414\u0435\u0433\u0442\u044f\u0440\u0451\u0432\u001fstalker\u001f"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u001f\u001eL0\u001f\u0411\u043e\u0440\u043e\u0434\u0430\u001f\u041d\u0443, \u0437\u0434\u0440\u0430\u0432\u0441\u0442\u0432\u0443\u0439, \u0441\u0442\u0430\u043b\u043a\u0435\u0440. \u041d\u0430 \u00ab\u0421\u043a\u0430\u0434\u043e\u0432\u0441\u043a\u0435\u00bb \u0432\u0441\u0435\u0433\u0434\u0430 \u0440\u0430\u0434\u044b \u0442\u0435\u043c, \u043a\u0442\u043e \u0441 \u0445\u0430\u0431\u0430\u0440\u043e\u043c \u043f\u0440\u0438\u0445\u043e\u0434\u0438\u0442. \u0427\u0435\u0433\u043e \u0445\u043e\u0442\u0435\u043b?\u001eL1\u001f\u0414\u0435\u0433\u0442\u044f\u0440\u0451\u0432\u001f\u0415\u0441\u0442\u044c \u0440\u0430\u0431\u043e\u0442\u0430 \u0434\u043b\u044f \u043c\u0435\u043d\u044f?\u001eL2\u001f"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "\u001f\u041f\u043e\u043b\u0443\u0447\u0435\u043d \u043f\u0440\u0435\u0434\u043c\u0435\u0442\n\u0410\u043f\u0442\u0435\u0447\u043a\u0430\u001eL0\u001f\u0411\u043e\u0440\u043e\u0434\u0430\u001f\u0420\u0430\u0431\u043e\u0442\u0430 \u0435\u0441\u0442\u044c, \u043a\u0430\u043a \u043d\u0435 \u0431\u044b\u0442\u044c. \u041c\u0443\u0436\u0438\u043a\u0438 \u0432 \u0417\u0430\u0442\u043e\u043d\u0435 \u043f\u0440\u043e\u043f\u0430\u0434\u0430\u044e\u0442, \u0430 \u0432\u0435\u0440\u0442\u043e\u043b\u0451\u0442\u044b \u2014 \u0442\u0430\u043a \u0432\u043e\u043e\u0431\u0449\u0435 \u0437\u0430\u0433\u0430\u0434\u043a\u0430. \u041f\u0440\u0438\u043d\u0435\u0441\u0451\u0448\u044c \u0447\u0442\u043e \u0434\u0435\u043b\u044c\u043d\u043e\u0435 \u2014 \u043d\u0435 \u043e\u0431\u0438\u0436\u0443.\u001eQ0\u001fa1\u001f\u041a\u0430\u043a\u0443\u044e \u0440\u0430\u0431\u043e\u0442\u0443 \u0442\u044b \u043c\u043e\u0436\u0435\u0448\u044c \u043f\u0440\u0435\u0434\u043b\u043e\u0436\u0438\u0442\u044c?\u001eQ0\u001fa2\u001f\u0420\u0430\u0441\u0441\u043a\u0430\u0436\u0438 \u043e \u0417\u0430\u0442\u043e\u043d\u0435.\u001eQ0\u001fa3\u001f\u0427\u0442\u043e \u0441\u043b\u044b\u0448\u043d\u043e \u043f\u0440\u043e \u0443\u043f\u0430\u0432\u0448\u0438\u0435 \u0432\u0435\u0440\u0442\u043e\u043b\u0451\u0442\u044b?\u001eQ1\u001fa4\u001f\u0411\u044b\u0432\u0430\u0439."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 228
    invoke-direct {p0, p1}, Lru/stalker/anomaly/TalkOverlay;->apply(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$addQuestion$7$ru-stalker-anomaly-TalkOverlay(Ljava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 458
    iget-object p2, p0, Lru/stalker/anomaly/TalkOverlay;->answers:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const v0, 0x3e99999a    # 0.3f

    invoke-virtual {p2, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v0, 0x78

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p2, 0x1

    .line 459
    invoke-direct {p0, p2, p1}, Lru/stalker/anomaly/TalkOverlay;->act(ILjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$apply$3$ru-stalker-anomaly-TalkOverlay(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 268
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->avatar:Lru/stalker/anomaly/TalkOverlay$AvatarView;

    iget-object v0, v0, Lru/stalker/anomaly/TalkOverlay$AvatarView;->spec:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/TalkOverlay;->avatar:Lru/stalker/anomaly/TalkOverlay$AvatarView;

    invoke-virtual {p1, p2}, Lru/stalker/anomaly/TalkOverlay$AvatarView;->setPortrait(Landroid/graphics/Bitmap;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-anomaly-TalkOverlay()V
    .locals 2

    .line 0
    const/4 v0, 0x2

    .line 153
    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/TalkOverlay;->act(ILjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-anomaly-TalkOverlay()V
    .locals 2

    .line 0
    const/4 v0, 0x3

    .line 154
    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/TalkOverlay;->act(ILjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$2$ru-stalker-anomaly-TalkOverlay()V
    .locals 2

    .line 0
    const/4 v0, 0x4

    .line 155
    const-string v1, ""

    invoke-direct {p0, v0, v1}, Lru/stalker/anomaly/TalkOverlay;->act(ILjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$showEvent$5$ru-stalker-anomaly-TalkOverlay(Landroid/view/View;)V
    .locals 1

    .line 428
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->events:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$showEvent$6$ru-stalker-anomaly-TalkOverlay(Landroid/view/View;)V
    .locals 3

    .line 427
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x41a00000    # 20.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/TalkOverlay;->dp(F)I

    move-result v1

    neg-int v1, v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x190

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/TalkOverlay;Landroid/view/View;)V

    .line 428
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method synthetic lambda$toggleJournal$4$ru-stalker-anomaly-TalkOverlay()V
    .locals 3

    .line 327
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->historyScroll:Landroid/widget/ScrollView;

    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->history:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void
.end method

.method off()V
    .locals 1

    .line 208
    invoke-virtual {p0}, Lru/stalker/anomaly/TalkOverlay;->stop()V

    const/4 v0, 0x0

    .line 209
    invoke-direct {p0, v0}, Lru/stalker/anomaly/TalkOverlay;->setShown(Z)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 21

    move-object/from16 v0, p0

    .line 510
    invoke-virtual {v0}, Lru/stalker/anomaly/TalkOverlay;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lru/stalker/anomaly/TalkOverlay;->getHeight()I

    move-result v2

    .line 511
    iget-object v3, v0, Lru/stalker/anomaly/TalkOverlay;->shade:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/LinearGradient;

    int-to-float v8, v2

    const v2, 0x3ec28f5c    # 0.38f

    mul-float v6, v8, v2

    const/high16 v2, -0x56000000

    const/high16 v5, -0x1a000000

    const/4 v7, 0x0

    filled-new-array {v7, v2, v5}, [I

    move-result-object v9

    const/4 v2, 0x3

    new-array v10, v2, [F

    fill-array-data v10, :array_0

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    int-to-float v12, v1

    .line 513
    iget-object v10, v0, Lru/stalker/anomaly/TalkOverlay;->shade:Landroid/graphics/Paint;

    move v7, v6

    const/4 v6, 0x0

    move-object/from16 v5, p1

    move v9, v8

    move v8, v12

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v8, v9

    .line 514
    iget-object v1, v0, Lru/stalker/anomaly/TalkOverlay;->shade:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/LinearGradient;

    const v2, 0x3e4ccccd    # 0.2f

    mul-float v17, v8, v2

    const/16 v19, 0x0

    sget-object v20, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/high16 v18, -0x78000000

    invoke-direct/range {v13 .. v20}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v1, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v11, 0x0

    .line 515
    iget-object v14, v0, Lru/stalker/anomaly/TalkOverlay;->shade:Landroid/graphics/Paint;

    const/4 v10, 0x0

    move-object/from16 v9, p1

    move/from16 v13, v17

    invoke-virtual/range {v9 .. v14}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 516
    invoke-super/range {p0 .. p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void

    :array_0
    .array-data 4
        0x0
        0x3f0ccccd    # 0.55f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 469
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 470
    new-instance p1, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda7;

    invoke-direct {p1, p0}, Lru/stalker/anomaly/TalkOverlay$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/TalkOverlay;)V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/TalkOverlay;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method showing()Z
    .locals 1

    .line 198
    iget-boolean v0, p0, Lru/stalker/anomaly/TalkOverlay;->shown:Z

    return v0
.end method

.method start()V
    .locals 2

    .line 192
    iget-boolean v0, p0, Lru/stalker/anomaly/TalkOverlay;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 193
    iput-boolean v0, p0, Lru/stalker/anomaly/TalkOverlay;->running:Z

    .line 194
    :try_start_0
    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->nativeTalkOverlay(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 195
    iget-object v0, p0, Lru/stalker/anomaly/TalkOverlay;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    const/4 v0, 0x0

    .line 194
    iput-boolean v0, p0, Lru/stalker/anomaly/TalkOverlay;->running:Z

    return-void
.end method

.method stop()V
    .locals 3

    const/4 v0, 0x0

    .line 201
    iput-boolean v0, p0, Lru/stalker/anomaly/TalkOverlay;->running:Z

    .line 202
    iget-object v1, p0, Lru/stalker/anomaly/TalkOverlay;->h:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/anomaly/TalkOverlay;->poll:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 203
    :try_start_0
    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->nativeTalkOverlay(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
