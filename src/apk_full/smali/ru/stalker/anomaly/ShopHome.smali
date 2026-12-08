.class final Lru/stalker/anomaly/ShopHome;
.super Ljava/lang/Object;
.source "ShopHome.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ShopHome$FrameBg;,
        Lru/stalker/anomaly/ShopHome$Frame;,
        Lru/stalker/anomaly/ShopHome$Offer;,
        Lru/stalker/anomaly/ShopHome$Host;,
        Lru/stalker/anomaly/ShopHome$Carousel;,
        Lru/stalker/anomaly/ShopHome$PromoBanner;,
        Lru/stalker/anomaly/ShopHome$Slide;,
        Lru/stalker/anomaly/ShopHome$Tile;,
        Lru/stalker/anomaly/ShopHome$MercStrip;,
        Lru/stalker/anomaly/ShopHome$CatTile;,
        Lru/stalker/anomaly/ShopHome$ShelfBg;,
        Lru/stalker/anomaly/ShopHome$Flow;,
        Lru/stalker/anomaly/ShopHome$Header;,
        Lru/stalker/anomaly/ShopHome$BigKit;,
        Lru/stalker/anomaly/ShopHome$Art;,
        Lru/stalker/anomaly/ShopHome$KitLine;,
        Lru/stalker/anomaly/ShopHome$BunkerBg;
    }
.end annotation


# static fields
.field static final AMBER:I = -0x1168b1

.field static final AMBER_HI:I = -0x84273

.field static final BADGE:Lru/stalker/anomaly/ShopHome$Frame;

.field static final BALANCE:Lru/stalker/anomaly/ShopHome$Frame;

.field static final BANNER:Lru/stalker/anomaly/ShopHome$Frame;

.field static final BLOOD:I = -0x37c6d5

.field static final BUY:Lru/stalker/anomaly/ShopHome$Frame;

.field static final CARD:Lru/stalker/anomaly/ShopHome$Frame;

