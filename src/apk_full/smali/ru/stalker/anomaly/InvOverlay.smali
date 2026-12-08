.class final Lru/stalker/anomaly/InvOverlay;
.super Landroid/widget/FrameLayout;
.source "InvOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/InvOverlay$Listener;,
        Lru/stalker/anomaly/InvOverlay$Item;,
        Lru/stalker/anomaly/InvOverlay$Shelf;,
        Lru/stalker/anomaly/InvOverlay$Doll;,
        Lru/stalker/anomaly/InvOverlay$BigIcon;,
        Lru/stalker/anomaly/InvOverlay$Portrait;,
        Lru/stalker/anomaly/InvOverlay$SolidFrame;,
        Lru/stalker/anomaly/InvOverlay$Tile;,
        Lru/stalker/anomaly/InvOverlay$IconRes;
    }
.end annotation


# static fields
.field private static final AMBER:I = -0x174dc6

.field private static final A_ATTACH:I = 0xf

.field private static final A_BAG:I = 0x3

.field private static final A_BELT:I = 0x4

.field private static final A_CLOSE:I = 0xb

.field private static final A_DEAL:I = 0xe

.field private static final A_DETACH:I = 0x10

.field private static final A_DROP:I = 0x5

.field private static final A_EQUIP:I = 0x2

.field private static final A_PUT:I = 0x9

.field private static final A_TAKE:I = 0x8

.field private static final A_TAKE_ALL:I = 0xa

.field private static final A_TO_BUY:I = 0x6

.field private static final A_TO_SELL:I = 0x7

.field private static final A_UNDEAL:I = 0xd

.field private static final A_UNLOAD:I = 0xc

.field private static final A_USE:I = 0x1

