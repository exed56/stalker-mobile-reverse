.class final Lru/stalker/cop/InvOverlay;
.super Landroid/widget/FrameLayout;
.source "InvOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/InvOverlay$Listener;,
        Lru/stalker/cop/InvOverlay$Item;,
        Lru/stalker/cop/InvOverlay$Shelf;,
        Lru/stalker/cop/InvOverlay$Doll;,
        Lru/stalker/cop/InvOverlay$BigIcon;,
        Lru/stalker/cop/InvOverlay$Portrait;,
        Lru/stalker/cop/InvOverlay$SolidFrame;,
        Lru/stalker/cop/InvOverlay$Tile;,
        Lru/stalker/cop/InvOverlay$IconRes;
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

.field static final HELMETS:Z = true

.field private static final INK:I = -0xe5ebf6

.field static final PREF:Ljava/lang/String; = "touch_windows_on"

.field private static final RED:I = -0x26a8c1

.field private static final TILE_ORDER:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Lru/stalker/cop/InvOverlay$Tile;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private bag:Lru/stalker/cop/InvOverlay$Shelf;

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

.field private dIcon:Lru/stalker/cop/InvOverlay$BigIcon;

.field private dName:Landroid/widget/TextView;

.field private dStat1:Landroid/widget/TextView;

.field private dealBtn:Landroid/widget/TextView;

.field private detail:Landroid/widget/FrameLayout;

.field private doll:Lru/stalker/cop/InvOverlay$Doll;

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
            "Lru/stalker/cop/InvOverlay$Item;",
            ">;"
        }
    .end annotation
.end field

.field private leftFilter:Ljava/lang/String;

.field private leftMoney:Landroid/widget/TextView;

.field private leftName:Landroid/widget/TextView;

.field private leftPortrait:Lru/stalker/cop/InvOverlay$Portrait;

.field private leftRole:Landroid/widget/TextView;

.field private leftShelf:Lru/stalker/cop/InvOverlay$Shelf;

.field private final listener:Lru/stalker/cop/InvOverlay$Listener;

.field private mode:I

.field private moneyTop:Landroid/widget/TextView;

.field private final poll:Ljava/lang/Runnable;

.field private rightFilter:Ljava/lang/String;

.field private rightMoney:Landroid/widget/TextView;

.field private rightName:Landroid/widget/TextView;

.field private rightPortrait:Lru/stalker/cop/InvOverlay$Portrait;

.field private rightShelf:Lru/stalker/cop/InvOverlay$Shelf;

.field private running:Z

.field private selectedId:I

.field private sellTotal:Landroid/widget/TextView;

.field private shown:Z

.field private titleSub:Landroid/widget/TextView;

.field private version:I

.field private weightBar:Landroid/view/View;

.field private weightText:Landroid/widget/TextView;