.field static final CAT_COLOR:[I

.field static final CAT_ICON:[Ljava/lang/String;

.field static final C_ALL:I = -0xe1906

.field static final C_ARMOR:I = -0x8034a6

.field static final C_ART:I = -0xa4576

.field static final C_KIT:I = -0x837a0

.field static final C_MED:I = -0xa02c66

.field static final C_MERC:I = -0x1aacc3

.field static final C_PEACE:I = -0x713a01

.field static final C_POP:I = -0x85c4

.field static final C_SVC:I = -0xc03740

.field static final C_WORK:I = -0x1f65a0

.field static final C_WPN:I = -0x48382a

.field private static final FALLBACK:[Ljava/lang/String;

.field static final INK:I = -0xebf4e4

.field static final MUTED:I = -0x5a684e

.field static final PAPER:I = -0xe1906

.field static final STEEL:I = -0xe7ebe2

.field static final TAB:Lru/stalker/anomaly/ShopHome$Frame;

.field static final TAB_SEL:Lru/stalker/anomaly/ShopHome$Frame;

.field static final TITLE:Lru/stalker/anomaly/ShopHome$Frame;


# instance fields
.field private carousel:Lru/stalker/anomaly/ShopHome$Carousel;

.field private final clip:Landroid/graphics/Path;

.field private final ctx:Landroid/content/Context;

.field private final host:Lru/stalker/anomaly/ShopHome$Host;

.field private final paint:Landroid/graphics/Paint;

.field private final rf:Landroid/graphics/RectF;

.field private final ui:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetctx(Lru/stalker/anomaly/ShopHome;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lru/stalker/anomaly/ShopHome;)Lru/stalker/anomaly/ShopHome$Host;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpaint(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/Paint;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ShopHome;->paint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrf(Lru/stalker/anomaly/ShopHome;)Landroid/graphics/RectF;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ShopHome;->rf:Landroid/graphics/RectF;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/anomaly/ShopHome;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/ShopHome;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mdrawPrice(Lru/stalker/anomaly/ShopHome;Landroid/graphics/Canvas;Landroid/text/TextPaint;FFIIZ)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lru/stalker/anomaly/ShopHome;->drawPrice(Landroid/graphics/Canvas;Landroid/text/TextPaint;FFIIZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdrawPriceCentered(Lru/stalker/anomaly/ShopHome;Landroid/graphics/Canvas;Landroid/text/TextPaint;FFII)V
    .locals 0

    invoke-direct/range {p0 .. p6}, Lru/stalker/anomaly/ShopHome;->drawPriceCentered(Landroid/graphics/Canvas;Landroid/text/TextPaint;FFII)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfresh(Lru/stalker/anomaly/ShopHome;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/ShopHome;->fresh()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpx(Lru/stalker/anomaly/ShopHome;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$msp(Lru/stalker/anomaly/ShopHome;F)F
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/ShopHome;->sp(F)F

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smtextLayout(Ljava/lang/String;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lru/stalker/anomaly/ShopHome;->textLayout(Ljava/lang/String;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 16

    .line 119
    new-instance v0, Lru/stalker/anomaly/ShopHome$Frame;

    const v4, 0x3d75c28f    # 0.06f

    const v5, 0x3e75c28f    # 0.24f

    const-string v1, "sh_tab"

    const v2, 0x3d75c28f    # 0.06f

    const v3, 0x3e75c28f    # 0.24f

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ShopHome$Frame;-><init>(Ljava/lang/String;FFFF)V

    sput-object v0, Lru/stalker/anomaly/ShopHome;->TAB:Lru/stalker/anomaly/ShopHome$Frame;

    .line 120
    new-instance v1, Lru/stalker/anomaly/ShopHome$Frame;

    const v5, 0x3d75c28f    # 0.06f

    const/high16 v6, 0x3e800000    # 0.25f

    const-string v2, "sh_tab_sel"

    const v3, 0x3d75c28f    # 0.06f

    const/high16 v4, 0x3e800000    # 0.25f

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/ShopHome$Frame;-><init>(Ljava/lang/String;FFFF)V

    sput-object v1, Lru/stalker/anomaly/ShopHome;->TAB_SEL:Lru/stalker/anomaly/ShopHome$Frame;

    .line 121
    new-instance v2, Lru/stalker/anomaly/ShopHome$Frame;

    const v6, 0x3d4ccccd    # 0.05f

    const v7, 0x3e6147ae    # 0.22f

    const-string v3, "sh_title"

    const v4, 0x3d4ccccd    # 0.05f

    const v5, 0x3e6147ae    # 0.22f

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/ShopHome$Frame;-><init>(Ljava/lang/String;FFFF)V

    sput-object v2, Lru/stalker/anomaly/ShopHome;->TITLE:Lru/stalker/anomaly/ShopHome$Frame;

    .line 122
    new-instance v3, Lru/stalker/anomaly/ShopHome$Frame;

    const v7, 0x3da3d70a    # 0.08f

    const v8, 0x3e428f5c    # 0.19f

    const-string v4, "sh_card"

    const v5, 0x3da3d70a    # 0.08f

    const v6, 0x3d75c28f    # 0.06f

    invoke-direct/range {v3 .. v8}, Lru/stalker/anomaly/ShopHome$Frame;-><init>(Ljava/lang/String;FFFF)V

    sput-object v3, Lru/stalker/anomaly/ShopHome;->CARD:Lru/stalker/anomaly/ShopHome$Frame;

    .line 123
    new-instance v4, Lru/stalker/anomaly/ShopHome$Frame;

    const v8, 0x3d23d70a    # 0.04f

    const v9, 0x3df5c28f    # 0.12f

    const-string v5, "sh_banner"

    const v6, 0x3d23d70a    # 0.04f

    const v7, 0x3df5c28f    # 0.12f

    invoke-direct/range {v4 .. v9}, Lru/stalker/anomaly/ShopHome$Frame;-><init>(Ljava/lang/String;FFFF)V

    sput-object v4, Lru/stalker/anomaly/ShopHome;->BANNER:Lru/stalker/anomaly/ShopHome$Frame;

    .line 124
    new-instance v5, Lru/stalker/anomaly/ShopHome$Frame;

    const v9, 0x3db851ec    # 0.09f

    const v10, 0x3e75c28f    # 0.24f

    const-string v6, "sh_buy"

    const v7, 0x3db851ec    # 0.09f

    const v8, 0x3e75c28f    # 0.24f

    invoke-direct/range {v5 .. v10}, Lru/stalker/anomaly/ShopHome$Frame;-><init>(Ljava/lang/String;FFFF)V

    sput-object v5, Lru/stalker/anomaly/ShopHome;->BUY:Lru/stalker/anomaly/ShopHome$Frame;

    .line 125
    new-instance v6, Lru/stalker/anomaly/ShopHome$Frame;

    const v10, 0x3e6b851f    # 0.23f

    const v11, 0x3e4ccccd    # 0.2f

    const-string v7, "sh_balance"

    const/high16 v8, 0x3e800000    # 0.25f

    const v9, 0x3e4ccccd    # 0.2f

    invoke-direct/range {v6 .. v11}, Lru/stalker/anomaly/ShopHome$Frame;-><init>(Ljava/lang/String;FFFF)V

    sput-object v6, Lru/stalker/anomaly/ShopHome;->BALANCE:Lru/stalker/anomaly/ShopHome$Frame;

    .line 126
    new-instance v0, Lru/stalker/anomaly/ShopHome$Frame;

    const v4, 0x3df5c28f    # 0.12f

    const v5, 0x3e4ccccd    # 0.2f

    const-string v1, "sh_badge"

    const v2, 0x3df5c28f    # 0.12f

    const v3, 0x3e4ccccd    # 0.2f

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ShopHome$Frame;-><init>(Ljava/lang/String;FFFF)V

    sput-object v0, Lru/stalker/anomaly/ShopHome;->BADGE:Lru/stalker/anomaly/ShopHome$Frame;

    .line 333
    const-string v10, "sh_i_parts"

    const-string v11, "sh_i_workshop"

    const-string v1, "sh_i_weapons"

    const-string v2, "sh_i_ammo"

    const-string v3, "sh_i_armor"

    const-string v4, "sh_i_med"

    const-string v5, "sh_i_food"

    const-string v6, "sh_i_nades"

    const-string v7, "sh_i_addons"

    const-string v8, "sh_i_arts"

    const-string v9, "sh_i_gear"

    filled-new-array/range {v1 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ShopHome;->CAT_ICON:[Ljava/lang/String;

    const/16 v0, 0xb

    .line 337
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/anomaly/ShopHome;->CAT_COLOR:[I

    .line 447
    const-string v14, "grenade_f1"

    const-string v15, "kit:sniper"

    const-string v1, "kit:assault"

    const-string v2, "svc:repair"

    const-string v3, "medkit"

    const-string v4, "wpn_ak74"

    const-string v5, "kit:novice"

    const-string v6, "svc:stash"

    const-string v7, "antirad"

    const-string v8, "kit:hunter"

    const-string v9, "ammo_5.45x39_fmj"

    const-string v10, "svc:heal"

    const-string v11, "detector_advanced"

    const-string v12, "kit:master"

    const-string v13, "lead_box"

    filled-new-array/range {v1 .. v15}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ShopHome;->FALLBACK:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        -0x48382a
        -0x1f47a0
        -0x8034a6    # -3.40009E38f
        -0xa02c66
        -0x175f96
        -0x85c4
        -0x604b38
        -0xa4576
        -0xc03740
        -0x278586
        -0x1f65a0
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Host;)V
    .locals 2

    .line 312
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 306
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome;->ui:Landroid/os/Handler;

    .line 307
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome;->paint:Landroid/graphics/Paint;

    .line 308
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome;->rf:Landroid/graphics/RectF;

    .line 309
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ShopHome;->clip:Landroid/graphics/Path;

    .line 313
    iput-object p1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    .line 314
    iput-object p2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    .line 315
    sget-object p2, Lru/stalker/anomaly/ShopPage;->coinArt:Landroid/graphics/Bitmap;

    if-nez p2, :cond_0

    const-string p2, "sh_coin"

    invoke-static {p1, p2}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    sput-object p1, Lru/stalker/anomaly/ShopPage;->coinArt:Landroid/graphics/Bitmap;

    :cond_0
    return-void
.end method

.method private addPopular(Ljava/util/List;Ljava/util/Set;Ljava/lang/String;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    if-eqz p3, :cond_4

    .line 451
    invoke-interface {p2, p3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_0

    goto :goto_1

    .line 452
    :cond_0
    invoke-direct {p0, p3}, Lru/stalker/anomaly/ShopHome;->offer(Ljava/lang/String;)Lru/stalker/anomaly/ShopHome$Offer;

    move-result-object p2

    if-eqz p2, :cond_2

    .line 454
    iget p3, p2, Lru/stalker/anomaly/ShopHome$Offer;->kind:I

    if-nez p3, :cond_1

    invoke-direct {p0, p2}, Lru/stalker/anomaly/ShopHome;->kitTile(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopHome$Tile;

    move-result-object p2

    goto :goto_0

    :cond_1
    invoke-direct {p0, p2}, Lru/stalker/anomaly/ShopHome;->offerTile(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopHome$Tile;

    move-result-object p2

    :goto_0
    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    .line 457
    :cond_2
    iget-object p2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {p2}, Lru/stalker/anomaly/ShopHome$Host;->priced()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_3
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ShopPage$Item;

    .line 458
    iget-object v1, v0, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 459
    invoke-direct {p0, v0}, Lru/stalker/anomaly/ShopHome;->itemTile(Lru/stalker/anomaly/ShopPage$Item;)Lru/stalker/anomaly/ShopHome$Tile;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4
    :goto_1
    return-void
.end method

.method private badge(Ljava/lang/String;F)Landroid/widget/TextView;
    .locals 3

    const/16 v0, -0xb1c

    const/4 v1, 0x1

    .line 687
    invoke-direct {p0, p1, p2, v0, v1}, Lru/stalker/anomaly/ShopHome;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 p2, 0x11

    .line 688
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 689
    new-instance p2, Lru/stalker/anomaly/ShopHome$FrameBg;

    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    sget-object v1, Lru/stalker/anomaly/ShopHome;->BADGE:Lru/stalker/anomaly/ShopHome$Frame;

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {p2, v0, v1, v2}, Lru/stalker/anomaly/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Frame;F)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p2, 0x41400000    # 12.0f

    .line 690
    invoke-direct {p0, p2}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v0

    invoke-direct {p0, p2}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2, p2, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method static bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 0

    .line 67
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static buyButton(Landroid/content/Context;)Landroid/widget/TextView;
    .locals 5

    .line 190
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 191
    sget-object v1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v1, -0xebf4e4

    .line 192
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v1, 0x2

    const/high16 v2, 0x41900000    # 18.0f

    .line 193
    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    const v1, 0x3da3d70a    # 0.08f

    .line 194
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 v1, 0x11

    .line 195
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x1

    .line 196
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 197
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 198
    new-instance v2, Lru/stalker/anomaly/ShopHome$FrameBg;

    sget-object v3, Lru/stalker/anomaly/ShopHome;->BUY:Lru/stalker/anomaly/ShopHome$Frame;

    const/high16 v4, 0x41500000    # 13.0f

    invoke-direct {v2, p0, v3, v4}, Lru/stalker/anomaly/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Frame;F)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41b00000    # 22.0f

    .line 199
    invoke-static {p0, v2}, Lru/stalker/anomaly/ShopHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v3, 0x0

    .line 200
    invoke-virtual {v0, v2, v3, v2, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 v2, 0x42480000    # 50.0f

    .line 201
    invoke-static {p0, v2}, Lru/stalker/anomaly/ShopHome;->dp(Landroid/content/Context;F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 202
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 203
    new-instance p0, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda1;-><init>()V

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object v0
.end method

.method static dp(Landroid/content/Context;F)F
    .locals 1

    .line 213
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method private drawPrice(Landroid/graphics/Canvas;Landroid/text/TextPaint;FFIIZ)V
    .locals 14

    move-object v0, p1

    move-object/from16 v6, p2

    move/from16 v7, p4

    move/from16 v1, p5

    move/from16 v2, p6

    int-to-long v3, v1

    .line 725
    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v8

    .line 726
    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    const v4, 0x3ed70a3d    # 0.42f

    mul-float v9, v3, v4

    const/high16 v3, 0x40000000    # 2.0f

    mul-float v10, v9, v3

    const/high16 v11, 0x40a00000    # 5.0f

    .line 727
    invoke-direct {p0, v11}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v4, v10

    invoke-virtual {v6, v8}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    add-float/2addr v4, v5

    const/4 v5, 0x0

    if-le v2, v1, :cond_0

    int-to-long v1, v2

    .line 728
    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v5

    :goto_0
    if-eqz v1, :cond_1

    .line 732
    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5, v6}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 733
    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    const v12, 0x3f3851ec    # 0.72f

    mul-float/2addr v2, v12

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setTextSize(F)V

    const v2, -0x5a684e

    .line 734
    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 735
    sget-object v2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 736
    invoke-virtual {v5, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v12, 0x41000000    # 8.0f

    invoke-direct {p0, v12}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v2, v12

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    if-eqz p7, :cond_2

    sub-float v4, p3, v4

    sub-float/2addr v4, v2

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    if-eqz v1, :cond_3

    .line 740
    invoke-static {v1}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1, v4, v7, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 741
    invoke-virtual {v5}, Landroid/text/TextPaint;->getTextSize()F

    move-result v1

    const v5, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v1, v5

    sub-float v1, v7, v1

    .line 742
    iget-object v5, p0, Lru/stalker/anomaly/ShopHome;->paint:Landroid/graphics/Paint;

    const v12, -0x37c6d5

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 743
    iget-object v5, p0, Lru/stalker/anomaly/ShopHome;->paint:Landroid/graphics/Paint;

    const v12, 0x3fcccccd    # 1.6f

    invoke-direct {p0, v12}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v12

    int-to-float v12, v12

    invoke-virtual {v5, v12}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v5, 0x3f800000    # 1.0f

    .line 744
    invoke-direct {p0, v5}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v5

    int-to-float v5, v5

    sub-float v5, v4, v5

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v12

    int-to-float v12, v12

    add-float/2addr v12, v1

    add-float v13, v4, v2

    const/high16 v2, 0x40e00000    # 7.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v2

    int-to-float v2, v2

    sub-float v2, v13, v2

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    int-to-float v3, v3

    sub-float v4, v1, v3

    move v1, v5

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome;->paint:Landroid/graphics/Paint;

    move v3, v2

    move v2, v12

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v4, v13

    .line 747
    :cond_3
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->paint:Landroid/graphics/Paint;

    add-float v2, v4, v9

    invoke-virtual {v6}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    const v5, 0x3eae147b    # 0.34f

    mul-float/2addr v3, v5

    sub-float v3, v7, v3

    invoke-static {p1, v1, v2, v3, v9}, Lru/stalker/anomaly/ShopPage;->drawToken(Landroid/graphics/Canvas;Landroid/graphics/Paint;FFF)V

    .line 748
    invoke-static {v8}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    add-float/2addr v4, v10

    invoke-direct {p0, v11}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v4, v2

    invoke-virtual {p1, v1, v4, v7, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawPriceCentered(Landroid/graphics/Canvas;Landroid/text/TextPaint;FFII)V
    .locals 9

    int-to-long v3, p5

    .line 752
    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    .line 753
    invoke-virtual {p2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v3

    const v4, 0x3ed70a3d    # 0.42f

    mul-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v3, v4

    const/high16 v7, 0x40a00000    # 5.0f

    .line 754
    invoke-direct {p0, v7}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v3, v7

    invoke-virtual {p2, v1}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    add-float/2addr v3, v1

    if-le p6, p5, :cond_0

    .line 758
    new-instance v1, Landroid/text/TextPaint;

    invoke-direct {v1, p2}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 759
    invoke-virtual {p2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v7

    const v8, 0x3f3851ec    # 0.72f

    mul-float/2addr v7, v8

    invoke-virtual {v1, v7}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 760
    sget-object v7, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v1, v7}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    int-to-long v7, p6

    .line 761
    invoke-static {v7, v8}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v7

    int-to-float v7, v7

    add-float/2addr v1, v7

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    add-float/2addr v3, v1

    div-float/2addr v3, v4

    sub-float v3, p3, v3

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p4

    move v5, p5

    move v6, p6

    .line 763
    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->drawPrice(Landroid/graphics/Canvas;Landroid/text/TextPaint;FFIIZ)V

    return-void
.end method

.method private fresh()V
    .locals 2

    .line 322
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->paint:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 323
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->paint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 324
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 325
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->paint:Landroid/graphics/Paint;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method private header(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 7

    const v6, -0xe1906

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    .line 517
    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/ShopHome;->header(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;I)V

    return-void
.end method

.method private header(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;I)V
    .locals 7

    .line 521
    new-instance v0, Lru/stalker/anomaly/ShopHome$Header;

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    if-eqz p5, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/ShopHome$Header;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 522
    iput p6, v0, Lru/stalker/anomaly/ShopHome$Header;->accent:I

    if-eqz p5, :cond_1

    .line 523
    new-instance p2, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda3;

    invoke-direct {p2, p5}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p2}, Lru/stalker/anomaly/ShopHome$Header;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 524
    :cond_1
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x42200000    # 40.0f

    invoke-direct {p0, p3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result p3

    const/4 p4, -0x1

    invoke-direct {p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p3, 0x40c00000    # 6.0f

    .line 525
    invoke-direct {p0, p3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result p4

    iput p4, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 526
    invoke-direct {p0, p3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 527
    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private itemTile(Lru/stalker/anomaly/ShopPage$Item;)Lru/stalker/anomaly/ShopHome$Tile;
    .locals 4

    .line 531
    new-instance v0, Lru/stalker/anomaly/ShopHome$Tile;

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    const/16 v2, 0x80

    const/16 v3, 0xb0

    invoke-direct {v0, p0, v1, v2, v3}, Lru/stalker/anomaly/ShopHome$Tile;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;II)V

    .line 532
    iput-object p1, v0, Lru/stalker/anomaly/ShopHome$Tile;->item:Lru/stalker/anomaly/ShopPage$Item;

    .line 533
    iget-object v1, p1, Lru/stalker/anomaly/ShopPage$Item;->name:Ljava/lang/String;

    iput-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->title:Ljava/lang/String;

    .line 534
    iget v1, p1, Lru/stalker/anomaly/ShopPage$Item;->price:I

    iput v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->price:I

    .line 535
    iget v1, p1, Lru/stalker/anomaly/ShopPage$Item;->old:I

    iput v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->old:I

    .line 536
    iget v1, p1, Lru/stalker/anomaly/ShopPage$Item;->old:I

    iget v2, p1, Lru/stalker/anomaly/ShopPage$Item;->price:I

    if-le v1, v2, :cond_0

    iget v1, p1, Lru/stalker/anomaly/ShopPage$Item;->old:I

    iget v2, p1, Lru/stalker/anomaly/ShopPage$Item;->price:I

    sub-int/2addr v1, v2

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v1, v2

    iget v2, p1, Lru/stalker/anomaly/ShopPage$Item;->old:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u2212"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->badge:Ljava/lang/String;

    .line 537
    new-instance v1, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ShopHome;Lru/stalker/anomaly/ShopPage$Item;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ShopHome$Tile;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private kitTile(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopHome$Tile;
    .locals 4

    .line 554
    new-instance v0, Lru/stalker/anomaly/ShopHome$Tile;

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    const/16 v2, 0xec

    const/16 v3, 0xbe

    invoke-direct {v0, p0, v1, v2, v3}, Lru/stalker/anomaly/ShopHome$Tile;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;II)V

    .line 555
    iput-object p1, v0, Lru/stalker/anomaly/ShopHome$Tile;->offer:Lru/stalker/anomaly/ShopHome$Offer;

    .line 556
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    iget-object v2, p1, Lru/stalker/anomaly/ShopHome$Offer;->art:Ljava/lang/String;

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->art:Landroid/graphics/Bitmap;

    const v1, 0x3e8f5c29    # 0.28f

    .line 557
    iput v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->artFocusX:F

    .line 558
    iget-object v1, p1, Lru/stalker/anomaly/ShopHome$Offer;->name:Ljava/lang/String;

    iput-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->title:Ljava/lang/String;

    .line 559
    iget v1, p1, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    iput v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->price:I

    .line 560
    iget v1, p1, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    iput v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->old:I

    .line 561
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p1}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u2212"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iput-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->badge:Ljava/lang/String;

    .line 562
    new-instance v1, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/ShopHome;Lru/stalker/anomaly/ShopHome$Offer;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ShopHome$Tile;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 677
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 678
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    .line 679
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 680
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 681
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 682
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method static synthetic lambda$buyButton$0(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 2

    .line 204
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const p1, 0x3f7851ec    # 0.97f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0x46

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 205
    :cond_0
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_2

    .line 206
    :cond_1
    invoke-virtual {p0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    const-wide/16 v0, 0xa0

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p0

    invoke-virtual {p0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_2
    :goto_0
    const/4 p0, 0x0

    return p0
.end method

.method static synthetic lambda$header$6(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 523
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$home$1(Lru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopPage$Item;)I
    .locals 0

    .line 383
    iget p1, p1, Lru/stalker/anomaly/ShopPage$Item;->price:I

    iget p0, p0, Lru/stalker/anomaly/ShopPage$Item;->price:I

    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$offerBody$11(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 622
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$top$4(ZLru/stalker/anomaly/ShopPage$Item;Lru/stalker/anomaly/ShopPage$Item;)I
    .locals 0

    if-eqz p0, :cond_0

    .line 476
    iget p0, p1, Lru/stalker/anomaly/ShopPage$Item;->price:I

    iget p1, p2, Lru/stalker/anomaly/ShopPage$Item;->price:I

    :goto_0
    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_0
    iget p0, p2, Lru/stalker/anomaly/ShopPage$Item;->price:I

    iget p1, p1, Lru/stalker/anomaly/ShopPage$Item;->price:I

    goto :goto_0
.end method

.method private offer(Ljava/lang/String;)Lru/stalker/anomaly/ShopHome$Offer;
    .locals 3

    .line 466
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ShopHome$Host;->kits()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ShopHome$Offer;

    iget-object v2, v1, Lru/stalker/anomaly/ShopHome$Offer;->s:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 467
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ShopHome$Host;->services()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ShopHome$Offer;

    iget-object v2, v1, Lru/stalker/anomaly/ShopHome$Offer;->s:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    return-object v1

    .line 468
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v0}, Lru/stalker/anomaly/ShopHome$Host;->peace()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ShopHome$Offer;

    iget-object v2, v1, Lru/stalker/anomaly/ShopHome$Offer;->s:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    return-object v1

    :cond_5
    const/4 p1, 0x0

    return-object p1
.end method

.method private offerTile(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopHome$Tile;
    .locals 4

    .line 542
    new-instance v0, Lru/stalker/anomaly/ShopHome$Tile;

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    const/16 v2, 0x96

    const/16 v3, 0xbe

    invoke-direct {v0, p0, v1, v2, v3}, Lru/stalker/anomaly/ShopHome$Tile;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;II)V

    .line 543
    iput-object p1, v0, Lru/stalker/anomaly/ShopHome$Tile;->offer:Lru/stalker/anomaly/ShopHome$Offer;

    .line 544
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    iget-object v2, p1, Lru/stalker/anomaly/ShopHome$Offer;->art:Ljava/lang/String;

    invoke-static {v1, v2}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->art:Landroid/graphics/Bitmap;

    .line 545
    iget v1, p1, Lru/stalker/anomaly/ShopHome$Offer;->kind:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    iget-object v1, p1, Lru/stalker/anomaly/ShopHome$Offer;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041c\u0438\u0440: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    iget-object v1, p1, Lru/stalker/anomaly/ShopHome$Offer;->name:Ljava/lang/String;

    :goto_0
    iput-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->title:Ljava/lang/String;

    .line 546
    iget v1, p1, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    iput v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->price:I

    .line 547
    iget v1, p1, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    iput v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->old:I

    .line 548
    invoke-virtual {p1}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v1

    if-lez v1, :cond_1

    invoke-virtual {p1}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u2212"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "%"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    iput-object v1, v0, Lru/stalker/anomaly/ShopHome$Tile;->badge:Ljava/lang/String;

    .line 549
    new-instance v1, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda11;-><init>(Lru/stalker/anomaly/ShopHome;Lru/stalker/anomaly/ShopHome$Offer;)V

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ShopHome$Tile;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method static parse(Lorg/json/JSONObject;Ljava/util/List;Ljava/util/List;Ljava/util/List;)V
    .locals 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Offer;",
            ">;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Offer;",
            ">;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ShopHome$Offer;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 245
    const-string v1, "kits"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 246
    const-string v2, "n"

    const-string v3, "id"

    const-string v4, "d"

    const-string v5, "p"

    const/4 v6, 0x0

    if-eqz v1, :cond_4

    move v8, v6

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_4

    .line 247
    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_1

    :cond_0
    move-object/from16 v7, p1

    goto/16 :goto_3

    .line 249
    :cond_1
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 250
    new-instance v10, Lru/stalker/anomaly/ShopHome$Offer;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "kit:"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v7, "sh_kit_"

    invoke-direct {v11, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v17

    const-string v7, "old"

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v18

    const/16 v19, 0x5

    const/4 v11, 0x0

    invoke-direct/range {v10 .. v19}, Lru/stalker/anomaly/ShopHome$Offer;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    .line 251
    const-string v7, "items"

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    if-eqz v7, :cond_3

    move v9, v6

    .line 252
    :goto_1
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v11

    if-ge v9, v11, :cond_3

    .line 253
    invoke-virtual {v7, v9}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v11

    if-nez v11, :cond_2

    goto :goto_2

    .line 255
    :cond_2
    iget-object v12, v10, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-virtual {v11, v6}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 256
    iget-object v12, v10, Lru/stalker/anomaly/ShopHome$Offer;->itemN:Ljava/util/List;

    const/4 v13, 0x1

    invoke-virtual {v11, v13, v13}, Lorg/json/JSONArray;->optInt(II)I

    move-result v11

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v12, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_2
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    .line 258
    :cond_3
    iget v7, v10, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    if-lez v7, :cond_0

    move-object/from16 v7, p1

    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    add-int/lit8 v8, v8, 0x1

    goto/16 :goto_0

    .line 260
    :cond_4
    const-string v1, "services"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 261
    const-string v7, "o"

    if-eqz v1, :cond_7

    move v8, v6

    :goto_4
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v8, v9, :cond_7

    .line 262
    invoke-virtual {v1, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    if-nez v9, :cond_5

    goto :goto_5

    .line 264
    :cond_5
    invoke-virtual {v9, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 265
    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    if-lez v10, :cond_6

    new-instance v10, Lru/stalker/anomaly/ShopHome$Offer;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "svc:"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v6, "sh_svc_"

    invoke-direct {v11, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v17

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v18

    const/16 v19, 0x1

    const/4 v11, 0x1

    invoke-direct/range {v10 .. v19}, Lru/stalker/anomaly/ShopHome$Offer;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    move-object/from16 v6, p2

    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    :cond_6
    :goto_5
    move-object/from16 v6, p2

    :goto_6
    add-int/lit8 v8, v8, 0x1

    const/4 v6, 0x0

    goto :goto_4

    .line 267
    :cond_7
    const-string v1, "peace"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_8

    const/4 v1, 0x0

    goto :goto_7

    .line 268
    :cond_8
    const-string v1, "factions"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    :goto_7
    if-eqz v1, :cond_b

    const/4 v2, 0x0

    .line 269
    :goto_8
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_b

    .line 270
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONArray(I)Lorg/json/JSONArray;

    move-result-object v3

    if-nez v3, :cond_9

    move-object/from16 v3, p3

    const/4 v6, 0x0

    const/16 v20, 0x1

    goto :goto_a

    :cond_9
    const/4 v6, 0x0

    .line 272
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v11

    .line 273
    const-string v8, "military"

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a

    const-string v8, "army"

    goto :goto_9

    :cond_a
    move-object v8, v11

    :goto_9
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "sh_peace_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    .line 274
    new-instance v8, Lru/stalker/anomaly/ShopHome$Offer;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "svc:peace:"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/4 v9, 0x1

    invoke-virtual {v3, v9}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v15

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v16

    const/16 v17, 0x1

    move/from16 v20, v9

    const/4 v9, 0x2

    invoke-direct/range {v8 .. v17}, Lru/stalker/anomaly/ShopHome$Offer;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;III)V

    move-object/from16 v3, p3

    invoke-interface {v3, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_a
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_b
    return-void
.end method

.method private px(F)I
    .locals 1

    .line 318
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/anomaly/ShopHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/util/List;)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Runnable;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    const v7, -0xe1906

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-object v6, p6

    .line 483
    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/util/List;I)V

    return-void
.end method

.method private section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/util/List;I)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/lang/Runnable;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;I)V"
        }
    .end annotation

    move/from16 v6, p7

    .line 488
    invoke-interface/range {p6 .. p6}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 489
    :cond_0
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x1

    .line 490
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 491
    new-instance v0, Lru/stalker/anomaly/ShopHome$ShelfBg;

    invoke-direct {v0, p0, v6}, Lru/stalker/anomaly/ShopHome$ShelfBg;-><init>(Lru/stalker/anomaly/ShopHome;I)V

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 492
    invoke-direct {p0, v7}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v0

    invoke-direct {p0, v7}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v2

    invoke-direct {p0, v7}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    const/4 v8, 0x0

    invoke-virtual {v1, v0, v8, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 493
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/4 v10, -0x2

    invoke-direct {v0, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 494
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 495
    invoke-virtual {p1, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 496
    invoke-interface/range {p6 .. p6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v2, v0, Lru/stalker/anomaly/ShopHome$Tile;

    if-eqz v2, :cond_1

    check-cast v0, Lru/stalker/anomaly/ShopHome$Tile;

    iget v2, v0, Lru/stalker/anomaly/ShopHome$Tile;->accent:I

    if-nez v2, :cond_1

    iput v6, v0, Lru/stalker/anomaly/ShopHome$Tile;->accent:I

    goto :goto_0

    :cond_2
    move-object v0, p0

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object/from16 v5, p5

    .line 498
    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/ShopHome;->header(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;I)V

    .line 499
    new-instance p1, Landroid/widget/HorizontalScrollView;

    iget-object p2, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 500
    invoke-virtual {p1, v8}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 501
    invoke-virtual {p1, v8}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    const/4 p2, 0x2

    .line 502
    invoke-virtual {p1, p2}, Landroid/widget/HorizontalScrollView;->setOverScrollMode(I)V

    .line 503
    new-instance p2, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {p2, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 504
    invoke-virtual {p2, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 505
    :goto_1
    invoke-interface/range {p6 .. p6}, Ljava/util/List;->size()I

    move-result v2

    if-ge v8, v2, :cond_6

    move-object/from16 v2, p6

    .line 506
    invoke-interface {v2, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 507
    instance-of v4, v3, Lru/stalker/anomaly/ShopHome$Tile;

    if-eqz v4, :cond_3

    move-object v5, v3

    check-cast v5, Lru/stalker/anomaly/ShopHome$Tile;

    iget v5, v5, Lru/stalker/anomaly/ShopHome$Tile;->widthDp:I

    goto :goto_2

    :cond_3
    const/16 v5, 0x78

    .line 508
    :goto_2
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float v5, v5

    invoke-direct {p0, v5}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v5

    if-eqz v4, :cond_4

    move-object v4, v3

    check-cast v4, Lru/stalker/anomaly/ShopHome$Tile;

    iget v4, v4, Lru/stalker/anomaly/ShopHome$Tile;->heightDp:I

    int-to-float v4, v4

    goto :goto_3

    :cond_4
    const/high16 v4, 0x43200000    # 160.0f

    :goto_3
    invoke-direct {p0, v4}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    invoke-direct {v6, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-lez v8, :cond_5

    .line 509
    invoke-direct {p0, v7}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    iput v4, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 510
    :cond_5
    invoke-virtual {p2, v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    .line 512
    :cond_6
    invoke-virtual {p1, p2}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 513
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p2, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private sp(F)F
    .locals 2

    .line 329
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method private static textLayout(Ljava/lang/String;Landroid/text/TextPaint;II)Landroid/text/StaticLayout;
    .locals 2

    .line 767
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const/4 v1, 0x0

    invoke-static {p0, v1, v0, p1, p2}, Landroid/text/StaticLayout$Builder;->obtain(Ljava/lang/CharSequence;IILandroid/text/TextPaint;I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p0, p3}, Landroid/text/StaticLayout$Builder;->setMaxLines(I)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    sget-object p1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p0, p1}, Landroid/text/StaticLayout$Builder;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    .line 768
    invoke-virtual {p0, v1}, Landroid/text/StaticLayout$Builder;->setIncludePad(Z)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    const/4 p1, 0x0

    const p2, 0x3f6b851f    # 0.92f

    invoke-virtual {p0, p1, p2}, Landroid/text/StaticLayout$Builder;->setLineSpacing(FF)Landroid/text/StaticLayout$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/text/StaticLayout$Builder;->build()Landroid/text/StaticLayout;

    move-result-object p0

    return-object p0
.end method

.method private top(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 8

    .line 473
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 474
    iget-object v3, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v3}, Lru/stalker/anomaly/ShopHome$Host;->priced()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ShopPage$Item;

    iget v5, v4, Lru/stalker/anomaly/ShopPage$Item;->cat:I

    if-ne v5, p2, :cond_0

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 475
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2

    return-void

    .line 476
    :cond_2
    new-instance v3, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda12;

    invoke-direct {v3, p6}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda12;-><init>(Z)V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 477
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    :goto_1
    const/16 v4, 0xa

    .line 478
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    if-ge v3, v4, :cond_3

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ShopPage$Item;

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ShopHome;->itemTile(Lru/stalker/anomaly/ShopPage$Item;)Lru/stalker/anomaly/ShopHome$Tile;

    move-result-object v4

    invoke-interface {v6, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 479
    :cond_3
    new-instance v5, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda13;

    invoke-direct {v5, p0, p2}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda13;-><init>(Lru/stalker/anomaly/ShopHome;I)V

    move-object v0, p0

    move-object v1, p1

    move-object v2, p3

    move-object v3, p4

    move-object v4, p5

    move v7, p7

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/util/List;I)V

    return-void
.end method


# virtual methods
.method home()Landroid/view/View;
    .locals 14

    .line 346
    new-instance v8, Lru/stalker/anomaly/SocialViews$Scroll;

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v8, v1}, Lru/stalker/anomaly/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 347
    invoke-virtual {v8, v9}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 v10, 0x1

    .line 348
    invoke-virtual {v8, v10}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v1, 0x41d00000    # 26.0f

    .line 349
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v1

    invoke-virtual {v8, v1}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 350
    invoke-virtual {v8, v9}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 351
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v1

    const/high16 v2, 0x41900000    # 18.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v2

    invoke-virtual {v8, v9, v1, v9, v2}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 352
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 353
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 354
    invoke-virtual {v8, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 357
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/ShopHome$Host;->promos()Lorg/json/JSONArray;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    move-object v4, v3

    goto :goto_0

    .line 358
    :cond_0
    invoke-virtual {v2, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    :goto_0
    const/4 v11, -0x1

    if-eqz v4, :cond_1

    .line 360
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42800000    # 64.0f

    invoke-direct {p0, v6}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v6

    invoke-direct {v5, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 361
    invoke-direct {p0, v6}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 362
    new-instance v6, Lru/stalker/anomaly/ShopHome$PromoBanner;

    iget-object v7, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-direct {v6, p0, v7, v4, v2}, Lru/stalker/anomaly/ShopHome$PromoBanner;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Lorg/json/JSONObject;I)V

    invoke-virtual {v1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 365
    :cond_1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 366
    iget-object v4, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v4}, Lru/stalker/anomaly/ShopHome$Host;->kits()Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/ShopHome$Offer;

    new-instance v6, Lru/stalker/anomaly/ShopHome$Slide;

    invoke-direct {v6, p0, v5}, Lru/stalker/anomaly/ShopHome$Slide;-><init>(Lru/stalker/anomaly/ShopHome;Lru/stalker/anomaly/ShopHome$Offer;)V

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 367
    :cond_2
    iget-object v4, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v4}, Lru/stalker/anomaly/ShopHome$Host;->mercs()Z

    move-result v4

    if-eqz v4, :cond_3

    new-instance v4, Lru/stalker/anomaly/ShopHome$Slide;

    invoke-direct {v4, p0, v3}, Lru/stalker/anomaly/ShopHome$Slide;-><init>(Lru/stalker/anomaly/ShopHome;Lru/stalker/anomaly/ShopHome$Offer;)V

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 368
    :cond_3
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_4

    .line 369
    new-instance v3, Lru/stalker/anomaly/ShopHome$Carousel;

    iget-object v4, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v3, p0, v4, v2}, Lru/stalker/anomaly/ShopHome$Carousel;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Ljava/util/List;)V

    iput-object v3, p0, Lru/stalker/anomaly/ShopHome;->carousel:Lru/stalker/anomaly/ShopHome$Carousel;

    .line 370
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x43300000    # 176.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    invoke-direct {v2, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 374
    :cond_4
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 375
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 376
    iget-object v3, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v3}, Lru/stalker/anomaly/ShopHome$Host;->popular()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-direct {p0, v6, v2, v4}, Lru/stalker/anomaly/ShopHome;->addPopular(Ljava/util/List;Ljava/util/Set;Ljava/lang/String;)V

    goto :goto_2

    .line 377
    :cond_5
    sget-object v3, Lru/stalker/anomaly/ShopHome;->FALLBACK:[Ljava/lang/String;

    array-length v4, v3

    move v5, v9

    :goto_3
    const/16 v7, 0xa

    if-ge v5, v4, :cond_7

    aget-object v12, v3, v5

    .line 378
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v13

    if-lt v13, v7, :cond_6

    goto :goto_4

    .line 379
    :cond_6
    invoke-direct {p0, v6, v2, v12}, Lru/stalker/anomaly/ShopHome;->addPopular(Ljava/util/List;Ljava/util/Set;Ljava/lang/String;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 381
    :cond_7
    :goto_4
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v3

    if-ge v3, v7, :cond_b

    .line 382
    new-instance v3, Ljava/util/ArrayList;

    iget-object v4, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v4}, Lru/stalker/anomaly/ShopHome$Host;->priced()Ljava/util/List;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 383
    new-instance v4, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda6;

    invoke-direct {v4}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {v3, v4}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 384
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_8
    :goto_5
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ShopPage$Item;

    .line 385
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v5

    if-lt v5, v7, :cond_9

    goto :goto_6

    .line 386
    :cond_9
    iget v5, v4, Lru/stalker/anomaly/ShopPage$Item;->cat:I

    if-eqz v5, :cond_a

    iget v5, v4, Lru/stalker/anomaly/ShopPage$Item;->cat:I

    const/4 v12, 0x2

    if-eq v5, v12, :cond_a

    iget v5, v4, Lru/stalker/anomaly/ShopPage$Item;->cat:I

    const/4 v12, 0x7

    if-ne v5, v12, :cond_8

    :cond_a
    iget-object v4, v4, Lru/stalker/anomaly/ShopPage$Item;->s:Ljava/lang/String;

    invoke-direct {p0, v6, v2, v4}, Lru/stalker/anomaly/ShopHome;->addPopular(Ljava/util/List;Ljava/util/Set;Ljava/lang/String;)V

    goto :goto_5

    :cond_b
    :goto_6
    move v2, v9

    :goto_7
    const/4 v3, 0x3

    .line 389
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    if-ge v2, v3, :cond_d

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Lru/stalker/anomaly/ShopHome$Tile;

    if-eqz v3, :cond_c

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ShopHome$Tile;

    iput-boolean v10, v3, Lru/stalker/anomaly/ShopHome$Tile;->hit:Z

    :cond_c
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_d
    const/4 v5, 0x0

    const v7, -0x85c4

    .line 390
    const-string v2, "sh_i_popular"

    const-string v3, "\u041f\u043e\u043f\u0443\u043b\u044f\u0440\u043d\u043e\u0435"

    const-string v4, "\u0427\u0430\u0449\u0435 \u0432\u0441\u0435\u0433\u043e \u0431\u0435\u0440\u0443\u0442 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u044b"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/util/List;I)V

    .line 392
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 393
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/ShopHome$Host;->services()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ShopHome$Offer;

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->offerTile(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopHome$Tile;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    .line 394
    :cond_e
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda7;

    invoke-direct {v5, v2}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/ShopHome$Host;)V

    const v7, -0xc03740

    const-string v2, "sh_i_services"

    const-string v3, "\u0423\u0441\u043b\u0443\u0433\u0438"

    const-string v4, "\u0421\u0440\u0430\u0431\u0430\u0442\u044b\u0432\u0430\u044e\u0442 \u0441\u0440\u0430\u0437\u0443, \u0432 \u0438\u0433\u0440\u0435"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/util/List;I)V

    .line 396
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 397
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/ShopHome$Host;->kits()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ShopHome$Offer;

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->kitTile(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopHome$Tile;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_9

    .line 398
    :cond_f
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda8;

    invoke-direct {v5, v2}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/ShopHome$Host;)V

    const v7, -0x837a0

    const-string v2, "sh_i_kits"

    const-string v3, "\u041d\u0430\u0431\u043e\u0440\u044b"

    const-string v4, "\u0412\u044b\u0433\u043e\u0434\u043d\u0435\u0435, \u0447\u0435\u043c \u043f\u043e \u043e\u0434\u043d\u043e\u043c\u0443"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/util/List;I)V

    .line 400
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/ShopHome$Host;->mercs()Z

    move-result v2

    if-eqz v2, :cond_10

    .line 401
    new-instance v2, Lru/stalker/anomaly/ShopHome$MercStrip;

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v2, p0, v3}, Lru/stalker/anomaly/ShopHome$MercStrip;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;)V

    .line 402
    new-instance v3, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/ShopHome;)V

    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ShopHome$MercStrip;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 403
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42c00000    # 96.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    invoke-direct {v3, v11, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41600000    # 14.0f

    .line 404
    invoke-direct {p0, v4}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 405
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 408
    :cond_10
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 409
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/ShopHome$Host;->peace()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_a
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_11

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ShopHome$Offer;

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->offerTile(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopHome$Tile;

    move-result-object v3

    invoke-interface {v6, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_a

    .line 411
    :cond_11
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda7;

    invoke-direct {v5, v2}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/ShopHome$Host;)V

    const v7, -0x713a01

    const-string v2, "sh_i_peace"

    const-string v3, "\u041c\u0438\u0440 \u0441 \u0433\u0440\u0443\u043f\u043f\u0438\u0440\u043e\u0432\u043a\u0430\u043c\u0438"

    const-string v4, "\u041d\u0430\u043b\u0430\u0436\u0438\u0432\u0430\u0435\u0442 \u043e\u0442\u043d\u043e\u0448\u0435\u043d\u0438\u044f \u0441 \u0431\u043e\u0439\u0446\u0430\u043c\u0438"

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->section(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;Ljava/util/List;I)V

    const/4 v6, 0x0

    const v7, -0x48382a

    const/4 v2, 0x0

    .line 413
    const-string v3, "sh_i_weapons"

    const-string v4, "\u041b\u0443\u0447\u0448\u0435\u0435 \u043e\u0440\u0443\u0436\u0438\u0435"

    const-string v5, "\u0421\u0430\u043c\u044b\u0435 \u0441\u0438\u043b\u044c\u043d\u044b\u0435 \u0441\u0442\u0432\u043e\u043b\u044b \u0432\u0438\u0442\u0440\u0438\u043d\u044b"

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->top(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    const v7, -0x8034a6    # -3.40009E38f

    const/4 v2, 0x2

    .line 414
    const-string v3, "sh_i_armor"

    const-string v4, "\u0411\u0440\u043e\u043d\u044f"

    const-string v5, "\u041a\u043e\u0441\u0442\u044e\u043c\u044b \u0438 \u0431\u0440\u043e\u043d\u0435\u043a\u043e\u0441\u0442\u044e\u043c\u044b"

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->top(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    const v7, -0xa4576

    const/4 v2, 0x7

    .line 415
    const-string v3, "sh_i_arts"

    const-string v4, "\u0420\u0435\u0434\u043a\u0438\u0435 \u0430\u0440\u0442\u0435\u0444\u0430\u043a\u0442\u044b"

    const-string v5, "\u041d\u0430\u0445\u043e\u0434\u043a\u0438 \u0438\u0437 \u0441\u0430\u043c\u044b\u0445 \u043e\u043f\u0430\u0441\u043d\u044b\u0445 \u0430\u043d\u043e\u043c\u0430\u043b\u0438\u0439"

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->top(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    const v7, -0xa02c66

    const/4 v2, 0x3

    .line 416
    const-string v3, "sh_i_med"

    const-string v4, "\u0414\u043b\u044f \u0432\u044b\u0436\u0438\u0432\u0430\u043d\u0438\u044f"

    const-string v5, "\u0410\u043f\u0442\u0435\u0447\u043a\u0438, \u0431\u0438\u043d\u0442\u044b, \u043f\u0440\u0435\u043f\u0430\u0440\u0430\u0442\u044b \u0438 \u0441\u0442\u0438\u043c\u0443\u043b\u044f\u0442\u043e\u0440\u044b"

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->top(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    const v7, -0x1f65a0

    const/16 v2, 0xa

    .line 417
    const-string v3, "sh_i_workshop"

    const-string v4, "\u041c\u0430\u0441\u0442\u0435\u0440\u0441\u043a\u0430\u044f"

    const-string v5, "\u0420\u0435\u043c\u043a\u043e\u043c\u043f\u043b\u0435\u043a\u0442\u044b, \u0438\u043d\u0441\u0442\u0440\u0443\u043c\u0435\u043d\u0442\u044b \u0438 \u043d\u0430\u0431\u043e\u0440\u044b \u0443\u043b\u0443\u0447\u0448\u0435\u043d\u0438\u0439"

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->top(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    const v7, -0xc03740

    const/16 v2, 0x8

    .line 418
    const-string v3, "sh_i_gear"

    const-string v4, "\u0421\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u0435"

    const-string v5, "\u0414\u0435\u0442\u0435\u043a\u0442\u043e\u0440\u044b, \u0444\u043e\u043d\u0430\u0440\u0438 \u0441 \u043d\u043e\u0447\u043d\u044b\u043c \u0432\u0438\u0434\u0435\u043d\u0438\u0435\u043c \u0438 \u0440\u044e\u043a\u0437\u0430\u043a\u0438"

    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/ShopHome;->top(Landroid/widget/LinearLayout;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    move-object v6, v1

    .line 420
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    move v12, v9

    .line 421
    :goto_b
    sget-object v1, Lru/stalker/anomaly/ShopPage;->CATS:[Ljava/lang/String;

    array-length v1, v1

    if-ge v12, v1, :cond_13

    .line 422
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v1, v12}, Lru/stalker/anomaly/ShopHome$Host;->catCount(I)I

    move-result v5

    if-nez v5, :cond_12

    goto :goto_c

    .line 425
    :cond_12
    new-instance v1, Lru/stalker/anomaly/ShopHome$CatTile;

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    sget-object v3, Lru/stalker/anomaly/ShopHome;->CAT_ICON:[Ljava/lang/String;

    aget-object v3, v3, v12

    sget-object v4, Lru/stalker/anomaly/ShopPage;->CATS:[Ljava/lang/String;

    aget-object v4, v4, v12

    move-object v0, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ShopHome$CatTile;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;I)V

    move-object v1, v0

    .line 426
    sget-object v2, Lru/stalker/anomaly/ShopHome;->CAT_COLOR:[I

    aget v2, v2, v12

    iput v2, v1, Lru/stalker/anomaly/ShopHome$CatTile;->tint:I

    .line 427
    new-instance v2, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda10;

    invoke-direct {v2, p0, v12}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/ShopHome;I)V

    invoke-virtual {v1, v2}, Lru/stalker/anomaly/ShopHome$CatTile;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    invoke-interface {v7, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_c
    add-int/lit8 v12, v12, 0x1

    goto :goto_b

    .line 430
    :cond_13
    invoke-interface {v7}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_15

    .line 431
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 432
    invoke-virtual {v1, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 433
    new-instance v2, Lru/stalker/anomaly/ShopHome$ShelfBg;

    const v3, -0xe1906

    invoke-direct {v2, p0, v3}, Lru/stalker/anomaly/ShopHome$ShelfBg;-><init>(Lru/stalker/anomaly/ShopHome;I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 434
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v2

    invoke-virtual {v1, v3, v9, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 435
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v2, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 436
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 437
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 438
    const-string v2, "sh_i_home"

    const-string v3, "\u0412\u0441\u0435 \u0440\u0430\u0437\u0434\u0435\u043b\u044b"

    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ShopHome;->header(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 439
    new-instance v2, Lru/stalker/anomaly/ShopHome$Flow;

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    const/high16 v4, 0x42e00000    # 112.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    const/high16 v5, 0x42b80000    # 92.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v5

    invoke-direct {v2, v3, v4, v5}, Lru/stalker/anomaly/ShopHome$Flow;-><init>(Landroid/content/Context;II)V

    .line 440
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_14

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    invoke-virtual {v2, v4}, Lru/stalker/anomaly/ShopHome$Flow;->addView(Landroid/view/View;)V

    goto :goto_d

    .line 441
    :cond_14
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_15
    return-object v8
.end method

.method kitsPage()Landroid/view/View;
    .locals 7

    .line 569
    new-instance v0, Lru/stalker/anomaly/SocialViews$Scroll;

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 570
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 v2, 0x1

    .line 571
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v3, 0x41d00000    # 26.0f

    .line 572
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 573
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 574
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    invoke-virtual {v0, v1, v3, v1, v4}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 575
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 576
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 577
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/ShopHome$Host;->kits()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ShopHome$Offer;

    .line 578
    new-instance v4, Lru/stalker/anomaly/ShopHome$BigKit;

    iget-object v5, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v4, p0, v5, v3}, Lru/stalker/anomaly/ShopHome$BigKit;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Lru/stalker/anomaly/ShopHome$Offer;)V

    .line 579
    new-instance v5, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v3}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/ShopHome;Lru/stalker/anomaly/ShopHome$Offer;)V

    invoke-virtual {v4, v5}, Lru/stalker/anomaly/ShopHome$BigKit;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 580
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x43400000    # 192.0f

    invoke-direct {p0, v5}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v5

    const/4 v6, -0x1

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 581
    invoke-direct {p0, v5}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 582
    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 584
    :cond_0
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method synthetic lambda$home$2$ru-stalker-anomaly-ShopHome(Landroid/view/View;)V
    .locals 0

    .line 402
    iget-object p1, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {p1}, Lru/stalker/anomaly/ShopHome$Host;->openMercs()V

    return-void
.end method

.method synthetic lambda$home$3$ru-stalker-anomaly-ShopHome(ILandroid/view/View;)V
    .locals 0

    .line 427
    iget-object p2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ShopHome$Host;->openCat(I)V

    return-void
.end method

.method synthetic lambda$itemTile$7$ru-stalker-anomaly-ShopHome(Lru/stalker/anomaly/ShopPage$Item;Landroid/view/View;)V
    .locals 0

    .line 537
    iget-object p2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ShopHome$Host;->openItem(Lru/stalker/anomaly/ShopPage$Item;)V

    return-void
.end method

.method synthetic lambda$kitTile$9$ru-stalker-anomaly-ShopHome(Lru/stalker/anomaly/ShopHome$Offer;Landroid/view/View;)V
    .locals 0

    .line 562
    iget-object p2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ShopHome$Host;->openOffer(Lru/stalker/anomaly/ShopHome$Offer;)V

    return-void
.end method

.method synthetic lambda$kitsPage$10$ru-stalker-anomaly-ShopHome(Lru/stalker/anomaly/ShopHome$Offer;Landroid/view/View;)V
    .locals 0

    .line 579
    iget-object p2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ShopHome$Host;->openOffer(Lru/stalker/anomaly/ShopHome$Offer;)V

    return-void
.end method

.method synthetic lambda$offerTile$8$ru-stalker-anomaly-ShopHome(Lru/stalker/anomaly/ShopHome$Offer;Landroid/view/View;)V
    .locals 0

    .line 549
    iget-object p2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {p2, p1}, Lru/stalker/anomaly/ShopHome$Host;->openOffer(Lru/stalker/anomaly/ShopHome$Offer;)V

    return-void
.end method

.method synthetic lambda$top$5$ru-stalker-anomaly-ShopHome(I)V
    .locals 1

    .line 479
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v0, p1}, Lru/stalker/anomaly/ShopHome$Host;->openCat(I)V

    return-void
.end method

.method offerBody(Lru/stalker/anomaly/ShopHome$Offer;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v6, p1

    .line 614
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x1

    .line 615
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 616
    new-instance v0, Landroid/widget/FrameLayout;

    iget-object v2, v1, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 617
    new-instance v2, Lru/stalker/anomaly/ShopHome$Art;

    iget-object v3, v1, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    iget-object v4, v6, Lru/stalker/anomaly/ShopHome$Offer;->art:Ljava/lang/String;

    invoke-static {v3, v4}, Lru/stalker/anomaly/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    iget v5, v6, Lru/stalker/anomaly/ShopHome$Offer;->kind:I

    if-nez v5, :cond_0

    const v5, 0x3e99999a    # 0.3f

    goto :goto_0

    :cond_0
    const/high16 v5, 0x3f000000    # 0.5f

    :goto_0
    invoke-direct {v2, v1, v3, v4, v5}, Lru/stalker/anomaly/ShopHome$Art;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Landroid/graphics/Bitmap;F)V

    .line 618
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v9, -0x1

    invoke-direct {v3, v9, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 619
    const-string v2, "\u2715"

    const/high16 v3, 0x41880000    # 17.0f

    const v4, -0xe1906

    invoke-direct {v1, v2, v3, v4, v8}, Lru/stalker/anomaly/ShopHome;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x11

    .line 620
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v10, 0x40800000    # 4.0f

    .line 621
    invoke-direct {v1, v10}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, -0x1000000

    const/4 v11, 0x0

    invoke-virtual {v2, v3, v11, v11, v5}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 622
    new-instance v3, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda5;

    move-object/from16 v5, p2

    invoke-direct {v3, v5}, Lru/stalker/anomaly/ShopHome$$ExternalSyntheticLambda5;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 623
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v5, 0x42280000    # 42.0f

    invoke-direct {v1, v5}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v12

    invoke-direct {v1, v5}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v5

    const v13, 0x800035

    invoke-direct {v3, v12, v5, v13}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 624
    invoke-virtual {v6}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v2

    const/high16 v3, 0x41400000    # 12.0f

    const/4 v12, -0x2

    const/4 v13, 0x0

    if-lez v2, :cond_1

    .line 625
    invoke-virtual {v6}, Lru/stalker/anomaly/ShopHome$Offer;->discount()I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v14, "\u2212"

    invoke-direct {v5, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v5, 0x41700000    # 15.0f

    invoke-direct {v1, v2, v5}, Lru/stalker/anomaly/ShopHome;->badge(Ljava/lang/String;F)Landroid/widget/TextView;

    move-result-object v2

    .line 626
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v14, 0x42080000    # 34.0f

    invoke-direct {v1, v14}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v14

    const v15, 0x800033

    invoke-direct {v5, v12, v14, v15}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 627
    invoke-direct {v1, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v14

    invoke-direct {v1, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v15

    invoke-virtual {v5, v14, v15, v13, v13}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 628
    invoke-virtual {v0, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 630
    :cond_1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    iget v5, v6, Lru/stalker/anomaly/ShopHome$Offer;->kind:I

    if-nez v5, :cond_2

    const/high16 v5, 0x43160000    # 150.0f

    goto :goto_1

    :cond_2
    const/high16 v5, 0x432a0000    # 170.0f

    :goto_1
    invoke-direct {v1, v5}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v5

    invoke-direct {v2, v9, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 632
    new-instance v14, Lru/stalker/anomaly/SocialViews$Scroll;

    iget-object v0, v1, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v14, v0}, Lru/stalker/anomaly/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    .line 633
    invoke-virtual {v14, v13}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/high16 v0, 0x41900000    # 18.0f

    .line 634
    invoke-direct {v1, v0}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v2

    invoke-virtual {v14, v2}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 635
    invoke-virtual {v14, v8}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    .line 636
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v15, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 637
    invoke-virtual {v15, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 638
    invoke-direct {v1, v0}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v2

    const/high16 v5, 0x41000000    # 8.0f

    invoke-direct {v1, v5}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v5

    invoke-direct {v1, v0}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v0

    const/high16 v10, 0x41200000    # 10.0f

    invoke-direct {v1, v10}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    invoke-virtual {v15, v2, v5, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 639
    invoke-virtual {v6}, Lru/stalker/anomaly/ShopHome$Offer;->label()Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0x1168b1

    invoke-direct {v1, v0, v2, v3, v8}, Lru/stalker/anomaly/ShopHome;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const v5, 0x3e23d70a    # 0.16f

    .line 640
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 641
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 642
    iget v0, v6, Lru/stalker/anomaly/ShopHome$Offer;->kind:I

    const/4 v10, 0x2

    if-ne v0, v10, :cond_3

    iget-object v0, v6, Lru/stalker/anomaly/ShopHome$Offer;->name:Ljava/lang/String;

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v5, "\u041c\u0438\u0440: "

    invoke-direct {v10, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    iget-object v0, v6, Lru/stalker/anomaly/ShopHome$Offer;->name:Ljava/lang/String;

    :goto_2
    const/high16 v5, 0x41b80000    # 23.0f

    invoke-direct {v1, v0, v5, v4, v8}, Lru/stalker/anomaly/ShopHome;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const v4, 0x3ca3d70a    # 0.02f

    .line 643
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 644
    invoke-virtual {v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 645
    iget-object v0, v6, Lru/stalker/anomaly/ShopHome$Offer;->desc:Ljava/lang/String;

    const/high16 v4, 0x41500000    # 13.0f

    const v5, -0x3d4931

    invoke-direct {v1, v0, v4, v5, v13}, Lru/stalker/anomaly/ShopHome;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const v4, 0x3f8f5c29    # 1.12f

    .line 646
    invoke-virtual {v0, v11, v4}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 647
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40c00000    # 6.0f

    .line 648
    invoke-direct {v1, v5}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 649
    invoke-virtual {v15, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 650
    iget v0, v6, Lru/stalker/anomaly/ShopHome$Offer;->kind:I

    if-nez v0, :cond_5

    iget-object v0, v6, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    .line 651
    const-string v0, "\u0412 \u041d\u0410\u0411\u041e\u0420\u0415"

    invoke-direct {v1, v0, v2, v3, v8}, Lru/stalker/anomaly/ShopHome;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const v2, 0x3e23d70a    # 0.16f

    .line 652
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 653
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v12, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 654
    invoke-direct {v1, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 655
    invoke-virtual {v15, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v10, v13

    .line 656
    :goto_3
    iget-object v0, v6, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-ge v10, v0, :cond_4

    .line 657
    iget-object v0, v1, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    iget-object v2, v6, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v2, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v0, v2}, Lru/stalker/anomaly/ShopHome$Host;->item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;

    move-result-object v3

    .line 658
    new-instance v0, Lru/stalker/anomaly/ShopHome$KitLine;

    iget-object v2, v1, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    iget-object v4, v6, Lru/stalker/anomaly/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-object v5, v6, Lru/stalker/anomaly/ShopHome$Offer;->itemN:Ljava/util/List;

    invoke-interface {v5, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/ShopHome$KitLine;-><init>(Lru/stalker/anomaly/ShopHome;Landroid/content/Context;Lru/stalker/anomaly/ShopPage$Item;Ljava/lang/String;I)V

    .line 659
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42200000    # 40.0f

    invoke-direct {v1, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    invoke-direct {v2, v9, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40800000    # 4.0f

    .line 660
    invoke-direct {v1, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 661
    invoke-virtual {v15, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 663
    :cond_4
    iget v0, v6, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    iget v2, v6, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    if-le v0, v2, :cond_5

    .line 664
    iget v0, v6, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    int-to-long v2, v0

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v0

    iget v2, v6, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    iget v3, v6, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    sub-int/2addr v2, v3

    int-to-long v2, v2

    invoke-static {v2, v3}, Lru/stalker/anomaly/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    iget v3, v6, Lru/stalker/anomaly/ShopHome$Offer;->old:I

    iget v4, v6, Lru/stalker/anomaly/ShopHome$Offer;->price:I

    sub-int/2addr v3, v4

    int-to-long v3, v3

    const-string v5, "\u0436\u0435\u0442\u043e\u043d\u0430"

    const-string v6, "\u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    .line 665
    const-string v10, "\u0436\u0435\u0442\u043e\u043d"

    invoke-static {v3, v4, v10, v5, v6}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041e\u0442\u0434\u0435\u043b\u044c\u043d\u043e \u044d\u0442\u0438 \u0432\u0435\u0449\u0438 \u0441\u0442\u043e\u044f\u0442 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2014 \u0432\u044b \u044d\u043a\u043e\u043d\u043e\u043c\u0438\u0442\u0435 "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41480000    # 12.5f

    const v3, -0x633496

    .line 664
    invoke-direct {v1, v0, v2, v3, v8}, Lru/stalker/anomaly/ShopHome;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 666
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 667
    invoke-direct {v1, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 668
    invoke-virtual {v15, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 671
    :cond_5
    invoke-virtual {v14, v15}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 672
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v9, v13, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v7
.end method

.method onHide()V
    .locals 1

    .line 341
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->carousel:Lru/stalker/anomaly/ShopHome$Carousel;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$Carousel;->stop()V

    :cond_0
    return-void
.end method

.method onShow()V
    .locals 1

    .line 339
    iget-object v0, p0, Lru/stalker/anomaly/ShopHome;->carousel:Lru/stalker/anomaly/ShopHome$Carousel;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lru/stalker/anomaly/ShopHome$Carousel;->start()V

    :cond_0
    return-void
.end method

.method servicesPage()Landroid/view/View;
    .locals 13

    .line 589
    new-instance v0, Lru/stalker/anomaly/SocialViews$Scroll;

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Lru/stalker/anomaly/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 590
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/4 v2, 0x1

    .line 591
    invoke-virtual {v0, v2}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    const/high16 v3, 0x41d00000    # 26.0f

    .line 592
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 593
    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->setClipToPadding(Z)V

    const/high16 v3, 0x40000000    # 2.0f

    .line 594
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    invoke-virtual {v0, v1, v3, v1, v4}, Landroid/widget/ScrollView;->setPadding(IIII)V

    .line 595
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {v6, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 596
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 597
    new-instance v1, Lru/stalker/anomaly/ShopHome$Flow;

    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    const/high16 v3, 0x43200000    # 160.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v4

    const/high16 v11, 0x43480000    # 200.0f

    invoke-direct {p0, v11}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v5

    invoke-direct {v1, v2, v4, v5}, Lru/stalker/anomaly/ShopHome$Flow;-><init>(Landroid/content/Context;II)V

    .line 598
    iget-object v2, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/ShopHome$Host;->services()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ShopHome$Offer;

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ShopHome;->offerTile(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopHome$Tile;

    move-result-object v4

    invoke-virtual {v1, v4}, Lru/stalker/anomaly/ShopHome$Flow;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 599
    :cond_0
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v12, -0x2

    invoke-direct {v2, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 600
    iget-object v1, p0, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v1}, Lru/stalker/anomaly/ShopHome$Host;->peace()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    .line 601
    const-string v9, "\u041d\u0430\u043b\u0430\u0436\u0438\u0432\u0430\u0435\u0442 \u043e\u0442\u043d\u043e\u0448\u0435\u043d\u0438\u044f \u0441 \u0431\u043e\u0439\u0446\u0430\u043c\u0438. \u0421\u044e\u0436\u0435\u0442\u043d\u044b\u0435 \u043f\u0440\u0430\u0432\u0438\u043b\u0430 \u0434\u0435\u0439\u0441\u0442\u0432\u0443\u044e\u0442."

    const/4 v10, 0x0

    const-string v7, "sh_i_peace"

    const-string v8, "\u041c\u0438\u0440 \u0441 \u0433\u0440\u0443\u043f\u043f\u0438\u0440\u043e\u0432\u043a\u0430\u043c\u0438"

    move-object v5, p0

    invoke-direct/range {v5 .. v10}, Lru/stalker/anomaly/ShopHome;->header(Landroid/widget/LinearLayout;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 602
    new-instance v1, Lru/stalker/anomaly/ShopHome$Flow;

    iget-object v2, v5, Lru/stalker/anomaly/ShopHome;->ctx:Landroid/content/Context;

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v3

    invoke-direct {p0, v11}, Lru/stalker/anomaly/ShopHome;->px(F)I

    move-result v7

    invoke-direct {v1, v2, v3, v7}, Lru/stalker/anomaly/ShopHome$Flow;-><init>(Landroid/content/Context;II)V

    .line 603
    iget-object v2, v5, Lru/stalker/anomaly/ShopHome;->host:Lru/stalker/anomaly/ShopHome$Host;

    invoke-interface {v2}, Lru/stalker/anomaly/ShopHome$Host;->peace()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ShopHome$Offer;

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ShopHome;->offerTile(Lru/stalker/anomaly/ShopHome$Offer;)Lru/stalker/anomaly/ShopHome$Tile;

    move-result-object v3

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/ShopHome$Flow;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 604
    :cond_1
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_2
    move-object v5, p0

    .line 606
    :goto_2
    invoke-virtual {v0, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method