.field private static final CATS:[[Ljava/lang/String;

.field private static final CAT_ORDER:Ljava/lang/String; = "wpn ammo gear med food art misc"

.field private static final COND:Landroid/graphics/Typeface;

.field private static final COND_REG:Landroid/graphics/Typeface;

.field private static final CREAM:I = -0xd1528

.field private static final DIM:I = -0x838b9a

.field private static final GREEN:I = -0x804db6

.field private static final GREY:I = -0x4f5768

.field static final HELMETS:Z = false

.field private static final INK:I = -0xe5ebf6

.field static final PREF:Ljava/lang/String; = "touch_windows_on"

.field private static final RED:I = -0x26a8c1

.field private static final TILE_ORDER:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lru/stalker/anomaly/InvOverlay$Tile;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private bag:Lru/stalker/anomaly/InvOverlay$Shelf;

.field private buyTotal:Landroid/widget/TextView;

.field private catBar:Landroid/widget/LinearLayout;

.field private catFilter:Ljava/lang/String;

.field private content:Landroid/widget/FrameLayout;

.field private final d:F

.field private dBtn1:Landroid/widget/TextView;

.field private dBtn2:Landroid/widget/TextView;

.field private dBtnMid:Landroid/widget/TextView;

.field private dCondBar:Landroid/view/View;

.field private dCondPct:Landroid/widget/TextView;

.field private dCondRow:Landroid/view/View;

.field private dCondTrack:Landroid/view/View;

.field private dDesc:Landroid/widget/TextView;

.field private dIcon:Lru/stalker/anomaly/InvOverlay$BigIcon;

.field private dName:Landroid/widget/TextView;

.field private dStat1:Landroid/widget/TextView;

.field private dealBtn:Landroid/widget/TextView;

.field private detail:Landroid/widget/FrameLayout;

.field private doll:Lru/stalker/anomaly/InvOverlay$Doll;

.field private final h:Landroid/os/Handler;

.field private head:[Ljava/lang/String;

.field private final icons:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/InvOverlay$Item;",
            ">;"
        }
    .end annotation
.end field

.field private leftFilter:Ljava/lang/String;

.field private leftMoney:Landroid/widget/TextView;

.field private leftName:Landroid/widget/TextView;

.field private leftPortrait:Lru/stalker/anomaly/InvOverlay$Portrait;

.field private leftRole:Landroid/widget/TextView;

.field private leftShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

.field private final listener:Lru/stalker/anomaly/InvOverlay$Listener;

.field private mode:I

.field private moneyTop:Landroid/widget/TextView;

.field private final poll:Ljava/lang/Runnable;

.field private rightFilter:Ljava/lang/String;

.field private rightMoney:Landroid/widget/TextView;

.field private rightName:Landroid/widget/TextView;

.field private rightPortrait:Lru/stalker/anomaly/InvOverlay$Portrait;

.field private rightShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

.field private running:Z

.field private selectedId:I

.field private sellTotal:Landroid/widget/TextView;

.field private shown:Z

.field private titleSub:Landroid/widget/TextView;

.field private version:I


# direct methods
.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/anomaly/InvOverlay;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/InvOverlay;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgeticons(Lru/stalker/anomaly/InvOverlay;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/InvOverlay;->icons:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmode(Lru/stalker/anomaly/InvOverlay;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/InvOverlay;->mode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Lru/stalker/anomaly/InvOverlay;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/InvOverlay;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetselectedId(Lru/stalker/anomaly/InvOverlay;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/InvOverlay;->selectedId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lru/stalker/anomaly/InvOverlay;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/InvOverlay;->shown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetversion(Lru/stalker/anomaly/InvOverlay;)I
    .locals 0

    iget p0, p0, Lru/stalker/anomaly/InvOverlay;->version:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mapply(Lru/stalker/anomaly/InvOverlay;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/InvOverlay;->apply(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdp(Lru/stalker/anomaly/InvOverlay;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdrawCond(Lru/stalker/anomaly/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lru/stalker/anomaly/InvOverlay;->drawCond(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdrawFit(Lru/stalker/anomaly/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lru/stalker/anomaly/InvOverlay;->drawFit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mselect(Lru/stalker/anomaly/InvOverlay;Lru/stalker/anomaly/InvOverlay$Item;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/InvOverlay;->select(Lru/stalker/anomaly/InvOverlay$Item;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowDetail(Lru/stalker/anomaly/InvOverlay;Lru/stalker/anomaly/InvOverlay$Tile;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/InvOverlay;->showDetail(Lru/stalker/anomaly/InvOverlay$Tile;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtapTile(Lru/stalker/anomaly/InvOverlay;Lru/stalker/anomaly/InvOverlay$Tile;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/InvOverlay;->tapTile(Lru/stalker/anomaly/InvOverlay$Tile;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetCOND()Landroid/graphics/Typeface;
    .locals 1

    sget-object v0, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smrub(I)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/anomaly/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 11

    .line 51
    sget-object v0, Lru/stalker/anomaly/CsHome;->COND:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    sget-object v0, Lru/stalker/anomaly/CsHome;->COND_REG:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/anomaly/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    .line 351
    new-instance v0, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda11;

    invoke-direct {v0}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda11;-><init>()V

    sput-object v0, Lru/stalker/anomaly/InvOverlay;->TILE_ORDER:Ljava/util/Comparator;

    .line 445
    const-string v0, "\u0412\u0421\u0415 \u041f\u0420\u0415\u0414\u041c\u0415\u0422\u042b"

    const-string v1, "sh_i_home"

    const-string v2, "all"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "\u041e\u0420\u0423\u0416\u0418\u0415"

    const-string v1, "sh_i_weapons"

    const-string v2, "wpn"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "\u0411\u041e\u0415\u041f\u0420\u0418\u041f\u0410\u0421\u042b"

    const-string v1, "sh_i_ammo"

    const-string v2, "ammo"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "\u0421\u041d\u0410\u0420\u042f\u0416\u0415\u041d\u0418\u0415"

    const-string v1, "sh_i_armor"

    const-string v2, "gear"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "\u041c\u0415\u0414\u0418\u0426\u0418\u041d\u0410"

    const-string v1, "sh_i_med"

    const-string v2, "med"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "\u0415\u0414\u0410 \u0418 \u041f\u0418\u0422\u042c\u0401"

    const-string v1, "sh_i_food"

    const-string v2, "food"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "\u0410\u0420\u0422\u0415\u0424\u0410\u041a\u0422\u042b"

    const-string v1, "sh_i_arts"

    const-string v2, "art"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "\u041f\u0420\u041e\u0427\u0415\u0415"

    const-string v1, "sh_i_gear"

    const-string v2, "misc"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v10

    filled-new-array/range {v3 .. v10}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/InvOverlay;->CATS:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/InvOverlay$Listener;)V
    .locals 3

    .line 87
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay;->h:Landroid/os/Handler;

    const/4 v0, -0x1

    .line 68
    iput v0, p0, Lru/stalker/anomaly/InvOverlay;->version:I

    iput v0, p0, Lru/stalker/anomaly/InvOverlay;->mode:I

    .line 70
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/InvOverlay;->icons:Ljava/util/Map;

    .line 71
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/InvOverlay;->items:Ljava/util/List;

    const/4 v1, 0x0

    .line 72
    new-array v2, v1, [Ljava/lang/String;

    iput-object v2, p0, Lru/stalker/anomaly/InvOverlay;->head:[Ljava/lang/String;

    .line 73
    const-string v2, "all"

    iput-object v2, p0, Lru/stalker/anomaly/InvOverlay;->leftFilter:Ljava/lang/String;

    iput-object v2, p0, Lru/stalker/anomaly/InvOverlay;->rightFilter:Ljava/lang/String;

    .line 74
    iput v0, p0, Lru/stalker/anomaly/InvOverlay;->selectedId:I

    .line 116
    new-instance v0, Lru/stalker/anomaly/InvOverlay$1;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/InvOverlay$1;-><init>(Lru/stalker/anomaly/InvOverlay;)V

    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay;->poll:Ljava/lang/Runnable;

    .line 449
    iput-object v2, p0, Lru/stalker/anomaly/InvOverlay;->catFilter:Ljava/lang/String;

    .line 88
    iput-object p2, p0, Lru/stalker/anomaly/InvOverlay;->listener:Lru/stalker/anomaly/InvOverlay$Listener;

    .line 89
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lru/stalker/anomaly/InvOverlay;->d:F

    const/16 p1, 0x8

    .line 90
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/InvOverlay;->setVisibility(I)V

    .line 91
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/InvOverlay;->setWillNotDraw(Z)V

    const/4 p1, 0x1

    .line 92
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/InvOverlay;->setClickable(Z)V

    return-void
.end method

.method private act(III)V
    .locals 0

    .line 209
    :try_start_0
    invoke-static {p1, p2, p3}, Lru/stalker/anomaly/GameActivity;->nativeInvAction(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 p1, 0x1

    .line 210
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/InvOverlay;->performHapticFeedback(I)Z

    return-void
.end method

.method private addAct(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V
    .locals 4

    if-eqz p4, :cond_0

    const v0, -0xe5ebf6

    goto :goto_0

    :cond_0
    const v0, -0xd1528

    .line 1152
    :goto_0
    sget-object v1, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 1153
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p3, 0x11

    .line 1154
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setGravity(I)V

    const p3, 0x3d4ccccd    # 0.05f

    .line 1155
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 p3, 0x41d00000    # 26.0f

    const/high16 v1, 0x41600000    # 14.0f

    if-eqz p4, :cond_1

    move v3, p3

    goto :goto_1

    :cond_1
    move v3, v1

    .line 1156
    :goto_1
    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    if-eqz p4, :cond_2

    goto :goto_2

    :cond_2
    move p3, v1

    :goto_2
    invoke-direct {p0, p3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p3

    const/4 v1, 0x0

    invoke-virtual {v0, v3, v1, p3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz p4, :cond_3

    .line 1157
    new-instance p3, Lru/stalker/anomaly/ShopHome$FrameBg;

    sget-object p4, Lru/stalker/anomaly/ShopHome;->BUY:Lru/stalker/anomaly/ShopHome$Frame;

    invoke-direct {p3, p1, p4, v2}, Lru/stalker/anomaly/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Frame;F)V

    goto :goto_3

    :cond_3
    const p1, -0x33ebeef4    # -3.8814768E7f

    const p3, -0x66174dc6

    invoke-direct {p0, p1, p3}, Lru/stalker/anomaly/InvOverlay;->pressable(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p3

    :goto_3
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1158
    new-instance p1, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda6;

    invoke-direct {p1, p0, p5}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/InvOverlay;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1159
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42100000    # 36.0f

    invoke-direct {p0, p3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p3

    const/4 p4, -0x2

    invoke-direct {p1, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1160
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p3

    if-lez p3, :cond_4

    const/high16 p3, 0x41200000    # 10.0f

    invoke-direct {p0, p3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1161
    :cond_4
    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private apply(Ljava/lang/String;)V
    .locals 12

    .line 131
    const-string v0, "\u001e"

    const/4 v1, -0x1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    .line 132
    :try_start_0
    aget-object v2, p1, v0

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lru/stalker/anomaly/InvOverlay;->version:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 133
    array-length v2, p1

    const/4 v3, 0x2

    if-lt v2, v3, :cond_9

    const/4 v2, 0x1

    aget-object v4, p1, v2

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_2

    .line 134
    :cond_0
    aget-object v4, p1, v2

    const-string v5, "\u001f"

    invoke-virtual {v4, v5, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/InvOverlay;->head:[Ljava/lang/String;

    .line 135
    array-length v4, v4

    const/16 v6, 0x8

    if-ge v4, v6, :cond_1

    invoke-direct {p0, v0}, Lru/stalker/anomaly/InvOverlay;->setShown(Z)V

    return-void

    .line 136
    :cond_1
    invoke-direct {p0, v0}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 137
    iget-object v7, p0, Lru/stalker/anomaly/InvOverlay;->items:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->clear()V

    move v7, v3

    .line 138
    :goto_0
    array-length v8, p1

    if-ge v7, v8, :cond_6

    .line 139
    aget-object v8, p1, v7

    .line 140
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_5

    invoke-virtual {v8, v0}, Ljava/lang/String;->charAt(I)C

    move-result v9

    const/16 v10, 0x49

    if-eq v9, v10, :cond_2

    goto/16 :goto_1

    .line 141
    :cond_2
    invoke-virtual {v8, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v5, v1}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v8

    .line 142
    array-length v9, v8

    const/16 v10, 0xb

    if-ge v9, v10, :cond_3

    goto/16 :goto_1

    .line 143
    :cond_3
    new-instance v9, Lru/stalker/anomaly/InvOverlay$Item;

    invoke-direct {v9}, Lru/stalker/anomaly/InvOverlay$Item;-><init>()V

    .line 144
    aget-object v10, v8, v0

    iput-object v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    .line 145
    aget-object v10, v8, v2

    invoke-static {v10}, Lru/stalker/anomaly/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v10

    iput v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    .line 146
    aget-object v10, v8, v3

    iput-object v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->section:Ljava/lang/String;

    const/4 v10, 0x3

    .line 147
    aget-object v10, v8, v10

    invoke-static {v10}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->name:Ljava/lang/String;

    const/4 v10, 0x4

    .line 148
    aget-object v10, v8, v10

    invoke-static {v10}, Lru/stalker/anomaly/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    iput v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->count:I

    const/4 v10, 0x5

    .line 149
    aget-object v10, v8, v10

    invoke-static {v10}, Lru/stalker/anomaly/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v10

    iput v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    const/4 v10, 0x6

    .line 150
    aget-object v10, v8, v10

    invoke-static {v10}, Lru/stalker/anomaly/InvOverlay;->parseFloat(Ljava/lang/String;)F

    move-result v10

    iput v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->weight:F

    const/4 v10, 0x7

    .line 151
    aget-object v10, v8, v10

    invoke-static {v10}, Lru/stalker/anomaly/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v10

    iput v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->price:I

    .line 152
    aget-object v10, v8, v6

    iput-object v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->icon:Ljava/lang/String;

    const/16 v10, 0x9

    .line 153
    aget-object v10, v8, v10

    iput-object v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->flags:Ljava/lang/String;

    const/16 v10, 0xa

    .line 154
    aget-object v8, v8, v10

    invoke-static {v8}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Lru/stalker/anomaly/InvOverlay$Item;->desc:Ljava/lang/String;

    .line 155
    iget-object v8, v9, Lru/stalker/anomaly/InvOverlay$Item;->icon:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4

    iget-object v8, p0, Lru/stalker/anomaly/InvOverlay;->icons:Ljava/util/Map;

    iget-object v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->icon:Ljava/lang/String;

    invoke-interface {v8, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 156
    iget-object v8, p0, Lru/stalker/anomaly/InvOverlay;->icons:Ljava/util/Map;

    iget-object v10, v9, Lru/stalker/anomaly/InvOverlay$Item;->icon:Ljava/lang/String;

    const/4 v11, 0x0

    invoke-interface {v8, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    iget-object v8, v9, Lru/stalker/anomaly/InvOverlay$Item;->icon:Ljava/lang/String;

    .line 158
    new-instance v10, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda7;

    invoke-direct {v10, p0, v8}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/InvOverlay;Ljava/lang/String;)V

    invoke-static {v8, v10}, Lru/stalker/anomaly/TalkOverlay$Icons;->load(Ljava/lang/String;Lru/stalker/anomaly/TalkOverlay$Icons$Done;)V

    .line 160
    :cond_4
    iget-object v8, p0, Lru/stalker/anomaly/InvOverlay;->items:Ljava/util/List;

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 162
    :cond_6
    iget p1, p0, Lru/stalker/anomaly/InvOverlay;->mode:I

    if-ne v4, p1, :cond_7

    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->content:Landroid/widget/FrameLayout;

    if-nez p1, :cond_8

    :cond_7
    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->build(I)V

    .line 163
    :cond_8
    invoke-direct {p0}, Lru/stalker/anomaly/InvOverlay;->bind()V

    .line 164
    invoke-direct {p0, v2}, Lru/stalker/anomaly/InvOverlay;->setShown(Z)V

    return-void

    .line 133
    :cond_9
    :goto_2
    invoke-direct {p0, v0}, Lru/stalker/anomaly/InvOverlay;->setShown(Z)V

    :catch_0
    return-void
.end method

.method private bigBtn(Landroid/content/Context;Z)Landroid/widget/TextView;
    .locals 3

    if-eqz p2, :cond_0

    const v0, -0xe5ebf6

    goto :goto_0

    :cond_0
    const v0, -0xd1528

    .line 1165
    :goto_0
    sget-object v1, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    .line 1166
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const v1, 0x3d4ccccd    # 0.05f

    .line 1167
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    if-eqz p2, :cond_1

    .line 1168
    new-instance p2, Lru/stalker/anomaly/ShopHome$FrameBg;

    sget-object v1, Lru/stalker/anomaly/ShopHome;->BUY:Lru/stalker/anomaly/ShopHome$Frame;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p2, p1, v1, v2}, Lru/stalker/anomaly/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Frame;F)V

    goto :goto_1

    :cond_1
    const p1, -0x1fe9ebf0

    const p2, -0x33174dc6    # -1.21999824E8f

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/InvOverlay;->pressable(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p2

    :goto_1
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private bind()V
    .locals 2

    .line 189
    iget v0, p0, Lru/stalker/anomaly/InvOverlay;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lru/stalker/anomaly/InvOverlay;->bindDoll()V

    return-void

    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/InvOverlay;->bindVitrines()V

    return-void
.end method

.method private bindDoll()V
    .locals 8

    .line 581
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->moneyTop:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lru/stalker/anomaly/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    move v1, v0

    .line 582
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/InvOverlay;->catBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 583
    iget-object v2, p0, Lru/stalker/anomaly/InvOverlay;->catBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 584
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->catFilter:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    if-eqz v3, :cond_0

    const/high16 v3, 0x40000000    # 2.0f

    .line 585
    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    const v5, -0xfc5d3ee

    const v6, -0x174dc6

    goto :goto_1

    :cond_0
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    const v5, -0x33ebeef4    # -3.8814768E7f

    const v6, 0x553a3428

    :goto_1
    invoke-direct {p0, v5, v6, v3, v4}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 587
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 588
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 589
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 590
    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay;->items:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/InvOverlay$Item;

    .line 591
    iget-object v6, v5, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v7, "s"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, v5, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    invoke-interface {v2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 592
    :cond_3
    iget-object v6, v5, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v7, "b"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 593
    :cond_4
    iget-object v6, p0, Lru/stalker/anomaly/InvOverlay;->catFilter:Ljava/lang/String;

    invoke-direct {p0, v5, v6}, Lru/stalker/anomaly/InvOverlay;->matches(Lru/stalker/anomaly/InvOverlay$Item;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 595
    :cond_5
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 596
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/InvOverlay$Item;

    new-instance v6, Lru/stalker/anomaly/InvOverlay$Tile;

    invoke-direct {v6}, Lru/stalker/anomaly/InvOverlay$Tile;-><init>()V

    iput-object v5, v6, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    iget v5, v5, Lru/stalker/anomaly/InvOverlay$Item;->count:I

    iput v5, v6, Lru/stalker/anomaly/InvOverlay$Tile;->free:I

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 597
    :cond_6
    sget-object v1, Lru/stalker/anomaly/InvOverlay;->TILE_ORDER:Ljava/util/Comparator;

    invoke-interface {v4, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 598
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay;->bag:Lru/stalker/anomaly/InvOverlay$Shelf;

    invoke-virtual {v1, v4}, Lru/stalker/anomaly/InvOverlay$Shelf;->set(Ljava/util/List;)V

    .line 599
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay;->doll:Lru/stalker/anomaly/InvOverlay$Doll;

    invoke-virtual {v1, v2, v3}, Lru/stalker/anomaly/InvOverlay$Doll;->set(Ljava/util/Map;Ljava/util/List;)V

    .line 601
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_7
    :goto_4
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/InvOverlay$Item;

    iget v5, v3, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    iget v6, p0, Lru/stalker/anomaly/InvOverlay;->selectedId:I

    if-ne v5, v6, :cond_7

    move-object v2, v3

    goto :goto_4

    :cond_8
    if-nez v2, :cond_9

    .line 602
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/InvOverlay$Tile;

    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    iget v0, v2, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    iput v0, p0, Lru/stalker/anomaly/InvOverlay;->selectedId:I

    .line 603
    :cond_9
    invoke-direct {p0, v2}, Lru/stalker/anomaly/InvOverlay;->showSelected(Lru/stalker/anomaly/InvOverlay$Item;)V

    return-void
.end method

.method private bindVitrines()V
    .locals 11

    .line 302
    iget v0, p0, Lru/stalker/anomaly/InvOverlay;->mode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 303
    :goto_0
    invoke-direct {p0, v2}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x3

    .line 304
    invoke-direct {p0, v5}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 305
    iget-object v6, p0, Lru/stalker/anomaly/InvOverlay;->moneyTop:Landroid/widget/TextView;

    invoke-static {v4}, Lru/stalker/anomaly/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    iget-object v6, p0, Lru/stalker/anomaly/InvOverlay;->titleSub:Landroid/widget/TextView;

    const/16 v7, 0xb

    if-eqz v0, :cond_2

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_1

    const-string v8, "\u0422\u043e\u0440\u0433\u043e\u0432\u0435\u0446"

    goto :goto_1

    :cond_1
    move-object v8, v5

    :goto_1
    invoke-direct {p0, v7}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lru/stalker/anomaly/TalkOverlay;->factionName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u00b7 "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    .line 307
    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_3

    const-string v8, "\u0422\u0430\u0439\u043d\u0438\u043a"

    goto :goto_2

    :cond_3
    move-object v8, v5

    .line 306
    :goto_2
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    iget-object v6, p0, Lru/stalker/anomaly/InvOverlay;->leftName:Landroid/widget/TextView;

    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_4

    const-string v8, "\u0422\u0410\u0419\u041d\u0418\u041a"

    goto :goto_3

    :cond_4
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_3
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 309
    iget-object v6, p0, Lru/stalker/anomaly/InvOverlay;->leftRole:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    invoke-direct {p0, v7}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/TalkOverlay;->factionName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0422\u043e\u0440\u0433\u043e\u0432\u0435\u0446 \u00b7 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_4

    :cond_5
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_6

    const-string v5, "\u042f\u0449\u0438\u043a"

    goto :goto_4

    :cond_6
    const-string v5, "\u0422\u0435\u043b\u043e"

    :goto_4
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    iget-object v5, p0, Lru/stalker/anomaly/InvOverlay;->leftMoney:Landroid/widget/TextView;

    if-eqz v5, :cond_8

    if-eqz v0, :cond_7

    if-ltz v3, :cond_7

    invoke-static {v3}, Lru/stalker/anomaly/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    :cond_7
    const-string v3, ""

    :goto_5
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 311
    :cond_8
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->rightName:Landroid/widget/TextView;

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_9

    const-string v5, "\u0412\u042b"

    goto :goto_6

    :cond_9
    invoke-direct {p0, v5}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_6
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 312
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->rightMoney:Landroid/widget/TextView;

    invoke-static {v4}, Lru/stalker/anomaly/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 313
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->leftPortrait:Lru/stalker/anomaly/InvOverlay$Portrait;

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/InvOverlay$Portrait;->setSpec(Ljava/lang/String;)V

    .line 314
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->rightPortrait:Lru/stalker/anomaly/InvOverlay$Portrait;

    const/4 v4, 0x7

    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/InvOverlay$Portrait;->setSpec(Ljava/lang/String;)V

    .line 315
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 316
    iget-object v5, p0, Lru/stalker/anomaly/InvOverlay;->items:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_a
    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/anomaly/InvOverlay$Item;

    .line 317
    iget-object v7, v6, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v8, "r"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    iget-object v7, v6, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v8, "rs"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    goto :goto_8

    .line 319
    :cond_b
    iget-object v7, p0, Lru/stalker/anomaly/InvOverlay;->leftFilter:Ljava/lang/String;

    invoke-direct {p0, v6, v7}, Lru/stalker/anomaly/InvOverlay;->matches(Lru/stalker/anomaly/InvOverlay$Item;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 318
    :cond_c
    :goto_8
    iget-object v7, p0, Lru/stalker/anomaly/InvOverlay;->rightFilter:Ljava/lang/String;

    invoke-direct {p0, v6, v7}, Lru/stalker/anomaly/InvOverlay;->matches(Lru/stalker/anomaly/InvOverlay$Item;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 321
    :cond_d
    iget-object v5, p0, Lru/stalker/anomaly/InvOverlay;->leftShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->merge(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v5, v3}, Lru/stalker/anomaly/InvOverlay$Shelf;->set(Ljava/util/List;)V

    .line 322
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->rightShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->merge(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/InvOverlay$Shelf;->set(Ljava/util/List;)V

    if-eqz v0, :cond_11

    const/16 v0, 0x8

    .line 324
    invoke-direct {p0, v0}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v3, 0x9

    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 325
    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay;->buyTotal:Landroid/widget/TextView;

    invoke-static {v0}, Lru/stalker/anomaly/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 326
    iget-object v4, p0, Lru/stalker/anomaly/InvOverlay;->sellTotal:Landroid/widget/TextView;

    invoke-static {v3}, Lru/stalker/anomaly/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-gtz v0, :cond_e

    if-lez v3, :cond_f

    :cond_e
    move v1, v2

    .line 328
    :cond_f
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_10

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_9

    :cond_10
    const v2, 0x3ee66666    # 0.45f

    :goto_9
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 329
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_11
    return-void
.end method

.method private build(I)V
    .locals 3

    .line 177
    iput p1, p0, Lru/stalker/anomaly/InvOverlay;->mode:I

    const/4 v0, -0x1

    .line 178
    iput v0, p0, Lru/stalker/anomaly/InvOverlay;->selectedId:I

    .line 179
    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay;->removeAllViews()V

    .line 180
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/anomaly/InvOverlay;->content:Landroid/widget/FrameLayout;

    .line 181
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v2}, Lru/stalker/anomaly/InvOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    .line 182
    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay;->bag:Lru/stalker/anomaly/InvOverlay$Shelf;

    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay;->rightShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay;->leftShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

    .line 183
    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay;->doll:Lru/stalker/anomaly/InvOverlay$Doll;

    .line 184
    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 185
    invoke-direct {p0}, Lru/stalker/anomaly/InvOverlay;->buildDoll()V

    return-void

    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/InvOverlay;->buildVitrines()V

    return-void
.end method

.method private buildDoll()V
    .locals 18

    move-object/from16 v0, p0

    .line 456
    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 457
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 458
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 459
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v7

    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v2, v5, v7, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 460
    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay;->content:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 461
    const-string v5, "\u0420\u042e\u041a\u0417\u0410\u041a"

    invoke-direct {v0, v1, v5}, Lru/stalker/anomaly/InvOverlay;->topBar(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42200000    # 40.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v10

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 462
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    .line 463
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 464
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v8, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 465
    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 466
    invoke-virtual {v2, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 469
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/InvOverlay;->catBar:Landroid/widget/LinearLayout;

    .line 470
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 471
    sget-object v2, Lru/stalker/anomaly/InvOverlay;->CATS:[[Ljava/lang/String;

    array-length v10, v2

    move v12, v7

    :goto_0
    const/16 v14, 0x10

    const v15, -0xd1528

    const/16 v16, 0x2

    const/high16 v4, 0x41200000    # 10.0f

    if-ge v12, v10, :cond_0

    aget-object v13, v2, v12

    .line 472
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 473
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 474
    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 475
    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v14

    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v11

    invoke-virtual {v8, v14, v7, v11, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 476
    aget-object v11, v13, v7

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 477
    new-instance v11, Lru/stalker/anomaly/InvOverlay$IconRes;

    aget-object v14, v13, v16

    invoke-direct {v11, v0, v1, v14}, Lru/stalker/anomaly/InvOverlay$IconRes;-><init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;Ljava/lang/String;)V

    .line 478
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41a00000    # 20.0f

    move/from16 v17, v3

    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v6

    invoke-direct {v14, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    sget-object v3, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v4, v15, v3}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 480
    aget-object v4, v13, v17

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 481
    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-virtual {v3, v4, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    move/from16 v4, v17

    .line 482
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 483
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 484
    new-instance v3, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0, v13}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/InvOverlay;[Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 485
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40400000    # 3.0f

    .line 486
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 487
    iget-object v4, v0, Lru/stalker/anomaly/InvOverlay;->catBar:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x1

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v6, 0x40800000    # 4.0f

    const/4 v8, -0x1

    const/high16 v11, 0x3f800000    # 1.0f

    goto/16 :goto_0

    .line 489
    :cond_0
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay;->catBar:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42e00000    # 112.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v6

    const/4 v8, -0x1

    invoke-direct {v3, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 492
    new-instance v2, Lru/stalker/anomaly/InvOverlay$Doll;

    invoke-direct {v2, v0, v1}, Lru/stalker/anomaly/InvOverlay$Doll;-><init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/InvOverlay;->doll:Lru/stalker/anomaly/InvOverlay$Doll;

    .line 493
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v3, 0x3ee147ae    # 0.44f

    invoke-direct {v2, v7, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 494
    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 495
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay;->doll:Lru/stalker/anomaly/InvOverlay$Doll;

    invoke-virtual {v5, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 498
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 499
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 500
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3f0f5c29    # 0.56f

    invoke-direct {v3, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 501
    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 502
    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 503
    invoke-direct {v0, v1}, Lru/stalker/anomaly/InvOverlay;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 504
    sget-object v5, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v6, 0x41300000    # 11.0f

    const v8, -0x4f5768

    invoke-direct {v0, v1, v6, v8, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v10

    .line 505
    const-string v11, "\u0421\u041e\u0414\u0415\u0420\u0416\u0418\u041c\u041e\u0415 \u0420\u042e\u041a\u0417\u0410\u041a\u0410"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v11, 0x3da3d70a    # 0.08f

    .line 506
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 507
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 508
    new-instance v10, Lru/stalker/anomaly/InvOverlay$Shelf;

    const/4 v11, 0x6

    invoke-direct {v10, v0, v1, v11, v7}, Lru/stalker/anomaly/InvOverlay$Shelf;-><init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;IZ)V

    iput-object v10, v0, Lru/stalker/anomaly/InvOverlay;->bag:Lru/stalker/anomaly/InvOverlay$Shelf;

    .line 509
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v11, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v12, 0x40800000    # 4.0f

    .line 510
    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v13

    iput v13, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 511
    iget-object v12, v0, Lru/stalker/anomaly/InvOverlay;->bag:Lru/stalker/anomaly/InvOverlay$Shelf;

    invoke-direct {v0, v1, v12}, Lru/stalker/anomaly/InvOverlay;->scroll(Landroid/content/Context;Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v12

    invoke-virtual {v3, v12, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 512
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const v12, 0x3f051eb8    # 0.52f

    invoke-direct {v10, v11, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 514
    invoke-direct {v0, v1}, Lru/stalker/anomaly/InvOverlay;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 515
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v10, 0x41000000    # 8.0f

    .line 516
    invoke-direct {v0, v10}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v11

    const/high16 v12, 0x40e00000    # 7.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v0, v10}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v9

    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v3, v11, v13, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 517
    new-instance v9, Lru/stalker/anomaly/InvOverlay$BigIcon;

    const-string v10, ""

    invoke-direct {v9, v0, v1, v10}, Lru/stalker/anomaly/InvOverlay$BigIcon;-><init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;Ljava/lang/String;)V

    iput-object v9, v0, Lru/stalker/anomaly/InvOverlay;->dIcon:Lru/stalker/anomaly/InvOverlay$BigIcon;

    .line 518
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42e80000    # 116.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v11

    const/4 v13, -0x1

    invoke-direct {v10, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 519
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 520
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 521
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v11

    invoke-virtual {v9, v11, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v11, 0x41600000    # 14.0f

    .line 522
    invoke-direct {v0, v1, v11, v15, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lru/stalker/anomaly/InvOverlay;->dName:Landroid/widget/TextView;

    .line 523
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 524
    iget-object v11, v0, Lru/stalker/anomaly/InvOverlay;->dName:Landroid/widget/TextView;

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 525
    iget-object v11, v0, Lru/stalker/anomaly/InvOverlay;->dName:Landroid/widget/TextView;

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 526
    sget-object v11, Lru/stalker/anomaly/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v6, v8, v11}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/anomaly/InvOverlay;->dStat1:Landroid/widget/TextView;

    .line 527
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 528
    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay;->dStat1:Landroid/widget/TextView;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 529
    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay;->dStat1:Landroid/widget/TextView;

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v0, v10}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v6, v7, v13, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 530
    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay;->dStat1:Landroid/widget/TextView;

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 531
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 532
    iput-object v6, v0, Lru/stalker/anomaly/InvOverlay;->dCondRow:Landroid/view/View;

    .line 533
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 534
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 535
    invoke-direct {v0, v1, v4, v8, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v10

    .line 536
    const-string v13, "\u0421\u041e\u0421\u0422\u041e\u042f\u041d\u0418\u0415"

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 537
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 538
    new-instance v10, Landroid/widget/FrameLayout;

    invoke-direct {v10, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 539
    iput-object v10, v0, Lru/stalker/anomaly/InvOverlay;->dCondTrack:Landroid/view/View;

    const/high16 v13, 0x66000000

    const/high16 v14, 0x40400000    # 3.0f

    .line 540
    invoke-direct {v0, v14}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    invoke-direct {v0, v13, v7, v7, v8}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v10, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 541
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lru/stalker/anomaly/InvOverlay;->dCondBar:Landroid/view/View;

    const v13, -0x804db6

    .line 542
    invoke-direct {v0, v14}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v13, v7, v7, v4}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 543
    iget-object v4, v0, Lru/stalker/anomaly/InvOverlay;->dCondBar:Landroid/view/View;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v8, v7, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v4, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 544
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v4, v7, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v8, 0x41000000    # 8.0f

    .line 545
    invoke-direct {v0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v12

    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 546
    invoke-direct {v0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 547
    invoke-virtual {v6, v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 548
    invoke-direct {v0, v1, v4, v15, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/InvOverlay;->dCondPct:Landroid/widget/TextView;

    .line 549
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 550
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v5, -0x4f5768

    .line 551
    invoke-direct {v0, v1, v4, v5, v11}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/InvOverlay;->dDesc:Landroid/widget/TextView;

    const/high16 v14, 0x40400000    # 3.0f

    .line 552
    invoke-direct {v0, v14}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    invoke-virtual {v4, v7, v5, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 553
    iget-object v4, v0, Lru/stalker/anomaly/InvOverlay;->dDesc:Landroid/widget/TextView;

    move/from16 v5, v16

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 554
    iget-object v4, v0, Lru/stalker/anomaly/InvOverlay;->dDesc:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 555
    iget-object v4, v0, Lru/stalker/anomaly/InvOverlay;->dDesc:Landroid/widget/TextView;

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 556
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 557
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v10, 0x1

    .line 558
    invoke-direct {v0, v1, v10}, Lru/stalker/anomaly/InvOverlay;->bigBtn(Landroid/content/Context;Z)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/InvOverlay;->dBtn1:Landroid/widget/TextView;

    .line 559
    invoke-direct {v0, v1, v7}, Lru/stalker/anomaly/InvOverlay;->bigBtn(Landroid/content/Context;Z)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/InvOverlay;->dBtn2:Landroid/widget/TextView;

    .line 560
    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay;->dBtn1:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 561
    invoke-direct {v0, v1, v7}, Lru/stalker/anomaly/InvOverlay;->bigBtn(Landroid/content/Context;Z)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/anomaly/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    .line 562
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40c00000    # 6.0f

    .line 563
    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 564
    iget-object v10, v0, Lru/stalker/anomaly/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    invoke-virtual {v4, v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 565
    iget-object v5, v0, Lru/stalker/anomaly/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    const/16 v10, 0x8

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 566
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 567
    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 568
    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay;->dBtn2:Landroid/widget/TextView;

    invoke-virtual {v4, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 569
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 570
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x1

    invoke-direct {v1, v10, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 571
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    const/4 v8, -0x1

    invoke-direct {v1, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40800000    # 4.0f

    .line 572
    invoke-direct {v0, v5}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 573
    invoke-virtual {v9, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 574
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 575
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3ef5c28f    # 0.48f

    invoke-direct {v1, v8, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40c00000    # 6.0f

    .line 576
    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 577
    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildVitrines()V
    .locals 22

    move-object/from16 v0, p0

    .line 218
    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 219
    iget v2, v0, Lru/stalker/anomaly/InvOverlay;->mode:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x2

    if-ne v2, v9, :cond_0

    move v10, v7

    goto :goto_0

    :cond_0
    move v10, v8

    .line 220
    :goto_0
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 221
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 222
    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 223
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay;->content:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v4, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v10, :cond_1

    .line 225
    const-string v3, "\u0422\u041e\u0420\u0413\u041e\u0412\u041b\u042f"

    goto :goto_1

    :cond_1
    const-string v3, "\u041e\u0411\u042b\u0421\u041a"

    :goto_1
    invoke-direct {v0, v1, v3}, Lru/stalker/anomaly/InvOverlay;->topBar(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    invoke-direct {v4, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 228
    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 229
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v3, v13, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 230
    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 231
    invoke-virtual {v2, v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 234
    invoke-direct {v0, v1}, Lru/stalker/anomaly/InvOverlay;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 235
    new-instance v3, Lru/stalker/anomaly/InvOverlay$Portrait;

    invoke-direct {v3, v0, v1}, Lru/stalker/anomaly/InvOverlay$Portrait;-><init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/anomaly/InvOverlay;->leftPortrait:Lru/stalker/anomaly/InvOverlay$Portrait;

    .line 236
    sget-object v3, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v4, 0x41700000    # 15.0f

    const v5, -0xd1528

    invoke-direct {v0, v1, v4, v5, v3}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/anomaly/InvOverlay;->leftName:Landroid/widget/TextView;

    .line 237
    sget-object v6, Lru/stalker/anomaly/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v12, 0x41300000    # 11.0f

    const v9, -0x4f5768

    invoke-direct {v0, v1, v12, v9, v6}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/anomaly/InvOverlay;->leftRole:Landroid/widget/TextView;

    const/high16 v4, 0x41500000    # 13.0f

    const v9, -0x174dc6

    move-object/from16 v16, v6

    .line 238
    invoke-direct {v0, v1, v4, v9, v3}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/anomaly/InvOverlay;->leftMoney:Landroid/widget/TextView;

    move-object/from16 v17, v2

    .line 239
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay;->leftPortrait:Lru/stalker/anomaly/InvOverlay$Portrait;

    move-object/from16 v18, v3

    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay;->leftName:Landroid/widget/TextView;

    move/from16 v19, v4

    iget-object v4, v0, Lru/stalker/anomaly/InvOverlay;->leftRole:Landroid/widget/TextView;

    if-eqz v10, :cond_2

    const-string v20, "\u0423 \u0442\u043e\u0440\u0433\u043e\u0432\u0446\u0430:"

    goto :goto_2

    :cond_2
    const/16 v20, 0x0

    :goto_2
    move-object/from16 v21, v16

    move-object/from16 v9, v17

    move-object/from16 v12, v18

    move-object/from16 v5, v20

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/InvOverlay;->personCard(Landroid/content/Context;Lru/stalker/anomaly/InvOverlay$Portrait;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 240
    new-instance v2, Lru/stalker/anomaly/InvOverlay$Shelf;

    const/4 v3, 0x5

    invoke-direct {v2, v0, v1, v3, v7}, Lru/stalker/anomaly/InvOverlay$Shelf;-><init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;IZ)V

    iput-object v2, v0, Lru/stalker/anomaly/InvOverlay;->leftShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

    .line 241
    invoke-direct {v0, v1, v7}, Lru/stalker/anomaly/InvOverlay;->tabs(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay;->leftShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/InvOverlay;->scroll(Landroid/content/Context;Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v13, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 243
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3eca3d71    # 0.395f

    invoke-direct {v2, v8, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 246
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 247
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 248
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41100000    # 9.0f

    .line 249
    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v9

    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v11

    invoke-virtual {v5, v9, v3, v4, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 250
    new-instance v3, Lru/stalker/anomaly/InvOverlay$SolidFrame;

    const v4, -0x19eff1f5

    invoke-direct {v3, v1, v6, v4}, Lru/stalker/anomaly/InvOverlay$SolidFrame;-><init>(Landroid/content/Context;FI)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v10, :cond_3

    .line 252
    const-string v3, "\u041a\u0423\u041f\u0418\u0422\u042c:"

    const-string v4, "\u25b2"

    invoke-direct {v0, v1, v5, v3, v4}, Lru/stalker/anomaly/InvOverlay;->dealRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/InvOverlay;->buyTotal:Landroid/widget/TextView;

    .line 253
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, 0x553a3428

    .line 254
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 255
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v6

    invoke-direct {v4, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 256
    const-string v3, "\u041f\u0420\u041e\u0414\u0410\u0422\u042c:"

    const-string v4, "\u25bc"

    invoke-direct {v0, v1, v5, v3, v4}, Lru/stalker/anomaly/InvOverlay;->dealRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/InvOverlay;->sellTotal:Landroid/widget/TextView;

    :cond_3
    const/high16 v3, 0x41880000    # 17.0f

    const v4, -0xe5ebf6

    .line 258
    invoke-direct {v0, v1, v3, v4, v12}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    if-eqz v10, :cond_4

    .line 259
    const-string v4, "\u0421\u0414\u0415\u041b\u041a\u0410"

    goto :goto_3

    :cond_4
    const-string v4, "\u0412\u0417\u042f\u0422\u042c \u0412\u0421\u0401"

    :goto_3
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 260
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 261
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    const v6, 0x3d75c28f    # 0.06f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 262
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 263
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    const/16 v6, 0xa

    const/4 v9, 0x2

    invoke-virtual {v3, v6, v4, v7, v9}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 264
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    new-instance v6, Lru/stalker/anomaly/ShopHome$FrameBg;

    sget-object v9, Lru/stalker/anomaly/ShopHome;->BUY:Lru/stalker/anomaly/ShopHome$Frame;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v6, v1, v9, v11}, Lru/stalker/anomaly/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Frame;F)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 265
    sget-object v3, Lru/stalker/anomaly/ShopHome;->BUY:Lru/stalker/anomaly/ShopHome$Frame;

    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v3, v1, v6, v7}, Lru/stalker/anomaly/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v6

    add-int/2addr v3, v6

    .line 266
    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    invoke-virtual {v6, v3, v8, v3, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 267
    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    new-instance v6, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda3;

    invoke-direct {v6, v0, v10}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/InvOverlay;Z)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42300000    # 44.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v6

    invoke-direct {v3, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-eqz v10, :cond_5

    const/high16 v11, 0x41000000    # 8.0f

    goto :goto_4

    :cond_5
    const/4 v11, 0x0

    .line 272
    :goto_4
    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 273
    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay;->dealBtn:Landroid/widget/TextView;

    invoke-virtual {v5, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 274
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v13, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 275
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3e570a3d    # 0.21f

    invoke-direct {v3, v8, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40c00000    # 6.0f

    .line 276
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 277
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 278
    invoke-virtual {v14, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 281
    invoke-direct {v0, v1}, Lru/stalker/anomaly/InvOverlay;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 282
    new-instance v2, Lru/stalker/anomaly/InvOverlay$Portrait;

    invoke-direct {v2, v0, v1}, Lru/stalker/anomaly/InvOverlay$Portrait;-><init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/InvOverlay;->rightPortrait:Lru/stalker/anomaly/InvOverlay$Portrait;

    const v2, -0xd1528

    const/high16 v3, 0x41700000    # 15.0f

    .line 283
    invoke-direct {v0, v1, v3, v2, v12}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/anomaly/InvOverlay;->rightName:Landroid/widget/TextView;

    move-object/from16 v2, v21

    const v3, -0x4f5768

    const/high16 v4, 0x41300000    # 11.0f

    .line 284
    invoke-direct {v0, v1, v4, v3, v2}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 285
    const-string v2, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0x174dc6

    const/high16 v3, 0x41500000    # 13.0f

    .line 286
    invoke-direct {v0, v1, v3, v2, v12}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/anomaly/InvOverlay;->rightMoney:Landroid/widget/TextView;

    .line 287
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay;->rightPortrait:Lru/stalker/anomaly/InvOverlay$Portrait;

    iget-object v3, v0, Lru/stalker/anomaly/InvOverlay;->rightName:Landroid/widget/TextView;

    const-string v5, "\u041c\u043e\u0438 \u0434\u0435\u043d\u044c\u0433\u0438:"

    const v10, 0x3eca3d71    # 0.395f

    const/4 v11, 0x5

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/InvOverlay;->personCard(Landroid/content/Context;Lru/stalker/anomaly/InvOverlay$Portrait;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 288
    new-instance v2, Lru/stalker/anomaly/InvOverlay$Shelf;

    invoke-direct {v2, v0, v1, v11, v8}, Lru/stalker/anomaly/InvOverlay$Shelf;-><init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;IZ)V

    iput-object v2, v0, Lru/stalker/anomaly/InvOverlay;->rightShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

    .line 289
    invoke-direct {v0, v1, v8}, Lru/stalker/anomaly/InvOverlay;->tabs(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 290
    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay;->rightShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/InvOverlay;->scroll(Landroid/content/Context;Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 291
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    .line 294
    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 295
    iget-object v1, v0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    const/high16 v2, -0x50000000

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 296
    iget-object v1, v0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v7}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 297
    iget-object v1, v0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    new-instance v2, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda4;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/InvOverlay;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 298
    iget-object v1, v0, Lru/stalker/anomaly/InvOverlay;->content:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static category(Lru/stalker/anomaly/InvOverlay$Item;)Ljava/lang/String;
    .locals 3

    .line 1230
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Item;->section:Ljava/lang/String;

    .line 1231
    const-string v1, "ammo_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, "ammo"

    return-object p0

    .line 1232
    :cond_0
    const-string v1, "wpn_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "wpn_binoc"

    if-eqz v1, :cond_1

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_2

    :cond_1
    const-string v1, "grenade_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    const-string p0, "wpn"

    return-object p0

    .line 1233
    :cond_3
    const-string v1, "af_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p0, "art"

    return-object p0

    .line 1234
    :cond_4
    const-string v1, "outfit"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "helm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "detector"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "exo"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_9

    const-string v1, "device_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_9

    invoke-virtual {v0, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_1

    .line 1235
    :cond_5
    const-string v1, "medkit"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "bandage"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "antirad"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "drug_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const-string v1, "stimpack"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_6

    goto :goto_0

    :cond_6
    const/16 v0, 0x75

    .line 1236
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, "food"

    return-object p0

    .line 1237
    :cond_7
    const-string p0, "misc"

    return-object p0

    .line 1235
    :cond_8
    :goto_0
    const-string p0, "med"

    return-object p0

    .line 1234
    :cond_9
    :goto_1
    const-string p0, "gear"

    return-object p0
.end method

.method private dealRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 9

    .line 1102
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1103
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1104
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40a00000    # 5.0f

    .line 1105
    invoke-direct {p0, v2}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v3, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1106
    sget-object v3, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v4, 0x41300000    # 11.0f

    const v5, -0x4f5768

    invoke-direct {p0, p1, v4, v5, v3}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    .line 1107
    invoke-virtual {v5, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p3, 0x1

    .line 1108
    invoke-virtual {v5, p3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1109
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v5, -0x174dc6

    .line 1110
    invoke-direct {p0, p1, v4, v5, v3}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 1111
    invoke-virtual {v4, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1112
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1113
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p4, 0x41700000    # 15.0f

    .line 1114
    invoke-direct {p0, p1, p4, v5, v3}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1115
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1116
    const-string p3, "0 RU"

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1117
    invoke-direct {p0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p3

    invoke-direct {p0, v2}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p4

    invoke-virtual {p1, v1, p3, v1, p4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1118
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p1
.end method

.method private dp(F)I
    .locals 1

    .line 1387
    iget v0, p0, Lru/stalker/anomaly/InvOverlay;->d:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private drawCond(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V
    .locals 10

    .line 1215
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v6, v0, v1

    const/high16 v0, 0x66000000

    .line 1216
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1217
    iget v0, p2, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x40e00000    # 7.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    iget v0, p2, Landroid/graphics/RectF;->bottom:F

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {p0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v0, v2

    iget v0, p2, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v7}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v0, v3

    add-float v3, v0, v6

    iget v0, p2, Landroid/graphics/RectF;->bottom:F

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {p0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    int-to-float v4, v4

    sub-float v4, v0, v4

    move-object v0, p1

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/16 v0, 0x3c

    if-le p3, v0, :cond_0

    const v0, -0x804db6

    goto :goto_0

    :cond_0
    const/16 v0, 0x1e

    if-le p3, v0, :cond_1

    const v0, -0x174dc6

    goto :goto_0

    :cond_1
    const v0, -0x26a8c1

    .line 1218
    :goto_0
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1219
    iget v0, p2, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v7}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    iget v0, p2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v0, v2

    iget v0, p2, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v7}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v0, v3

    int-to-float p3, p3

    mul-float/2addr v6, p3

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr v6, p3

    add-float v3, v0, v6

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p3

    int-to-float p3, p3

    sub-float v4, p2, p3

    move-object v0, p1

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawFit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    .locals 6

    .line 1209
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 1210
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 1211
    new-instance v0, Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v1, v4

    sub-float/2addr v3, v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    div-float/2addr v2, v4

    sub-float/2addr v5, v2

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    add-float/2addr v4, v1

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    add-float/2addr p3, v2

    invoke-direct {v0, v3, v5, v4, p3}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3, v0, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private h(I)Ljava/lang/String;
    .locals 2

    .line 128
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->head:[Ljava/lang/String;

    array-length v1, v0

    if-ge p1, v1, :cond_0

    aget-object p1, v0, p1

    return-object p1

    :cond_0
    const-string p1, ""

    return-object p1
.end method

.method private hideDetail()V
    .locals 2

    .line 436
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v1, 0x8

    .line 437
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 438
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    return-void
.end method

.method static synthetic lambda$press$17(Landroid/view/View;)V
    .locals 2

    .line 1205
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

.method static synthetic lambda$static$3(Lru/stalker/anomaly/InvOverlay$Tile;Lru/stalker/anomaly/InvOverlay$Tile;)I
    .locals 3

    .line 352
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    invoke-static {v0}, Lru/stalker/anomaly/InvOverlay;->category(Lru/stalker/anomaly/InvOverlay$Item;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "wpn ammo gear med food art misc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    iget-object v2, p1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    invoke-static {v2}, Lru/stalker/anomaly/InvOverlay;->category(Lru/stalker/anomaly/InvOverlay$Item;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 354
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    iget-object v0, v0, Lru/stalker/anomaly/InvOverlay$Item;->name:Ljava/lang/String;

    iget-object v1, p1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    iget-object v1, v1, Lru/stalker/anomaly/InvOverlay$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 356
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    iget-object v0, v0, Lru/stalker/anomaly/InvOverlay$Item;->section:Ljava/lang/String;

    iget-object v1, p1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    iget-object v1, v1, Lru/stalker/anomaly/InvOverlay$Item;->section:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 357
    :cond_2
    iget-object p0, p0, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    iget p0, p0, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    iget-object p1, p1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    iget p1, p1, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$stepper$13([ILandroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    const/4 p2, 0x0

    .line 1131
    aget v0, p0, p2

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    aput v0, p0, p2

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$stepper$14([IILandroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    const/4 p3, 0x0

    .line 1132
    aget v0, p0, p3

    add-int/lit8 v0, v0, 0x1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(II)I

    move-result p1

    aput p1, p0, p3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$stepper$15([IILandroid/widget/TextView;Landroid/view/View;)V
    .locals 0

    const/4 p3, 0x0

    .line 1133
    aput p1, p0, p3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private matches(Lru/stalker/anomaly/InvOverlay$Item;Ljava/lang/String;)Z
    .locals 2

    .line 1223
    const-string v0, "all"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 1224
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/InvOverlay;->category(Lru/stalker/anomaly/InvOverlay$Item;)Ljava/lang/String;

    move-result-object p1

    .line 1225
    const-string v0, "rest"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p2, "med"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "food"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "art"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "misc"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return p1

    :cond_2
    :goto_0
    return v1

    .line 1226
    :cond_3
    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private merge(Ljava/util/List;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/InvOverlay$Item;",
            ">;)",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/InvOverlay$Tile;",
            ">;"
        }
    .end annotation

    .line 335
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 336
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/InvOverlay$Item;

    .line 337
    iget-object v2, v1, Lru/stalker/anomaly/InvOverlay$Item;->section:Ljava/lang/String;

    iget v3, v1, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    if-ltz v3, :cond_0

    iget v3, v1, Lru/stalker/anomaly/InvOverlay$Item;->count:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    iget v3, v1, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    goto :goto_1

    :cond_0
    const/4 v3, 0x0

    :goto_1
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u0001"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 338
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/InvOverlay$Tile;

    if-nez v3, :cond_1

    .line 339
    new-instance v3, Lru/stalker/anomaly/InvOverlay$Tile;

    invoke-direct {v3}, Lru/stalker/anomaly/InvOverlay$Tile;-><init>()V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 340
    :cond_1
    invoke-virtual {v1}, Lru/stalker/anomaly/InvOverlay$Item;->inDeal()Z

    move-result v2

    if-eqz v2, :cond_2

    iget v2, v3, Lru/stalker/anomaly/InvOverlay$Tile;->deal:I

    iget v4, v1, Lru/stalker/anomaly/InvOverlay$Item;->count:I

    add-int/2addr v2, v4

    iput v2, v3, Lru/stalker/anomaly/InvOverlay$Tile;->deal:I

    iput-object v1, v3, Lru/stalker/anomaly/InvOverlay$Tile;->dealItem:Lru/stalker/anomaly/InvOverlay$Item;

    goto :goto_0

    :cond_2
    iget v2, v3, Lru/stalker/anomaly/InvOverlay$Tile;->free:I

    iget v4, v1, Lru/stalker/anomaly/InvOverlay$Item;->count:I

    add-int/2addr v2, v4

    iput v2, v3, Lru/stalker/anomaly/InvOverlay$Tile;->free:I

    iput-object v1, v3, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    goto :goto_0

    .line 342
    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 343
    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/InvOverlay$Tile;

    iget-object v2, v1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    if-nez v2, :cond_4

    iget-object v2, v1, Lru/stalker/anomaly/InvOverlay$Tile;->dealItem:Lru/stalker/anomaly/InvOverlay$Item;

    iput-object v2, v1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    :cond_4
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 344
    :cond_5
    sget-object v0, Lru/stalker/anomaly/InvOverlay;->TILE_ORDER:Ljava/util/Comparator;

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object p1
.end method

.method private panel(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 5

    .line 1186
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1187
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41100000    # 9.0f

    .line 1188
    invoke-direct {p0, v1}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v1

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1189
    new-instance v1, Lru/stalker/anomaly/InvOverlay$SolidFrame;

    const/high16 v2, 0x41200000    # 10.0f

    const v3, -0x19edeff0

    invoke-direct {v1, p1, v2, v3}, Lru/stalker/anomaly/InvOverlay$SolidFrame;-><init>(Landroid/content/Context;FI)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static parseFloat(Ljava/lang/String;)F
    .locals 0

    .line 1361
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private static parseInt(Ljava/lang/String;)I
    .locals 0

    .line 1360
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private personCard(Landroid/content/Context;Lru/stalker/anomaly/InvOverlay$Portrait;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;
    .locals 7

    .line 1035
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1036
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x40a00000    # 5.0f

    .line 1037
    invoke-direct {p0, v2}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v1, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1038
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42800000    # 64.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    const/high16 v4, 0x42380000    # 46.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1039
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 1040
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 1041
    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    invoke-virtual {p2, v3, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1042
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1043
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1044
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1045
    invoke-virtual {p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 p4, -0x2

    if-eqz p5, :cond_0

    .line 1047
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1048
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 1049
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x40400000    # 3.0f

    .line 1050
    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-virtual {v3, v1, v4, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v4, -0x4f5768

    .line 1051
    sget-object v5, Lru/stalker/anomaly/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {p0, p1, v6, v4, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1052
    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1053
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1054
    new-instance p5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p5, v1, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, p1, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1055
    invoke-virtual {v3, p6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1056
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1058
    :cond_0
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private press(Landroid/view/View;)V
    .locals 3

    .line 1205
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const v1, 0x3f733333    # 0.95f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0x46

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda10;

    invoke-direct {v1, p1}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda10;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private pressable(II)Landroid/graphics/drawable/StateListDrawable;
    .locals 7

    .line 1381
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v1, 0x10100a7

    .line 1382
    filled-new-array {v1}, [I

    move-result-object v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    const v5, -0xfa5bce8

    const v6, -0x174dc6

    invoke-direct {p0, v5, v6, v2, v4}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    .line 1383
    new-array v1, v1, [I

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v2

    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, p1, p2, v2, v3}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private refreshViews()V
    .locals 2

    .line 168
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->leftShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay$Shelf;->invalidate()V

    .line 169
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->rightShelf:Lru/stalker/anomaly/InvOverlay$Shelf;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay$Shelf;->invalidate()V

    .line 170
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->bag:Lru/stalker/anomaly/InvOverlay$Shelf;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay$Shelf;->invalidate()V

    .line 171
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->doll:Lru/stalker/anomaly/InvOverlay$Doll;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay$Doll;->invalidate()V

    .line 172
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->dIcon:Lru/stalker/anomaly/InvOverlay$BigIcon;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay$BigIcon;->invalidate()V

    .line 173
    :cond_4
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_5

    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_5
    return-void
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 1373
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1374
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p4

    .line 1375
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-lez p3, :cond_0

    .line 1376
    invoke-virtual {v0, p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private static rub(I)Ljava/lang/String;
    .locals 2

    .line 1359
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%,d RU"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2c

    const/16 v1, 0x20

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private scroll(Landroid/content/Context;Landroid/view/View;)Landroid/widget/ScrollView;
    .locals 2

    .line 1194
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x2

    .line 1195
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    const/4 p1, 0x0

    .line 1196
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 p1, 0x1

    .line 1197
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 1198
    invoke-direct {p0, v1}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 1199
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1200
    invoke-virtual {v0, p2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private select(Lru/stalker/anomaly/InvOverlay$Item;)V
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    .line 607
    :cond_0
    iget v0, p1, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    :goto_0
    iput v0, p0, Lru/stalker/anomaly/InvOverlay;->selectedId:I

    .line 608
    invoke-direct {p0, p1}, Lru/stalker/anomaly/InvOverlay;->showSelected(Lru/stalker/anomaly/InvOverlay$Item;)V

    .line 609
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->bag:Lru/stalker/anomaly/InvOverlay$Shelf;

    invoke-virtual {p1}, Lru/stalker/anomaly/InvOverlay$Shelf;->invalidate()V

    .line 610
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->doll:Lru/stalker/anomaly/InvOverlay$Doll;

    invoke-virtual {p1}, Lru/stalker/anomaly/InvOverlay$Doll;->invalidate()V

    return-void
.end method

.method private setBtn(Landroid/widget/TextView;Ljava/lang/String;II)V
    .locals 1

    if-nez p3, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 669
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 670
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 671
    new-instance p2, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda9;

    invoke-direct {p2, p0, p3, p4}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/InvOverlay;II)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setShown(Z)V
    .locals 3

    .line 193
    iget-boolean v0, p0, Lru/stalker/anomaly/InvOverlay;->shown:Z

    if-ne p1, v0, :cond_0

    goto :goto_1

    .line 194
    :cond_0
    iput-boolean p1, p0, Lru/stalker/anomaly/InvOverlay;->shown:Z

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 196
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/InvOverlay;->setVisibility(I)V

    const/4 v0, 0x0

    .line 197
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/InvOverlay;->setAlpha(F)V

    .line 198
    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xaa

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    .line 200
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/InvOverlay;->setVisibility(I)V

    .line 201
    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay;->removeAllViews()V

    const/4 v0, 0x0

    .line 202
    iput-object v0, p0, Lru/stalker/anomaly/InvOverlay;->content:Landroid/widget/FrameLayout;

    const/4 v0, -0x1

    .line 203
    iput v0, p0, Lru/stalker/anomaly/InvOverlay;->mode:I

    .line 205
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->listener:Lru/stalker/anomaly/InvOverlay$Listener;

    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Lru/stalker/anomaly/InvOverlay$Listener;->onInvVisible(Z)V

    :cond_2
    :goto_1
    return-void
.end method

.method private showDetail(Lru/stalker/anomaly/InvOverlay$Tile;Z)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move/from16 v1, p2

    .line 380
    iget-object v2, v6, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    .line 381
    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 382
    iget-object v4, v0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 383
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 384
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41600000    # 14.0f

    .line 385
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    const/high16 v9, 0x41400000    # 12.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v10

    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v11

    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v12

    invoke-virtual {v7, v5, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 386
    new-instance v5, Lru/stalker/anomaly/InvOverlay$SolidFrame;

    const v10, -0x8eff1f5

    const/high16 v11, 0x41800000    # 16.0f

    invoke-direct {v5, v3, v11, v10}, Lru/stalker/anomaly/InvOverlay$SolidFrame;-><init>(Landroid/content/Context;FI)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x1

    .line 387
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 388
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 389
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 390
    new-instance v12, Lru/stalker/anomaly/InvOverlay$BigIcon;

    iget-object v13, v2, Lru/stalker/anomaly/InvOverlay$Item;->icon:Ljava/lang/String;

    invoke-direct {v12, v0, v3, v13}, Lru/stalker/anomaly/InvOverlay$BigIcon;-><init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;Ljava/lang/String;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x43020000    # 130.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v15

    const/high16 v9, 0x42c80000    # 100.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v9

    invoke-direct {v13, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 391
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 392
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 393
    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v12

    invoke-virtual {v9, v8, v12, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 394
    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v13, v2, Lru/stalker/anomaly/InvOverlay$Item;->weight:F

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v13

    const-string v15, "%.2f \u043a\u0433"

    invoke-static {v12, v15, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "\u0412\u0435\u0441"

    invoke-direct {v0, v3, v13, v12}, Lru/stalker/anomaly/InvOverlay;->stat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 395
    iget v12, v2, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    if-ltz v12, :cond_0

    iget v12, v2, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " %"

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "\u0421\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435"

    invoke-direct {v0, v3, v13, v12}, Lru/stalker/anomaly/InvOverlay;->stat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 396
    :cond_0
    iget v12, v6, Lru/stalker/anomaly/InvOverlay$Tile;->free:I

    iget v13, v6, Lru/stalker/anomaly/InvOverlay$Tile;->deal:I

    add-int/2addr v12, v13

    if-le v12, v5, :cond_1

    iget v12, v6, Lru/stalker/anomaly/InvOverlay$Tile;->free:I

    iget v13, v6, Lru/stalker/anomaly/InvOverlay$Tile;->deal:I

    add-int/2addr v12, v13

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    const-string v13, "\u041a\u043e\u043b\u0438\u0447\u0435\u0441\u0442\u0432\u043e"

    invoke-direct {v0, v3, v13, v12}, Lru/stalker/anomaly/InvOverlay;->stat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    :cond_1
    iget v12, v0, Lru/stalker/anomaly/InvOverlay;->mode:I

    const/4 v13, 0x2

    if-ne v12, v13, :cond_3

    iget v12, v2, Lru/stalker/anomaly/InvOverlay$Item;->price:I

    if-lez v12, :cond_3

    if-eqz v1, :cond_2

    const-string v12, "\u0426\u0435\u043d\u0430"

    goto :goto_0

    :cond_2
    const-string v12, "\u041f\u0440\u043e\u0434\u0430\u0436\u0430"

    :goto_0
    iget v15, v2, Lru/stalker/anomaly/InvOverlay$Item;->price:I

    invoke-static {v15}, Lru/stalker/anomaly/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v0, v3, v12, v15}, Lru/stalker/anomaly/InvOverlay;->stat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    :cond_3
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v14

    const/4 v15, -0x2

    invoke-direct {v12, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 400
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 401
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 402
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-virtual {v9, v4, v8, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v4, -0x174dc6

    .line 403
    sget-object v10, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {v0, v3, v11, v4, v10}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 404
    iget-object v10, v2, Lru/stalker/anomaly/InvOverlay$Item;->name:Ljava/lang/String;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 405
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v4, -0xd1528

    .line 406
    sget-object v10, Lru/stalker/anomaly/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v3, v11, v4, v10}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 407
    iget-object v10, v2, Lru/stalker/anomaly/InvOverlay$Item;->desc:Ljava/lang/String;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x40000000    # 2.0f

    .line 408
    invoke-direct {v0, v10}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v4, v10, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 409
    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 410
    invoke-virtual {v10, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 411
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v4, v12, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v14, 0x41000000    # 8.0f

    .line 412
    invoke-direct {v0, v14}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v15

    iput v15, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 413
    invoke-virtual {v9, v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 414
    filled-new-array {v5}, [I

    move-result-object v4

    .line 415
    iget v10, v6, Lru/stalker/anomaly/InvOverlay$Tile;->free:I

    if-le v10, v5, :cond_4

    .line 416
    invoke-direct {v0, v3, v4, v10}, Lru/stalker/anomaly/InvOverlay;->stepper(Landroid/content/Context;[II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 417
    :cond_4
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 418
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 419
    invoke-direct {v0, v14}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v5, v8, v10, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 420
    iget v10, v0, Lru/stalker/anomaly/InvOverlay;->mode:I

    if-ne v10, v13, :cond_8

    .line 421
    iget v10, v6, Lru/stalker/anomaly/InvOverlay$Tile;->free:I

    if-lez v10, :cond_7

    if-nez v1, :cond_5

    const/16 v10, 0x71

    invoke-virtual {v2, v10}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result v10

    if-nez v10, :cond_7

    :cond_5
    if-eqz v1, :cond_6

    .line 422
    const-string v10, "\u041a\u0423\u041f\u0418\u0422\u042c"

    goto :goto_1

    :cond_6
    const-string v10, "\u041f\u0420\u041e\u0414\u0410\u0422\u042c"

    :goto_1
    move-object v13, v5

    new-instance v5, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda12;

    invoke-direct {v5, v0, v1, v2, v4}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/InvOverlay;ZLru/stalker/anomaly/InvOverlay$Item;[I)V

    const/4 v4, 0x1

    move-object v1, v3

    move-object v3, v10

    move-object v2, v13

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/InvOverlay;->addAct(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V

    goto :goto_2

    :cond_7
    move-object v1, v3

    move-object v2, v5

    .line 423
    :goto_2
    iget v3, v6, Lru/stalker/anomaly/InvOverlay$Tile;->deal:I

    if-lez v3, :cond_a

    iget-object v3, v6, Lru/stalker/anomaly/InvOverlay$Tile;->dealItem:Lru/stalker/anomaly/InvOverlay$Item;

    if-eqz v3, :cond_a

    new-instance v5, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda13;

    invoke-direct {v5, v0, v6}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda13;-><init>(Lru/stalker/anomaly/InvOverlay;Lru/stalker/anomaly/InvOverlay$Tile;)V

    const-string v3, "\u0423\u0411\u0420\u0410\u0422\u042c \u0418\u0417 \u0421\u0414\u0415\u041b\u041a\u0418"

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/InvOverlay;->addAct(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V

    goto :goto_4

    :cond_8
    move-object v13, v5

    if-eqz v1, :cond_9

    .line 425
    const-string v5, "\u0412\u0417\u042f\u0422\u042c"

    goto :goto_3

    :cond_9
    const-string v5, "\u041f\u041e\u041b\u041e\u0416\u0418\u0422\u042c"

    :goto_3
    new-instance v6, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda14;

    invoke-direct {v6, v0, v1, v2, v4}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda14;-><init>(Lru/stalker/anomaly/InvOverlay;ZLru/stalker/anomaly/InvOverlay$Item;[I)V

    const/4 v4, 0x1

    move-object v1, v3

    move-object v3, v5

    move-object v5, v6

    move-object v2, v13

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/InvOverlay;->addAct(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 427
    :cond_a
    :goto_4
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 428
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 429
    iget-object v1, v0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay;->getWidth()I

    move-result v3

    const/high16 v4, 0x42700000    # 60.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    sub-int/2addr v3, v4

    const/high16 v4, 0x44160000    # 600.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay;->getHeight()I

    move-result v4

    const/high16 v5, 0x42480000    # 50.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    sub-int/2addr v4, v5

    const/high16 v5, 0x43870000    # 270.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/16 v5, 0x11

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v7, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    iget-object v1, v0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v8}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 431
    iget-object v1, v0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 432
    iget-object v1, v0, Lru/stalker/anomaly/InvOverlay;->detail:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v11}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x8c

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private showSelected(Lru/stalker/anomaly/InvOverlay$Item;)V
    .locals 13

    const/4 v0, 0x4

    const/16 v1, 0x8

    .line 614
    const-string v2, ""

    if-nez p1, :cond_0

    .line 615
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->dName:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 616
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->dStat1:Landroid/widget/TextView;

    const-string v3, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043f\u0440\u0435\u0434\u043c\u0435\u0442"

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 617
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->dDesc:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 618
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->dIcon:Lru/stalker/anomaly/InvOverlay$BigIcon;

    invoke-virtual {p1, v2}, Lru/stalker/anomaly/InvOverlay$BigIcon;->setSpec(Ljava/lang/String;)V

    .line 619
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->dBtn1:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 620
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->dBtn2:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 621
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 622
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->dCondRow:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 625
    :cond_0
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->dName:Landroid/widget/TextView;

    iget-object v4, p1, Lru/stalker/anomaly/InvOverlay$Item;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 626
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->dStat1:Landroid/widget/TextView;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v5, p1, Lru/stalker/anomaly/InvOverlay$Item;->weight:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%.2f \u043a\u0433"

    invoke-static {v4, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget v5, p1, Lru/stalker/anomaly/InvOverlay$Item;->count:I

    const-string v6, "  \u00b7  "

    const/4 v7, 0x1

    if-le v5, v7, :cond_1

    iget v5, p1, Lru/stalker/anomaly/InvOverlay$Item;->count:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u0448\u0442."

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_1
    move-object v5, v2

    :goto_0
    iget-object v8, p1, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    invoke-static {v8}, Lru/stalker/anomaly/InvOverlay;->slotName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 627
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->dDesc:Landroid/widget/TextView;

    iget-object v4, p1, Lru/stalker/anomaly/InvOverlay$Item;->desc:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 628
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->dIcon:Lru/stalker/anomaly/InvOverlay$BigIcon;

    iget-object v4, p1, Lru/stalker/anomaly/InvOverlay$Item;->icon:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lru/stalker/anomaly/InvOverlay$BigIcon;->setSpec(Ljava/lang/String;)V

    .line 629
    iget v3, p1, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    const/4 v4, 0x0

    if-ltz v3, :cond_2

    move v3, v7

    goto :goto_1

    :cond_2
    move v3, v4

    .line 630
    :goto_1
    iget-object v5, p0, Lru/stalker/anomaly/InvOverlay;->dCondRow:Landroid/view/View;

    if-eqz v3, :cond_3

    move v6, v4

    goto :goto_2

    :cond_3
    move v6, v1

    :goto_2
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 631
    iget-object v5, p0, Lru/stalker/anomaly/InvOverlay;->dCondPct:Landroid/widget/TextView;

    if-eqz v3, :cond_4

    iget v6, p1, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "%"

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_4
    move-object v6, v2

    :goto_3
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v3, :cond_5

    .line 633
    iget-object v3, p0, Lru/stalker/anomaly/InvOverlay;->dCondTrack:Landroid/view/View;

    new-instance v5, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda8;

    invoke-direct {v5, p0, p1}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/InvOverlay;Lru/stalker/anomaly/InvOverlay$Item;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 640
    :cond_5
    iget-object v3, p1, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v5, "s"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, p1, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v5, "b"

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    goto :goto_4

    :cond_6
    move v3, v4

    goto :goto_5

    :cond_7
    :goto_4
    move v3, v7

    :goto_5
    const/16 v5, 0x75

    .line 642
    invoke-virtual {p1, v5}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result v5

    const/16 v6, 0x77

    const/4 v8, 0x2

    const/4 v9, 0x3

    const-string v10, "\u0420\u0410\u0417\u0420\u042f\u0414\u0418\u0422\u042c"

    const/16 v11, 0xc

    if-eqz v5, :cond_8

    const-string v2, "\u0418\u0421\u041f\u041e\u041b\u042c\u0417\u041e\u0412\u0410\u0422\u042c"

    move v0, v7

    goto/16 :goto_9

    :cond_8
    if-eqz v3, :cond_9

    .line 643
    const-string v2, "\u0421\u041d\u042f\u0422\u042c"

    move v0, v9

    goto/16 :goto_9

    :cond_9
    const/16 v5, 0x73

    .line 644
    invoke-virtual {p1, v5}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 646
    invoke-static {p1}, Lru/stalker/anomaly/InvOverlay;->category(Lru/stalker/anomaly/InvOverlay$Item;)Ljava/lang/String;

    move-result-object v0

    .line 647
    const-string v2, "wpn"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "\u0412 \u0420\u0423\u041a\u0418"

    :goto_6
    move-object v2, v0

    goto :goto_8

    :cond_a
    iget-object v0, p1, Lru/stalker/anomaly/InvOverlay$Item;->section:Ljava/lang/String;

    const-string v2, "outfit"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, p1, Lru/stalker/anomaly/InvOverlay$Item;->section:Ljava/lang/String;

    const-string v2, "helm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, p1, Lru/stalker/anomaly/InvOverlay$Item;->section:Ljava/lang/String;

    const-string v2, "exo"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_7

    :cond_b
    const-string v0, "\u042d\u041a\u0418\u041f\u0418\u0420\u041e\u0412\u0410\u0422\u042c"

    goto :goto_6

    :cond_c
    :goto_7
    const-string v0, "\u041d\u0410\u0414\u0415\u0422\u042c"

    goto :goto_6

    :goto_8
    move v0, v8

    goto :goto_9

    :cond_d
    const/16 v5, 0x62

    .line 649
    invoke-virtual {p1, v5}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result v5

    if-eqz v5, :cond_e

    const-string v2, "\u041d\u0410 \u041f\u041e\u042f\u0421"

    goto :goto_9

    .line 650
    :cond_e
    invoke-virtual {p1, v6}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result v0

    if-eqz v0, :cond_f

    move-object v2, v10

    move v0, v11

    goto :goto_9

    :cond_f
    const/16 v0, 0x61

    .line 651
    invoke-virtual {p1, v0}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 v0, 0xf

    const-string v2, "\u0423\u0421\u0422\u0410\u041d\u041e\u0412\u0418\u0422\u042c"

    goto :goto_9

    :cond_10
    move v0, v4

    :goto_9
    const/16 v5, 0x71

    .line 653
    invoke-virtual {p1, v5}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result v5

    if-eqz v5, :cond_11

    move v5, v4

    goto :goto_a

    :cond_11
    const/4 v5, 0x5

    .line 656
    :goto_a
    invoke-virtual {p1, v6}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result v6

    if-eqz v6, :cond_12

    if-eq v0, v11, :cond_12

    goto :goto_b

    :cond_12
    move v11, v4

    :goto_b
    if-eqz v3, :cond_13

    const/16 v3, 0x78

    .line 658
    invoke-virtual {p1, v3}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result v3

    if-eqz v3, :cond_13

    const/16 v5, 0x10

    const-string v3, "\u0421\u041d\u042f\u0422\u042c \u041e\u0411\u0412\u0415\u0421\u042b"

    goto :goto_c

    .line 659
    :cond_13
    const-string v3, "\u0412\u042b\u0411\u0420\u041e\u0421\u0418\u0422\u042c"

    :goto_c
    if-nez v5, :cond_14

    if-eqz v11, :cond_14

    move v5, v4

    move-object v3, v10

    goto :goto_d

    :cond_14
    move v12, v11

    move v11, v5

    move v5, v12

    .line 660
    :goto_d
    iget-object v6, p0, Lru/stalker/anomaly/InvOverlay;->dBtn1:Landroid/widget/TextView;

    iget v7, p1, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    invoke-direct {p0, v6, v2, v0, v7}, Lru/stalker/anomaly/InvOverlay;->setBtn(Landroid/widget/TextView;Ljava/lang/String;II)V

    .line 661
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->dBtn2:Landroid/widget/TextView;

    iget v2, p1, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    invoke-direct {p0, v0, v3, v11, v2}, Lru/stalker/anomaly/InvOverlay;->setBtn(Landroid/widget/TextView;Ljava/lang/String;II)V

    .line 662
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    iget p1, p1, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    invoke-direct {p0, v0, v10, v5, p1}, Lru/stalker/anomaly/InvOverlay;->setBtn(Landroid/widget/TextView;Ljava/lang/String;II)V

    if-nez v5, :cond_15

    .line 663
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_15
    if-eqz v5, :cond_16

    const/high16 p1, 0x41300000    # 11.0f

    goto :goto_e

    :cond_16
    const/high16 p1, 0x41500000    # 13.0f

    .line 665
    :goto_e
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->dBtn1:Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/anomaly/InvOverlay;->dBtn2:Landroid/widget/TextView;

    filled-new-array {v0, v1, v2}, [Landroid/widget/TextView;

    move-result-object v0

    :goto_f
    if-ge v4, v9, :cond_17

    aget-object v1, v0, v4

    invoke-virtual {v1, v8, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_f

    :cond_17
    return-void
.end method

.method private static slotName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1241
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "s7"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x7

    goto :goto_0

    :sswitch_1
    const-string v0, "s6"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_2
    const-string v0, "s5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_3
    const-string v0, "s4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_4
    const-string v0, "s3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_5
    const-string v0, "s2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_6
    const-string v0, "s1"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_7
    const-string v0, "b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 1250
    const-string p0, "\u0412 \u0440\u044e\u043a\u0437\u0430\u043a\u0435"

    return-object p0

    .line 1248
    :pswitch_0
    const-string p0, "\u0420\u044e\u043a\u0437\u0430\u043a"

    return-object p0

    .line 1247
    :pswitch_1
    const-string p0, "\u0414\u0435\u0442\u0435\u043a\u0442\u043e\u0440"

    return-object p0

    .line 1246
    :pswitch_2
    const-string p0, "\u041d\u0430\u0434\u0435\u0442 \u00b7 \u0448\u043b\u0435\u043c"

    return-object p0

    .line 1245
    :pswitch_3
    const-string p0, "\u041d\u0430\u0434\u0435\u0442 \u00b7 \u043a\u043e\u0441\u0442\u044e\u043c"

    return-object p0

    .line 1244
    :pswitch_4
    const-string p0, "\u0412 \u0440\u0443\u043a\u0430\u0445 \u00b7 \u043e\u0441\u043d\u043e\u0432\u043d\u043e\u0435 \u043e\u0440\u0443\u0436\u0438\u0435"

    return-object p0

    .line 1243
    :pswitch_5
    const-string p0, "\u041d\u0430 \u043f\u043e\u044f\u0441\u0435 \u00b7 \u043f\u0438\u0441\u0442\u043e\u043b\u0435\u0442"

    return-object p0

    .line 1242
    :pswitch_6
    const-string p0, "\u041d\u0430 \u043f\u043e\u044f\u0441\u0435 \u00b7 \u043d\u043e\u0436"

    return-object p0

    .line 1249
    :pswitch_7
    const-string p0, "\u041d\u0430 \u043f\u043e\u044f\u0441\u0435 \u00b7 \u0430\u0440\u0442\u0435\u0444\u0430\u043a\u0442"

    return-object p0

    :sswitch_data_0
    .sparse-switch
        0x62 -> :sswitch_7
        0xe1e -> :sswitch_6
        0xe1f -> :sswitch_5
        0xe20 -> :sswitch_4
        0xe21 -> :sswitch_3
        0xe22 -> :sswitch_2
        0xe23 -> :sswitch_1
        0xe24 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private small(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    .line 1144
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_0

    const/high16 v0, 0x41600000    # 14.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41b00000    # 22.0f

    :goto_0
    const v1, -0xd1528

    sget-object v2, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {p0, p1, v0, v1, v2}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1145
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p2, 0x11

    .line 1146
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    const p2, -0x33ebeef4    # -3.8814768E7f

    const v0, -0x66174dc6

    .line 1147
    invoke-direct {p0, p2, v0}, Lru/stalker/anomaly/InvOverlay;->pressable(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private stat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 1173
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1174
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, -0x4f5768

    .line 1175
    sget-object v3, Lru/stalker/anomaly/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {p0, p1, v4, v2, v3}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    .line 1176
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0xd1528

    .line 1177
    sget-object v3, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {p0, p1, v4, p2, v3}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1178
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1179
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, p3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1180
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x40400000    # 3.0f

    .line 1181
    invoke-direct {p0, p1}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p2

    invoke-direct {p0, p1}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, p2, v1, p1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private stepper(Landroid/content/Context;[II)Landroid/view/View;
    .locals 7

    .line 1123
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1124
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1125
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 1126
    invoke-direct {p0, v2}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1127
    const-string v1, "\u2212"

    invoke-direct {p0, p1, v1}, Lru/stalker/anomaly/InvOverlay;->small(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const-string v2, "+"

    invoke-direct {p0, p1, v2}, Lru/stalker/anomaly/InvOverlay;->small(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const-string v3, "\u0412\u0421\u0415"

    invoke-direct {p0, p1, v3}, Lru/stalker/anomaly/InvOverlay;->small(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    const v4, -0xd1528

    .line 1128
    sget-object v5, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v6, 0x41700000    # 15.0f

    invoke-direct {p0, p1, v6, v4, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v4, 0x11

    .line 1129
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1130
    const-string v4, "1"

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1131
    new-instance v4, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda15;

    invoke-direct {v4, p2, p1}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda15;-><init>([ILandroid/widget/TextView;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1132
    new-instance v4, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda16;

    invoke-direct {v4, p2, p3, p1}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda16;-><init>([IILandroid/widget/TextView;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1133
    new-instance v4, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda17;

    invoke-direct {v4, p2, p3, p1}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda17;-><init>([IILandroid/widget/TextView;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1134
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42200000    # 40.0f

    invoke-direct {p0, p3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    const/high16 v5, 0x42080000    # 34.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v6

    invoke-direct {p2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1135
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v1

    invoke-direct {p0, v5}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {p2, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1136
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p2

    invoke-direct {p0, v5}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p3

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1137
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42600000    # 56.0f

    invoke-direct {p0, p2}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p2

    invoke-direct {p0, v5}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p3

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41200000    # 10.0f

    .line 1138
    invoke-direct {p0, p2}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1139
    invoke-virtual {v0, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private styleTabs(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    .line 1092
    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1093
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1094
    invoke-virtual {v2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const v4, -0xe5ebf6

    goto :goto_1

    :cond_0
    const v4, -0xd1528

    .line 1095
    :goto_1
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x40800000    # 4.0f

    if-eqz v3, :cond_1

    const v3, -0x174dc6

    .line 1096
    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {p0, v3, v0, v0, v4}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    goto :goto_2

    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    const v5, -0x33e5e8ee    # -4.03938E7f

    const v6, 0x553a3428

    invoke-direct {p0, v5, v6, v3, v4}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    :goto_2
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private tabs(Landroid/content/Context;Z)Landroid/view/View;
    .locals 11

    .line 1063
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1064
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1065
    const-string v2, "all"

    const-string v3, "\u0412\u0421\u0415"

    filled-new-array {v2, v3}, [Ljava/lang/String;

    move-result-object v2

    const-string v3, "wpn"

    const-string v4, "\u041e\u0420\u0423\u0416\u0418\u0415"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "ammo"

    const-string v5, "\u041f\u0410\u0422\u0420\u041e\u041d\u042b"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "gear"

    const-string v6, "\u0421\u041d\u0410\u0420\u042f\u0416\u0415\u041d\u0418\u0415"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "rest"

    const-string v7, "\u0420\u0410\u0417\u041d\u041e\u0415"

    filled-new-array {v6, v7}, [Ljava/lang/String;

    move-result-object v6

    filled-new-array {v2, v3, v4, v5, v6}, [[Ljava/lang/String;

    move-result-object v2

    move v3, v1

    :goto_0
    const/4 v4, 0x5

    if-ge v3, v4, :cond_2

    .line 1066
    aget-object v4, v2, v3

    const v5, -0xd1528

    .line 1067
    sget-object v6, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, p1, v7, v5, v6}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x1

    .line 1068
    aget-object v7, v4, v6

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v7, 0x11

    .line 1069
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1070
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1071
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1072
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    const/16 v7, 0xc

    const/4 v8, 0x2

    const/16 v9, 0x8

    .line 1073
    invoke-virtual {v5, v9, v7, v6, v8}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 1074
    aget-object v7, v4, v1

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1075
    new-instance v7, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda5;

    invoke-direct {v7, p0, p2, v4, v0}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/InvOverlay;Z[Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1080
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-direct {p0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    aget-object v9, v4, v6

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v9

    const/4 v10, 0x3

    if-gt v9, v10, :cond_0

    const v4, 0x3f333333    # 0.7f

    goto :goto_1

    :cond_0
    aget-object v4, v4, v6

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    const/16 v6, 0x9

    if-lt v4, v6, :cond_1

    const/high16 v4, 0x3fc00000    # 1.5f

    goto :goto_1

    :cond_1
    const/high16 v4, 0x3f800000    # 1.0f

    :goto_1
    invoke-direct {v7, v1, v8, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40400000    # 3.0f

    .line 1081
    invoke-direct {p0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1082
    invoke-virtual {v0, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_3

    .line 1084
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->leftFilter:Ljava/lang/String;

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lru/stalker/anomaly/InvOverlay;->rightFilter:Ljava/lang/String;

    :goto_2
    invoke-direct {p0, v0, p1}, Lru/stalker/anomaly/InvOverlay;->styleTabs(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 1085
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x40800000    # 4.0f

    .line 1086
    invoke-direct {p0, p2}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1087
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private tapTile(Lru/stalker/anomaly/InvOverlay$Tile;Z)V
    .locals 3

    .line 366
    iget v0, p0, Lru/stalker/anomaly/InvOverlay;->mode:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    if-eqz p2, :cond_0

    const/16 p2, 0x8

    goto :goto_0

    :cond_0
    const/16 p2, 0x9

    .line 368
    :goto_0
    iget-object p1, p1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    iget p1, p1, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    invoke-direct {p0, p2, p1, v2}, Lru/stalker/anomaly/InvOverlay;->act(III)V

    return-void

    .line 371
    :cond_1
    iget v0, p1, Lru/stalker/anomaly/InvOverlay$Tile;->free:I

    if-lez v0, :cond_4

    iget-object v0, p1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    if-eqz v0, :cond_4

    iget-object v0, p1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    invoke-virtual {v0}, Lru/stalker/anomaly/InvOverlay$Item;->inDeal()Z

    move-result v0

    if-nez v0, :cond_4

    if-nez p2, :cond_2

    .line 372
    iget-object v0, p1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    const/16 v1, 0x71

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/InvOverlay$Item;->has(C)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    if-eqz p2, :cond_3

    const/4 p2, 0x6

    goto :goto_1

    :cond_3
    const/4 p2, 0x7

    .line 373
    :goto_1
    iget-object p1, p1, Lru/stalker/anomaly/InvOverlay$Tile;->item:Lru/stalker/anomaly/InvOverlay$Item;

    iget p1, p1, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    invoke-direct {p0, p2, p1, v2}, Lru/stalker/anomaly/InvOverlay;->act(III)V

    return-void

    .line 374
    :cond_4
    iget-object p2, p1, Lru/stalker/anomaly/InvOverlay$Tile;->dealItem:Lru/stalker/anomaly/InvOverlay$Item;

    if-eqz p2, :cond_5

    iget-object p1, p1, Lru/stalker/anomaly/InvOverlay$Tile;->dealItem:Lru/stalker/anomaly/InvOverlay$Item;

    iget p1, p1, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    const/16 p2, 0xd

    invoke-direct {p0, p2, p1, v2}, Lru/stalker/anomaly/InvOverlay;->act(III)V

    :cond_5
    :goto_2
    return-void
.end method

.method private text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    .locals 1

    .line 1364
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x2

    .line 1365
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1366
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1367
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 1368
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private topBar(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 958
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 959
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 960
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 961
    sget-object v5, Lru/stalker/anomaly/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v6, 0x41700000    # 15.0f

    const v7, -0xe5ebf6

    invoke-direct {v0, v1, v6, v7, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    .line 962
    const-string v7, "\u2622"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v7, 0x11

    .line 963
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 964
    invoke-direct {v0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v9

    const v10, -0x174dc6

    invoke-direct {v0, v10, v3, v3, v9}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 965
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41e00000    # 28.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v12

    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v11

    invoke-direct {v9, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 966
    invoke-direct {v0, v1, v8, v10, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    move-object/from16 v8, p2

    .line 967
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v8, 0x3d23d70a    # 0.04f

    .line 968
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v8, 0x41000000    # 8.0f

    .line 969
    invoke-direct {v0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v9

    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v12

    invoke-virtual {v6, v9, v3, v12, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 970
    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v14

    int-to-float v14, v14

    const/high16 v15, -0x34000000    # -3.3554432E7f

    const/4 v7, 0x0

    invoke-virtual {v6, v12, v7, v14, v15}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 971
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 972
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v12, 0x663a3428

    .line 973
    invoke-virtual {v6, v12}, Landroid/view/View;->setBackgroundColor(I)V

    .line 974
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v14

    const/high16 v15, 0x41c00000    # 24.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v15

    invoke-direct {v12, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 975
    sget-object v6, Lru/stalker/anomaly/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v12, 0x41300000    # 11.0f

    const v14, -0x4f5768

    invoke-direct {v0, v1, v12, v14, v6}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/anomaly/InvOverlay;->titleSub:Landroid/widget/TextView;

    .line 976
    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v15

    invoke-virtual {v6, v15, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 977
    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay;->titleSub:Landroid/widget/TextView;

    const/4 v15, 0x1

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 978
    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay;->titleSub:Landroid/widget/TextView;

    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 979
    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay;->titleSub:Landroid/widget/TextView;

    iget v14, v0, Lru/stalker/anomaly/InvOverlay;->mode:I

    if-ne v14, v15, :cond_0

    const-string v14, "\u0417\u043e\u043d\u0430 \u043d\u0435 \u043f\u0440\u043e\u0449\u0430\u0435\u0442 \u043e\u0448\u0438\u0431\u043e\u043a"

    goto :goto_0

    :cond_0
    const-string v14, ""

    :goto_0
    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 980
    iget-object v6, v0, Lru/stalker/anomaly/InvOverlay;->titleSub:Landroid/widget/TextView;

    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    move/from16 v16, v7

    const/4 v7, -0x2

    invoke-direct {v14, v3, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 981
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 982
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 983
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 984
    invoke-direct {v0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v14

    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v12

    invoke-virtual {v6, v14, v3, v12, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 985
    invoke-direct {v0, v13}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v12

    invoke-direct {v0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v14

    const v8, -0x33ebeef4    # -3.8814768E7f

    const v13, 0x553a3428

    invoke-direct {v0, v8, v13, v12, v14}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 986
    new-instance v12, Lru/stalker/anomaly/InvOverlay$IconRes;

    const-string v14, "sh_coin"

    invoke-direct {v12, v0, v1, v14}, Lru/stalker/anomaly/InvOverlay$IconRes;-><init>(Lru/stalker/anomaly/InvOverlay;Landroid/content/Context;Ljava/lang/String;)V

    .line 987
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41900000    # 18.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v0, v8}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    invoke-direct {v14, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v8, 0x41600000    # 14.0f

    .line 988
    invoke-direct {v0, v1, v8, v10, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lru/stalker/anomaly/InvOverlay;->moneyTop:Landroid/widget/TextView;

    .line 989
    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v12

    invoke-virtual {v8, v12, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 990
    iget-object v8, v0, Lru/stalker/anomaly/InvOverlay;->moneyTop:Landroid/widget/TextView;

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 991
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42000000    # 32.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v8, v7, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 992
    iget v6, v0, Lru/stalker/anomaly/InvOverlay;->mode:I

    if-ne v6, v15, :cond_4

    .line 993
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 994
    invoke-virtual {v6, v15}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 995
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 996
    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v13

    invoke-virtual {v6, v4, v3, v13, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 997
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v13

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v14

    const v4, 0x553a3428

    const v15, -0x33ebeef4    # -3.8814768E7f

    invoke-direct {v0, v15, v4, v13, v14}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v13

    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v4, 0x4

    .line 998
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/anomaly/InvOverlay;->parseFloat(Ljava/lang/String;)F

    move-result v4

    const/4 v13, 0x5

    invoke-direct {v0, v13}, Lru/stalker/anomaly/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lru/stalker/anomaly/InvOverlay;->parseFloat(Ljava/lang/String;)F

    move-result v13

    cmpl-float v14, v4, v13

    if-lez v14, :cond_1

    const v10, -0x26a8c1

    goto :goto_1

    :cond_1
    const v10, -0xd1528

    :goto_1
    const/high16 v15, 0x41300000    # 11.0f

    .line 999
    invoke-direct {v0, v1, v15, v10, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v10

    .line 1000
    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v8

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v11

    filled-new-array {v8, v11}, [Ljava/lang/Object;

    move-result-object v8

    const-string v11, "%.1f / %.0f \u043a\u0433"

    invoke-static {v15, v11, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1001
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1002
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v10, 0x66000000

    const/high16 v11, 0x40400000    # 3.0f

    .line 1003
    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v15

    invoke-direct {v0, v10, v3, v3, v15}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1004
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    if-lez v14, :cond_2

    const v14, -0x26a8c1

    goto :goto_2

    :cond_2
    const v14, -0x174dc6

    .line 1005
    :goto_2
    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v11

    invoke-direct {v0, v14, v3, v3, v11}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1006
    new-instance v11, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x42c00000    # 96.0f

    invoke-direct {v0, v14}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v14

    int-to-float v14, v14

    cmpl-float v15, v13, v16

    if-lez v15, :cond_3

    div-float/2addr v4, v13

    goto :goto_3

    :cond_3
    move/from16 v4, v16

    :goto_3
    const/high16 v13, 0x3f800000    # 1.0f

    invoke-static {v13, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    move/from16 v13, v16

    invoke-static {v13, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    mul-float/2addr v14, v4

    float-to-int v4, v14

    const/high16 v13, 0x40800000    # 4.0f

    invoke-direct {v0, v13}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v11, v4, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v11}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1007
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42c00000    # 96.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v10

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v11

    invoke-direct {v4, v10, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1008
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    invoke-direct {v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1009
    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1010
    invoke-virtual {v2, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x41200000    # 10.0f

    goto :goto_4

    :cond_4
    move v4, v11

    :goto_4
    const v6, -0x4f5768

    .line 1012
    invoke-direct {v0, v1, v4, v6, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    .line 1013
    const-string v4, "\u041a\u041b\u0410\u0421\u0421\u0418\u041a\u0410"

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v4, 0x11

    .line 1014
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 1015
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-virtual {v6, v8, v3, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const v4, -0x66ebeef4

    const v8, 0x553a3428

    .line 1016
    invoke-direct {v0, v4, v8}, Lru/stalker/anomaly/InvOverlay;->pressable(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1017
    new-instance v4, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/InvOverlay;)V

    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1018
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    invoke-direct {v4, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1019
    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1020
    invoke-virtual {v2, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x41400000    # 12.0f

    const v6, -0xd1528

    .line 1021
    invoke-direct {v0, v1, v4, v6, v5}, Lru/stalker/anomaly/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 1022
    const-string v4, "\u2715  \u0417\u0410\u041a\u0420\u042b\u0422\u042c"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v4, 0x11

    .line 1023
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    const v4, 0x3d75c28f    # 0.06f

    .line 1024
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 1025
    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v5

    invoke-direct {v0, v4}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-virtual {v1, v5, v3, v4, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const v3, -0x66174dc6

    const v15, -0x33ebeef4    # -3.8814768E7f

    .line 1026
    invoke-direct {v0, v15, v3}, Lru/stalker/anomaly/InvOverlay;->pressable(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1027
    new-instance v3, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0}, Lru/stalker/anomaly/InvOverlay$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/InvOverlay;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1028
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v3, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1029
    invoke-direct {v0, v9}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1030
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method


# virtual methods
.method synthetic lambda$addAct$16$ru-stalker-anomaly-InvOverlay(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1158
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    invoke-direct {p0}, Lru/stalker/anomaly/InvOverlay;->hideDetail()V

    return-void
.end method

.method synthetic lambda$apply$0$ru-stalker-anomaly-InvOverlay(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 158
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->icons:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lru/stalker/anomaly/InvOverlay;->refreshViews()V

    return-void
.end method

.method synthetic lambda$buildDoll$7$ru-stalker-anomaly-InvOverlay([Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 484
    aget-object p1, p1, p2

    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay;->catFilter:Ljava/lang/String;

    invoke-direct {p0}, Lru/stalker/anomaly/InvOverlay;->bindDoll()V

    return-void
.end method

.method synthetic lambda$buildVitrines$1$ru-stalker-anomaly-InvOverlay(ZLandroid/view/View;)V
    .locals 1

    .line 268
    invoke-direct {p0, p2}, Lru/stalker/anomaly/InvOverlay;->press(Landroid/view/View;)V

    if-eqz p1, :cond_0

    const/16 p1, 0xe

    goto :goto_0

    :cond_0
    const/16 p1, 0xa

    :goto_0
    const/4 p2, 0x0

    const/4 v0, 0x1

    .line 269
    invoke-direct {p0, p1, p2, v0}, Lru/stalker/anomaly/InvOverlay;->act(III)V

    return-void
.end method

.method synthetic lambda$buildVitrines$2$ru-stalker-anomaly-InvOverlay(Landroid/view/View;)V
    .locals 0

    .line 297
    invoke-direct {p0}, Lru/stalker/anomaly/InvOverlay;->hideDetail()V

    return-void
.end method

.method synthetic lambda$setBtn$9$ru-stalker-anomaly-InvOverlay(IILandroid/view/View;)V
    .locals 0

    .line 671
    invoke-direct {p0, p3}, Lru/stalker/anomaly/InvOverlay;->press(Landroid/view/View;)V

    const/4 p3, 0x1

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/InvOverlay;->act(III)V

    return-void
.end method

.method synthetic lambda$showDetail$4$ru-stalker-anomaly-InvOverlay(ZLru/stalker/anomaly/InvOverlay$Item;[I)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    const/4 p1, 0x6

    goto :goto_0

    :cond_0
    const/4 p1, 0x7

    .line 422
    :goto_0
    iget p2, p2, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    const/4 v0, 0x0

    aget p3, p3, v0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/InvOverlay;->act(III)V

    return-void
.end method

.method synthetic lambda$showDetail$5$ru-stalker-anomaly-InvOverlay(Lru/stalker/anomaly/InvOverlay$Tile;)V
    .locals 2

    .line 423
    iget-object v0, p1, Lru/stalker/anomaly/InvOverlay$Tile;->dealItem:Lru/stalker/anomaly/InvOverlay$Item;

    iget v0, v0, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    iget p1, p1, Lru/stalker/anomaly/InvOverlay$Tile;->deal:I

    const/16 v1, 0xd

    invoke-direct {p0, v1, v0, p1}, Lru/stalker/anomaly/InvOverlay;->act(III)V

    return-void
.end method

.method synthetic lambda$showDetail$6$ru-stalker-anomaly-InvOverlay(ZLru/stalker/anomaly/InvOverlay$Item;[I)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/16 p1, 0x9

    .line 425
    :goto_0
    iget p2, p2, Lru/stalker/anomaly/InvOverlay$Item;->id:I

    const/4 v0, 0x0

    aget p3, p3, v0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/anomaly/InvOverlay;->act(III)V

    return-void
.end method

.method synthetic lambda$showSelected$8$ru-stalker-anomaly-InvOverlay(Lru/stalker/anomaly/InvOverlay$Item;)V
    .locals 3

    .line 634
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->dCondBar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 635
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay;->dCondTrack:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget v2, p1, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    mul-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x64

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 636
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay;->dCondBar:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 637
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->dCondBar:Landroid/view/View;

    iget v1, p1, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    const/16 v2, 0x3c

    if-le v1, v2, :cond_0

    const p1, -0x804db6

    goto :goto_0

    :cond_0
    iget p1, p1, Lru/stalker/anomaly/InvOverlay$Item;->cond:I

    const/16 v1, 0x1e

    if-le p1, v1, :cond_1

    const p1, -0x174dc6

    goto :goto_0

    :cond_1
    const p1, -0x26a8c1

    :goto_0
    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/InvOverlay;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v2, v1}, Lru/stalker/anomaly/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method synthetic lambda$tabs$12$ru-stalker-anomaly-InvOverlay(Z[Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p4, 0x0

    if-eqz p1, :cond_0

    .line 1076
    aget-object p1, p2, p4

    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay;->leftFilter:Ljava/lang/String;

    goto :goto_0

    :cond_0
    aget-object p1, p2, p4

    iput-object p1, p0, Lru/stalker/anomaly/InvOverlay;->rightFilter:Ljava/lang/String;

    .line 1077
    :goto_0
    aget-object p1, p2, p4

    invoke-direct {p0, p3, p1}, Lru/stalker/anomaly/InvOverlay;->styleTabs(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 1078
    invoke-direct {p0}, Lru/stalker/anomaly/InvOverlay;->bindVitrines()V

    return-void
.end method

.method synthetic lambda$topBar$10$ru-stalker-anomaly-InvOverlay(Landroid/view/View;)V
    .locals 0

    .line 1017
    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Lru/stalker/anomaly/GameActivity;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/GameActivity;

    invoke-virtual {p1}, Lru/stalker/anomaly/GameActivity;->classicWindows()V

    :cond_0
    return-void
.end method

.method synthetic lambda$topBar$11$ru-stalker-anomaly-InvOverlay(Landroid/view/View;)V
    .locals 2

    .line 0
    const/4 p1, 0x0

    const/4 v0, 0x1

    const/16 v1, 0xb

    .line 1027
    invoke-direct {p0, v1, p1, v0}, Lru/stalker/anomaly/InvOverlay;->act(III)V

    return-void
.end method

.method off()V
    .locals 1

    .line 112
    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay;->stop()V

    const/4 v0, 0x0

    .line 113
    invoke-direct {p0, v0}, Lru/stalker/anomaly/InvOverlay;->setShown(Z)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 1350
    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/InvOverlay;->getHeight()I

    move-result v1

    .line 1351
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    .line 1352
    iget v2, p0, Lru/stalker/anomaly/InvOverlay;->mode:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    const v2, -0xdf4f5f8

    goto :goto_0

    :cond_0
    const v2, -0x37f6f7f9

    :goto_0
    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v5, v0

    int-to-float v6, v1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    .line 1353
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1354
    invoke-super {p0, v2}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method showing()Z
    .locals 1

    .line 108
    iget-boolean v0, p0, Lru/stalker/anomaly/InvOverlay;->shown:Z

    return v0
.end method

.method start()V
    .locals 2

    .line 96
    iget-boolean v0, p0, Lru/stalker/anomaly/InvOverlay;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 97
    iput-boolean v0, p0, Lru/stalker/anomaly/InvOverlay;->running:Z

    .line 98
    :try_start_0
    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->nativeInvOverlay(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    const/4 v0, 0x0

    .line 98
    iput-boolean v0, p0, Lru/stalker/anomaly/InvOverlay;->running:Z

    return-void
.end method

.method stop()V
    .locals 3

    const/4 v0, 0x0

    .line 103
    iput-boolean v0, p0, Lru/stalker/anomaly/InvOverlay;->running:Z

    .line 104
    iget-object v1, p0, Lru/stalker/anomaly/InvOverlay;->h:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/anomaly/InvOverlay;->poll:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 105
    :try_start_0
    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->nativeInvOverlay(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