# direct methods
.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/cop/InvOverlay;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/InvOverlay;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgeticons(Lru/stalker/cop/InvOverlay;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/InvOverlay;->icons:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmode(Lru/stalker/cop/InvOverlay;)I
    .locals 0

    iget p0, p0, Lru/stalker/cop/InvOverlay;->mode:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Lru/stalker/cop/InvOverlay;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cop/InvOverlay;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetselectedId(Lru/stalker/cop/InvOverlay;)I
    .locals 0

    iget p0, p0, Lru/stalker/cop/InvOverlay;->selectedId:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetshown(Lru/stalker/cop/InvOverlay;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/cop/InvOverlay;->shown:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetversion(Lru/stalker/cop/InvOverlay;)I
    .locals 0

    iget p0, p0, Lru/stalker/cop/InvOverlay;->version:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mapply(Lru/stalker/cop/InvOverlay;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/InvOverlay;->apply(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdp(Lru/stalker/cop/InvOverlay;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdrawCond(Lru/stalker/cop/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lru/stalker/cop/InvOverlay;->drawCond(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdrawFit(Lru/stalker/cop/InvOverlay;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lru/stalker/cop/InvOverlay;->drawFit(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mselect(Lru/stalker/cop/InvOverlay;Lru/stalker/cop/InvOverlay$Item;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/InvOverlay;->select(Lru/stalker/cop/InvOverlay$Item;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mshowDetail(Lru/stalker/cop/InvOverlay;Lru/stalker/cop/InvOverlay$Tile;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/InvOverlay;->showDetail(Lru/stalker/cop/InvOverlay$Tile;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtapTile(Lru/stalker/cop/InvOverlay;Lru/stalker/cop/InvOverlay$Tile;Z)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/InvOverlay;->tapTile(Lru/stalker/cop/InvOverlay$Tile;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetCOND()Landroid/graphics/Typeface;
    .locals 1

    sget-object v0, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smrub(I)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/cop/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 11

    .line 51
    sget-object v0, Lru/stalker/cop/CopHome;->COND:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    sget-object v0, Lru/stalker/cop/CopHome;->COND_REG:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/cop/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    .line 353
    new-instance v0, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda5;-><init>()V

    sput-object v0, Lru/stalker/cop/InvOverlay;->TILE_ORDER:Ljava/util/Comparator;

    .line 447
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

    sput-object v0, Lru/stalker/cop/InvOverlay;->CATS:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/cop/InvOverlay$Listener;)V
    .locals 3

    .line 87
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cop/InvOverlay;->h:Landroid/os/Handler;

    const/4 v0, -0x1

    .line 68
    iput v0, p0, Lru/stalker/cop/InvOverlay;->version:I

    iput v0, p0, Lru/stalker/cop/InvOverlay;->mode:I

    .line 70
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lru/stalker/cop/InvOverlay;->icons:Ljava/util/Map;

    .line 71
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/cop/InvOverlay;->items:Ljava/util/List;

    const/4 v1, 0x0

    .line 72
    new-array v2, v1, [Ljava/lang/String;

    iput-object v2, p0, Lru/stalker/cop/InvOverlay;->head:[Ljava/lang/String;

    .line 73
    const-string v2, "all"

    iput-object v2, p0, Lru/stalker/cop/InvOverlay;->leftFilter:Ljava/lang/String;

    iput-object v2, p0, Lru/stalker/cop/InvOverlay;->rightFilter:Ljava/lang/String;

    .line 74
    iput v0, p0, Lru/stalker/cop/InvOverlay;->selectedId:I

    .line 116
    new-instance v0, Lru/stalker/cop/InvOverlay$1;

    invoke-direct {v0, p0}, Lru/stalker/cop/InvOverlay$1;-><init>(Lru/stalker/cop/InvOverlay;)V

    iput-object v0, p0, Lru/stalker/cop/InvOverlay;->poll:Ljava/lang/Runnable;

    .line 451
    iput-object v2, p0, Lru/stalker/cop/InvOverlay;->catFilter:Ljava/lang/String;

    .line 88
    iput-object p2, p0, Lru/stalker/cop/InvOverlay;->listener:Lru/stalker/cop/InvOverlay$Listener;

    .line 89
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lru/stalker/cop/InvOverlay;->d:F

    const/16 p1, 0x8

    .line 90
    invoke-virtual {p0, p1}, Lru/stalker/cop/InvOverlay;->setVisibility(I)V

    .line 91
    invoke-virtual {p0, v1}, Lru/stalker/cop/InvOverlay;->setWillNotDraw(Z)V

    const/4 p1, 0x1

    .line 92
    invoke-virtual {p0, p1}, Lru/stalker/cop/InvOverlay;->setClickable(Z)V

    return-void
.end method

.method private act(III)V
    .locals 0

    .line 211
    :try_start_0
    invoke-static {p1, p2, p3}, Lru/stalker/cop/GameActivity;->nativeInvAction(III)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    const/4 p1, 0x1

    .line 212
    invoke-virtual {p0, p1}, Lru/stalker/cop/InvOverlay;->performHapticFeedback(I)Z

    return-void
.end method

.method private addAct(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V
    .locals 4

    if-eqz p4, :cond_0

    const v0, -0xe5ebf6

    goto :goto_0

    :cond_0
    const v0, -0xd1528

    .line 1166
    :goto_0
    sget-object v1, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 1167
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p3, 0x11

    .line 1168
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setGravity(I)V

    const p3, 0x3d4ccccd    # 0.05f

    .line 1169
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 p3, 0x41d00000    # 26.0f

    const/high16 v1, 0x41600000    # 14.0f

    if-eqz p4, :cond_1

    move v3, p3

    goto :goto_1

    :cond_1
    move v3, v1

    .line 1170
    :goto_1
    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    if-eqz p4, :cond_2

    goto :goto_2

    :cond_2
    move p3, v1

    :goto_2
    invoke-direct {p0, p3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p3

    const/4 v1, 0x0

    invoke-virtual {v0, v3, v1, p3, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    if-eqz p4, :cond_3

    .line 1171
    new-instance p3, Lru/stalker/cop/ShopHome$FrameBg;

    sget-object p4, Lru/stalker/cop/ShopHome;->BUY:Lru/stalker/cop/ShopHome$Frame;

    invoke-direct {p3, p1, p4, v2}, Lru/stalker/cop/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/cop/ShopHome$Frame;F)V

    goto :goto_3

    :cond_3
    const p1, -0x33ebeef4    # -3.8814768E7f

    const p3, -0x66174dc6

    invoke-direct {p0, p1, p3}, Lru/stalker/cop/InvOverlay;->pressable(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p3

    :goto_3
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1172
    new-instance p1, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda16;

    invoke-direct {p1, p0, p5}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cop/InvOverlay;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1173
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42100000    # 36.0f

    invoke-direct {p0, p3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p3

    const/4 p4, -0x2

    invoke-direct {p1, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1174
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p3

    if-lez p3, :cond_4

    const/high16 p3, 0x41200000    # 10.0f

    invoke-direct {p0, p3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1175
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

    iput v2, p0, Lru/stalker/cop/InvOverlay;->version:I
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

    iput-object v4, p0, Lru/stalker/cop/InvOverlay;->head:[Ljava/lang/String;

    .line 135
    array-length v4, v4

    const/16 v6, 0x8

    if-ge v4, v6, :cond_1

    invoke-direct {p0, v0}, Lru/stalker/cop/InvOverlay;->setShown(Z)V

    return-void

    .line 136
    :cond_1
    invoke-direct {p0, v0}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cop/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 137
    iget-object v7, p0, Lru/stalker/cop/InvOverlay;->items:Ljava/util/List;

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
    new-instance v9, Lru/stalker/cop/InvOverlay$Item;

    invoke-direct {v9}, Lru/stalker/cop/InvOverlay$Item;-><init>()V

    .line 144
    aget-object v10, v8, v0

    iput-object v10, v9, Lru/stalker/cop/InvOverlay$Item;->list:Ljava/lang/String;

    .line 145
    aget-object v10, v8, v2

    invoke-static {v10}, Lru/stalker/cop/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v10

    iput v10, v9, Lru/stalker/cop/InvOverlay$Item;->id:I

    .line 146
    aget-object v10, v8, v3

    iput-object v10, v9, Lru/stalker/cop/InvOverlay$Item;->section:Ljava/lang/String;

    const/4 v10, 0x3

    .line 147
    aget-object v10, v8, v10

    invoke-static {v10}, Lru/stalker/cop/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v9, Lru/stalker/cop/InvOverlay$Item;->name:Ljava/lang/String;

    const/4 v10, 0x4

    .line 148
    aget-object v10, v8, v10

    invoke-static {v10}, Lru/stalker/cop/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-static {v2, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    iput v10, v9, Lru/stalker/cop/InvOverlay$Item;->count:I

    const/4 v10, 0x5

    .line 149
    aget-object v10, v8, v10

    invoke-static {v10}, Lru/stalker/cop/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v10

    iput v10, v9, Lru/stalker/cop/InvOverlay$Item;->cond:I

    const/4 v10, 0x6

    .line 150
    aget-object v10, v8, v10

    invoke-static {v10}, Lru/stalker/cop/InvOverlay;->parseFloat(Ljava/lang/String;)F

    move-result v10

    iput v10, v9, Lru/stalker/cop/InvOverlay$Item;->weight:F

    const/4 v10, 0x7

    .line 151
    aget-object v10, v8, v10

    invoke-static {v10}, Lru/stalker/cop/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v10

    iput v10, v9, Lru/stalker/cop/InvOverlay$Item;->price:I

    .line 152
    aget-object v10, v8, v6

    iput-object v10, v9, Lru/stalker/cop/InvOverlay$Item;->icon:Ljava/lang/String;

    const/16 v10, 0x9

    .line 153
    aget-object v10, v8, v10

    iput-object v10, v9, Lru/stalker/cop/InvOverlay$Item;->flags:Ljava/lang/String;

    const/16 v10, 0xa

    .line 154
    aget-object v8, v8, v10

    invoke-static {v8}, Lru/stalker/cop/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iput-object v8, v9, Lru/stalker/cop/InvOverlay$Item;->desc:Ljava/lang/String;

    .line 155
    iget-object v8, v9, Lru/stalker/cop/InvOverlay$Item;->icon:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_4

    iget-object v8, p0, Lru/stalker/cop/InvOverlay;->icons:Ljava/util/Map;

    iget-object v10, v9, Lru/stalker/cop/InvOverlay$Item;->icon:Ljava/lang/String;

    invoke-interface {v8, v10}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4

    .line 156
    iget-object v8, p0, Lru/stalker/cop/InvOverlay;->icons:Ljava/util/Map;

    iget-object v10, v9, Lru/stalker/cop/InvOverlay$Item;->icon:Ljava/lang/String;

    const/4 v11, 0x0

    invoke-interface {v8, v10, v11}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 157
    iget-object v8, v9, Lru/stalker/cop/InvOverlay$Item;->icon:Ljava/lang/String;

    .line 158
    new-instance v10, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda15;

    invoke-direct {v10, p0, v8}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda15;-><init>(Lru/stalker/cop/InvOverlay;Ljava/lang/String;)V

    invoke-static {v8, v10}, Lru/stalker/cop/TalkOverlay$Icons;->load(Ljava/lang/String;Lru/stalker/cop/TalkOverlay$Icons$Done;)V

    .line 160
    :cond_4
    iget-object v8, p0, Lru/stalker/cop/InvOverlay;->items:Ljava/util/List;

    invoke-interface {v8, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_1
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_0

    .line 162
    :cond_6
    iget p1, p0, Lru/stalker/cop/InvOverlay;->mode:I

    if-ne v4, p1, :cond_7

    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->content:Landroid/widget/FrameLayout;

    if-nez p1, :cond_8

    :cond_7
    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->build(I)V

    .line 163
    :cond_8
    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->bind()V

    .line 164
    invoke-direct {p0, v2}, Lru/stalker/cop/InvOverlay;->setShown(Z)V

    return-void

    .line 133
    :cond_9
    :goto_2
    invoke-direct {p0, v0}, Lru/stalker/cop/InvOverlay;->setShown(Z)V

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

    .line 1179
    :goto_0
    sget-object v1, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v2, 0x41500000    # 13.0f

    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    .line 1180
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const v1, 0x3d4ccccd    # 0.05f

    .line 1181
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    if-eqz p2, :cond_1

    .line 1182
    new-instance p2, Lru/stalker/cop/ShopHome$FrameBg;

    sget-object v1, Lru/stalker/cop/ShopHome;->BUY:Lru/stalker/cop/ShopHome$Frame;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p2, p1, v1, v2}, Lru/stalker/cop/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/cop/ShopHome$Frame;F)V

    goto :goto_1

    :cond_1
    const p1, -0x1fe9ebf0

    const p2, -0x33174dc6    # -1.21999824E8f

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/InvOverlay;->pressable(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p2

    :goto_1
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private bind()V
    .locals 2

    .line 191
    iget v0, p0, Lru/stalker/cop/InvOverlay;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->bindDoll()V

    return-void

    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->bindVitrines()V

    return-void
.end method

.method private bindDoll()V
    .locals 8

    .line 597
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->moneyTop:Landroid/widget/TextView;

    const/4 v1, 0x1

    invoke-direct {p0, v1}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lru/stalker/cop/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 598
    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->bindWeight()V

    const/4 v0, 0x0

    move v1, v0

    .line 599
    :goto_0
    iget-object v2, p0, Lru/stalker/cop/InvOverlay;->catBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 600
    iget-object v2, p0, Lru/stalker/cop/InvOverlay;->catBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 601
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->catFilter:Ljava/lang/String;

    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    if-eqz v3, :cond_0

    const/high16 v3, 0x40000000    # 2.0f

    .line 602
    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    const v5, -0xfc5d3ee

    const v6, -0x174dc6

    goto :goto_1

    :cond_0
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    const v5, -0x33ebeef4    # -3.8814768E7f

    const v6, 0x553a3428

    :goto_1
    invoke-direct {p0, v5, v6, v3, v4}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 604
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 605
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 606
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 607
    iget-object v4, p0, Lru/stalker/cop/InvOverlay;->items:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_2
    :goto_2
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_5

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/InvOverlay$Item;

    .line 608
    iget-object v6, v5, Lru/stalker/cop/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v7, "s"

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    iget-object v6, v5, Lru/stalker/cop/InvOverlay$Item;->list:Ljava/lang/String;

    invoke-interface {v2, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 609
    :cond_3
    iget-object v6, v5, Lru/stalker/cop/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v7, "b"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_4

    invoke-interface {v3, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 610
    :cond_4
    iget-object v6, p0, Lru/stalker/cop/InvOverlay;->catFilter:Ljava/lang/String;

    invoke-direct {p0, v5, v6}, Lru/stalker/cop/InvOverlay;->matches(Lru/stalker/cop/InvOverlay$Item;Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 612
    :cond_5
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 613
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/InvOverlay$Item;

    new-instance v6, Lru/stalker/cop/InvOverlay$Tile;

    invoke-direct {v6}, Lru/stalker/cop/InvOverlay$Tile;-><init>()V

    iput-object v5, v6, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    iget v5, v5, Lru/stalker/cop/InvOverlay$Item;->count:I

    iput v5, v6, Lru/stalker/cop/InvOverlay$Tile;->free:I

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 614
    :cond_6
    sget-object v1, Lru/stalker/cop/InvOverlay;->TILE_ORDER:Ljava/util/Comparator;

    invoke-interface {v4, v1}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    .line 615
    iget-object v1, p0, Lru/stalker/cop/InvOverlay;->bag:Lru/stalker/cop/InvOverlay$Shelf;

    invoke-virtual {v1, v4}, Lru/stalker/cop/InvOverlay$Shelf;->set(Ljava/util/List;)V

    .line 616
    iget-object v1, p0, Lru/stalker/cop/InvOverlay;->doll:Lru/stalker/cop/InvOverlay$Doll;

    invoke-virtual {v1, v2, v3}, Lru/stalker/cop/InvOverlay$Doll;->set(Ljava/util/Map;Ljava/util/List;)V

    .line 618
    iget-object v1, p0, Lru/stalker/cop/InvOverlay;->items:Ljava/util/List;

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

    check-cast v3, Lru/stalker/cop/InvOverlay$Item;

    iget v5, v3, Lru/stalker/cop/InvOverlay$Item;->id:I

    iget v6, p0, Lru/stalker/cop/InvOverlay;->selectedId:I

    if-ne v5, v6, :cond_7

    move-object v2, v3

    goto :goto_4

    :cond_8
    if-nez v2, :cond_9

    .line 619
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/InvOverlay$Tile;

    iget-object v2, v0, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    iget v0, v2, Lru/stalker/cop/InvOverlay$Item;->id:I

    iput v0, p0, Lru/stalker/cop/InvOverlay;->selectedId:I

    .line 620
    :cond_9
    invoke-direct {p0, v2}, Lru/stalker/cop/InvOverlay;->showSelected(Lru/stalker/cop/InvOverlay$Item;)V

    return-void
.end method

.method private bindVitrines()V
    .locals 11

    .line 304
    iget v0, p0, Lru/stalker/cop/InvOverlay;->mode:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    .line 305
    :goto_0
    invoke-direct {p0, v2}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cop/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v4

    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v3

    const/4 v5, 0x3

    .line 306
    invoke-direct {p0, v5}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cop/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 307
    iget-object v6, p0, Lru/stalker/cop/InvOverlay;->moneyTop:Landroid/widget/TextView;

    invoke-static {v4}, Lru/stalker/cop/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 308
    iget-object v6, p0, Lru/stalker/cop/InvOverlay;->titleSub:Landroid/widget/TextView;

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
    invoke-direct {p0, v7}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lru/stalker/cop/TalkOverlay;->factionName(Ljava/lang/String;)Ljava/lang/String;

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

    .line 309
    :cond_2
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_3

    const-string v8, "\u0422\u0430\u0439\u043d\u0438\u043a"

    goto :goto_2

    :cond_3
    move-object v8, v5

    .line 308
    :goto_2
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 310
    iget-object v6, p0, Lru/stalker/cop/InvOverlay;->leftName:Landroid/widget/TextView;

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

    .line 311
    iget-object v6, p0, Lru/stalker/cop/InvOverlay;->leftRole:Landroid/widget/TextView;

    if-eqz v0, :cond_5

    invoke-direct {p0, v7}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cop/TalkOverlay;->factionName(Ljava/lang/String;)Ljava/lang/String;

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

    .line 312
    iget-object v5, p0, Lru/stalker/cop/InvOverlay;->leftMoney:Landroid/widget/TextView;

    if-eqz v5, :cond_8

    if-eqz v0, :cond_7

    if-ltz v3, :cond_7

    invoke-static {v3}, Lru/stalker/cop/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_5

    :cond_7
    const-string v3, ""

    :goto_5
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 313
    :cond_8
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->rightName:Landroid/widget/TextView;

    const/16 v5, 0xa

    invoke-direct {p0, v5}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cop/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_9

    const-string v5, "\u0412\u042b"

    goto :goto_6

    :cond_9
    invoke-direct {p0, v5}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/cop/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :goto_6
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 314
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->rightMoney:Landroid/widget/TextView;

    invoke-static {v4}, Lru/stalker/cop/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 315
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->leftPortrait:Lru/stalker/cop/InvOverlay$Portrait;

    const/4 v4, 0x6

    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lru/stalker/cop/InvOverlay$Portrait;->setSpec(Ljava/lang/String;)V

    .line 316
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->rightPortrait:Lru/stalker/cop/InvOverlay$Portrait;

    const/4 v4, 0x7

    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lru/stalker/cop/InvOverlay$Portrait;->setSpec(Ljava/lang/String;)V

    .line 317
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 318
    iget-object v5, p0, Lru/stalker/cop/InvOverlay;->items:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_a
    :goto_7
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_d

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/cop/InvOverlay$Item;

    .line 319
    iget-object v7, v6, Lru/stalker/cop/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v8, "r"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_c

    iget-object v7, v6, Lru/stalker/cop/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v8, "rs"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_b

    goto :goto_8

    .line 321
    :cond_b
    iget-object v7, p0, Lru/stalker/cop/InvOverlay;->leftFilter:Ljava/lang/String;

    invoke-direct {p0, v6, v7}, Lru/stalker/cop/InvOverlay;->matches(Lru/stalker/cop/InvOverlay$Item;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 320
    :cond_c
    :goto_8
    iget-object v7, p0, Lru/stalker/cop/InvOverlay;->rightFilter:Ljava/lang/String;

    invoke-direct {p0, v6, v7}, Lru/stalker/cop/InvOverlay;->matches(Lru/stalker/cop/InvOverlay$Item;Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_a

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 323
    :cond_d
    iget-object v5, p0, Lru/stalker/cop/InvOverlay;->leftShelf:Lru/stalker/cop/InvOverlay$Shelf;

    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->merge(Ljava/util/List;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v5, v3}, Lru/stalker/cop/InvOverlay$Shelf;->set(Ljava/util/List;)V

    .line 324
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->rightShelf:Lru/stalker/cop/InvOverlay$Shelf;

    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->merge(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    invoke-virtual {v3, v4}, Lru/stalker/cop/InvOverlay$Shelf;->set(Ljava/util/List;)V

    if-eqz v0, :cond_11

    const/16 v0, 0x8

    .line 326
    invoke-direct {p0, v0}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v3, 0x9

    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/InvOverlay;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 327
    iget-object v4, p0, Lru/stalker/cop/InvOverlay;->buyTotal:Landroid/widget/TextView;

    invoke-static {v0}, Lru/stalker/cop/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 328
    iget-object v4, p0, Lru/stalker/cop/InvOverlay;->sellTotal:Landroid/widget/TextView;

    invoke-static {v3}, Lru/stalker/cop/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-gtz v0, :cond_e

    if-lez v3, :cond_f

    :cond_e
    move v1, v2

    .line 330
    :cond_f
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    if-eqz v1, :cond_10

    const/high16 v2, 0x3f800000    # 1.0f

    goto :goto_9

    :cond_10
    const v2, 0x3ee66666    # 0.45f

    :goto_9
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 331
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    :cond_11
    return-void
.end method

.method private bindWeight()V
    .locals 8

    .line 586
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->weightText:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x4

    .line 587
    invoke-direct {p0, v0}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/InvOverlay;->parseFloat(Ljava/lang/String;)F

    move-result v0

    const/4 v1, 0x5

    invoke-direct {p0, v1}, Lru/stalker/cop/InvOverlay;->h(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/InvOverlay;->parseFloat(Ljava/lang/String;)F

    move-result v1

    .line 588
    iget-object v2, p0, Lru/stalker/cop/InvOverlay;->weightText:Landroid/widget/TextView;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v4

    invoke-static {v1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%.1f / %.0f \u043a\u0433"

    invoke-static {v3, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 589
    iget-object v2, p0, Lru/stalker/cop/InvOverlay;->weightText:Landroid/widget/TextView;

    cmpl-float v3, v0, v1

    const v4, -0x26a8c1

    if-lez v3, :cond_1

    move v5, v4

    goto :goto_0

    :cond_1
    const v5, -0xd1528

    :goto_0
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 590
    iget-object v2, p0, Lru/stalker/cop/InvOverlay;->weightBar:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    const/high16 v5, 0x42c00000    # 96.0f

    .line 591
    invoke-direct {p0, v5}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    int-to-float v5, v5

    const/4 v6, 0x0

    cmpl-float v7, v1, v6

    if-lez v7, :cond_2

    div-float/2addr v0, v1

    goto :goto_1

    :cond_2
    move v0, v6

    :goto_1
    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v6, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    mul-float/2addr v5, v0

    float-to-int v0, v5

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 592
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->weightBar:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 593
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->weightBar:Landroid/view/View;

    if-lez v3, :cond_3

    goto :goto_2

    :cond_3
    const v4, -0x174dc6

    :goto_2
    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p0, v4, v2, v2, v1}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private build(I)V
    .locals 3

    .line 177
    iput p1, p0, Lru/stalker/cop/InvOverlay;->mode:I

    const/4 v0, -0x1

    .line 178
    iput v0, p0, Lru/stalker/cop/InvOverlay;->selectedId:I

    .line 179
    invoke-virtual {p0}, Lru/stalker/cop/InvOverlay;->removeAllViews()V

    .line 180
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lru/stalker/cop/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/cop/InvOverlay;->content:Landroid/widget/FrameLayout;

    .line 181
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v1, v2}, Lru/stalker/cop/InvOverlay;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    .line 182
    iput-object v0, p0, Lru/stalker/cop/InvOverlay;->bag:Lru/stalker/cop/InvOverlay$Shelf;

    iput-object v0, p0, Lru/stalker/cop/InvOverlay;->rightShelf:Lru/stalker/cop/InvOverlay$Shelf;

    iput-object v0, p0, Lru/stalker/cop/InvOverlay;->leftShelf:Lru/stalker/cop/InvOverlay$Shelf;

    .line 183
    iput-object v0, p0, Lru/stalker/cop/InvOverlay;->weightText:Landroid/widget/TextView;

    .line 184
    iput-object v0, p0, Lru/stalker/cop/InvOverlay;->weightBar:Landroid/view/View;

    .line 185
    iput-object v0, p0, Lru/stalker/cop/InvOverlay;->doll:Lru/stalker/cop/InvOverlay$Doll;

    .line 186
    iput-object v0, p0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    .line 187
    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->buildDoll()V

    return-void

    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->buildVitrines()V

    return-void
.end method

.method private buildDoll()V
    .locals 18

    move-object/from16 v0, p0

    .line 458
    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 459
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 460
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 461
    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v7

    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v2, v5, v7, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 462
    iget-object v5, v0, Lru/stalker/cop/InvOverlay;->content:Landroid/widget/FrameLayout;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v8, -0x1

    invoke-direct {v7, v8, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 463
    const-string v5, "\u0420\u042e\u041a\u0417\u0410\u041a"

    invoke-direct {v0, v1, v5}, Lru/stalker/cop/InvOverlay;->topBar(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42200000    # 40.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-direct {v7, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 464
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    .line 465
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 466
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v10, v8, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 467
    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v12

    iput v12, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 468
    invoke-virtual {v2, v5, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 471
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/cop/InvOverlay;->catBar:Landroid/widget/LinearLayout;

    .line 472
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 473
    sget-object v2, Lru/stalker/cop/InvOverlay;->CATS:[[Ljava/lang/String;

    array-length v10, v2

    move v12, v7

    :goto_0
    const/16 v14, 0x10

    const v15, -0xd1528

    const/16 v16, 0x2

    const/high16 v4, 0x41200000    # 10.0f

    if-ge v12, v10, :cond_0

    aget-object v13, v2, v12

    .line 474
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 475
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 476
    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 477
    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v14

    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v11

    invoke-virtual {v8, v14, v7, v11, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 478
    aget-object v11, v13, v7

    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    .line 479
    new-instance v11, Lru/stalker/cop/InvOverlay$IconRes;

    aget-object v14, v13, v16

    invoke-direct {v11, v0, v1, v14}, Lru/stalker/cop/InvOverlay$IconRes;-><init>(Lru/stalker/cop/InvOverlay;Landroid/content/Context;Ljava/lang/String;)V

    .line 480
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41a00000    # 20.0f

    move/from16 v17, v3

    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    invoke-direct {v14, v3, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v11, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 481
    sget-object v3, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v4, v15, v3}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 482
    aget-object v4, v13, v17

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 483
    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-virtual {v3, v4, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    move/from16 v4, v17

    .line 484
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 485
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 486
    new-instance v3, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda0;

    invoke-direct {v3, v0, v13}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/InvOverlay;[Ljava/lang/String;)V

    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 487
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v4, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40400000    # 3.0f

    .line 488
    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 489
    iget-object v4, v0, Lru/stalker/cop/InvOverlay;->catBar:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x1

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v6, 0x40800000    # 4.0f

    const/4 v8, -0x1

    const/high16 v11, 0x3f800000    # 1.0f

    goto/16 :goto_0

    .line 491
    :cond_0
    iget-object v2, v0, Lru/stalker/cop/InvOverlay;->catBar:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42e00000    # 112.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    const/4 v8, -0x1

    invoke-direct {v3, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 494
    new-instance v2, Lru/stalker/cop/InvOverlay$Doll;

    invoke-direct {v2, v0, v1}, Lru/stalker/cop/InvOverlay$Doll;-><init>(Lru/stalker/cop/InvOverlay;Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/cop/InvOverlay;->doll:Lru/stalker/cop/InvOverlay$Doll;

    .line 495
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v3, 0x3ee147ae    # 0.44f

    invoke-direct {v2, v7, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 496
    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 497
    iget-object v3, v0, Lru/stalker/cop/InvOverlay;->doll:Lru/stalker/cop/InvOverlay$Doll;

    invoke-virtual {v5, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 500
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 501
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 502
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3f0f5c29    # 0.56f

    invoke-direct {v3, v7, v8, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 503
    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 504
    invoke-virtual {v5, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 505
    invoke-direct {v0, v1}, Lru/stalker/cop/InvOverlay;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 506
    sget-object v5, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v6, 0x41300000    # 11.0f

    const v8, -0x4f5768

    invoke-direct {v0, v1, v6, v8, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v10

    .line 507
    const-string v11, "\u0421\u041e\u0414\u0415\u0420\u0416\u0418\u041c\u041e\u0415 \u0420\u042e\u041a\u0417\u0410\u041a\u0410"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v11, 0x3da3d70a    # 0.08f

    .line 508
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 509
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 510
    new-instance v10, Lru/stalker/cop/InvOverlay$Shelf;

    const/4 v11, 0x6

    invoke-direct {v10, v0, v1, v11, v7}, Lru/stalker/cop/InvOverlay$Shelf;-><init>(Lru/stalker/cop/InvOverlay;Landroid/content/Context;IZ)V

    iput-object v10, v0, Lru/stalker/cop/InvOverlay;->bag:Lru/stalker/cop/InvOverlay$Shelf;

    .line 511
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v10, v11, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v12, 0x40800000    # 4.0f

    .line 512
    invoke-direct {v0, v12}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v13

    iput v13, v10, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 513
    iget-object v12, v0, Lru/stalker/cop/InvOverlay;->bag:Lru/stalker/cop/InvOverlay$Shelf;

    invoke-direct {v0, v1, v12}, Lru/stalker/cop/InvOverlay;->scroll(Landroid/content/Context;Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v12

    invoke-virtual {v3, v12, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 514
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const v12, 0x3f051eb8    # 0.52f

    invoke-direct {v10, v11, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 516
    invoke-direct {v0, v1}, Lru/stalker/cop/InvOverlay;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v3

    .line 517
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v10, 0x41000000    # 8.0f

    .line 518
    invoke-direct {v0, v10}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v11

    const/high16 v12, 0x40e00000    # 7.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v0, v10}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v9

    invoke-direct {v0, v12}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v3, v11, v13, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 519
    new-instance v9, Lru/stalker/cop/InvOverlay$BigIcon;

    const-string v10, ""

    invoke-direct {v9, v0, v1, v10}, Lru/stalker/cop/InvOverlay$BigIcon;-><init>(Lru/stalker/cop/InvOverlay;Landroid/content/Context;Ljava/lang/String;)V

    iput-object v9, v0, Lru/stalker/cop/InvOverlay;->dIcon:Lru/stalker/cop/InvOverlay$BigIcon;

    .line 520
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42e80000    # 116.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v11

    const/4 v13, -0x1

    invoke-direct {v10, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 522
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 523
    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v11

    invoke-virtual {v9, v11, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v11, 0x41600000    # 14.0f

    .line 524
    invoke-direct {v0, v1, v11, v15, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v11

    iput-object v11, v0, Lru/stalker/cop/InvOverlay;->dName:Landroid/widget/TextView;

    .line 525
    invoke-virtual {v11, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 526
    iget-object v11, v0, Lru/stalker/cop/InvOverlay;->dName:Landroid/widget/TextView;

    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v11, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 527
    iget-object v11, v0, Lru/stalker/cop/InvOverlay;->dName:Landroid/widget/TextView;

    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 528
    sget-object v11, Lru/stalker/cop/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v6, v8, v11}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/cop/InvOverlay;->dStat1:Landroid/widget/TextView;

    .line 529
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 530
    iget-object v6, v0, Lru/stalker/cop/InvOverlay;->dStat1:Landroid/widget/TextView;

    sget-object v10, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 531
    iget-object v6, v0, Lru/stalker/cop/InvOverlay;->dStat1:Landroid/widget/TextView;

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v0, v10}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v6, v7, v13, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 532
    iget-object v6, v0, Lru/stalker/cop/InvOverlay;->dStat1:Landroid/widget/TextView;

    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 533
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 534
    iput-object v6, v0, Lru/stalker/cop/InvOverlay;->dCondRow:Landroid/view/View;

    .line 535
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 536
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 537
    invoke-direct {v0, v1, v4, v8, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v10

    .line 538
    const-string v13, "\u0421\u041e\u0421\u0422\u041e\u042f\u041d\u0418\u0415"

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 539
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 540
    new-instance v10, Landroid/widget/FrameLayout;

    invoke-direct {v10, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 541
    iput-object v10, v0, Lru/stalker/cop/InvOverlay;->dCondTrack:Landroid/view/View;

    const/high16 v13, 0x66000000

    const/high16 v14, 0x40400000    # 3.0f

    .line 542
    invoke-direct {v0, v14}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v8

    invoke-direct {v0, v13, v7, v7, v8}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    invoke-virtual {v10, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 543
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v8, v0, Lru/stalker/cop/InvOverlay;->dCondBar:Landroid/view/View;

    const v13, -0x804db6

    .line 544
    invoke-direct {v0, v14}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v13, v7, v7, v4}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 545
    iget-object v4, v0, Lru/stalker/cop/InvOverlay;->dCondBar:Landroid/view/View;

    new-instance v8, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v12}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v8, v7, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v4, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 546
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v12}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v8

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v4, v7, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v8, 0x41000000    # 8.0f

    .line 547
    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v12

    iput v12, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 548
    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 549
    invoke-virtual {v6, v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 550
    invoke-direct {v0, v1, v4, v15, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/cop/InvOverlay;->dCondPct:Landroid/widget/TextView;

    .line 551
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 552
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v5, -0x4f5768

    .line 553
    invoke-direct {v0, v1, v4, v5, v11}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/cop/InvOverlay;->dDesc:Landroid/widget/TextView;

    const/high16 v14, 0x40400000    # 3.0f

    .line 554
    invoke-direct {v0, v14}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    invoke-virtual {v4, v7, v5, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 555
    iget-object v4, v0, Lru/stalker/cop/InvOverlay;->dDesc:Landroid/widget/TextView;

    move/from16 v5, v16

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 556
    iget-object v4, v0, Lru/stalker/cop/InvOverlay;->dDesc:Landroid/widget/TextView;

    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 557
    iget-object v4, v0, Lru/stalker/cop/InvOverlay;->dDesc:Landroid/widget/TextView;

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 558
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 559
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v10, 0x1

    .line 560
    invoke-direct {v0, v1, v10}, Lru/stalker/cop/InvOverlay;->bigBtn(Landroid/content/Context;Z)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/cop/InvOverlay;->dBtn1:Landroid/widget/TextView;

    .line 561
    invoke-direct {v0, v1, v7}, Lru/stalker/cop/InvOverlay;->bigBtn(Landroid/content/Context;Z)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/cop/InvOverlay;->dBtn2:Landroid/widget/TextView;

    .line 562
    iget-object v5, v0, Lru/stalker/cop/InvOverlay;->dBtn1:Landroid/widget/TextView;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v6, v7, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 563
    invoke-direct {v0, v1, v7}, Lru/stalker/cop/InvOverlay;->bigBtn(Landroid/content/Context;Z)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lru/stalker/cop/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    .line 564
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40c00000    # 6.0f

    .line 565
    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 566
    iget-object v10, v0, Lru/stalker/cop/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    invoke-virtual {v4, v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 567
    iget-object v5, v0, Lru/stalker/cop/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    const/16 v10, 0x8

    invoke-virtual {v5, v10}, Landroid/widget/TextView;->setVisibility(I)V

    .line 568
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v7, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 569
    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 570
    iget-object v6, v0, Lru/stalker/cop/InvOverlay;->dBtn2:Landroid/widget/TextView;

    invoke-virtual {v4, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 571
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 572
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x1

    invoke-direct {v1, v10, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 573
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    const/4 v8, -0x1

    invoke-direct {v1, v8, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40800000    # 4.0f

    .line 574
    invoke-direct {v0, v5}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 575
    invoke-virtual {v9, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 576
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v7, v8, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 577
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3ef5c28f    # 0.48f

    invoke-direct {v1, v8, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40c00000    # 6.0f

    .line 578
    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 579
    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private buildVitrines()V
    .locals 22

    move-object/from16 v0, p0

    .line 220
    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 221
    iget v2, v0, Lru/stalker/cop/InvOverlay;->mode:I

    const/4 v7, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x2

    if-ne v2, v9, :cond_0

    move v10, v7

    goto :goto_0

    :cond_0
    move v10, v8

    .line 222
    :goto_0
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 223
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v11, 0x41000000    # 8.0f

    .line 224
    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    const/high16 v12, 0x40c00000    # 6.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 225
    iget-object v3, v0, Lru/stalker/cop/InvOverlay;->content:Landroid/widget/FrameLayout;

    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v4, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v10, :cond_1

    .line 227
    const-string v3, "\u0422\u041e\u0420\u0413\u041e\u0412\u041b\u042f"

    goto :goto_1

    :cond_1
    const-string v3, "\u041e\u0411\u042b\u0421\u041a"

    :goto_1
    invoke-direct {v0, v1, v3}, Lru/stalker/cop/InvOverlay;->topBar(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v3

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    invoke-direct {v4, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 229
    new-instance v14, Landroid/widget/LinearLayout;

    invoke-direct {v14, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 230
    invoke-virtual {v14, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 231
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v3, v13, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 232
    invoke-direct {v0, v12}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 233
    invoke-virtual {v2, v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 236
    invoke-direct {v0, v1}, Lru/stalker/cop/InvOverlay;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v2

    .line 237
    new-instance v3, Lru/stalker/cop/InvOverlay$Portrait;

    invoke-direct {v3, v0, v1}, Lru/stalker/cop/InvOverlay$Portrait;-><init>(Lru/stalker/cop/InvOverlay;Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/cop/InvOverlay;->leftPortrait:Lru/stalker/cop/InvOverlay$Portrait;

    .line 238
    sget-object v3, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v4, 0x41700000    # 15.0f

    const v5, -0xd1528

    invoke-direct {v0, v1, v4, v5, v3}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/cop/InvOverlay;->leftName:Landroid/widget/TextView;

    .line 239
    sget-object v6, Lru/stalker/cop/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v12, 0x41300000    # 11.0f

    const v9, -0x4f5768

    invoke-direct {v0, v1, v12, v9, v6}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/cop/InvOverlay;->leftRole:Landroid/widget/TextView;

    const/high16 v4, 0x41500000    # 13.0f

    const v9, -0x174dc6

    move-object/from16 v16, v6

    .line 240
    invoke-direct {v0, v1, v4, v9, v3}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/cop/InvOverlay;->leftMoney:Landroid/widget/TextView;

    move-object/from16 v17, v2

    .line 241
    iget-object v2, v0, Lru/stalker/cop/InvOverlay;->leftPortrait:Lru/stalker/cop/InvOverlay$Portrait;

    move-object/from16 v18, v3

    iget-object v3, v0, Lru/stalker/cop/InvOverlay;->leftName:Landroid/widget/TextView;

    move/from16 v19, v4

    iget-object v4, v0, Lru/stalker/cop/InvOverlay;->leftRole:Landroid/widget/TextView;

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

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/InvOverlay;->personCard(Landroid/content/Context;Lru/stalker/cop/InvOverlay$Portrait;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 242
    new-instance v2, Lru/stalker/cop/InvOverlay$Shelf;

    const/4 v3, 0x5

    invoke-direct {v2, v0, v1, v3, v7}, Lru/stalker/cop/InvOverlay$Shelf;-><init>(Lru/stalker/cop/InvOverlay;Landroid/content/Context;IZ)V

    iput-object v2, v0, Lru/stalker/cop/InvOverlay;->leftShelf:Lru/stalker/cop/InvOverlay$Shelf;

    .line 243
    invoke-direct {v0, v1, v7}, Lru/stalker/cop/InvOverlay;->tabs(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    iget-object v2, v0, Lru/stalker/cop/InvOverlay;->leftShelf:Lru/stalker/cop/InvOverlay$Shelf;

    invoke-direct {v0, v1, v2}, Lru/stalker/cop/InvOverlay;->scroll(Landroid/content/Context;Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v2

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v13, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 245
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3eca3d71    # 0.395f

    invoke-direct {v2, v8, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 248
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 249
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 250
    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41100000    # 9.0f

    .line 251
    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v9

    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v11

    invoke-virtual {v5, v9, v3, v4, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 252
    new-instance v3, Lru/stalker/cop/InvOverlay$SolidFrame;

    const v4, -0x19eff1f5

    invoke-direct {v3, v1, v6, v4}, Lru/stalker/cop/InvOverlay$SolidFrame;-><init>(Landroid/content/Context;FI)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-eqz v10, :cond_3

    .line 254
    const-string v3, "\u041a\u0423\u041f\u0418\u0422\u042c:"

    const-string v4, "\u25b2"

    invoke-direct {v0, v1, v5, v3, v4}, Lru/stalker/cop/InvOverlay;->dealRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/cop/InvOverlay;->buyTotal:Landroid/widget/TextView;

    .line 255
    new-instance v3, Landroid/view/View;

    invoke-direct {v3, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v4, 0x553a3428

    .line 256
    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 257
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v15}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    invoke-direct {v4, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 258
    const-string v3, "\u041f\u0420\u041e\u0414\u0410\u0422\u042c:"

    const-string v4, "\u25bc"

    invoke-direct {v0, v1, v5, v3, v4}, Lru/stalker/cop/InvOverlay;->dealRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/cop/InvOverlay;->sellTotal:Landroid/widget/TextView;

    :cond_3
    const/high16 v3, 0x41880000    # 17.0f

    const v4, -0xe5ebf6

    .line 260
    invoke-direct {v0, v1, v3, v4, v12}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    if-eqz v10, :cond_4

    .line 261
    const-string v4, "\u0421\u0414\u0415\u041b\u041a\u0410"

    goto :goto_3

    :cond_4
    const-string v4, "\u0412\u0417\u042f\u0422\u042c \u0412\u0421\u0401"

    :goto_3
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 262
    iget-object v3, v0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    const/16 v4, 0x11

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 263
    iget-object v3, v0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    const v6, 0x3d75c28f    # 0.06f

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 264
    iget-object v3, v0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 265
    iget-object v3, v0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    const/16 v6, 0xa

    const/4 v9, 0x2

    invoke-virtual {v3, v6, v4, v7, v9}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 266
    iget-object v3, v0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    new-instance v6, Lru/stalker/cop/ShopHome$FrameBg;

    sget-object v9, Lru/stalker/cop/ShopHome;->BUY:Lru/stalker/cop/ShopHome$Frame;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v6, v1, v9, v11}, Lru/stalker/cop/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/cop/ShopHome$Frame;F)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 267
    sget-object v3, Lru/stalker/cop/ShopHome;->BUY:Lru/stalker/cop/ShopHome$Frame;

    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v3, v1, v6, v7}, Lru/stalker/cop/ShopHome$Frame;->inset(Landroid/content/Context;FI)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v6, 0x40400000    # 3.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    add-int/2addr v3, v6

    .line 268
    iget-object v6, v0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    invoke-virtual {v6, v3, v8, v3, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 269
    iget-object v3, v0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    new-instance v6, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda1;

    invoke-direct {v6, v0, v10}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/InvOverlay;Z)V

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 273
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42300000    # 44.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    invoke-direct {v3, v13, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-eqz v10, :cond_5

    const/high16 v11, 0x41000000    # 8.0f

    goto :goto_4

    :cond_5
    const/4 v11, 0x0

    .line 274
    :goto_4
    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 275
    iget-object v6, v0, Lru/stalker/cop/InvOverlay;->dealBtn:Landroid/widget/TextView;

    invoke-virtual {v5, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 276
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v3, v13, v6, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v5, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 277
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3e570a3d    # 0.21f

    invoke-direct {v3, v8, v13, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v4, 0x40c00000    # 6.0f

    .line 278
    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 279
    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 280
    invoke-virtual {v14, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 283
    invoke-direct {v0, v1}, Lru/stalker/cop/InvOverlay;->panel(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v9

    .line 284
    new-instance v2, Lru/stalker/cop/InvOverlay$Portrait;

    invoke-direct {v2, v0, v1}, Lru/stalker/cop/InvOverlay$Portrait;-><init>(Lru/stalker/cop/InvOverlay;Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/cop/InvOverlay;->rightPortrait:Lru/stalker/cop/InvOverlay$Portrait;

    const v2, -0xd1528

    const/high16 v3, 0x41700000    # 15.0f

    .line 285
    invoke-direct {v0, v1, v3, v2, v12}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/cop/InvOverlay;->rightName:Landroid/widget/TextView;

    move-object/from16 v2, v21

    const v3, -0x4f5768

    const/high16 v4, 0x41300000    # 11.0f

    .line 286
    invoke-direct {v0, v1, v4, v3, v2}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 287
    const-string v2, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-virtual {v4, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v2, -0x174dc6

    const/high16 v3, 0x41500000    # 13.0f

    .line 288
    invoke-direct {v0, v1, v3, v2, v12}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/cop/InvOverlay;->rightMoney:Landroid/widget/TextView;

    .line 289
    iget-object v2, v0, Lru/stalker/cop/InvOverlay;->rightPortrait:Lru/stalker/cop/InvOverlay$Portrait;

    iget-object v3, v0, Lru/stalker/cop/InvOverlay;->rightName:Landroid/widget/TextView;

    const-string v5, "\u041c\u043e\u0438 \u0434\u0435\u043d\u044c\u0433\u0438:"

    const v10, 0x3eca3d71    # 0.395f

    const/4 v11, 0x5

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/InvOverlay;->personCard(Landroid/content/Context;Lru/stalker/cop/InvOverlay$Portrait;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 290
    new-instance v2, Lru/stalker/cop/InvOverlay$Shelf;

    invoke-direct {v2, v0, v1, v11, v8}, Lru/stalker/cop/InvOverlay$Shelf;-><init>(Lru/stalker/cop/InvOverlay;Landroid/content/Context;IZ)V

    iput-object v2, v0, Lru/stalker/cop/InvOverlay;->rightShelf:Lru/stalker/cop/InvOverlay$Shelf;

    .line 291
    invoke-direct {v0, v1, v8}, Lru/stalker/cop/InvOverlay;->tabs(Landroid/content/Context;Z)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 292
    iget-object v2, v0, Lru/stalker/cop/InvOverlay;->rightShelf:Lru/stalker/cop/InvOverlay$Shelf;

    invoke-direct {v0, v1, v2}, Lru/stalker/cop/InvOverlay;->scroll(Landroid/content/Context;Landroid/view/View;)Landroid/widget/ScrollView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v13, v8, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 293
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v13, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v14, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 295
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    .line 296
    invoke-virtual {v2, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 297
    iget-object v1, v0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    const/high16 v2, -0x50000000

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 298
    iget-object v1, v0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v7}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 299
    iget-object v1, v0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    new-instance v2, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda2;

    invoke-direct {v2, v0}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/InvOverlay;)V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 300
    iget-object v1, v0, Lru/stalker/cop/InvOverlay;->content:Landroid/widget/FrameLayout;

    iget-object v2, v0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static category(Lru/stalker/cop/InvOverlay$Item;)Ljava/lang/String;
    .locals 3

    .line 1244
    iget-object v0, p0, Lru/stalker/cop/InvOverlay$Item;->section:Ljava/lang/String;

    .line 1245
    const-string v1, "ammo_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string p0, "ammo"

    return-object p0

    .line 1246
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

    .line 1247
    :cond_3
    const-string v1, "af_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p0, "art"

    return-object p0

    .line 1248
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

    .line 1249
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

    .line 1250
    invoke-virtual {p0, v0}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

    move-result p0

    if-eqz p0, :cond_7

    const-string p0, "food"

    return-object p0

    .line 1251
    :cond_7
    const-string p0, "misc"

    return-object p0

    .line 1249
    :cond_8
    :goto_0
    const-string p0, "med"

    return-object p0

    .line 1248
    :cond_9
    :goto_1
    const-string p0, "gear"

    return-object p0
.end method

.method private dealRow(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 9

    .line 1116
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1117
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1118
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40a00000    # 5.0f

    .line 1119
    invoke-direct {p0, v2}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    invoke-virtual {v0, v1, v3, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1120
    sget-object v3, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v4, 0x41300000    # 11.0f

    const v5, -0x4f5768

    invoke-direct {p0, p1, v4, v5, v3}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    .line 1121
    invoke-virtual {v5, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p3, 0x1

    .line 1122
    invoke-virtual {v5, p3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1123
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v1, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v5, -0x174dc6

    .line 1124
    invoke-direct {p0, p1, v4, v5, v3}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 1125
    invoke-virtual {v4, p4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1126
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1127
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p4, 0x41700000    # 15.0f

    .line 1128
    invoke-direct {p0, p1, p4, v5, v3}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1129
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1130
    const-string p3, "0 RU"

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1131
    invoke-direct {p0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p3

    invoke-direct {p0, v2}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p4

    invoke-virtual {p1, v1, p3, v1, p4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1132
    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p1
.end method

.method private dp(F)I
    .locals 1

    .line 1401
    iget v0, p0, Lru/stalker/cop/InvOverlay;->d:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private drawCond(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V
    .locals 10

    .line 1229
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x41600000    # 14.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v1

    int-to-float v1, v1

    sub-float v6, v0, v1

    const/high16 v0, 0x66000000

    .line 1230
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1231
    iget v0, p2, Landroid/graphics/RectF;->left:F

    const/high16 v7, 0x40e00000    # 7.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    iget v0, p2, Landroid/graphics/RectF;->bottom:F

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v0, v2

    iget v0, p2, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v7}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v0, v3

    add-float v3, v0, v6

    iget v0, p2, Landroid/graphics/RectF;->bottom:F

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {p0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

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

    .line 1232
    :goto_0
    invoke-virtual {p4, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 1233
    iget v0, p2, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v7}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v1

    int-to-float v1, v1

    add-float/2addr v1, v0

    iget v0, p2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v0, v2

    iget v0, p2, Landroid/graphics/RectF;->left:F

    invoke-direct {p0, v7}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v0, v3

    int-to-float p3, p3

    mul-float/2addr v6, p3

    const/high16 p3, 0x42c80000    # 100.0f

    div-float/2addr v6, p3

    add-float v3, v0, v6

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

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

    .line 1223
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

    .line 1224
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    .line 1225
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
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->head:[Ljava/lang/String;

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

    .line 438
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/16 v1, 0x8

    .line 439
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 440
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    return-void
.end method

.method static synthetic lambda$press$17(Landroid/view/View;)V
    .locals 2

    .line 1219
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

.method static synthetic lambda$static$3(Lru/stalker/cop/InvOverlay$Tile;Lru/stalker/cop/InvOverlay$Tile;)I
    .locals 3

    .line 354
    iget-object v0, p0, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    invoke-static {v0}, Lru/stalker/cop/InvOverlay;->category(Lru/stalker/cop/InvOverlay$Item;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "wpn ammo gear med food art misc"

    invoke-virtual {v1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    iget-object v2, p1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    invoke-static {v2}, Lru/stalker/cop/InvOverlay;->category(Lru/stalker/cop/InvOverlay$Item;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Integer;->compare(II)I

    move-result v0

    if-eqz v0, :cond_0

    return v0

    .line 356
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    iget-object v0, v0, Lru/stalker/cop/InvOverlay$Item;->name:Ljava/lang/String;

    iget-object v1, p1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    iget-object v1, v1, Lru/stalker/cop/InvOverlay$Item;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_1

    return v0

    .line 358
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    iget-object v0, v0, Lru/stalker/cop/InvOverlay$Item;->section:Ljava/lang/String;

    iget-object v1, p1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    iget-object v1, v1, Lru/stalker/cop/InvOverlay$Item;->section:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    return v0

    .line 359
    :cond_2
    iget-object p0, p0, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    iget p0, p0, Lru/stalker/cop/InvOverlay$Item;->id:I

    iget-object p1, p1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    iget p1, p1, Lru/stalker/cop/InvOverlay$Item;->id:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$stepper$13([ILandroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    const/4 p2, 0x0

    .line 1145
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

    .line 1146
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

    .line 1147
    aput p1, p0, p3

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p2, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private matches(Lru/stalker/cop/InvOverlay$Item;Ljava/lang/String;)Z
    .locals 2

    .line 1237
    const-string v0, "all"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    return v1

    .line 1238
    :cond_0
    invoke-static {p1}, Lru/stalker/cop/InvOverlay;->category(Lru/stalker/cop/InvOverlay$Item;)Ljava/lang/String;

    move-result-object p1

    .line 1239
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

    .line 1240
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
            "Lru/stalker/cop/InvOverlay$Item;",
            ">;)",
            "Ljava/util/List<",
            "Lru/stalker/cop/InvOverlay$Tile;",
            ">;"
        }
    .end annotation

    .line 337
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 338
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/InvOverlay$Item;

    .line 339
    iget-object v2, v1, Lru/stalker/cop/InvOverlay$Item;->section:Ljava/lang/String;

    iget v3, v1, Lru/stalker/cop/InvOverlay$Item;->cond:I

    if-ltz v3, :cond_0

    iget v3, v1, Lru/stalker/cop/InvOverlay$Item;->count:I

    const/4 v4, 0x1

    if-ne v3, v4, :cond_0

    iget v3, v1, Lru/stalker/cop/InvOverlay$Item;->id:I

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

    .line 340
    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/InvOverlay$Tile;

    if-nez v3, :cond_1

    .line 341
    new-instance v3, Lru/stalker/cop/InvOverlay$Tile;

    invoke-direct {v3}, Lru/stalker/cop/InvOverlay$Tile;-><init>()V

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 342
    :cond_1
    invoke-virtual {v1}, Lru/stalker/cop/InvOverlay$Item;->inDeal()Z

    move-result v2

    if-eqz v2, :cond_2

    iget v2, v3, Lru/stalker/cop/InvOverlay$Tile;->deal:I

    iget v4, v1, Lru/stalker/cop/InvOverlay$Item;->count:I

    add-int/2addr v2, v4

    iput v2, v3, Lru/stalker/cop/InvOverlay$Tile;->deal:I

    iput-object v1, v3, Lru/stalker/cop/InvOverlay$Tile;->dealItem:Lru/stalker/cop/InvOverlay$Item;

    goto :goto_0

    :cond_2
    iget v2, v3, Lru/stalker/cop/InvOverlay$Tile;->free:I

    iget v4, v1, Lru/stalker/cop/InvOverlay$Item;->count:I

    add-int/2addr v2, v4

    iput v2, v3, Lru/stalker/cop/InvOverlay$Tile;->free:I

    iput-object v1, v3, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    goto :goto_0

    .line 344
    :cond_3
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 345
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

    check-cast v1, Lru/stalker/cop/InvOverlay$Tile;

    iget-object v2, v1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    if-nez v2, :cond_4

    iget-object v2, v1, Lru/stalker/cop/InvOverlay$Tile;->dealItem:Lru/stalker/cop/InvOverlay$Item;

    iput-object v2, v1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    :cond_4
    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 346
    :cond_5
    sget-object v0, Lru/stalker/cop/InvOverlay;->TILE_ORDER:Ljava/util/Comparator;

    invoke-interface {p1, v0}, Ljava/util/List;->sort(Ljava/util/Comparator;)V

    return-object p1
.end method

.method private panel(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 5

    .line 1200
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1201
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41100000    # 9.0f

    .line 1202
    invoke-direct {p0, v1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, v1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v1

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1203
    new-instance v1, Lru/stalker/cop/InvOverlay$SolidFrame;

    const/high16 v2, 0x41200000    # 10.0f

    const v3, -0x19edeff0

    invoke-direct {v1, p1, v2, v3}, Lru/stalker/cop/InvOverlay$SolidFrame;-><init>(Landroid/content/Context;FI)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private static parseFloat(Ljava/lang/String;)F
    .locals 0

    .line 1375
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

    .line 1374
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

.method private personCard(Landroid/content/Context;Lru/stalker/cop/InvOverlay$Portrait;Landroid/widget/TextView;Landroid/widget/TextView;Ljava/lang/String;Landroid/widget/TextView;)Landroid/view/View;
    .locals 7

    .line 1049
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1050
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x40a00000    # 5.0f

    .line 1051
    invoke-direct {p0, v2}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v1, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1052
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42800000    # 64.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    const/high16 v4, 0x42380000    # 46.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1053
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 1054
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 1055
    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    invoke-virtual {p2, v3, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1056
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1057
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p3, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1058
    invoke-virtual {p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1059
    invoke-virtual {p2, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p3, 0x3f800000    # 1.0f

    const/4 p4, -0x2

    if-eqz p5, :cond_0

    .line 1061
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1062
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 1063
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x40400000    # 3.0f

    .line 1064
    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-virtual {v3, v1, v4, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v4, -0x4f5768

    .line 1065
    sget-object v5, Lru/stalker/cop/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {p0, p1, v6, v4, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1066
    invoke-virtual {p1, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1067
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1068
    new-instance p5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p5, v1, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, p1, p5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1069
    invoke-virtual {v3, p6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1070
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1072
    :cond_0
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v1, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private press(Landroid/view/View;)V
    .locals 3

    .line 1219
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

    new-instance v1, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda14;

    invoke-direct {v1, p1}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda14;-><init>(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private pressable(II)Landroid/graphics/drawable/StateListDrawable;
    .locals 7

    .line 1395
    new-instance v0, Landroid/graphics/drawable/StateListDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/StateListDrawable;-><init>()V

    const v1, 0x10100a7

    .line 1396
    filled-new-array {v1}, [I

    move-result-object v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    const v5, -0xfa5bce8

    const v6, -0x174dc6

    invoke-direct {p0, v5, v6, v2, v4}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x0

    .line 1397
    new-array v1, v1, [I

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v2

    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, p1, p2, v2, v3}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/graphics/drawable/StateListDrawable;->addState([ILandroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private refreshViews()V
    .locals 2

    .line 168
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->leftShelf:Lru/stalker/cop/InvOverlay$Shelf;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay$Shelf;->invalidate()V

    .line 169
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->rightShelf:Lru/stalker/cop/InvOverlay$Shelf;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay$Shelf;->invalidate()V

    .line 170
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->bag:Lru/stalker/cop/InvOverlay$Shelf;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay$Shelf;->invalidate()V

    .line 171
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->doll:Lru/stalker/cop/InvOverlay$Doll;

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay$Doll;->invalidate()V

    .line 172
    :cond_3
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->dIcon:Lru/stalker/cop/InvOverlay$BigIcon;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay$BigIcon;->invalidate()V

    .line 173
    :cond_4
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getChildCount()I

    move-result v0

    if-lez v0, :cond_5

    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    :cond_5
    return-void
.end method

.method private round(IIII)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 1387
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1388
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p4

    .line 1389
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-lez p3, :cond_0

    .line 1390
    invoke-virtual {v0, p3, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private static rub(I)Ljava/lang/String;
    .locals 2

    .line 1373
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

    .line 1208
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x2

    .line 1209
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setOverScrollMode(I)V

    const/4 p1, 0x0

    .line 1210
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 p1, 0x1

    .line 1211
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 1212
    invoke-direct {p0, v1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 1213
    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1214
    invoke-virtual {v0, p2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private select(Lru/stalker/cop/InvOverlay$Item;)V
    .locals 1

    if-nez p1, :cond_0

    const/4 v0, -0x1

    goto :goto_0

    .line 624
    :cond_0
    iget v0, p1, Lru/stalker/cop/InvOverlay$Item;->id:I

    :goto_0
    iput v0, p0, Lru/stalker/cop/InvOverlay;->selectedId:I

    .line 625
    invoke-direct {p0, p1}, Lru/stalker/cop/InvOverlay;->showSelected(Lru/stalker/cop/InvOverlay$Item;)V

    .line 626
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->bag:Lru/stalker/cop/InvOverlay$Shelf;

    invoke-virtual {p1}, Lru/stalker/cop/InvOverlay$Shelf;->invalidate()V

    .line 627
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->doll:Lru/stalker/cop/InvOverlay$Doll;

    invoke-virtual {p1}, Lru/stalker/cop/InvOverlay$Doll;->invalidate()V

    return-void
.end method

.method private setBtn(Landroid/widget/TextView;Ljava/lang/String;II)V
    .locals 1

    if-nez p3, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 686
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 687
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 688
    new-instance p2, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda4;

    invoke-direct {p2, p0, p3, p4}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda4;-><init>(Lru/stalker/cop/InvOverlay;II)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private setShown(Z)V
    .locals 3

    .line 195
    iget-boolean v0, p0, Lru/stalker/cop/InvOverlay;->shown:Z

    if-ne p1, v0, :cond_0

    goto :goto_1

    .line 196
    :cond_0
    iput-boolean p1, p0, Lru/stalker/cop/InvOverlay;->shown:Z

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 198
    invoke-virtual {p0, v0}, Lru/stalker/cop/InvOverlay;->setVisibility(I)V

    const/4 v0, 0x0

    .line 199
    invoke-virtual {p0, v0}, Lru/stalker/cop/InvOverlay;->setAlpha(F)V

    .line 200
    invoke-virtual {p0}, Lru/stalker/cop/InvOverlay;->animate()Landroid/view/ViewPropertyAnimator;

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

    .line 202
    invoke-virtual {p0, v0}, Lru/stalker/cop/InvOverlay;->setVisibility(I)V

    .line 203
    invoke-virtual {p0}, Lru/stalker/cop/InvOverlay;->removeAllViews()V

    const/4 v0, 0x0

    .line 204
    iput-object v0, p0, Lru/stalker/cop/InvOverlay;->content:Landroid/widget/FrameLayout;

    const/4 v0, -0x1

    .line 205
    iput v0, p0, Lru/stalker/cop/InvOverlay;->mode:I

    .line 207
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->listener:Lru/stalker/cop/InvOverlay$Listener;

    if-eqz v0, :cond_2

    invoke-interface {v0, p1}, Lru/stalker/cop/InvOverlay$Listener;->onInvVisible(Z)V

    :cond_2
    :goto_1
    return-void
.end method

.method private showDetail(Lru/stalker/cop/InvOverlay$Tile;Z)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move/from16 v1, p2

    .line 382
    iget-object v2, v6, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    .line 383
    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    .line 384
    iget-object v4, v0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 385
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 386
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v4, 0x41600000    # 14.0f

    .line 387
    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    const/high16 v9, 0x41400000    # 12.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v11

    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v12

    invoke-virtual {v7, v5, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 388
    new-instance v5, Lru/stalker/cop/InvOverlay$SolidFrame;

    const v10, -0x8eff1f5

    const/high16 v11, 0x41800000    # 16.0f

    invoke-direct {v5, v3, v11, v10}, Lru/stalker/cop/InvOverlay$SolidFrame;-><init>(Landroid/content/Context;FI)V

    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v5, 0x1

    .line 389
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 390
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 391
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 392
    new-instance v12, Lru/stalker/cop/InvOverlay$BigIcon;

    iget-object v13, v2, Lru/stalker/cop/InvOverlay$Item;->icon:Ljava/lang/String;

    invoke-direct {v12, v0, v3, v13}, Lru/stalker/cop/InvOverlay$BigIcon;-><init>(Lru/stalker/cop/InvOverlay;Landroid/content/Context;Ljava/lang/String;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x43020000    # 130.0f

    invoke-direct {v0, v14}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v15

    const/high16 v9, 0x42c80000    # 100.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v9

    invoke-direct {v13, v15, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 393
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 394
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 395
    invoke-direct {v0, v12}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v12

    invoke-virtual {v9, v8, v12, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 396
    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v13, v2, Lru/stalker/cop/InvOverlay$Item;->weight:F

    invoke-static {v13}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v13

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v13

    const-string v15, "%.2f \u043a\u0433"

    invoke-static {v12, v15, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "\u0412\u0435\u0441"

    invoke-direct {v0, v3, v13, v12}, Lru/stalker/cop/InvOverlay;->stat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 397
    iget v12, v2, Lru/stalker/cop/InvOverlay$Item;->cond:I

    if-ltz v12, :cond_0

    iget v12, v2, Lru/stalker/cop/InvOverlay$Item;->cond:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, " %"

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    const-string v13, "\u0421\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435"

    invoke-direct {v0, v3, v13, v12}, Lru/stalker/cop/InvOverlay;->stat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 398
    :cond_0
    iget v12, v6, Lru/stalker/cop/InvOverlay$Tile;->free:I

    iget v13, v6, Lru/stalker/cop/InvOverlay$Tile;->deal:I

    add-int/2addr v12, v13

    if-le v12, v5, :cond_1

    iget v12, v6, Lru/stalker/cop/InvOverlay$Tile;->free:I

    iget v13, v6, Lru/stalker/cop/InvOverlay$Tile;->deal:I

    add-int/2addr v12, v13

    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    const-string v13, "\u041a\u043e\u043b\u0438\u0447\u0435\u0441\u0442\u0432\u043e"

    invoke-direct {v0, v3, v13, v12}, Lru/stalker/cop/InvOverlay;->stat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 399
    :cond_1
    iget v12, v0, Lru/stalker/cop/InvOverlay;->mode:I

    const/4 v13, 0x2

    if-ne v12, v13, :cond_3

    iget v12, v2, Lru/stalker/cop/InvOverlay$Item;->price:I

    if-lez v12, :cond_3

    if-eqz v1, :cond_2

    const-string v12, "\u0426\u0435\u043d\u0430"

    goto :goto_0

    :cond_2
    const-string v12, "\u041f\u0440\u043e\u0434\u0430\u0436\u0430"

    :goto_0
    iget v15, v2, Lru/stalker/cop/InvOverlay$Item;->price:I

    invoke-static {v15}, Lru/stalker/cop/InvOverlay;->rub(I)Ljava/lang/String;

    move-result-object v15

    invoke-direct {v0, v3, v12, v15}, Lru/stalker/cop/InvOverlay;->stat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v12

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 400
    :cond_3
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v14}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v14

    const/4 v15, -0x2

    invoke-direct {v12, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 401
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 402
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 403
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 404
    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-virtual {v9, v4, v8, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v4, -0x174dc6

    .line 405
    sget-object v10, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {v0, v3, v11, v4, v10}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 406
    iget-object v10, v2, Lru/stalker/cop/InvOverlay$Item;->name:Ljava/lang/String;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 407
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v4, -0xd1528

    .line 408
    sget-object v10, Lru/stalker/cop/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v3, v11, v4, v10}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 409
    iget-object v10, v2, Lru/stalker/cop/InvOverlay$Item;->desc:Ljava/lang/String;

    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v10, 0x40000000    # 2.0f

    .line 410
    invoke-direct {v0, v10}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    int-to-float v10, v10

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-virtual {v4, v10, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 411
    new-instance v10, Landroid/widget/ScrollView;

    invoke-direct {v10, v3}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 412
    invoke-virtual {v10, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 413
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v4, v12, v8, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v14, 0x41000000    # 8.0f

    .line 414
    invoke-direct {v0, v14}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v15

    iput v15, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 415
    invoke-virtual {v9, v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 416
    filled-new-array {v5}, [I

    move-result-object v4

    .line 417
    iget v10, v6, Lru/stalker/cop/InvOverlay$Tile;->free:I

    if-le v10, v5, :cond_4

    .line 418
    invoke-direct {v0, v3, v4, v10}, Lru/stalker/cop/InvOverlay;->stepper(Landroid/content/Context;[II)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 419
    :cond_4
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 420
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 421
    invoke-direct {v0, v14}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v5, v8, v10, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 422
    iget v10, v0, Lru/stalker/cop/InvOverlay;->mode:I

    if-ne v10, v13, :cond_8

    .line 423
    iget v10, v6, Lru/stalker/cop/InvOverlay$Tile;->free:I

    if-lez v10, :cond_7

    if-nez v1, :cond_5

    const/16 v10, 0x71

    invoke-virtual {v2, v10}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

    move-result v10

    if-nez v10, :cond_7

    :cond_5
    if-eqz v1, :cond_6

    .line 424
    const-string v10, "\u041a\u0423\u041f\u0418\u0422\u042c"

    goto :goto_1

    :cond_6
    const-string v10, "\u041f\u0420\u041e\u0414\u0410\u0422\u042c"

    :goto_1
    move-object v13, v5

    new-instance v5, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda11;

    invoke-direct {v5, v0, v1, v2, v4}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda11;-><init>(Lru/stalker/cop/InvOverlay;ZLru/stalker/cop/InvOverlay$Item;[I)V

    const/4 v4, 0x1

    move-object v1, v3

    move-object v3, v10

    move-object v2, v13

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/InvOverlay;->addAct(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V

    goto :goto_2

    :cond_7
    move-object v1, v3

    move-object v2, v5

    .line 425
    :goto_2
    iget v3, v6, Lru/stalker/cop/InvOverlay$Tile;->deal:I

    if-lez v3, :cond_a

    iget-object v3, v6, Lru/stalker/cop/InvOverlay$Tile;->dealItem:Lru/stalker/cop/InvOverlay$Item;

    if-eqz v3, :cond_a

    new-instance v5, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda12;

    invoke-direct {v5, v0, v6}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cop/InvOverlay;Lru/stalker/cop/InvOverlay$Tile;)V

    const-string v3, "\u0423\u0411\u0420\u0410\u0422\u042c \u0418\u0417 \u0421\u0414\u0415\u041b\u041a\u0418"

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/InvOverlay;->addAct(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V

    goto :goto_4

    :cond_8
    move-object v13, v5

    if-eqz v1, :cond_9

    .line 427
    const-string v5, "\u0412\u0417\u042f\u0422\u042c"

    goto :goto_3

    :cond_9
    const-string v5, "\u041f\u041e\u041b\u041e\u0416\u0418\u0422\u042c"

    :goto_3
    new-instance v6, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda13;

    invoke-direct {v6, v0, v1, v2, v4}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda13;-><init>(Lru/stalker/cop/InvOverlay;ZLru/stalker/cop/InvOverlay$Item;[I)V

    const/4 v4, 0x1

    move-object v1, v3

    move-object v3, v5

    move-object v5, v6

    move-object v2, v13

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/InvOverlay;->addAct(Landroid/content/Context;Landroid/widget/LinearLayout;Ljava/lang/String;ZLjava/lang/Runnable;)V

    .line 429
    :cond_a
    :goto_4
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 430
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v8, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 431
    iget-object v1, v0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay;->getWidth()I

    move-result v3

    const/high16 v4, 0x42700000    # 60.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    sub-int/2addr v3, v4

    const/high16 v4, 0x44160000    # 600.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay;->getHeight()I

    move-result v4

    const/high16 v5, 0x42480000    # 50.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    sub-int/2addr v4, v5

    const/high16 v5, 0x43870000    # 270.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    const/16 v5, 0x11

    invoke-direct {v2, v3, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v1, v7, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 432
    iget-object v1, v0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v8}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 433
    iget-object v1, v0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 434
    iget-object v1, v0, Lru/stalker/cop/InvOverlay;->detail:Landroid/widget/FrameLayout;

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

.method private showSelected(Lru/stalker/cop/InvOverlay$Item;)V
    .locals 13

    const/4 v0, 0x4

    const/16 v1, 0x8

    .line 631
    const-string v2, ""

    if-nez p1, :cond_0

    .line 632
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->dName:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 633
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->dStat1:Landroid/widget/TextView;

    const-string v3, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043f\u0440\u0435\u0434\u043c\u0435\u0442"

    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 634
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->dDesc:Landroid/widget/TextView;

    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 635
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->dIcon:Lru/stalker/cop/InvOverlay$BigIcon;

    invoke-virtual {p1, v2}, Lru/stalker/cop/InvOverlay$BigIcon;->setSpec(Ljava/lang/String;)V

    .line 636
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->dBtn1:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 637
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->dBtn2:Landroid/widget/TextView;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 638
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 639
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->dCondRow:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 642
    :cond_0
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->dName:Landroid/widget/TextView;

    iget-object v4, p1, Lru/stalker/cop/InvOverlay$Item;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 643
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->dStat1:Landroid/widget/TextView;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    iget v5, p1, Lru/stalker/cop/InvOverlay$Item;->weight:F

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v5

    filled-new-array {v5}, [Ljava/lang/Object;

    move-result-object v5

    const-string v6, "%.2f \u043a\u0433"

    invoke-static {v4, v6, v5}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    iget v5, p1, Lru/stalker/cop/InvOverlay$Item;->count:I

    const-string v6, "  \u00b7  "

    const/4 v7, 0x1

    if-le v5, v7, :cond_1

    iget v5, p1, Lru/stalker/cop/InvOverlay$Item;->count:I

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
    iget-object v8, p1, Lru/stalker/cop/InvOverlay$Item;->list:Ljava/lang/String;

    invoke-static {v8}, Lru/stalker/cop/InvOverlay;->slotName(Ljava/lang/String;)Ljava/lang/String;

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

    .line 644
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->dDesc:Landroid/widget/TextView;

    iget-object v4, p1, Lru/stalker/cop/InvOverlay$Item;->desc:Ljava/lang/String;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 645
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->dIcon:Lru/stalker/cop/InvOverlay$BigIcon;

    iget-object v4, p1, Lru/stalker/cop/InvOverlay$Item;->icon:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lru/stalker/cop/InvOverlay$BigIcon;->setSpec(Ljava/lang/String;)V

    .line 646
    iget v3, p1, Lru/stalker/cop/InvOverlay$Item;->cond:I

    const/4 v4, 0x0

    if-ltz v3, :cond_2

    move v3, v7

    goto :goto_1

    :cond_2
    move v3, v4

    .line 647
    :goto_1
    iget-object v5, p0, Lru/stalker/cop/InvOverlay;->dCondRow:Landroid/view/View;

    if-eqz v3, :cond_3

    move v6, v4

    goto :goto_2

    :cond_3
    move v6, v1

    :goto_2
    invoke-virtual {v5, v6}, Landroid/view/View;->setVisibility(I)V

    .line 648
    iget-object v5, p0, Lru/stalker/cop/InvOverlay;->dCondPct:Landroid/widget/TextView;

    if-eqz v3, :cond_4

    iget v6, p1, Lru/stalker/cop/InvOverlay$Item;->cond:I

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

    .line 650
    iget-object v3, p0, Lru/stalker/cop/InvOverlay;->dCondTrack:Landroid/view/View;

    new-instance v5, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda17;

    invoke-direct {v5, p0, p1}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda17;-><init>(Lru/stalker/cop/InvOverlay;Lru/stalker/cop/InvOverlay$Item;)V

    invoke-virtual {v3, v5}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 657
    :cond_5
    iget-object v3, p1, Lru/stalker/cop/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v5, "s"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_7

    iget-object v3, p1, Lru/stalker/cop/InvOverlay$Item;->list:Ljava/lang/String;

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

    .line 659
    invoke-virtual {p1, v5}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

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

    .line 660
    const-string v2, "\u0421\u041d\u042f\u0422\u042c"

    move v0, v9

    goto/16 :goto_9

    :cond_9
    const/16 v5, 0x73

    .line 661
    invoke-virtual {p1, v5}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

    move-result v5

    if-eqz v5, :cond_d

    .line 663
    invoke-static {p1}, Lru/stalker/cop/InvOverlay;->category(Lru/stalker/cop/InvOverlay$Item;)Ljava/lang/String;

    move-result-object v0

    .line 664
    const-string v2, "wpn"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "\u0412 \u0420\u0423\u041a\u0418"

    :goto_6
    move-object v2, v0

    goto :goto_8

    :cond_a
    iget-object v0, p1, Lru/stalker/cop/InvOverlay$Item;->section:Ljava/lang/String;

    const-string v2, "outfit"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, p1, Lru/stalker/cop/InvOverlay$Item;->section:Ljava/lang/String;

    const-string v2, "helm"

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_c

    iget-object v0, p1, Lru/stalker/cop/InvOverlay$Item;->section:Ljava/lang/String;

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

    .line 666
    invoke-virtual {p1, v5}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

    move-result v5

    if-eqz v5, :cond_e

    const-string v2, "\u041d\u0410 \u041f\u041e\u042f\u0421"

    goto :goto_9

    .line 667
    :cond_e
    invoke-virtual {p1, v6}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

    move-result v0

    if-eqz v0, :cond_f

    move-object v2, v10

    move v0, v11

    goto :goto_9

    :cond_f
    const/16 v0, 0x61

    .line 668
    invoke-virtual {p1, v0}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

    move-result v0

    if-eqz v0, :cond_10

    const/16 v0, 0xf

    const-string v2, "\u0423\u0421\u0422\u0410\u041d\u041e\u0412\u0418\u0422\u042c"

    goto :goto_9

    :cond_10
    move v0, v4

    :goto_9
    const/16 v5, 0x71

    .line 670
    invoke-virtual {p1, v5}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

    move-result v5

    if-eqz v5, :cond_11

    move v5, v4

    goto :goto_a

    :cond_11
    const/4 v5, 0x5

    .line 673
    :goto_a
    invoke-virtual {p1, v6}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

    move-result v6

    if-eqz v6, :cond_12

    if-eq v0, v11, :cond_12

    goto :goto_b

    :cond_12
    move v11, v4

    :goto_b
    if-eqz v3, :cond_13

    const/16 v3, 0x78

    .line 675
    invoke-virtual {p1, v3}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

    move-result v3

    if-eqz v3, :cond_13

    const/16 v5, 0x10

    const-string v3, "\u0421\u041d\u042f\u0422\u042c \u041e\u0411\u0412\u0415\u0421\u042b"

    goto :goto_c

    .line 676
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

    .line 677
    :goto_d
    iget-object v6, p0, Lru/stalker/cop/InvOverlay;->dBtn1:Landroid/widget/TextView;

    iget v7, p1, Lru/stalker/cop/InvOverlay$Item;->id:I

    invoke-direct {p0, v6, v2, v0, v7}, Lru/stalker/cop/InvOverlay;->setBtn(Landroid/widget/TextView;Ljava/lang/String;II)V

    .line 678
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->dBtn2:Landroid/widget/TextView;

    iget v2, p1, Lru/stalker/cop/InvOverlay$Item;->id:I

    invoke-direct {p0, v0, v3, v11, v2}, Lru/stalker/cop/InvOverlay;->setBtn(Landroid/widget/TextView;Ljava/lang/String;II)V

    .line 679
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    iget p1, p1, Lru/stalker/cop/InvOverlay$Item;->id:I

    invoke-direct {p0, v0, v10, v5, p1}, Lru/stalker/cop/InvOverlay;->setBtn(Landroid/widget/TextView;Ljava/lang/String;II)V

    if-nez v5, :cond_15

    .line 680
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_15
    if-eqz v5, :cond_16

    const/high16 p1, 0x41300000    # 11.0f

    goto :goto_e

    :cond_16
    const/high16 p1, 0x41500000    # 13.0f

    .line 682
    :goto_e
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->dBtn1:Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/cop/InvOverlay;->dBtnMid:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/cop/InvOverlay;->dBtn2:Landroid/widget/TextView;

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

    .line 1255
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

    .line 1264
    const-string p0, "\u0412 \u0440\u044e\u043a\u0437\u0430\u043a\u0435"

    return-object p0

    .line 1262
    :pswitch_0
    const-string p0, "\u0420\u044e\u043a\u0437\u0430\u043a"

    return-object p0

    .line 1261
    :pswitch_1
    const-string p0, "\u0414\u0435\u0442\u0435\u043a\u0442\u043e\u0440"

    return-object p0

    .line 1260
    :pswitch_2
    const-string p0, "\u041d\u0430\u0434\u0435\u0442 \u00b7 \u0448\u043b\u0435\u043c"

    return-object p0

    .line 1259
    :pswitch_3
    const-string p0, "\u041d\u0430\u0434\u0435\u0442 \u00b7 \u043a\u043e\u0441\u0442\u044e\u043c"

    return-object p0

    .line 1258
    :pswitch_4
    const-string p0, "\u0412 \u0440\u0443\u043a\u0430\u0445 \u00b7 \u043e\u0441\u043d\u043e\u0432\u043d\u043e\u0435 \u043e\u0440\u0443\u0436\u0438\u0435"

    return-object p0

    .line 1257
    :pswitch_5
    const-string p0, "\u041d\u0430 \u043f\u043e\u044f\u0441\u0435 \u00b7 \u043f\u0438\u0441\u0442\u043e\u043b\u0435\u0442"

    return-object p0

    .line 1256
    :pswitch_6
    const-string p0, "\u041d\u0430 \u043f\u043e\u044f\u0441\u0435 \u00b7 \u043d\u043e\u0436"

    return-object p0

    .line 1263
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

    .line 1158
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

    sget-object v2, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {p0, p1, v0, v1, v2}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1159
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 p2, 0x11

    .line 1160
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    const p2, -0x33ebeef4    # -3.8814768E7f

    const v0, -0x66174dc6

    .line 1161
    invoke-direct {p0, p2, v0}, Lru/stalker/cop/InvOverlay;->pressable(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private stat(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 5

    .line 1187
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1188
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v2, -0x4f5768

    .line 1189
    sget-object v3, Lru/stalker/cop/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {p0, p1, v4, v2, v3}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    .line 1190
    invoke-virtual {v2, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, -0xd1528

    .line 1191
    sget-object v3, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    invoke-direct {p0, p1, v4, p2, v3}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1192
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1193
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p2, v1, p3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1194
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x40400000    # 3.0f

    .line 1195
    invoke-direct {p0, p1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p2

    invoke-direct {p0, p1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p1

    invoke-virtual {v0, v1, p2, v1, p1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object v0
.end method

.method private stepper(Landroid/content/Context;[II)Landroid/view/View;
    .locals 7

    .line 1137
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1138
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1139
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 1140
    invoke-direct {p0, v2}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v2

    invoke-virtual {v0, v1, v2, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1141
    const-string v1, "\u2212"

    invoke-direct {p0, p1, v1}, Lru/stalker/cop/InvOverlay;->small(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    const-string v2, "+"

    invoke-direct {p0, p1, v2}, Lru/stalker/cop/InvOverlay;->small(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const-string v3, "\u0412\u0421\u0415"

    invoke-direct {p0, p1, v3}, Lru/stalker/cop/InvOverlay;->small(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    const v4, -0xd1528

    .line 1142
    sget-object v5, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v6, 0x41700000    # 15.0f

    invoke-direct {p0, p1, v6, v4, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    const/16 v4, 0x11

    .line 1143
    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1144
    const-string v4, "1"

    invoke-virtual {p1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1145
    new-instance v4, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda8;

    invoke-direct {v4, p2, p1}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda8;-><init>([ILandroid/widget/TextView;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1146
    new-instance v4, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda9;

    invoke-direct {v4, p2, p3, p1}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda9;-><init>([IILandroid/widget/TextView;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1147
    new-instance v4, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda10;

    invoke-direct {v4, p2, p3, p1}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda10;-><init>([IILandroid/widget/TextView;)V

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1148
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42200000    # 40.0f

    invoke-direct {p0, p3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    const/high16 v5, 0x42080000    # 34.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    invoke-direct {p2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1149
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42400000    # 48.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v1

    invoke-direct {p0, v5}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {p2, v1, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1150
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p2

    invoke-direct {p0, v5}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p3

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1151
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42600000    # 56.0f

    invoke-direct {p0, p2}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p2

    invoke-direct {p0, v5}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p3

    invoke-direct {p1, p2, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x41200000    # 10.0f

    .line 1152
    invoke-direct {p0, p2}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1153
    invoke-virtual {v0, v3, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private styleTabs(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    .line 1106
    :goto_0
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 1107
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 1108
    invoke-virtual {v2}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    const v4, -0xe5ebf6

    goto :goto_1

    :cond_0
    const v4, -0xd1528

    .line 1109
    :goto_1
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v4, 0x40800000    # 4.0f

    if-eqz v3, :cond_1

    const v3, -0x174dc6

    .line 1110
    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {p0, v3, v0, v0, v4}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    goto :goto_2

    :cond_1
    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v3

    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    const v5, -0x33e5e8ee    # -4.03938E7f

    const v6, 0x553a3428

    invoke-direct {p0, v5, v6, v3, v4}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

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

    .line 1077
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1078
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1079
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

    .line 1080
    aget-object v4, v2, v3

    const v5, -0xd1528

    .line 1081
    sget-object v6, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v7, 0x41200000    # 10.0f

    invoke-direct {p0, p1, v7, v5, v6}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x1

    .line 1082
    aget-object v7, v4, v6

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v7, 0x11

    .line 1083
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 1084
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1085
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1086
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    const/16 v7, 0xc

    const/4 v8, 0x2

    const/16 v9, 0x8

    .line 1087
    invoke-virtual {v5, v9, v7, v6, v8}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    .line 1088
    aget-object v7, v4, v1

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 1089
    new-instance v7, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda3;

    invoke-direct {v7, p0, p2, v4, v0}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/InvOverlay;Z[Ljava/lang/String;Landroid/widget/LinearLayout;)V

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1094
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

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

    .line 1095
    invoke-direct {p0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1096
    invoke-virtual {v0, v5, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    if-eqz p2, :cond_3

    .line 1098
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->leftFilter:Ljava/lang/String;

    goto :goto_2

    :cond_3
    iget-object p1, p0, Lru/stalker/cop/InvOverlay;->rightFilter:Ljava/lang/String;

    :goto_2
    invoke-direct {p0, v0, p1}, Lru/stalker/cop/InvOverlay;->styleTabs(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 1099
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x1

    const/4 v1, -0x2

    invoke-direct {p1, p2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x40800000    # 4.0f

    .line 1100
    invoke-direct {p0, p2}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1101
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private tapTile(Lru/stalker/cop/InvOverlay$Tile;Z)V
    .locals 3

    .line 368
    iget v0, p0, Lru/stalker/cop/InvOverlay;->mode:I

    const/4 v1, 0x4

    const/4 v2, 0x1

    if-ne v0, v1, :cond_1

    if-eqz p2, :cond_0

    const/16 p2, 0x8

    goto :goto_0

    :cond_0
    const/16 p2, 0x9

    .line 370
    :goto_0
    iget-object p1, p1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    iget p1, p1, Lru/stalker/cop/InvOverlay$Item;->id:I

    invoke-direct {p0, p2, p1, v2}, Lru/stalker/cop/InvOverlay;->act(III)V

    return-void

    .line 373
    :cond_1
    iget v0, p1, Lru/stalker/cop/InvOverlay$Tile;->free:I

    if-lez v0, :cond_4

    iget-object v0, p1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    if-eqz v0, :cond_4

    iget-object v0, p1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    invoke-virtual {v0}, Lru/stalker/cop/InvOverlay$Item;->inDeal()Z

    move-result v0

    if-nez v0, :cond_4

    if-nez p2, :cond_2

    .line 374
    iget-object v0, p1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    const/16 v1, 0x71

    invoke-virtual {v0, v1}, Lru/stalker/cop/InvOverlay$Item;->has(C)Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    if-eqz p2, :cond_3

    const/4 p2, 0x6

    goto :goto_1

    :cond_3
    const/4 p2, 0x7

    .line 375
    :goto_1
    iget-object p1, p1, Lru/stalker/cop/InvOverlay$Tile;->item:Lru/stalker/cop/InvOverlay$Item;

    iget p1, p1, Lru/stalker/cop/InvOverlay$Item;->id:I

    invoke-direct {p0, p2, p1, v2}, Lru/stalker/cop/InvOverlay;->act(III)V

    return-void

    .line 376
    :cond_4
    iget-object p2, p1, Lru/stalker/cop/InvOverlay$Tile;->dealItem:Lru/stalker/cop/InvOverlay$Item;

    if-eqz p2, :cond_5

    iget-object p1, p1, Lru/stalker/cop/InvOverlay$Tile;->dealItem:Lru/stalker/cop/InvOverlay$Item;

    iget p1, p1, Lru/stalker/cop/InvOverlay$Item;->id:I

    const/16 p2, 0xd

    invoke-direct {p0, p2, p1, v2}, Lru/stalker/cop/InvOverlay;->act(III)V

    :cond_5
    :goto_2
    return-void
.end method

.method private text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    .locals 1

    .line 1378
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x2

    .line 1379
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1380
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1381
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 1382
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private topBar(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 975
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 976
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 977
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 978
    sget-object v5, Lru/stalker/cop/InvOverlay;->COND:Landroid/graphics/Typeface;

    const/high16 v6, 0x41700000    # 15.0f

    const v7, -0xe5ebf6

    invoke-direct {v0, v1, v6, v7, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    .line 979
    const-string v7, "\u2622"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v7, 0x11

    .line 980
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v8, 0x41a00000    # 20.0f

    .line 981
    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v9

    const v10, -0x174dc6

    invoke-direct {v0, v10, v3, v3, v9}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 982
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x41e00000    # 28.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v12

    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v11

    invoke-direct {v9, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 983
    invoke-direct {v0, v1, v8, v10, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    move-object/from16 v8, p2

    .line 984
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v8, 0x3d23d70a    # 0.04f

    .line 985
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v8, 0x41000000    # 8.0f

    .line 986
    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v9

    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v12

    invoke-virtual {v6, v9, v3, v12, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 987
    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v12

    int-to-float v12, v12

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v14

    int-to-float v14, v14

    const/high16 v15, -0x34000000    # -3.3554432E7f

    const/4 v7, 0x0

    invoke-virtual {v6, v12, v7, v14, v15}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 988
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 989
    new-instance v6, Landroid/view/View;

    invoke-direct {v6, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v7, 0x663a3428

    .line 990
    invoke-virtual {v6, v7}, Landroid/view/View;->setBackgroundColor(I)V

    .line 991
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v12

    const/high16 v14, 0x41c00000    # 24.0f

    invoke-direct {v0, v14}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v14

    invoke-direct {v7, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 992
    sget-object v6, Lru/stalker/cop/InvOverlay;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v7, 0x41300000    # 11.0f

    const v12, -0x4f5768

    invoke-direct {v0, v1, v7, v12, v6}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, v0, Lru/stalker/cop/InvOverlay;->titleSub:Landroid/widget/TextView;

    .line 993
    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v14

    invoke-virtual {v6, v14, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 994
    iget-object v6, v0, Lru/stalker/cop/InvOverlay;->titleSub:Landroid/widget/TextView;

    const/4 v14, 0x1

    invoke-virtual {v6, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 995
    iget-object v6, v0, Lru/stalker/cop/InvOverlay;->titleSub:Landroid/widget/TextView;

    sget-object v15, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 996
    iget-object v6, v0, Lru/stalker/cop/InvOverlay;->titleSub:Landroid/widget/TextView;

    iget v15, v0, Lru/stalker/cop/InvOverlay;->mode:I

    if-ne v15, v14, :cond_0

    const-string v15, "\u0417\u043e\u043d\u0430 \u043d\u0435 \u043f\u0440\u043e\u0449\u0430\u0435\u0442 \u043e\u0448\u0438\u0431\u043e\u043a"

    goto :goto_0

    :cond_0
    const-string v15, ""

    :goto_0
    invoke-virtual {v6, v15}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 997
    iget-object v6, v0, Lru/stalker/cop/InvOverlay;->titleSub:Landroid/widget/TextView;

    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v15, v3, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 998
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 999
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1000
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1001
    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v15

    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v7

    invoke-virtual {v6, v15, v3, v7, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1002
    invoke-direct {v0, v13}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v7

    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v15

    const v8, -0x33ebeef4    # -3.8814768E7f

    const v13, 0x553a3428

    invoke-direct {v0, v8, v13, v7, v15}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1003
    new-instance v7, Lru/stalker/cop/InvOverlay$IconRes;

    const-string v15, "sh_coin"

    invoke-direct {v7, v0, v1, v15}, Lru/stalker/cop/InvOverlay$IconRes;-><init>(Lru/stalker/cop/InvOverlay;Landroid/content/Context;Ljava/lang/String;)V

    .line 1004
    new-instance v15, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x41900000    # 18.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v8

    invoke-direct {v15, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v7, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v7, 0x41600000    # 14.0f

    .line 1005
    invoke-direct {v0, v1, v7, v10, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, v0, Lru/stalker/cop/InvOverlay;->moneyTop:Landroid/widget/TextView;

    .line 1006
    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v8

    invoke-virtual {v7, v8, v3, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1007
    iget-object v7, v0, Lru/stalker/cop/InvOverlay;->moneyTop:Landroid/widget/TextView;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1008
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42000000    # 32.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-direct {v7, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1009
    iget v6, v0, Lru/stalker/cop/InvOverlay;->mode:I

    const v7, -0xd1528

    if-ne v6, v14, :cond_1

    .line 1010
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1011
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1012
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1013
    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v6, v4, v3, v10, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 1014
    invoke-direct {v0, v4}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v13

    const v10, 0x553a3428

    const v14, -0x33ebeef4    # -3.8814768E7f

    invoke-direct {v0, v14, v10, v4, v13}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41300000    # 11.0f

    .line 1015
    invoke-direct {v0, v1, v4, v7, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/cop/InvOverlay;->weightText:Landroid/widget/TextView;

    .line 1016
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1017
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v10, 0x40400000    # 3.0f

    .line 1018
    invoke-direct {v0, v10}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    const/high16 v13, 0x66000000

    invoke-direct {v0, v13, v3, v3, v10}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1019
    new-instance v10, Landroid/view/View;

    invoke-direct {v10, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lru/stalker/cop/InvOverlay;->weightBar:Landroid/view/View;

    .line 1020
    new-instance v13, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x40800000    # 4.0f

    invoke-direct {v0, v14}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v15

    invoke-direct {v13, v3, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v10, v13}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1021
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x42c00000    # 96.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v13

    invoke-direct {v0, v14}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v14

    invoke-direct {v10, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1022
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-direct {v4, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1023
    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    iput v10, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1024
    invoke-virtual {v2, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    const v4, -0x4f5768

    .line 1026
    invoke-direct {v0, v1, v11, v4, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 1027
    const-string v6, "\u041a\u041b\u0410\u0421\u0421\u0418\u041a\u0410"

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v6, 0x11

    .line 1028
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v10, 0x41000000    # 8.0f

    .line 1029
    invoke-direct {v0, v10}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v6

    invoke-direct {v0, v10}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-virtual {v4, v6, v3, v10, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const v6, -0x66ebeef4

    const v10, 0x553a3428

    .line 1030
    invoke-direct {v0, v6, v10}, Lru/stalker/cop/InvOverlay;->pressable(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1031
    new-instance v6, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda6;

    invoke-direct {v6, v0}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda6;-><init>(Lru/stalker/cop/InvOverlay;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1032
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    invoke-direct {v6, v12, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1033
    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v10

    iput v10, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1034
    invoke-virtual {v2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v4, 0x41400000    # 12.0f

    .line 1035
    invoke-direct {v0, v1, v4, v7, v5}, Lru/stalker/cop/InvOverlay;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 1036
    const-string v4, "\u2715  \u0417\u0410\u041a\u0420\u042b\u0422\u042c"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v6, 0x11

    .line 1037
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    const v4, 0x3d75c28f    # 0.06f

    .line 1038
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1039
    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v0, v11}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v5

    invoke-virtual {v1, v4, v3, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const v3, -0x66174dc6

    const v14, -0x33ebeef4    # -3.8814768E7f

    .line 1040
    invoke-direct {v0, v14, v3}, Lru/stalker/cop/InvOverlay;->pressable(II)Landroid/graphics/drawable/StateListDrawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1041
    new-instance v3, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda7;

    invoke-direct {v3, v0}, Lru/stalker/cop/InvOverlay$$ExternalSyntheticLambda7;-><init>(Lru/stalker/cop/InvOverlay;)V

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1042
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    invoke-direct {v3, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1043
    invoke-direct {v0, v9}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1044
    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method


# virtual methods
.method synthetic lambda$addAct$16$ru-stalker-cop-InvOverlay(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1172
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->hideDetail()V

    return-void
.end method

.method synthetic lambda$apply$0$ru-stalker-cop-InvOverlay(Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 1

    .line 158
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->icons:Ljava/util/Map;

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->refreshViews()V

    return-void
.end method

.method synthetic lambda$buildDoll$7$ru-stalker-cop-InvOverlay([Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 486
    aget-object p1, p1, p2

    iput-object p1, p0, Lru/stalker/cop/InvOverlay;->catFilter:Ljava/lang/String;

    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->bindDoll()V

    return-void
.end method

.method synthetic lambda$buildVitrines$1$ru-stalker-cop-InvOverlay(ZLandroid/view/View;)V
    .locals 1

    .line 270
    invoke-direct {p0, p2}, Lru/stalker/cop/InvOverlay;->press(Landroid/view/View;)V

    if-eqz p1, :cond_0

    const/16 p1, 0xe

    goto :goto_0

    :cond_0
    const/16 p1, 0xa

    :goto_0
    const/4 p2, 0x0

    const/4 v0, 0x1

    .line 271
    invoke-direct {p0, p1, p2, v0}, Lru/stalker/cop/InvOverlay;->act(III)V

    return-void
.end method

.method synthetic lambda$buildVitrines$2$ru-stalker-cop-InvOverlay(Landroid/view/View;)V
    .locals 0

    .line 299
    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->hideDetail()V

    return-void
.end method

.method synthetic lambda$setBtn$9$ru-stalker-cop-InvOverlay(IILandroid/view/View;)V
    .locals 0

    .line 688
    invoke-direct {p0, p3}, Lru/stalker/cop/InvOverlay;->press(Landroid/view/View;)V

    const/4 p3, 0x1

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/cop/InvOverlay;->act(III)V

    return-void
.end method

.method synthetic lambda$showDetail$4$ru-stalker-cop-InvOverlay(ZLru/stalker/cop/InvOverlay$Item;[I)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    const/4 p1, 0x6

    goto :goto_0

    :cond_0
    const/4 p1, 0x7

    .line 424
    :goto_0
    iget p2, p2, Lru/stalker/cop/InvOverlay$Item;->id:I

    const/4 v0, 0x0

    aget p3, p3, v0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/cop/InvOverlay;->act(III)V

    return-void
.end method

.method synthetic lambda$showDetail$5$ru-stalker-cop-InvOverlay(Lru/stalker/cop/InvOverlay$Tile;)V
    .locals 2

    .line 425
    iget-object v0, p1, Lru/stalker/cop/InvOverlay$Tile;->dealItem:Lru/stalker/cop/InvOverlay$Item;

    iget v0, v0, Lru/stalker/cop/InvOverlay$Item;->id:I

    iget p1, p1, Lru/stalker/cop/InvOverlay$Tile;->deal:I

    const/16 v1, 0xd

    invoke-direct {p0, v1, v0, p1}, Lru/stalker/cop/InvOverlay;->act(III)V

    return-void
.end method

.method synthetic lambda$showDetail$6$ru-stalker-cop-InvOverlay(ZLru/stalker/cop/InvOverlay$Item;[I)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    const/16 p1, 0x8

    goto :goto_0

    :cond_0
    const/16 p1, 0x9

    .line 427
    :goto_0
    iget p2, p2, Lru/stalker/cop/InvOverlay$Item;->id:I

    const/4 v0, 0x0

    aget p3, p3, v0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/cop/InvOverlay;->act(III)V

    return-void
.end method

.method synthetic lambda$showSelected$8$ru-stalker-cop-InvOverlay(Lru/stalker/cop/InvOverlay$Item;)V
    .locals 3

    .line 651
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->dCondBar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 652
    iget-object v1, p0, Lru/stalker/cop/InvOverlay;->dCondTrack:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    iget v2, p1, Lru/stalker/cop/InvOverlay$Item;->cond:I

    mul-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x64

    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 653
    iget-object v1, p0, Lru/stalker/cop/InvOverlay;->dCondBar:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 654
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->dCondBar:Landroid/view/View;

    iget v1, p1, Lru/stalker/cop/InvOverlay$Item;->cond:I

    const/16 v2, 0x3c

    if-le v1, v2, :cond_0

    const p1, -0x804db6

    goto :goto_0

    :cond_0
    iget p1, p1, Lru/stalker/cop/InvOverlay$Item;->cond:I

    const/16 v1, 0x1e

    if-le p1, v1, :cond_1

    const p1, -0x174dc6

    goto :goto_0

    :cond_1
    const p1, -0x26a8c1

    :goto_0
    const/high16 v1, 0x40400000    # 3.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/InvOverlay;->dp(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-direct {p0, p1, v2, v2, v1}, Lru/stalker/cop/InvOverlay;->round(IIII)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method synthetic lambda$tabs$12$ru-stalker-cop-InvOverlay(Z[Ljava/lang/String;Landroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p4, 0x0

    if-eqz p1, :cond_0

    .line 1090
    aget-object p1, p2, p4

    iput-object p1, p0, Lru/stalker/cop/InvOverlay;->leftFilter:Ljava/lang/String;

    goto :goto_0

    :cond_0
    aget-object p1, p2, p4

    iput-object p1, p0, Lru/stalker/cop/InvOverlay;->rightFilter:Ljava/lang/String;

    .line 1091
    :goto_0
    aget-object p1, p2, p4

    invoke-direct {p0, p3, p1}, Lru/stalker/cop/InvOverlay;->styleTabs(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 1092
    invoke-direct {p0}, Lru/stalker/cop/InvOverlay;->bindVitrines()V

    return-void
.end method

.method synthetic lambda$topBar$10$ru-stalker-cop-InvOverlay(Landroid/view/View;)V
    .locals 0

    .line 1031
    invoke-virtual {p0}, Lru/stalker/cop/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    instance-of p1, p1, Lru/stalker/cop/GameActivity;

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lru/stalker/cop/InvOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Lru/stalker/cop/GameActivity;

    invoke-virtual {p1}, Lru/stalker/cop/GameActivity;->classicWindows()V

    :cond_0
    return-void
.end method

.method synthetic lambda$topBar$11$ru-stalker-cop-InvOverlay(Landroid/view/View;)V
    .locals 2

    .line 0
    const/4 p1, 0x0

    const/4 v0, 0x1

    const/16 v1, 0xb

    .line 1041
    invoke-direct {p0, v1, p1, v0}, Lru/stalker/cop/InvOverlay;->act(III)V

    return-void
.end method

.method off()V
    .locals 1

    .line 112
    invoke-virtual {p0}, Lru/stalker/cop/InvOverlay;->stop()V

    const/4 v0, 0x0

    .line 113
    invoke-direct {p0, v0}, Lru/stalker/cop/InvOverlay;->setShown(Z)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 1364
    invoke-virtual {p0}, Lru/stalker/cop/InvOverlay;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Lru/stalker/cop/InvOverlay;->getHeight()I

    move-result v1

    .line 1365
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7}, Landroid/graphics/Paint;-><init>()V

    .line 1366
    iget v2, p0, Lru/stalker/cop/InvOverlay;->mode:I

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

    .line 1367
    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 1368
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
    iget-boolean v0, p0, Lru/stalker/cop/InvOverlay;->shown:Z

    return v0
.end method

.method start()V
    .locals 2

    .line 96
    iget-boolean v0, p0, Lru/stalker/cop/InvOverlay;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 97
    iput-boolean v0, p0, Lru/stalker/cop/InvOverlay;->running:Z

    .line 98
    :try_start_0
    invoke-static {v0}, Lru/stalker/cop/GameActivity;->nativeInvOverlay(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 99
    iget-object v0, p0, Lru/stalker/cop/InvOverlay;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/InvOverlay;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :catchall_0
    const/4 v0, 0x0

    .line 98
    iput-boolean v0, p0, Lru/stalker/cop/InvOverlay;->running:Z

    return-void
.end method

.method stop()V
    .locals 3

    const/4 v0, 0x0

    .line 103
    iput-boolean v0, p0, Lru/stalker/cop/InvOverlay;->running:Z

    .line 104
    iget-object v1, p0, Lru/stalker/cop/InvOverlay;->h:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/cop/InvOverlay;->poll:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 105
    :try_start_0
    invoke-static {v0}, Lru/stalker/cop/GameActivity;->nativeInvOverlay(Z)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method
