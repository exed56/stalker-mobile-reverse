.class final Lru/stalker/cop/Armory;
.super Landroid/widget/FrameLayout;
.source "Armory.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/Armory$Host;,
        Lru/stalker/cop/Armory$StageBg;,
        Lru/stalker/cop/Armory$IconStage;,
        Lru/stalker/cop/Armory$PanelBg;,
        Lru/stalker/cop/Armory$Row;,
        Lru/stalker/cop/Armory$StatLine;,
        Lru/stalker/cop/Armory$IconView;,
        Lru/stalker/cop/Armory$Mini;,
        Lru/stalker/cop/Armory$PackTile;,
        Lru/stalker/cop/Armory$Underline;
    }
.end annotation


# static fields
.field static final CAT_BAGS:I = 0x64

.field static final CAT_HOME:I = 0x66

.field static final CAT_KITS:I = 0x67

.field static final CAT_MERCS:I = 0x69

.field private static final CAT_MORE:I = 0x65

.field static final CAT_SERVICES:I = 0x68

.field private static final MORE:[I

.field private static final ORDER:[I


# instance fields
.field private actorH:I

.field private actorTop:I

.field private final balanceView:Landroid/widget/TextView;

.field private boxL:I

.field private boxW_:I

.field private cat:I

.field private final chipRow:Landroid/widget/LinearLayout;

.field private final chipScroll:Landroid/widget/HorizontalScrollView;

.field private cmp:Lru/stalker/cop/ShopPage$Item;

.field private final ctx:Landroid/content/Context;

.field private cur:Lru/stalker/cop/ShopPage$Item;

.field private h:I

.field private final homeAction:Landroid/widget/LinearLayout;

.field private final homeCats:Landroid/widget/LinearLayout;

.field private homeMode:Z

.field private final homeTitle:Landroid/widget/LinearLayout;

.field private homeTop:Lru/stalker/cop/ShopPage$Item;

.field private final host:Lru/stalker/cop/Armory$Host;

.field private final iconStage:Lru/stalker/cop/Armory$IconStage;

.field private itemH:I

.field private itemTop:I

.field private final kitBar:Landroid/widget/LinearLayout;

.field private final kitItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/cop/ShopPage$Item;",
            ">;"
        }
    .end annotation
.end field

.field private kitQty:[I

.field private final left:Landroid/widget/LinearLayout;

.field private final list:Landroid/widget/LinearLayout;

.field private listHead:Landroid/widget/TextView;

.field private final listScroll:Landroid/widget/ScrollView;

.field private mercWeapon:I

.field private model:Lru/stalker/cop/ModelView;

.field private final modelBox:Landroid/widget/FrameLayout;

.field private modelItem:Z

.field private modelShown:Z

.field private final modelTimeout:Ljava/lang/Runnable;

.field private modelVisual:Ljava/lang/String;

.field private pH:I

.field private pLw:I

.field private pM:I

.field private pRw:I

.field private pSl:I

.field private pSr:I

.field private pTop:I

.field private final paint:Landroid/graphics/Paint;

.field private qty:I

.field private right:Landroid/widget/LinearLayout;

.field private selTab:Landroid/view/View;

.field private sort:I

.field private final spinHint:Landroid/widget/TextView;

.field private final stage:Lru/stalker/cop/Armory$StageBg;

.field private sub:I

.field private final tabRow:Landroid/widget/LinearLayout;

.field private final tabScroll:Landroid/widget/HorizontalScrollView;

.field private final top:Landroid/widget/LinearLayout;

.field private u:F

.field private final ui:Landroid/os/Handler;

.field private w:I


# direct methods
.method public static synthetic $r8$lambda$dF7CD-MS0Pkr8jqlz84mtYnRazw(Lru/stalker/cop/Armory;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/Armory;->place()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetctx(Lru/stalker/cop/Armory;)Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/cop/Armory;)I
    .locals 0

    iget p0, p0, Lru/stalker/cop/Armory;->h:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethost(Lru/stalker/cop/Armory;)Lru/stalker/cop/Armory$Host;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetpaint(Lru/stalker/cop/Armory;)Landroid/graphics/Paint;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/Armory;->paint:Landroid/graphics/Paint;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetw(Lru/stalker/cop/Armory;)I
    .locals 0

    iget p0, p0, Lru/stalker/cop/Armory;->w:I

    return p0
.end method

.method static bridge synthetic -$$Nest$mU(Lru/stalker/cop/Armory;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->U(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mdrawArtCell(Lru/stalker/cop/Armory;Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/cop/Armory;->drawArtCell(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smaccent(Lru/stalker/cop/ShopPage$Item;)I
    .locals 0

    invoke-static {p0}, Lru/stalker/cop/Armory;->accent(Lru/stalker/cop/ShopPage$Item;)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smdailyName(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/cop/Armory;->dailyName(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smtagOf(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/cop/Armory;->tagOf(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x6

    .line 114
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lru/stalker/cop/Armory;->MORE:[I

    const/16 v0, 0xb

    .line 118
    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lru/stalker/cop/Armory;->ORDER:[I

    return-void

    :array_0
    .array-data 4
        0x8
        0x5
        0x6
        0x4
        0x9
        0xa
    .end array-data

    :array_1
    .array-data 4
        0x66
        0x0
        0x2
        0x64
        0x7
        0x1
        0x3
        0x65
        0x69
        0x68
        0x67
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/cop/Armory$Host;)V
    .locals 12

    .line 156
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 122
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cop/Armory;->ui:Landroid/os/Handler;

    .line 123
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/cop/Armory;->paint:Landroid/graphics/Paint;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 137
    iput v0, p0, Lru/stalker/cop/Armory;->u:F

    const/4 v1, -0x1

    .line 148
    iput v1, p0, Lru/stalker/cop/Armory;->cat:I

    const/4 v2, 0x0

    iput v2, p0, Lru/stalker/cop/Armory;->sub:I

    iput v2, p0, Lru/stalker/cop/Armory;->sort:I

    const/4 v3, 0x1

    .line 150
    iput v3, p0, Lru/stalker/cop/Armory;->qty:I

    .line 153
    new-instance v4, Lru/stalker/cop/Armory$$ExternalSyntheticLambda11;

    invoke-direct {v4, p0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda11;-><init>(Lru/stalker/cop/Armory;)V

    iput-object v4, p0, Lru/stalker/cop/Armory;->modelTimeout:Ljava/lang/Runnable;

    .line 1093
    iput v1, p0, Lru/stalker/cop/Armory;->mercWeapon:I

    .line 1282
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    .line 1283
    new-array v4, v2, [I

    iput-object v4, p0, Lru/stalker/cop/Armory;->kitQty:[I

    .line 157
    iput-object p1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    .line 158
    iput-object p2, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    .line 159
    invoke-virtual {p0, v3}, Lru/stalker/cop/Armory;->setClickable(Z)V

    const v4, -0xf4f5f8

    .line 160
    invoke-virtual {p0, v4}, Lru/stalker/cop/Armory;->setBackgroundColor(I)V

    .line 162
    new-instance v4, Lru/stalker/cop/Armory$StageBg;

    invoke-direct {v4, p0, p1}, Lru/stalker/cop/Armory$StageBg;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;)V

    iput-object v4, p0, Lru/stalker/cop/Armory;->stage:Lru/stalker/cop/Armory$StageBg;

    .line 163
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    new-instance v4, Lru/stalker/cop/Armory$IconStage;

    invoke-direct {v4, p0, p1}, Lru/stalker/cop/Armory$IconStage;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;)V

    iput-object v4, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    .line 165
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lru/stalker/cop/Armory;->modelBox:Landroid/widget/FrameLayout;

    .line 167
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, v5}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lru/stalker/cop/Armory;->top:Landroid/widget/LinearLayout;

    .line 171
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 172
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 173
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 174
    const-string v7, "\u041c\u0410\u0413\u0410\u0417\u0418\u041d"

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    sget-object v7, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v7, -0xc183a

    .line 176
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v7, 0x11

    .line 177
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    const v8, 0x3e0f5c29    # 0.14f

    .line 178
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 v9, 0x0

    const/high16 v10, -0x1000000

    const/high16 v11, 0x40400000    # 3.0f

    .line 179
    invoke-virtual {v6, v11, v9, v0, v10}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 180
    new-instance v9, Lru/stalker/cop/ShopHome$FrameBg;

    sget-object v10, Lru/stalker/cop/ShopHome;->TITLE:Lru/stalker/cop/ShopHome$Frame;

    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v9, p1, v10, v11}, Lru/stalker/cop/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/cop/ShopHome$Frame;F)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 181
    new-instance v9, Lru/stalker/cop/Armory$$ExternalSyntheticLambda12;

    invoke-direct {v9, p0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cop/Armory;)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 183
    new-instance v6, Landroid/widget/HorizontalScrollView;

    invoke-direct {v6, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lru/stalker/cop/Armory;->tabScroll:Landroid/widget/HorizontalScrollView;

    .line 184
    invoke-virtual {v6, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 185
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lru/stalker/cop/Armory;->tabRow:Landroid/widget/LinearLayout;

    .line 186
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 187
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 188
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v2, v1, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lru/stalker/cop/Armory;->balanceView:Landroid/widget/TextView;

    .line 190
    sget-object v9, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/16 v9, -0x7e86

    .line 191
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 192
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 193
    new-instance v9, Lru/stalker/cop/ShopHome$FrameBg;

    sget-object v10, Lru/stalker/cop/ShopHome;->BALANCE:Lru/stalker/cop/ShopHome$Frame;

    const/high16 v11, 0x41000000    # 8.0f

    invoke-direct {v9, p1, v10, v11}, Lru/stalker/cop/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/cop/ShopHome$Frame;F)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 194
    new-instance v9, Lru/stalker/cop/Armory$$ExternalSyntheticLambda13;

    invoke-direct {v9, p2}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda13;-><init>(Lru/stalker/cop/Armory$Host;)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 195
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 196
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 197
    const-string v9, "\u2715"

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 198
    sget-object v9, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v9, -0x16203a

    .line 199
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 200
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 201
    new-instance v9, Lru/stalker/cop/Armory$$ExternalSyntheticLambda14;

    invoke-direct {v9, p2}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cop/Armory$Host;)V

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 202
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 203
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p2, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, v4, p2}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 206
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p2}, Lru/stalker/cop/Armory;->glass(Landroid/view/View;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lru/stalker/cop/Armory;->left:Landroid/widget/LinearLayout;

    .line 207
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 208
    new-instance v4, Landroid/widget/HorizontalScrollView;

    invoke-direct {v4, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lru/stalker/cop/Armory;->chipScroll:Landroid/widget/HorizontalScrollView;

    .line 209
    invoke-virtual {v4, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 210
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lru/stalker/cop/Armory;->chipRow:Landroid/widget/LinearLayout;

    .line 211
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 212
    invoke-virtual {v4, v6}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 213
    new-instance v6, Landroid/widget/TextView;

    invoke-direct {v6, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lru/stalker/cop/Armory;->listHead:Landroid/widget/TextView;

    .line 214
    sget-object v9, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 215
    iget-object v6, p0, Lru/stalker/cop/Armory;->listHead:Landroid/widget/TextView;

    const v9, -0x1d7176

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setTextColor(I)V

    .line 216
    iget-object v6, p0, Lru/stalker/cop/Armory;->listHead:Landroid/widget/TextView;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 217
    iget-object v6, p0, Lru/stalker/cop/Armory;->listHead:Landroid/widget/TextView;

    invoke-virtual {p2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 218
    invoke-virtual {p2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 219
    new-instance v4, Lru/stalker/cop/SocialViews$Scroll;

    invoke-direct {v4, p1}, Lru/stalker/cop/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lru/stalker/cop/Armory;->listScroll:Landroid/widget/ScrollView;

    .line 220
    invoke-virtual {v4, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/16 v6, 0x18

    .line 221
    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    .line 222
    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    .line 223
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v6, p0, Lru/stalker/cop/Armory;->list:Landroid/widget/LinearLayout;

    .line 224
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 225
    invoke-virtual {v4, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 226
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v1, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 227
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v0}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 230
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p2}, Lru/stalker/cop/Armory;->glass(Landroid/view/View;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    .line 231
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 232
    iget-object p2, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v0}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 235
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {p0, p2}, Lru/stalker/cop/Armory;->glass(Landroid/view/View;)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    .line 236
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 237
    invoke-virtual {p2, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v0, 0x8

    .line 238
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 239
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v1}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 241
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/cop/Armory;->spinHint:Landroid/widget/TextView;

    .line 242
    sget-object v1, Lru/stalker/cop/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v1, -0x33172340

    .line 243
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 244
    const-string v1, "\u27f2 \u043a\u0440\u0443\u0442\u0438\u0442\u0435 \u043f\u0430\u043b\u044c\u0446\u0435\u043c \u00b7 \u0434\u0432\u0443\u043c\u044f \u043f\u0430\u043b\u044c\u0446\u0430\u043c\u0438 \u2014 \u0431\u043b\u0438\u0436\u0435"

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 245
    invoke-virtual {p2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 246
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 247
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v1, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v1}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 249
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/cop/Armory;->homeTitle:Landroid/widget/LinearLayout;

    .line 250
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 251
    invoke-virtual {p2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 252
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 253
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v1}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 254
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/cop/Armory;->homeAction:Landroid/widget/LinearLayout;

    .line 255
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 256
    invoke-virtual {p2, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 257
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 258
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v2, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, v1}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 259
    new-instance p2, Landroid/widget/LinearLayout;

    invoke-direct {p2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/cop/Armory;->homeCats:Landroid/widget/LinearLayout;

    .line 260
    invoke-virtual {p2, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 261
    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 262
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v2, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, p1}, Lru/stalker/cop/Armory;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private U(F)I
    .locals 1

    .line 356
    iget v0, p0, Lru/stalker/cop/Armory;->u:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static accent(Lru/stalker/cop/ShopPage$Item;)I
    .locals 1

    .line 1060
    iget v0, p0, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz v0, :cond_0

    const p0, -0x1aacc3

    return p0

    .line 1061
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    if-eqz v0, :cond_3

    .line 1062
    iget-object v0, p0, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    iget v0, v0, Lru/stalker/cop/ShopHome$Offer;->kind:I

    if-nez v0, :cond_1

    const p0, -0x837a0

    return p0

    :cond_1
    iget-object p0, p0, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    iget p0, p0, Lru/stalker/cop/ShopHome$Offer;->kind:I

    const/4 v0, 0x2

    if-ne p0, v0, :cond_2

    const p0, -0x713a01

    return p0

    :cond_2
    const p0, -0xc03740

    return p0

    .line 1063
    :cond_3
    sget-object v0, Lru/stalker/cop/ShopPage;->TIER_COLOR:[I

    iget p0, p0, Lru/stalker/cop/ShopPage$Item;->tier:I

    aget p0, v0, p0

    return p0
.end method

.method private addDailyCard(Landroid/widget/LinearLayout;)V
    .locals 10

    .line 2332
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 2333
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 2334
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2335
    invoke-direct {p0}, Lru/stalker/cop/Armory;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 2336
    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    invoke-virtual {v0, v3, v1, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2337
    new-instance v3, Landroid/widget/ImageView;

    iget-object v4, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 2338
    iget-object v4, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    const-string v5, "sh_i_med"

    invoke-static {v4, v5}, Lru/stalker/cop/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 2339
    sget-object v4, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 2340
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42200000    # 40.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    const/high16 v6, 0x42300000    # 44.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2341
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 2342
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2343
    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-virtual {v3, v2, v1, v1, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v2, 0x41500000    # 13.0f

    const v5, -0xd8d95

    .line 2344
    const-string v6, "\u0415\u0416\u0415\u0414\u041d\u0415\u0412\u041d\u042b\u0419 \u0422\u0410\u0419\u041d\u0418\u041a"

    invoke-direct {p0, v6, v2, v5, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v5, 0x41300000    # 11.0f

    const v6, -0x646d81

    .line 2345
    const-string v7, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u043c\u2026"

    invoke-direct {p0, v7, v5, v6, v1}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const/4 v6, 0x2

    .line 2346
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2347
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2348
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2349
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v2, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, -0xe5edfa

    .line 2350
    const-string v3, "\u0417\u0410\u0411\u0420\u0410\u0422\u042c"

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v3, v6, v2, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x11

    .line 2351
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 2352
    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v9

    invoke-virtual {v2, v4, v8, v3, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2353
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 2354
    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v4, -0xdbbc5

    .line 2355
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 2356
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/16 v3, 0x8

    .line 2357
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2358
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2359
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42700000    # 60.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    const/4 v7, -0x1

    invoke-direct {v3, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2360
    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2361
    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2362
    new-instance p1, Lru/stalker/cop/Armory$1;

    invoke-direct {p1, p0, v5, v2}, Lru/stalker/cop/Armory$1;-><init>(Lru/stalker/cop/Armory;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 2384
    new-instance v0, Lru/stalker/cop/Armory$$ExternalSyntheticLambda4;

    invoke-direct {v0, p0, v2, p1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda4;-><init>(Lru/stalker/cop/Armory;Landroid/widget/TextView;Ljava/util/function/Consumer;)V

    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2389
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0, v1, p1}, Lru/stalker/cop/Armory$Host;->daily(ZLjava/util/function/Consumer;)V

    return-void
.end method

.method private addKit(Ljava/util/List;[Ljava/lang/String;I)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[I>;[",
            "Ljava/lang/String;",
            "I)V"
        }
    .end annotation

    .line 1366
    array-length v0, p2

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_1

    aget-object v2, p2, v1

    .line 1367
    iget-object v3, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v3, v2}, Lru/stalker/cop/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 1368
    iget-object v3, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-direct {p0, v3, v2}, Lru/stalker/cop/Armory;->contains(Ljava/util/List;Lru/stalker/cop/ShopPage$Item;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 1369
    iget-object p2, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {p2, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1370
    iget p2, v2, Lru/stalker/cop/ShopPage$Item;->maxQty:I

    invoke-static {p3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private ammoFor(Lru/stalker/cop/ShopPage$Item;)V
    .locals 12

    .line 862
    const-string v0, "ammo_class"

    invoke-virtual {p1, v0}, Lru/stalker/cop/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    goto/16 :goto_5

    .line 864
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 865
    const-string v1, ","

    invoke-virtual {p1, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p1, v3

    .line 866
    iget-object v5, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v5, v4}, Lru/stalker/cop/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v4

    if-eqz v4, :cond_1

    .line 867
    invoke-direct {p0, v0, v4}, Lru/stalker/cop/Armory;->contains(Ljava/util/List;Lru/stalker/cop/ShopPage$Item;)Z

    move-result v5

    if-nez v5, :cond_1

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 868
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x2

    if-lt v4, v5, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 870
    :cond_3
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_4

    goto/16 :goto_5

    :cond_4
    const/high16 p1, 0x41380000    # 11.5f

    const v1, -0x404b64

    .line 871
    const-string v3, "\u041f\u0410\u0422\u0420\u041e\u041d\u042b \u041a \u041d\u0415\u041c\u0423"

    const/4 v4, 0x1

    invoke-direct {p0, v3, p1, v1, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v1, 0x3df5c28f    # 0.12f

    .line 872
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 873
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41100000    # 9.0f

    .line 874
    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v5, 0x40800000    # 4.0f

    .line 875
    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 876
    iget-object v6, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v6, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 877
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/ShopPage$Item;

    .line 878
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v6, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v1, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 879
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 880
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 881
    invoke-direct {p0}, Lru/stalker/cop/Armory;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v6

    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x40c00000    # 6.0f

    .line 882
    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    invoke-virtual {v1, v7, v2, v8, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 883
    new-instance v7, Lru/stalker/cop/Armory$IconView;

    iget-object v8, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v7, p0, v8, v0}, Lru/stalker/cop/Armory$IconView;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Item;)V

    .line 884
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42200000    # 40.0f

    invoke-direct {p0, v9}, Lru/stalker/cop/Armory;->U(F)I

    move-result v9

    const/high16 v10, 0x42080000    # 34.0f

    invoke-direct {p0, v10}, Lru/stalker/cop/Armory;->U(F)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 885
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 886
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 887
    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    invoke-virtual {v7, v6, v2, v8, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 888
    iget-object v6, v0, Lru/stalker/cop/ShopPage$Item;->name:Ljava/lang/String;

    const v8, -0x1c263e

    const/high16 v9, 0x41400000    # 12.0f

    invoke-direct {p0, v6, v9, v8, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 889
    invoke-virtual {v6, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 890
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 891
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 892
    const-string v6, "box_size"

    invoke-virtual {v0, v6}, Lru/stalker/cop/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    if-lez v6, :cond_5

    .line 893
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u0448\u0442. \u0432 \u043f\u0430\u0447\u043a\u0435 \u00b7 "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_3

    :cond_5
    const-string v6, ""

    :goto_3
    iget v8, v0, Lru/stalker/cop/ShopPage$Item;->price:I

    int-to-long v10, v8

    invoke-static {v10, v11}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u0437\u0430 \u043f\u0430\u0447\u043a\u0443"

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v8, 0x41280000    # 10.5f

    const v10, -0x646d81

    invoke-direct {p0, v6, v8, v10, v2}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 894
    new-instance v6, Lru/stalker/cop/Armory$$ExternalSyntheticLambda0;

    invoke-direct {v6, p0, v0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 895
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v3, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 896
    const-string v6, "\u041a\u0423\u041f\u0418\u0422\u042c"

    const v7, -0xe2ebfb

    invoke-direct {p0, v6, v9, v7, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const/16 v7, 0x11

    .line 897
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 898
    new-instance v7, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v7}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v8, 0x40a00000    # 5.0f

    .line 899
    invoke-direct {p0, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v8, -0x1db7c0

    .line 900
    invoke-virtual {v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 901
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 902
    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-virtual {v6, v8, v2, v7, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 903
    iget-object v7, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v7}, Lru/stalker/cop/Armory$Host;->balance()J

    move-result-wide v7

    const-wide/16 v9, 0x0

    cmp-long v9, v7, v9

    if-ltz v9, :cond_6

    .line 904
    iget v9, v0, Lru/stalker/cop/ShopPage$Item;->price:I

    int-to-long v9, v9

    cmp-long v7, v9, v7

    if-lez v7, :cond_6

    const v7, 0x3f0ccccd    # 0.55f

    .line 905
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setAlpha(F)V

    .line 906
    new-instance v7, Lru/stalker/cop/Armory$$ExternalSyntheticLambda1;

    invoke-direct {v7, p0, v0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_4

    .line 907
    :cond_6
    new-instance v7, Lru/stalker/cop/Armory$$ExternalSyntheticLambda2;

    invoke-direct {v7, p0, v0, v6}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;Landroid/widget/TextView;)V

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 908
    :goto_4
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41e00000    # 28.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-direct {v0, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 909
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42300000    # 44.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    const/4 v7, -0x1

    invoke-direct {v0, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 910
    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    iput v6, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 911
    iget-object v6, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_2

    :cond_7
    :goto_5
    return-void
.end method

.method private bagKgOf(Lru/stalker/cop/ShopPage$Item;)I
    .locals 3

    .line 1849
    iget-object p1, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 1850
    array-length v0, p1

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-le v0, v2, :cond_0

    aget-object p1, p1, v2

    invoke-static {p1}, Lru/stalker/cop/Armory;->parse(Ljava/lang/String;)I

    move-result p1

    goto :goto_0

    :cond_0
    move p1, v1

    :goto_0
    if-ne p1, v2, :cond_1

    const/16 p1, 0xa

    return p1

    :cond_1
    const/4 v0, 0x2

    if-ne p1, v0, :cond_2

    const/16 p1, 0x14

    return p1

    :cond_2
    const/4 v0, 0x3

    if-ne p1, v0, :cond_3

    const/16 p1, 0x23

    return p1

    :cond_3
    const/4 v0, 0x4

    if-ne p1, v0, :cond_4

    const/16 p1, 0x32

    return p1

    :cond_4
    return v1
.end method

.method private bagStats(Lru/stalker/cop/ShopPage$Item;)V
    .locals 14

    .line 841
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->bagKg()I

    move-result v0

    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->bagKgOf(Lru/stalker/cop/ShopPage$Item;)I

    move-result p1

    .line 842
    const-string v1, "\u041f\u0415\u0420\u0415\u041d\u041e\u0421\u041a\u0410"

    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x404b64

    const/4 v4, 0x1

    invoke-direct {p0, v1, v2, v3, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v3, 0x3df5c28f    # 0.12f

    .line 843
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 844
    iget-object v3, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 846
    const-string v1, " \u043a\u0433"

    const-string v3, "+"

    if-lez v0, :cond_0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_0
    const-string v5, "\u0431\u0435\u0437 \u0440\u044e\u043a\u0437\u0430\u043a\u0430"

    :goto_0
    const-string v6, "\u0421\u0435\u0439\u0447\u0430\u0441"

    filled-new-array {v6, v5}, [Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "\u0421 \u044d\u0442\u0438\u043c \u0440\u044e\u043a\u0437\u0430\u043a\u043e\u043c"

    filled-new-array {v3, v1}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {v5, v1}, [[Ljava/lang/String;

    move-result-object v1

    int-to-float v0, v0

    const/high16 v3, 0x42480000    # 50.0f

    div-float/2addr v0, v3

    int-to-float p1, p1

    div-float/2addr p1, v3

    const/4 v3, 0x2

    .line 849
    new-array v5, v3, [F

    const/4 v6, 0x0

    aput v0, v5, v6

    aput p1, v5, v4

    move p1, v6

    :goto_1
    const/4 v0, -0x1

    if-ge p1, v3, :cond_3

    .line 851
    new-instance v10, Lru/stalker/cop/ShopPage$Row;

    aget-object v7, v1, p1

    aget-object v8, v7, v6

    aget-object v7, v7, v4

    const v9, 0x3d23d70a    # 0.04f

    aget v11, v5, p1

    invoke-static {v9, v11}, Ljava/lang/Math;->max(FF)F

    move-result v9

    const v11, -0x702396

    const v12, -0x646d81

    if-ne p1, v4, :cond_1

    move v13, v11

    goto :goto_2

    :cond_1
    move v13, v12

    :goto_2
    invoke-direct {v10, v8, v7, v9, v13}, Lru/stalker/cop/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    .line 852
    iget-object v13, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    new-instance v7, Lru/stalker/cop/Armory$StatLine;

    iget-object v9, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    if-ne p1, v4, :cond_2

    move v12, v11

    :cond_2
    const/high16 v11, -0x40800000    # -1.0f

    move-object v8, p0

    invoke-direct/range {v7 .. v12}, Lru/stalker/cop/Armory$StatLine;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Row;FI)V

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x41b00000    # 22.0f

    invoke-direct {p0, v10}, Lru/stalker/cop/Armory;->U(F)I

    move-result v10

    invoke-direct {v9, v0, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v7, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_1

    :cond_3
    move-object v8, p0

    .line 854
    const-string p1, "\u0414\u0435\u0439\u0441\u0442\u0432\u0443\u0435\u0442 \u0432 \u043a\u0430\u0436\u0434\u043e\u043c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0438 \u044d\u0442\u043e\u0439 \u0438\u0433\u0440\u044b \u0438 \u043d\u0435 \u043f\u0440\u043e\u043f\u0430\u0434\u0451\u0442 \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0438."

    const v1, -0x474b5e

    invoke-direct {p0, p1, v2, v1, v6}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 855
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v0, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v0, 0x40c00000    # 6.0f

    .line 856
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v0

    iput v0, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 857
    iget-object v0, v8, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private bigPhone()Z
    .locals 7

    const/4 v0, 0x0

    .line 1742
    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    const-string v2, "activity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 1743
    new-instance v2, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v2}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 1744
    invoke-virtual {v1, v2}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1745
    iget-wide v3, v2, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide v5, 0x1c0000000L

    cmp-long v1, v3, v5

    if-ltz v1, :cond_0

    iget-boolean v1, v2, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    const/4 v0, 0x1

    :catchall_0
    :cond_0
    return v0
.end method

.method private buildChips()V
    .locals 11

    .line 569
    iget-object v0, p0, Lru/stalker/cop/Armory;->chipRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 570
    iget-object v0, p0, Lru/stalker/cop/Armory;->chipRow:Landroid/widget/LinearLayout;

    const/high16 v1, 0x41000000    # 8.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 571
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    const/4 v1, 0x0

    const/16 v2, 0x64

    if-eq v0, v2, :cond_1

    invoke-static {v0}, Lru/stalker/cop/Armory;->isOfferCat(I)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget v3, p0, Lru/stalker/cop/Armory;->cat:I

    invoke-interface {v0, v3}, Lru/stalker/cop/Armory$Host;->subs(I)[Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_1
    :goto_0
    new-array v0, v1, [Ljava/lang/String;

    .line 572
    :goto_1
    iget v3, p0, Lru/stalker/cop/Armory;->cat:I

    invoke-static {v3}, Lru/stalker/cop/Armory;->isMore(I)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_4

    .line 573
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->cats()[Ljava/lang/String;

    move-result-object v0

    .line 574
    sget-object v2, Lru/stalker/cop/Armory;->MORE:[I

    array-length v3, v2

    move v5, v1

    :goto_2
    if-ge v5, v3, :cond_9

    aget v6, v2, v5

    .line 575
    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->hasItems(I)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_4

    .line 577
    :cond_2
    iget-object v7, p0, Lru/stalker/cop/Armory;->chipRow:Landroid/widget/LinearLayout;

    aget-object v8, v0, v6

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v9}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    iget v9, p0, Lru/stalker/cop/Armory;->cat:I

    if-ne v6, v9, :cond_3

    move v9, v4

    goto :goto_3

    :cond_3
    move v9, v1

    :goto_3
    new-instance v10, Lru/stalker/cop/Armory$$ExternalSyntheticLambda22;

    invoke-direct {v10, p0, v6}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda22;-><init>(Lru/stalker/cop/Armory;I)V

    invoke-direct {p0, v8, v9, v10}, Lru/stalker/cop/Armory;->chip(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 579
    :cond_4
    array-length v3, v0

    if-le v3, v4, :cond_7

    move v2, v1

    .line 580
    :goto_5
    array-length v3, v0

    if-ge v2, v3, :cond_9

    .line 581
    aget-object v3, v0, v2

    if-nez v3, :cond_5

    goto :goto_7

    .line 583
    :cond_5
    iget-object v5, p0, Lru/stalker/cop/Armory;->chipRow:Landroid/widget/LinearLayout;

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    iget v6, p0, Lru/stalker/cop/Armory;->sub:I

    if-ne v2, v6, :cond_6

    move v6, v4

    goto :goto_6

    :cond_6
    move v6, v1

    :goto_6
    new-instance v7, Lru/stalker/cop/Armory$$ExternalSyntheticLambda23;

    invoke-direct {v7, p0, v2}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda23;-><init>(Lru/stalker/cop/Armory;I)V

    invoke-direct {p0, v3, v6, v7}, Lru/stalker/cop/Armory;->chip(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_7
    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    .line 585
    :cond_7
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    if-eq v0, v2, :cond_a

    invoke-static {v0}, Lru/stalker/cop/Armory;->isOfferCat(I)Z

    move-result v0

    if-nez v0, :cond_a

    .line 586
    const-string v0, "\u0414\u041e\u0420\u041e\u0416\u0415"

    const-string v2, "\u0425\u0418\u0422\u042b"

    const-string v3, "\u0414\u0415\u0428\u0415\u0412\u041b\u0415"

    filled-new-array {v3, v0, v2}, [Ljava/lang/String;

    move-result-object v0

    move v2, v1

    :goto_8
    const/4 v3, 0x3

    if-ge v2, v3, :cond_9

    .line 589
    iget-object v3, p0, Lru/stalker/cop/Armory;->chipRow:Landroid/widget/LinearLayout;

    aget-object v5, v0, v2

    iget v6, p0, Lru/stalker/cop/Armory;->sort:I

    if-ne v2, v6, :cond_8

    move v6, v4

    goto :goto_9

    :cond_8
    move v6, v1

    :goto_9
    new-instance v7, Lru/stalker/cop/Armory$$ExternalSyntheticLambda24;

    invoke-direct {v7, p0, v2}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda24;-><init>(Lru/stalker/cop/Armory;I)V

    invoke-direct {p0, v5, v6, v7}, Lru/stalker/cop/Armory;->chip(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_9
    return-void

    .line 592
    :cond_a
    new-instance v0, Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 593
    invoke-direct {p0}, Lru/stalker/cop/Armory;->chipNote()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 594
    sget-object v2, Lru/stalker/cop/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v2, -0x646d81

    .line 595
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 596
    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 597
    iget-object v1, p0, Lru/stalker/cop/Armory;->chipRow:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private buildList(Ljava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cop/ShopPage$Item;",
            ">;)V"
        }
    .end annotation

    .line 622
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->cats()[Ljava/lang/String;

    move-result-object v0

    .line 623
    iget v1, p0, Lru/stalker/cop/Armory;->cat:I

    const/16 v2, 0x64

    if-ne v1, v2, :cond_0

    const-string v0, "\u0420\u044e\u043a\u0437\u0430\u043a\u0438"

    goto :goto_0

    :cond_0
    const/16 v2, 0x67

    if-ne v1, v2, :cond_1

    const-string v0, "\u041d\u0430\u0431\u043e\u0440\u044b"

    goto :goto_0

    :cond_1
    const/16 v2, 0x68

    if-ne v1, v2, :cond_2

    const-string v0, "\u0423\u0441\u043b\u0443\u0433\u0438"

    goto :goto_0

    :cond_2
    const/16 v2, 0x69

    if-ne v1, v2, :cond_3

    .line 624
    const-string v0, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438"

    goto :goto_0

    :cond_3
    if-ltz v1, :cond_4

    array-length v2, v0

    if-ge v1, v2, :cond_4

    aget-object v0, v0, v1

    goto :goto_0

    :cond_4
    const-string v0, ""

    .line 625
    :goto_0
    iget-object v1, p0, Lru/stalker/cop/Armory;->listHead:Landroid/widget/TextView;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "  \u00b7  "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 626
    iget-object v0, p0, Lru/stalker/cop/Armory;->listHead:Landroid/widget/TextView;

    const/high16 v1, 0x41480000    # 12.5f

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    int-to-float v1, v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 627
    iget-object v0, p0, Lru/stalker/cop/Armory;->listHead:Landroid/widget/TextView;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    invoke-virtual {v0, v3, v4, v1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 628
    iget-object v0, p0, Lru/stalker/cop/Armory;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 629
    iget-object v0, p0, Lru/stalker/cop/Armory;->list:Landroid/widget/LinearLayout;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    invoke-virtual {v0, v3, v2, v4, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 630
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/ShopPage$Item;

    .line 631
    new-instance v1, Lru/stalker/cop/Armory$Row;

    iget-object v2, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v1, p0, v2, v0}, Lru/stalker/cop/Armory$Row;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Item;)V

    .line 632
    new-instance v2, Lru/stalker/cop/Armory$$ExternalSyntheticLambda25;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda25;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v1, v2}, Lru/stalker/cop/Armory$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 633
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42600000    # 56.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v0, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40800000    # 4.0f

    .line 634
    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 635
    iget-object v2, p0, Lru/stalker/cop/Armory;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_5
    return-void
.end method

.method private buildTabs()V
    .locals 11

    .line 490
    iget-object v0, p0, Lru/stalker/cop/Armory;->tabRow:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 491
    iget-object v0, p0, Lru/stalker/cop/Armory;->tabRow:Landroid/widget/LinearLayout;

    const/high16 v1, 0x40c00000    # 6.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 492
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->cats()[Ljava/lang/String;

    move-result-object v0

    .line 493
    sget-object v1, Lru/stalker/cop/Armory;->ORDER:[I

    array-length v2, v1

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_f

    aget v5, v1, v4

    const/16 v6, 0x66

    const/16 v7, 0x65

    if-ne v5, v6, :cond_0

    .line 497
    const-string v6, "\u0413\u041b\u0410\u0412\u041d\u0410\u042f"

    const-string v8, "sh_i_home"

    goto/16 :goto_1

    :cond_0
    const/16 v6, 0x64

    if-ne v5, v6, :cond_2

    .line 499
    iget-object v6, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v6}, Lru/stalker/cop/Armory$Host;->bags()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_1

    goto/16 :goto_4

    .line 501
    :cond_1
    const-string v6, "\u0420\u042e\u041a\u0417\u0410\u041a\u0418"

    const-string v8, "sh_bp3"

    goto/16 :goto_1

    :cond_2
    const/16 v6, 0x69

    if-ne v5, v6, :cond_4

    .line 503
    iget-object v6, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v6}, Lru/stalker/cop/Armory$Host;->merc()Lru/stalker/cop/MercPanel;

    move-result-object v6

    if-nez v6, :cond_3

    goto/16 :goto_4

    .line 505
    :cond_3
    const-string v6, "\u041d\u0410\u0401\u041c\u041d\u0418\u041a\u0418"

    const-string v8, "sh_i_mercs"

    goto :goto_1

    :cond_4
    const/16 v6, 0x68

    if-ne v5, v6, :cond_6

    .line 507
    iget-object v6, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v6}, Lru/stalker/cop/Armory$Host;->services()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    iget-object v6, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v6}, Lru/stalker/cop/Armory$Host;->peace()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5

    goto/16 :goto_4

    .line 509
    :cond_5
    const-string v6, "\u0423\u0421\u041b\u0423\u0413\u0418"

    const-string v8, "sh_i_services"

    goto :goto_1

    :cond_6
    const/16 v6, 0x67

    if-ne v5, v6, :cond_8

    .line 511
    iget-object v6, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v6}, Lru/stalker/cop/Armory$Host;->kits()Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_7

    goto :goto_4

    .line 513
    :cond_7
    const-string v6, "\u041d\u0410\u0411\u041e\u0420\u042b"

    const-string v8, "sh_i_kits"

    goto :goto_1

    :cond_8
    if-ne v5, v7, :cond_a

    .line 515
    invoke-direct {p0}, Lru/stalker/cop/Armory;->firstMore()I

    move-result v6

    if-gez v6, :cond_9

    goto :goto_4

    .line 517
    :cond_9
    const-string v6, "\u0415\u0429\u0401"

    const-string v8, "sh_i_gear"

    goto :goto_1

    .line 519
    :cond_a
    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->hasItems(I)Z

    move-result v6

    if-nez v6, :cond_b

    goto :goto_4

    .line 520
    :cond_b
    aget-object v6, v0, v5

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 521
    sget-object v8, Lru/stalker/cop/ShopHome;->CAT_ICON:[Ljava/lang/String;

    array-length v8, v8

    if-ge v5, v8, :cond_c

    sget-object v8, Lru/stalker/cop/ShopHome;->CAT_ICON:[Ljava/lang/String;

    aget-object v8, v8, v5

    goto :goto_1

    :cond_c
    const/4 v8, 0x0

    .line 524
    :goto_1
    iget v9, p0, Lru/stalker/cop/Armory;->cat:I

    if-eq v5, v9, :cond_e

    if-ne v5, v7, :cond_d

    invoke-static {v9}, Lru/stalker/cop/Armory;->isMore(I)Z

    move-result v7

    if-eqz v7, :cond_d

    goto :goto_2

    :cond_d
    move v7, v3

    goto :goto_3

    :cond_e
    :goto_2
    const/4 v7, 0x1

    .line 525
    :goto_3
    iget-object v9, p0, Lru/stalker/cop/Armory;->tabRow:Landroid/widget/LinearLayout;

    new-instance v10, Lru/stalker/cop/Armory$$ExternalSyntheticLambda20;

    invoke-direct {v10, p0, v5}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cop/Armory;I)V

    invoke-direct {p0, v6, v8, v7, v10}, Lru/stalker/cop/Armory;->tab(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_4
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_f
    return-void
.end method

.method private buyBlock(Lru/stalker/cop/ShopPage$Item;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 946
    iget-object v2, v1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    const-string v3, "pack:"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v2, :cond_0

    .line 947
    iget v5, v1, Lru/stalker/cop/ShopPage$Item;->price:I

    if-gtz v5, :cond_0

    move v5, v3

    goto :goto_0

    :cond_0
    move v5, v4

    :goto_0
    if-nez v2, :cond_2

    .line 948
    invoke-static {v1}, Lru/stalker/cop/Armory;->isOffer(Lru/stalker/cop/ShopPage$Item;)Z

    move-result v6

    if-nez v6, :cond_1

    invoke-virtual {v1}, Lru/stalker/cop/ShopPage$Item;->stackable()Z

    move-result v6

    if-eqz v6, :cond_2

    :cond_1
    iget v6, v1, Lru/stalker/cop/ShopPage$Item;->maxQty:I

    if-le v6, v3, :cond_2

    move v6, v3

    goto :goto_1

    :cond_2
    move v6, v4

    .line 949
    :goto_1
    iget v7, v1, Lru/stalker/cop/ShopPage$Item;->price:I

    int-to-long v7, v7

    iget v9, v0, Lru/stalker/cop/Armory;->qty:I

    int-to-long v9, v9

    mul-long/2addr v7, v9

    .line 950
    iget-object v9, v0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v9}, Lru/stalker/cop/Armory$Host;->balance()J

    move-result-wide v9

    .line 952
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v12, v0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v11, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 953
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    .line 954
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz v2, :cond_3

    .line 955
    iget-object v13, v0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v13}, Lru/stalker/cop/Armory$Host;->bagKg()I

    move-result v13

    if-lez v13, :cond_3

    if-nez v5, :cond_3

    const-string v13, "\u0414\u043e\u043f\u043b\u0430\u0442\u0430"

    goto :goto_2

    :cond_3
    if-eqz v6, :cond_4

    invoke-static {v1}, Lru/stalker/cop/Armory;->stackLabel(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;

    move-result-object v13

    goto :goto_2

    :cond_4
    const-string v13, "\u0426\u0435\u043d\u0430"

    :goto_2
    const/high16 v14, 0x41400000    # 12.0f

    const v15, -0x566076

    invoke-direct {v0, v13, v14, v15, v3}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    .line 956
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v15, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v14, v4, v15, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v13, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 957
    iget v13, v1, Lru/stalker/cop/ShopPage$Item;->old:I

    iget v14, v1, Lru/stalker/cop/ShopPage$Item;->price:I

    if-le v13, v14, :cond_5

    if-nez v2, :cond_5

    .line 958
    iget v13, v1, Lru/stalker/cop/ShopPage$Item;->old:I

    int-to-long v13, v13

    invoke-static {v13, v14}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v13

    const/high16 v14, 0x41500000    # 13.0f

    const v12, -0x757d90

    invoke-direct {v0, v13, v14, v12, v3}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    .line 959
    new-instance v13, Landroid/text/SpannableStringBuilder;

    invoke-virtual {v12}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v14

    invoke-direct {v13, v14}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 960
    new-instance v14, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v14}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-virtual {v13}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v3

    const/16 v15, 0x21

    invoke-virtual {v13, v14, v4, v3, v15}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 961
    invoke-virtual {v12, v13}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 962
    invoke-direct {v0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v13

    invoke-virtual {v12, v4, v4, v13, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 963
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_5
    if-eqz v5, :cond_6

    .line 965
    const-string v3, "\u041a\u0423\u041f\u041b\u0415\u041d"

    goto :goto_3

    :cond_6
    iget v3, v1, Lru/stalker/cop/ShopPage$Item;->price:I

    int-to-long v12, v3

    invoke-static {v12, v13}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v3

    :goto_3
    const/16 v12, -0x7e86

    const/high16 v13, 0x41d00000    # 26.0f

    const/4 v14, 0x1

    invoke-direct {v0, v3, v13, v12, v14}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/4 v14, 0x0

    if-nez v5, :cond_7

    .line 967
    new-instance v15, Lru/stalker/cop/ShopPage$TokenDrawable;

    invoke-direct {v15}, Lru/stalker/cop/ShopPage$TokenDrawable;-><init>()V

    .line 968
    invoke-direct {v0, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v12

    invoke-direct {v0, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v13

    invoke-virtual {v15, v4, v4, v12, v13}, Lru/stalker/cop/ShopPage$TokenDrawable;->setBounds(IIII)V

    .line 969
    invoke-virtual {v3, v15, v14, v14, v14}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 970
    invoke-direct {v0, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v13

    invoke-virtual {v3, v13}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 972
    :cond_7
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 973
    iget-object v3, v0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 975
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v11, v0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v3, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 976
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    .line 977
    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 978
    iget-object v11, v0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-static {v11}, Lru/stalker/cop/ShopHome;->buyButton(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v11

    const/high16 v12, 0x41900000    # 18.0f

    .line 979
    invoke-direct {v0, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v11, v4, v13}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v13, 0x42380000    # 46.0f

    .line 980
    invoke-direct {v0, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v15

    invoke-virtual {v11, v15}, Landroid/widget/TextView;->setMinHeight(I)V

    if-eqz v6, :cond_b

    .line 983
    new-instance v14, Landroid/widget/LinearLayout;

    iget-object v13, v0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v14, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 984
    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v13, 0x10

    .line 985
    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 986
    new-instance v13, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v13}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v4, 0x41000000    # 8.0f

    .line 987
    invoke-direct {v0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v15

    int-to-float v4, v15

    invoke-virtual {v13, v4}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v4, -0xeaebf1

    .line 988
    invoke-virtual {v13, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v4, 0x3f800000    # 1.0f

    .line 989
    invoke-direct {v0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v15

    const/4 v4, 0x1

    invoke-static {v4, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    const v12, -0xb5b9ca

    invoke-virtual {v13, v15, v12}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 990
    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 991
    iget v12, v0, Lru/stalker/cop/Armory;->qty:I

    if-le v12, v4, :cond_8

    const v12, -0xc183a

    goto :goto_4

    :cond_8
    const v12, -0xa5aaba

    :goto_4
    const-string v13, "\u2212"

    const/high16 v15, 0x41b00000    # 22.0f

    invoke-direct {v0, v13, v15, v12, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    .line 992
    iget v13, v0, Lru/stalker/cop/Armory;->qty:I

    invoke-static {v13}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v13

    move/from16 v18, v2

    const v2, -0xc183a

    const/high16 v15, 0x41900000    # 18.0f

    invoke-direct {v0, v13, v15, v2, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    .line 993
    iget v15, v0, Lru/stalker/cop/Armory;->qty:I

    const/16 v2, 0xa

    iget v4, v1, Lru/stalker/cop/ShopPage$Item;->maxQty:I

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    if-ge v15, v2, :cond_9

    const v2, -0xc183a

    goto :goto_5

    :cond_9
    const v2, -0xa5aaba

    :goto_5
    const-string v4, "+"

    move/from16 v17, v5

    const/4 v5, 0x1

    const/high16 v15, 0x41b00000    # 22.0f

    invoke-direct {v0, v4, v15, v2, v5}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 994
    filled-new-array {v12, v13, v2}, [Landroid/widget/TextView;

    move-result-object v4

    const/4 v5, 0x0

    :goto_6
    const/4 v15, 0x3

    if-ge v5, v15, :cond_a

    aget-object v15, v4, v5

    move-object/from16 v19, v4

    const/16 v4, 0x11

    invoke-virtual {v15, v4}, Landroid/widget/TextView;->setGravity(I)V

    add-int/lit8 v5, v5, 0x1

    move-object/from16 v4, v19

    goto :goto_6

    .line 995
    :cond_a
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42100000    # 36.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v15

    move/from16 v16, v6

    const/high16 v5, 0x42380000    # 46.0f

    invoke-direct {v0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {v4, v15, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 996
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41f00000    # 30.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {v0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v15

    invoke-direct {v4, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 997
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {v0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    invoke-direct {v4, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v14, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 998
    new-instance v4, Lru/stalker/cop/Armory$$ExternalSyntheticLambda7;

    invoke-direct {v4, v0, v1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda7;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 999
    new-instance v4, Lru/stalker/cop/Armory$$ExternalSyntheticLambda8;

    invoke-direct {v4, v0, v1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda8;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1000
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v4, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 1001
    invoke-direct {v0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1002
    invoke-virtual {v3, v14, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7

    :cond_b
    move/from16 v18, v2

    move/from16 v17, v5

    move/from16 v16, v6

    :goto_7
    const-wide/16 v4, 0x0

    cmp-long v2, v9, v4

    if-ltz v2, :cond_c

    cmp-long v4, v7, v9

    if-lez v4, :cond_c

    const/4 v14, 0x1

    goto :goto_8

    :cond_c
    const/4 v14, 0x0

    :goto_8
    if-eqz v17, :cond_d

    .line 1006
    const-string v4, "\u0423\u0416\u0415 \u041a\u0423\u041f\u041b\u0415\u041d"

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v4, 0x3f19999a    # 0.6f

    .line 1007
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setAlpha(F)V

    const/4 v4, 0x0

    .line 1008
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setEnabled(Z)V

    goto :goto_c

    :cond_d
    if-eqz v14, :cond_11

    if-eqz v16, :cond_e

    .line 1011
    const-string v4, "\u041f\u041e\u041f\u041e\u041b\u041d\u0418\u0422\u042c"

    goto :goto_9

    :cond_e
    if-eqz v18, :cond_f

    const-string v4, "\u041f\u041e\u041f\u041e\u041b\u041d\u0418\u0422\u042c \u0418 \u041d\u0410\u0414\u0415\u0422\u042c"

    goto :goto_9

    :cond_f
    iget v4, v1, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz v4, :cond_10

    const-string v4, "\u041f\u041e\u041f\u041e\u041b\u041d\u0418\u0422\u042c \u0418 \u041d\u0410\u041d\u042f\u0422\u042c"

    goto :goto_9

    :cond_10
    const-string v4, "\u041f\u041e\u041f\u041e\u041b\u041d\u0418\u0422\u042c \u0418 \u041a\u0423\u041f\u0418\u0422\u042c"

    :goto_9
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1012
    new-instance v4, Lru/stalker/cop/Armory$$ExternalSyntheticLambda9;

    invoke-direct {v4, v0, v1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda9;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_c

    .line 1014
    :cond_11
    iget v4, v1, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz v4, :cond_12

    const-string v4, "\u041d\u0410\u041d\u042f\u0422\u042c"

    goto :goto_a

    :cond_12
    const-string v4, "\u041a\u0423\u041f\u0418\u0422\u042c"

    :goto_a
    if-eqz v18, :cond_13

    .line 1015
    const-string v4, "\u041d\u0410\u0414\u0415\u0422\u042c \u041d\u0410\u0412\u0421\u0415\u0413\u0414\u0410"

    goto :goto_b

    :cond_13
    if-eqz v16, :cond_14

    iget v5, v0, Lru/stalker/cop/Armory;->qty:I

    const/4 v6, 0x1

    if-le v5, v6, :cond_14

    invoke-static {v7, v8}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v6

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00d7"

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_14
    :goto_b
    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1016
    new-instance v4, Lru/stalker/cop/Armory$$ExternalSyntheticLambda10;

    invoke-direct {v4, v0, v1, v11}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;Landroid/widget/TextView;)V

    invoke-virtual {v11, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1018
    :goto_c
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, -0x2

    const/4 v12, 0x0

    invoke-direct {v4, v12, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1019
    invoke-virtual {v3, v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1020
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 1021
    invoke-direct {v0, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1022
    iget-object v6, v0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1025
    const-string v3, ""

    if-eqz v17, :cond_15

    const-string v2, "\u042d\u0442\u043e\u0442 \u0440\u044e\u043a\u0437\u0430\u043a \u0443 \u0432\u0430\u0441 \u0443\u0436\u0435 \u0435\u0441\u0442\u044c"

    goto :goto_e

    :cond_15
    if-gez v2, :cond_16

    .line 1026
    const-string v2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u043c\u0430\u0433\u0430\u0437\u0438\u043d\u043e\u043c \u2014 \u0431\u0430\u043b\u0430\u043d\u0441 \u043e\u0431\u043d\u043e\u0432\u0438\u0442\u0441\u044f \u0441\u0430\u043c"

    goto :goto_e

    :cond_16
    if-eqz v14, :cond_18

    sub-long/2addr v7, v9

    .line 1029
    iget-object v2, v0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v2, v7, v8}, Lru/stalker/cop/Armory$Host;->rubFor(J)I

    move-result v2

    .line 1030
    invoke-static {v7, v8}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v4

    if-lez v2, :cond_17

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, " \u2014 \u043f\u043e\u043f\u043e\u043b\u043d\u0435\u043d\u0438\u0435 \u043e\u0442 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u20bd"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_d

    :cond_17
    move-object v2, v3

    :goto_d
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_e

    .line 1031
    :cond_18
    invoke-direct/range {p0 .. p1}, Lru/stalker/cop/Armory;->deliveryNote(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;

    move-result-object v2

    sub-long/2addr v9, v7

    invoke-static {v9, v10}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 \u043e\u0441\u0442\u0430\u043d\u0435\u0442\u0441\u044f "

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_e
    if-eqz v17, :cond_19

    const/4 v1, 0x0

    goto :goto_f

    .line 1032
    :cond_19
    iget-object v4, v0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object v1, v1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v4, v1}, Lru/stalker/cop/Armory$Host;->download(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_f
    if-eqz v1, :cond_1b

    if-eqz v14, :cond_1a

    .line 1033
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\n"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :cond_1a
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u041f\u0435\u0440\u0435\u0434 \u043f\u043e\u043a\u0443\u043f\u043a\u043e\u0439 \u0441\u043a\u0430\u0447\u0430\u0435\u0442\u0441\u044f \u043c\u043e\u0434\u0435\u043b\u044c \u00b7 "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :cond_1b
    if-eqz v18, :cond_1c

    if-nez v17, :cond_1c

    .line 1034
    iget-object v1, v0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v1}, Lru/stalker/cop/Armory$Host;->bagKg()I

    move-result v1

    if-lez v1, :cond_1c

    const-string v2, "\u0412\u0430\u0448 \u0440\u044e\u043a\u0437\u0430\u043a \u0437\u0430\u0441\u0447\u0438\u0442\u0430\u043d \u2014 \u043f\u043b\u0430\u0442\u0438\u0442\u0435 \u0442\u043e\u043b\u044c\u043a\u043e \u0440\u0430\u0437\u043d\u0438\u0446\u0443"

    :cond_1c
    if-eqz v14, :cond_1d

    const v1, -0x1db7c0

    goto :goto_10

    :cond_1d
    const v1, -0x646d81

    :goto_10
    const/high16 v3, 0x41380000    # 11.5f

    const/4 v4, 0x0

    .line 1035
    invoke-direct {v0, v2, v3, v1, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v4, 0x11

    .line 1036
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v2, 0x2

    .line 1037
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1038
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40800000    # 4.0f

    .line 1039
    invoke-direct {v0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1040
    iget-object v3, v0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private can3d()Z
    .locals 9

    const-string v0, "no 3d: memory total="

    .line 1755
    iget-object v1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v1}, Lru/stalker/cop/Armory$Host;->inGame()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "shop3d"

    if-eqz v1, :cond_0

    const-string v0, "no 3d: in game"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1756
    :cond_0
    sget-boolean v1, Lru/stalker/cop/SkinViewNative;->OK:Z

    if-nez v1, :cond_1

    const-string v0, "no 3d: library"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2

    .line 1757
    :cond_1
    iget-object v1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v1}, Lru/stalker/cop/Armory$Host;->gameDir()Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_5

    .line 1758
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_0

    .line 1760
    :cond_2
    :try_start_0
    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    const-string v4, "activity"

    invoke-virtual {v1, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/ActivityManager;

    .line 1761
    new-instance v4, Landroid/app/ActivityManager$MemoryInfo;

    invoke-direct {v4}, Landroid/app/ActivityManager$MemoryInfo;-><init>()V

    .line 1762
    invoke-virtual {v1, v4}, Landroid/app/ActivityManager;->getMemoryInfo(Landroid/app/ActivityManager$MemoryInfo;)V

    .line 1763
    invoke-virtual {v1}, Landroid/app/ActivityManager;->isLowRamDevice()Z

    move-result v1

    if-nez v1, :cond_3

    iget-wide v5, v4, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const-wide v7, 0xc0000000L

    cmp-long v1, v5, v7

    if-ltz v1, :cond_3

    iget-boolean v1, v4, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    if-eqz v1, :cond_4

    .line 1764
    :cond_3
    iget-wide v5, v4, Landroid/app/ActivityManager$MemoryInfo;->totalMem:J

    const/16 v1, 0x14

    shr-long/2addr v5, v1

    iget-boolean v1, v4, Landroid/app/ActivityManager$MemoryInfo;->lowMemory:Z

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " low="

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return v2

    :catchall_0
    :cond_4
    const/4 v0, 0x1

    return v0

    .line 1758
    :cond_5
    :goto_0
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "no 3d: game dir "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return v2
.end method

.method private card()Landroid/graphics/drawable/GradientDrawable;
    .locals 4

    .line 2400
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    sget-object v1, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v2, 0x14ffffff

    const v3, 0x8ffffff

    filled-new-array {v2, v3}, [I

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 2401
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 2402
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    const/4 v2, 0x1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    const v2, 0x1affffff

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    return-object v0
.end method

.method private chip(Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    .line 602
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 603
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 604
    sget-object p1, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41300000    # 11.0f

    .line 605
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->U(F)I

    move-result p1

    int-to-float p1, p1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    const p1, 0x3d23d70a    # 0.04f

    .line 606
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    if-eqz p2, :cond_0

    const p1, -0xe2ebfb

    goto :goto_0

    :cond_0
    const p1, -0x424b60

    .line 607
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 608
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41400000    # 12.0f

    .line 609
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_1

    const p2, -0x1db7c0

    .line 610
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_1

    :cond_1
    const/high16 p2, 0x3f800000    # 1.0f

    .line 611
    invoke-direct {p0, p2}, Lru/stalker/cop/Armory;->U(F)I

    move-result p2

    const/4 v1, 0x1

    invoke-static {v1, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    const v1, 0x24ffffff

    invoke-virtual {p1, p2, v1}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 612
    :goto_1
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x41100000    # 9.0f

    .line 613
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->U(F)I

    move-result p2

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->U(F)I

    move-result p1

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-virtual {v0, p2, v2, p1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 614
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 615
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 616
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 617
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private chipNote()Ljava/lang/String;
    .locals 2

    .line 1077
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    const/16 v1, 0x67

    if-ne v0, v1, :cond_0

    const-string v0, "\u0413\u043e\u0442\u043e\u0432\u044b\u0435 \u043a\u043e\u043c\u043f\u043b\u0435\u043a\u0442\u044b \u0441\u043e \u0441\u043a\u0438\u0434\u043a\u043e\u0439 \u2014 \u0441\u0440\u0430\u0437\u0443 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a"

    return-object v0

    :cond_0
    const/16 v1, 0x68

    if-ne v0, v1, :cond_1

    .line 1078
    const-string v0, "\u0420\u0435\u043c\u043e\u043d\u0442, \u043b\u0435\u0447\u0435\u043d\u0438\u0435, \u0442\u0430\u0439\u043d\u0438\u043a\u0438 \u0438 \u043c\u0438\u0440 \u0441 \u0433\u0440\u0443\u043f\u043f\u0438\u0440\u043e\u0432\u043a\u0430\u043c\u0438"

    return-object v0

    :cond_1
    const/16 v1, 0x69

    if-ne v0, v1, :cond_2

    .line 1079
    const-string v0, "\u041e\u0442\u0440\u044f\u0434 \u0437\u0430 \u0436\u0435\u0442\u043e\u043d\u044b: \u0438\u0434\u0443\u0442 \u0437\u0430 \u0432\u0430\u043c\u0438 \u0438 \u0431\u044c\u044e\u0442 \u0432\u0430\u0448\u0438\u0445 \u0432\u0440\u0430\u0433\u043e\u0432"

    return-object v0

    .line 1080
    :cond_2
    const-string v0, "\u041d\u0430\u0432\u0441\u0435\u0433\u0434\u0430 \u00b7 \u0432\u043e \u0432\u0441\u0435\u0445 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f\u0445"

    return-object v0
.end method

.method private contains(Ljava/util/List;Lru/stalker/cop/ShopPage$Item;)Z
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cop/ShopPage$Item;",
            ">;",
            "Lru/stalker/cop/ShopPage$Item;",
            ")Z"
        }
    .end annotation

    .line 443
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/ShopPage$Item;

    iget-object v0, v0, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    iget-object v1, p2, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_1
    const/4 p1, 0x0

    return p1
.end method

.method private static dailyName(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 5

    .line 2393
    const-string v0, "n"

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v0

    .line 2394
    const-string v2, "name"

    const-string v3, ""

    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v4, "\""

    invoke-virtual {v2, v4, v3}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 2395
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_0

    const-string v2, "s"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_0
    if-le v0, v1, :cond_1

    .line 2396
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00d7"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    return-object v2
.end method

.method private defaultCompare(Lru/stalker/cop/ShopPage$Item;)Lru/stalker/cop/ShopPage$Item;
    .locals 5

    .line 695
    iget-object v0, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    const-string v1, "pack:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    iget v0, p1, Lru/stalker/cop/ShopPage$Item;->cat:I

    const/4 v2, 0x4

    if-eq v0, v2, :cond_8

    iget v0, p1, Lru/stalker/cop/ShopPage$Item;->cat:I

    const/16 v2, 0x9

    if-eq v0, v2, :cond_8

    invoke-static {p1}, Lru/stalker/cop/Armory;->isOffer(Lru/stalker/cop/ShopPage$Item;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 697
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ShopPage$Item;

    .line 698
    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->cat:I

    iget v4, p1, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-ne v3, v4, :cond_1

    iget-object v3, v2, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    iget-object v4, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    iget v3, p1, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-nez v3, :cond_2

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->sub:I

    iget v4, p1, Lru/stalker/cop/ShopPage$Item;->sub:I

    if-eq v3, v4, :cond_2

    goto :goto_0

    .line 699
    :cond_2
    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->price:I

    iget v4, p1, Lru/stalker/cop/ShopPage$Item;->price:I

    if-gt v3, v4, :cond_1

    if-eqz v1, :cond_3

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->price:I

    iget v4, v1, Lru/stalker/cop/ShopPage$Item;->price:I

    if-le v3, v4, :cond_1

    :cond_3
    move-object v1, v2

    goto :goto_0

    :cond_4
    if-nez v1, :cond_8

    .line 702
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_5
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ShopPage$Item;

    .line 703
    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->cat:I

    iget v4, p1, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-ne v3, v4, :cond_5

    iget-object v3, v2, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    iget-object v4, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5

    iget v3, p1, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-nez v3, :cond_6

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->sub:I

    iget v4, p1, Lru/stalker/cop/ShopPage$Item;->sub:I

    if-ne v3, v4, :cond_5

    :cond_6
    if-eqz v1, :cond_7

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->price:I

    iget v4, v1, Lru/stalker/cop/ShopPage$Item;->price:I

    if-ge v3, v4, :cond_5

    :cond_7
    move-object v1, v2

    goto :goto_1

    :cond_8
    :goto_2
    return-object v1
.end method

.method private deliveryNote(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;
    .locals 1

    .line 1260
    iget v0, p1, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz v0, :cond_1

    iget-object p1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {p1}, Lru/stalker/cop/Armory$Host;->inGame()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u041f\u0440\u0438\u0431\u0443\u0434\u0443\u0442 \u0447\u0435\u0440\u0435\u0437 \u043f\u0430\u0440\u0443 \u0441\u0435\u043a\u0443\u043d\u0434"

    return-object p1

    :cond_0
    const-string p1, "\u041f\u0440\u0438\u0431\u0443\u0434\u0443\u0442, \u043a\u043e\u0433\u0434\u0430 \u0432\u044b \u0432\u043e\u0439\u0434\u0451\u0442\u0435 \u0432 \u0438\u0433\u0440\u0443"

    return-object p1

    .line 1261
    :cond_1
    iget-object p1, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    const-string v0, "svc:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3

    iget-object p1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {p1}, Lru/stalker/cop/Armory$Host;->inGame()Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "\u0421\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0441\u0440\u0430\u0437\u0443"

    return-object p1

    :cond_2
    const-string p1, "\u0421\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442, \u043a\u043e\u0433\u0434\u0430 \u0432\u044b \u0432\u043e\u0439\u0434\u0451\u0442\u0435 \u0432 \u0438\u0433\u0440\u0443"

    return-object p1

    .line 1262
    :cond_3
    iget-object p1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {p1}, Lru/stalker/cop/Armory$Host;->inGame()Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "\u0421\u0440\u0430\u0437\u0443 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a"

    return-object p1

    :cond_4
    const-string p1, "\u041f\u0440\u0438\u0434\u0451\u0442 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a \u043f\u0440\u0438 \u0432\u0445\u043e\u0434\u0435 \u0432 \u0438\u0433\u0440\u0443"

    return-object p1
.end method

.method private drawArtCell(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .locals 7

    if-eqz p2, :cond_1

    .line 1267
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-lez v0, :cond_1

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-ltz v0, :cond_1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    goto :goto_0

    .line 1268
    :cond_0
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

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 1269
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v1, v0

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v2, v0

    .line 1270
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    sub-float/2addr v0, v1

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v0, v3

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v3, v2

    const v4, 0x3e99999a    # 0.3f

    mul-float/2addr v3, v4

    .line 1271
    new-instance v4, Landroid/graphics/Rect;

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v6

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    add-float/2addr v3, v2

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    invoke-direct {v4, v5, v6, v0, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 1272
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 1273
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    const/high16 v1, 0x40800000    # 4.0f

    .line 1274
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    int-to-float v1, v1

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p3, v2, v1, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    .line 1275
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipPath(Landroid/graphics/Path;)Z

    .line 1276
    iget-object v0, p0, Lru/stalker/cop/Armory;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v4, p3, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 1277
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_1
    :goto_0
    return-void
.end method

.method private dropModel()V
    .locals 2

    .line 1828
    iget-boolean v0, p0, Lru/stalker/cop/Armory;->modelShown:Z

    if-eqz v0, :cond_0

    return-void

    .line 1829
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/Armory;->releaseModel()V

    const/4 v0, 0x0

    .line 1830
    iput-object v0, p0, Lru/stalker/cop/Armory;->modelVisual:Ljava/lang/String;

    .line 1831
    iget-object v0, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    invoke-virtual {v0}, Lru/stalker/cop/Armory$IconStage;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1832
    iget-object v0, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lru/stalker/cop/Armory$IconStage;->setAlpha(F)V

    .line 1833
    iget-object v0, p0, Lru/stalker/cop/Armory;->spinHint:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private fillOffer(Lru/stalker/cop/ShopPage$Item;)V
    .locals 12

    .line 1122
    invoke-static {p1}, Lru/stalker/cop/Armory;->accent(Lru/stalker/cop/ShopPage$Item;)I

    move-result v0

    .line 1123
    invoke-static {p1}, Lru/stalker/cop/Armory;->tagOf(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41280000    # 10.5f

    const/4 v3, 0x1

    invoke-direct {p0, v1, v2, v0, v3}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x3e0f5c29    # 0.14f

    .line 1124
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1125
    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-static {v0, v5}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v0

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5, v5, v0}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 1126
    iget-object v0, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1127
    iget-object v0, p1, Lru/stalker/cop/ShopPage$Item;->name:Ljava/lang/String;

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const/high16 v1, 0x41d00000    # 26.0f

    const/16 v4, -0xb26

    invoke-direct {p0, v0, v1, v4, v3}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x3cf5c28f    # 0.03f

    .line 1128
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 v1, 0x2

    .line 1129
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1130
    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const v1, 0x3f6b851f    # 0.92f

    .line 1131
    invoke-virtual {v0, v5, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 1132
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v6, -0x1a000000

    invoke-virtual {v0, v3, v5, v4, v6}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 1133
    iget-object v3, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1135
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 1136
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1137
    iget-object v4, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v4}, Lru/stalker/cop/Armory$Host;->merc()Lru/stalker/cop/MercPanel;

    move-result-object v4

    .line 1138
    iget v6, p1, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz v6, :cond_0

    if-eqz v4, :cond_0

    invoke-virtual {v4}, Lru/stalker/cop/MercPanel;->maxAlive()I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0414\u043e "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u0431\u043e\u0439\u0446\u043e\u0432 \u0432 \u043e\u0442\u0440\u044f\u0434\u0435"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->proof(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_0

    .line 1139
    :cond_0
    iget-object v6, p1, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    if-eqz v6, :cond_1

    iget v6, p1, Lru/stalker/cop/ShopPage$Item;->old:I

    iget v7, p1, Lru/stalker/cop/ShopPage$Item;->price:I

    if-le v6, v7, :cond_1

    iget v6, p1, Lru/stalker/cop/ShopPage$Item;->old:I

    iget v7, p1, Lru/stalker/cop/ShopPage$Item;->price:I

    sub-int/2addr v6, v7

    int-to-long v6, v6

    invoke-static {v6, v7}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v6

    iget v7, p1, Lru/stalker/cop/ShopPage$Item;->old:I

    iget v8, p1, Lru/stalker/cop/ShopPage$Item;->price:I

    sub-int/2addr v7, v8

    int-to-long v7, v7

    const-string v9, "\u0436\u0435\u0442\u043e\u043d\u0430"

    const-string v10, "\u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    const-string v11, "\u0436\u0435\u0442\u043e\u043d"

    invoke-static {v7, v8, v11, v9, v10}, Lru/stalker/cop/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0412\u044b\u0433\u043e\u0434\u0430 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->proof(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1140
    :cond_1
    :goto_0
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v6

    const/4 v7, -0x2

    const/4 v8, -0x1

    if-lez v6, :cond_2

    .line 1141
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x40a00000    # 5.0f

    .line 1142
    invoke-direct {p0, v9}, Lru/stalker/cop/Armory;->U(F)I

    move-result v9

    iput v9, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1143
    iget-object v9, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1145
    :cond_2
    iget-object v0, p1, Lru/stalker/cop/ShopPage$Item;->desc:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    .line 1146
    iget-object v0, p1, Lru/stalker/cop/ShopPage$Item;->desc:Ljava/lang/String;

    const/high16 v6, 0x41400000    # 12.0f

    const v9, -0x29324a

    invoke-direct {p0, v0, v6, v9, v3}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1147
    invoke-direct {p0}, Lru/stalker/cop/Armory;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1148
    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v9

    invoke-virtual {v0, v3, v6, v2, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    const v2, 0x3f866666    # 1.05f

    .line 1149
    invoke-virtual {v0, v5, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1150
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1151
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1152
    iget-object v1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1154
    :cond_3
    iget-object v0, p1, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    if-eqz v0, :cond_4

    iget-object v0, p1, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    iget v0, v0, Lru/stalker/cop/ShopHome$Offer;->kind:I

    if-nez v0, :cond_4

    iget-object v0, p1, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->kitContents(Lru/stalker/cop/ShopHome$Offer;)V

    .line 1155
    :cond_4
    iget v0, p1, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz v0, :cond_5

    if-eqz v4, :cond_5

    invoke-direct {p0, p1, v4}, Lru/stalker/cop/Armory;->mercDetails(Lru/stalker/cop/ShopPage$Item;Lru/stalker/cop/MercPanel;)V

    :cond_5
    return-void
.end method

.method private fillRight(Lru/stalker/cop/ShopPage$Item;)V
    .locals 10

    .line 750
    invoke-static {p1}, Lru/stalker/cop/Armory;->isOffer(Lru/stalker/cop/ShopPage$Item;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 751
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->fillOffer(Lru/stalker/cop/ShopPage$Item;)V

    return-void

    .line 754
    :cond_0
    iget-object v0, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    const-string v1, "pack:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    .line 755
    sget-object v1, Lru/stalker/cop/ShopPage;->TIER_COLOR:[I

    iget v2, p1, Lru/stalker/cop/ShopPage$Item;->tier:I

    aget v1, v1, v2

    if-eqz v0, :cond_1

    .line 757
    const-string v2, "\u0420\u044e\u043a\u0437\u0430\u043a \u00b7 \u043d\u0430\u0432\u0441\u0435\u0433\u0434\u0430"

    goto :goto_0

    :cond_1
    iget-object v2, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v2, p1}, Lru/stalker/cop/Armory$Host;->kind(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;

    move-result-object v2

    :goto_0
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lru/stalker/cop/ShopPage;->TIER_NAME:[Ljava/lang/String;

    iget v4, p1, Lru/stalker/cop/ShopPage$Item;->tier:I

    aget-object v3, v3, v4

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    .line 758
    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "  \u00b7  "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41280000    # 10.5f

    const/4 v4, 0x1

    .line 757
    invoke-direct {p0, v2, v3, v1, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const v3, 0x3e0f5c29    # 0.14f

    .line 759
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 760
    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-static {v1, v5}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v1

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v5, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 761
    iget-object v1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 762
    iget-object v1, p1, Lru/stalker/cop/ShopPage$Item;->name:Ljava/lang/String;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41d00000    # 26.0f

    const/16 v3, -0xb26

    invoke-direct {p0, v1, v2, v3, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x3cf5c28f    # 0.03f

    .line 763
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 v2, 0x2

    .line 764
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 765
    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const v2, 0x3f6b851f    # 0.92f

    .line 766
    invoke-virtual {v1, v5, v2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 767
    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    int-to-float v4, v4

    const/high16 v6, -0x1a000000

    invoke-virtual {v1, v3, v5, v4, v6}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 768
    iget-object v3, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 770
    new-instance v1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 771
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 772
    iget-object v3, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object v4, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v3, v4}, Lru/stalker/cop/Armory$Host;->pop(Ljava/lang/String;)I

    move-result v3

    const/4 v4, 0x5

    if-lt v3, v4, :cond_2

    int-to-long v6, v3

    .line 773
    const-string v4, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"

    const-string v8, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432"

    const-string v9, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-static {v6, v7, v9, v4, v8}, Lru/stalker/cop/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\ud83d\udd25 \u0412\u0437\u044f\u043b\u0438 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->proof(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 774
    :cond_2
    const-string v3, "+"

    if-eqz v0, :cond_3

    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->bagKgOf(Lru/stalker/cop/ShopPage$Item;)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u043a\u0433 \u043a \u043f\u0435\u0440\u0435\u043d\u043e\u0441\u043a\u0435"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->proof(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 776
    :cond_3
    const-string v4, "additional_inventory_weight"

    invoke-virtual {p1, v4}, Lru/stalker/cop/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v4

    cmpl-float v6, v4, v5

    if-lez v6, :cond_4

    const/high16 v6, 0x43fa0000    # 500.0f

    cmpg-float v6, v4, v6

    if-gez v6, :cond_4

    .line 777
    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u043a\u0433 \u043f\u0435\u0440\u0435\u043d\u043e\u0441\u043a\u0438"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->proof(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_1

    .line 778
    :cond_4
    iget v3, p1, Lru/stalker/cop/ShopPage$Item;->weight:F

    cmpl-float v3, v3, v5

    if-lez v3, :cond_5

    iget v3, p1, Lru/stalker/cop/ShopPage$Item;->weight:F

    invoke-static {v3}, Lru/stalker/cop/Armory;->fmtKg(F)Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->proof(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 780
    :cond_5
    :goto_1
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v5, -0x2

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40a00000    # 5.0f

    .line 781
    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 782
    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    iput v2, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 783
    iget-object v2, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v0, :cond_6

    .line 785
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->bagStats(Lru/stalker/cop/ShopPage$Item;)V

    goto :goto_2

    .line 786
    :cond_6
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->stats(Lru/stalker/cop/ShopPage$Item;)V

    :goto_2
    if-nez v0, :cond_7

    .line 787
    iget v1, p1, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-nez v1, :cond_7

    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->ammoFor(Lru/stalker/cop/ShopPage$Item;)V

    :cond_7
    if-nez v0, :cond_8

    .line 788
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->together(Lru/stalker/cop/ShopPage$Item;)V

    :cond_8
    return-void
.end method

.method private findBag(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;
    .locals 3

    .line 341
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->bags()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/ShopPage$Item;

    iget-object v2, v1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private firstMore()I
    .locals 5

    .line 281
    sget-object v0, Lru/stalker/cop/Armory;->MORE:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_1

    aget v3, v0, v2

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->hasItems(I)Z

    move-result v4

    if-eqz v4, :cond_0

    return v3

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method private static fmtKg(F)Ljava/lang/String;
    .locals 2

    .line 1859
    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result v0

    int-to-float v0, v0

    cmpl-float v0, p0, v0

    if-nez v0, :cond_0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :cond_0
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.1f"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x2e

    const/16 v1, 0x2c

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u043a\u0433"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private glass(Landroid/view/View;)Landroid/view/View;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroid/view/View;",
            ">(TT;)TT;"
        }
    .end annotation

    .line 416
    new-instance v0, Lru/stalker/cop/Armory$PanelBg;

    const v1, -0x1db7c0

    invoke-direct {v0, p0, v1}, Lru/stalker/cop/Armory$PanelBg;-><init>(Lru/stalker/cop/Armory;I)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object p1
.end method

.method private hasItems(I)Z
    .locals 3

    .line 274
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->cats()[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    const/4 v1, 0x0

    if-lt p1, v0, :cond_0

    return v1

    .line 275
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ShopPage$Item;

    iget v2, v2, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-ne v2, p1, :cond_1

    const/4 p1, 0x1

    return p1

    :cond_2
    return v1
.end method

.method private static isMore(I)Z
    .locals 5

    .line 269
    sget-object v0, Lru/stalker/cop/Armory;->MORE:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private static isOffer(Lru/stalker/cop/ShopPage$Item;)Z
    .locals 1

    if-eqz p0, :cond_1

    .line 1050
    iget-object v0, p0, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    if-nez v0, :cond_0

    iget p0, p0, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz p0, :cond_1

    :cond_0
    const/4 p0, 0x1

    return p0

    :cond_1
    const/4 p0, 0x0

    return p0
.end method

.method private static isOfferCat(I)Z
    .locals 1

    const/16 v0, 0x67

    if-eq p0, v0, :cond_1

    const/16 v0, 0x68

    if-eq p0, v0, :cond_1

    const/16 v0, 0x69

    if-ne p0, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private kitContents(Lru/stalker/cop/ShopHome$Offer;)V
    .locals 14

    .line 1160
    const-string v0, "\u0421\u041e\u0421\u0422\u0410\u0412"

    const/high16 v1, 0x41380000    # 11.5f

    const v2, -0x404b64

    const/4 v3, 0x1

    invoke-direct {p0, v0, v1, v2, v3}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x3df5c28f    # 0.12f

    .line 1161
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1162
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 1163
    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    iput v5, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v5, 0x40800000    # 4.0f

    .line 1164
    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    iput v6, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1165
    iget-object v6, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v0, 0x0

    move v1, v0

    .line 1166
    :goto_0
    iget-object v6, p1, Lru/stalker/cop/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v1, v6, :cond_1

    .line 1167
    iget-object v6, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object v7, p1, Lru/stalker/cop/ShopHome$Offer;->itemS:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v6, v7}, Lru/stalker/cop/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v6

    if-nez v6, :cond_0

    goto/16 :goto_1

    .line 1169
    :cond_0
    iget-object v7, p1, Lru/stalker/cop/ShopHome$Offer;->itemN:Ljava/util/List;

    invoke-interface {v7, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 1170
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v9, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1171
    invoke-virtual {v8, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 1172
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1173
    invoke-direct {p0}, Lru/stalker/cop/Armory;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 1174
    invoke-direct {p0, v9}, Lru/stalker/cop/Armory;->U(F)I

    move-result v10

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v11

    invoke-virtual {v8, v10, v0, v11, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1175
    new-instance v10, Lru/stalker/cop/Armory$IconView;

    iget-object v11, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v10, p0, v11, v6}, Lru/stalker/cop/Armory$IconView;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Item;)V

    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42300000    # 44.0f

    invoke-direct {p0, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v12

    const/high16 v13, 0x42080000    # 34.0f

    invoke-direct {p0, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1176
    iget-object v10, v6, Lru/stalker/cop/ShopPage$Item;->name:Ljava/lang/String;

    const/high16 v11, 0x41400000    # 12.0f

    const v12, -0x1c263e

    invoke-direct {p0, v10, v11, v12, v3}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 1177
    invoke-virtual {v10, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1178
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1179
    invoke-direct {p0, v9}, Lru/stalker/cop/Armory;->U(F)I

    move-result v9

    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v11

    invoke-virtual {v10, v9, v0, v11, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1180
    new-instance v9, Lru/stalker/cop/Armory$$ExternalSyntheticLambda26;

    invoke-direct {v9, p0, v6}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda26;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v10, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1181
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v6, v0, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1182
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "\u00d7"

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41500000    # 13.0f

    const/16 v9, -0x7e86

    invoke-direct {p0, v6, v7, v9, v3}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1183
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42200000    # 40.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    const/4 v9, -0x1

    invoke-direct {v6, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1184
    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1185
    iget-object v7, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method static synthetic lambda$addDailyCard$39(Landroid/widget/TextView;Ljava/util/function/Consumer;Lorg/json/JSONObject;)V
    .locals 1

    const/4 v0, 0x1

    .line 2387
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    const-string v0, "\u0417\u0410\u0411\u0420\u0410\u0422\u042c"

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-interface {p1, p2}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method static synthetic lambda$new$2(Lru/stalker/cop/Armory$Host;Landroid/view/View;)V
    .locals 1

    const/4 p1, 0x0

    const/4 v0, 0x0

    .line 194
    invoke-interface {p0, p1, v0}, Lru/stalker/cop/Armory$Host;->topupFor(Lru/stalker/cop/ShopPage$Item;I)V

    return-void
.end method

.method static synthetic lambda$new$3(Lru/stalker/cop/Armory$Host;Landroid/view/View;)V
    .locals 0

    .line 201
    invoke-interface {p0}, Lru/stalker/cop/Armory$Host;->close()V

    return-void
.end method

.method static synthetic lambda$nextCompare$12(Lru/stalker/cop/ShopPage$Item;Lru/stalker/cop/ShopPage$Item;)I
    .locals 0

    .line 712
    iget p0, p0, Lru/stalker/cop/ShopPage$Item;->price:I

    iget p1, p1, Lru/stalker/cop/ShopPage$Item;->price:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$showHome$26(Lru/stalker/cop/ShopPage$Item;Lru/stalker/cop/ShopPage$Item;)I
    .locals 2

    .line 1443
    iget v0, p0, Lru/stalker/cop/ShopPage$Item;->tier:I

    iget v1, p1, Lru/stalker/cop/ShopPage$Item;->tier:I

    if-eq v0, v1, :cond_0

    iget p1, p1, Lru/stalker/cop/ShopPage$Item;->tier:I

    iget p0, p0, Lru/stalker/cop/ShopPage$Item;->tier:I

    :goto_0
    invoke-static {p1, p0}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0

    :cond_0
    iget p1, p1, Lru/stalker/cop/ShopPage$Item;->price:I

    iget p0, p0, Lru/stalker/cop/ShopPage$Item;->price:I

    goto :goto_0
.end method

.method private listFor()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/cop/ShopPage$Item;",
            ">;"
        }
    .end annotation

    .line 448
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 449
    iget v1, p0, Lru/stalker/cop/Armory;->cat:I

    const/16 v2, 0x67

    if-ne v1, v2, :cond_0

    .line 450
    iget-object v1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v1}, Lru/stalker/cop/Armory$Host;->kits()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ShopHome$Offer;

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->offerEntry(Lru/stalker/cop/ShopHome$Offer;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/16 v2, 0x68

    if-ne v1, v2, :cond_3

    .line 454
    iget-object v1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v1}, Lru/stalker/cop/Armory$Host;->services()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ShopHome$Offer;

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->offerEntry(Lru/stalker/cop/ShopHome$Offer;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 455
    :cond_1
    iget-object v1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v1}, Lru/stalker/cop/Armory$Host;->peace()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ShopHome$Offer;

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->offerEntry(Lru/stalker/cop/ShopHome$Offer;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_2
    return-object v0

    :cond_3
    const/16 v2, 0x69

    if-ne v1, v2, :cond_4

    .line 459
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->mercEntries(Ljava/util/List;)V

    return-object v0

    :cond_4
    const/16 v2, 0x64

    if-ne v1, v2, :cond_5

    .line 463
    iget-object v1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v1}, Lru/stalker/cop/Armory$Host;->bags()Ljava/util/List;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    return-object v0

    .line 466
    :cond_5
    iget-object v1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v1}, Lru/stalker/cop/Armory$Host;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_6
    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ShopPage$Item;

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->cat:I

    iget v4, p0, Lru/stalker/cop/Armory;->cat:I

    if-ne v3, v4, :cond_6

    iget v3, p0, Lru/stalker/cop/Armory;->sub:I

    if-eqz v3, :cond_7

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->sub:I

    iget v4, p0, Lru/stalker/cop/Armory;->sub:I

    if-ne v3, v4, :cond_6

    :cond_7
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 467
    :cond_8
    iget v1, p0, Lru/stalker/cop/Armory;->sort:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_9

    new-instance v1, Lru/stalker/cop/Armory$$ExternalSyntheticLambda27;

    invoke-direct {v1, p0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda27;-><init>(Lru/stalker/cop/Armory;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0

    .line 468
    :cond_9
    new-instance v1, Lru/stalker/cop/Armory$$ExternalSyntheticLambda28;

    invoke-direct {v1, p0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda28;-><init>(Lru/stalker/cop/Armory;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method private mercDetails(Lru/stalker/cop/ShopPage$Item;Lru/stalker/cop/MercPanel;)V
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    .line 1191
    iget v2, v0, Lru/stalker/cop/ShopPage$Item;->merc:I

    invoke-virtual/range {p2 .. p2}, Lru/stalker/cop/MercPanel;->typeList()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_0

    invoke-virtual/range {p2 .. p2}, Lru/stalker/cop/MercPanel;->typeList()Ljava/util/List;

    move-result-object v2

    iget v0, v0, Lru/stalker/cop/ShopPage$Item;->merc:I

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/MercPanel$Type;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1192
    :goto_0
    const-string v6, " \u0438\u0437 5"

    const v7, 0x3df5c28f    # 0.12f

    const v8, -0x404b64

    const/high16 v9, 0x41380000    # 11.5f

    const v10, -0x1aacc3

    const/4 v11, 0x5

    const/4 v12, -0x1

    const/high16 v13, 0x40c00000    # 6.0f

    const/high16 v14, 0x41200000    # 10.0f

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 1193
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1194
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1195
    invoke-direct {v1}, Lru/stalker/cop/Armory;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1196
    invoke-direct {v1, v14}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    const/high16 v15, 0x41000000    # 8.0f

    invoke-direct {v1, v15}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-direct {v1, v14}, Lru/stalker/cop/Armory;->U(F)I

    move-result v15

    invoke-direct {v1, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v14

    invoke-virtual {v4, v5, v2, v15, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1197
    const-string v2, "\u0411\u041e\u0415\u0426"

    invoke-direct {v1, v2, v9, v8, v3}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1198
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1199
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1200
    const-string v2, "\u041c\u0435\u0442\u043a\u043e\u0441\u0442\u044c"

    const-string v5, "\u0416\u0438\u0432\u0443\u0447\u0435\u0441\u0442\u044c"

    filled-new-array {v2, v5}, [Ljava/lang/String;

    move-result-object v14

    .line 1201
    iget v2, v0, Lru/stalker/cop/MercPanel$Type;->aim:I

    iget v0, v0, Lru/stalker/cop/MercPanel$Type;->hp:I

    filled-new-array {v2, v0}, [I

    move-result-object v15

    const/4 v0, 0x0

    :goto_1
    const/4 v2, 0x2

    if-ge v0, v2, :cond_1

    .line 1203
    aget v2, v15, v0

    invoke-static {v11, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    move v5, v3

    .line 1204
    new-instance v3, Lru/stalker/cop/ShopPage$Row;

    aget-object v5, v14, v0

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    int-to-float v2, v2

    const/high16 v17, 0x40a00000    # 5.0f

    div-float v2, v2, v17

    invoke-direct {v3, v5, v11, v2, v10}, Lru/stalker/cop/ShopPage$Row;-><init>(Ljava/lang/String;Ljava/lang/String;FI)V

    move v2, v0

    .line 1205
    new-instance v0, Lru/stalker/cop/Armory$StatLine;

    move v5, v2

    iget-object v2, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    move-object v11, v4

    const/high16 v4, -0x40800000    # -1.0f

    move/from16 v17, v5

    const v5, -0x1aacc3

    move-object v13, v11

    const/4 v10, 0x1

    const/4 v11, 0x0

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/Armory$StatLine;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Row;FI)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41a80000    # 21.0f

    invoke-direct {v1, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-direct {v2, v12, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v17, 0x1

    move v3, v10

    move-object v4, v13

    const v10, -0x1aacc3

    const/4 v11, 0x5

    const/high16 v13, 0x40c00000    # 6.0f

    goto :goto_1

    :cond_1
    move v10, v3

    move-object v13, v4

    const/4 v11, 0x0

    .line 1207
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v0, v12, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 1208
    invoke-direct {v1, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    iput v3, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1209
    iget-object v3, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_2
    move v10, v3

    const/4 v2, -0x2

    const/4 v11, 0x0

    .line 1211
    :goto_2
    const-string v0, "\u041e\u0420\u0423\u0416\u0418\u0415"

    invoke-direct {v1, v0, v9, v8, v10}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    .line 1212
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1213
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41200000    # 10.0f

    .line 1214
    invoke-direct {v1, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/high16 v2, 0x40800000    # 4.0f

    .line 1215
    invoke-direct {v1, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1216
    iget-object v4, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1217
    invoke-virtual/range {p2 .. p2}, Lru/stalker/cop/MercPanel;->weaponList()Ljava/util/List;

    move-result-object v0

    move v3, v11

    .line 1218
    :goto_3
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_9

    .line 1219
    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cop/MercPanel$Weapon;

    .line 1220
    iget v5, v1, Lru/stalker/cop/Armory;->mercWeapon:I

    if-ne v3, v5, :cond_3

    move v5, v10

    goto :goto_4

    :cond_3
    move v5, v11

    .line 1221
    :goto_4
    new-instance v7, Landroid/widget/LinearLayout;

    iget-object v8, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1222
    invoke-virtual {v7, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 1223
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1224
    invoke-direct {v1}, Lru/stalker/cop/Armory;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v8

    const/high16 v9, 0x3f800000    # 1.0f

    if-eqz v5, :cond_4

    const v13, 0x3e3851ec    # 0.18f

    const v14, -0x1aacc3

    .line 1226
    invoke-static {v14, v13}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v13

    invoke-virtual {v8, v13}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1227
    invoke-direct {v1, v9}, Lru/stalker/cop/Armory;->U(F)I

    move-result v13

    invoke-static {v10, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    const v15, 0x3f59999a    # 0.85f

    invoke-static {v14, v15}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v15

    invoke-virtual {v8, v13, v15}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    goto :goto_5

    :cond_4
    const v14, -0x1aacc3

    .line 1229
    :goto_5
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v8, 0x40c00000    # 6.0f

    .line 1230
    invoke-direct {v1, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v13

    const/high16 v8, 0x41200000    # 10.0f

    invoke-direct {v1, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v15

    invoke-virtual {v7, v13, v11, v15, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1231
    iget-object v13, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object v15, v4, Lru/stalker/cop/MercPanel$Weapon;->section:Ljava/lang/String;

    invoke-interface {v13, v15}, Lru/stalker/cop/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v13

    const/high16 v15, 0x42300000    # 44.0f

    if-eqz v13, :cond_5

    .line 1232
    new-instance v8, Lru/stalker/cop/Armory$IconView;

    iget-object v14, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v8, v1, v14, v13}, Lru/stalker/cop/Armory$IconView;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Item;)V

    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v15}, Lru/stalker/cop/Armory;->U(F)I

    move-result v14

    const/high16 v12, 0x42080000    # 34.0f

    invoke-direct {v1, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v12

    invoke-direct {v13, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v8, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1233
    :cond_5
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v12, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v8, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1234
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v12, 0x40c00000    # 6.0f

    .line 1235
    invoke-direct {v1, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v13

    invoke-direct {v1, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v14

    invoke-virtual {v8, v13, v11, v14, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move-object/from16 v13, p2

    .line 1236
    invoke-virtual {v13, v4}, Lru/stalker/cop/MercPanel;->weaponLabel(Lru/stalker/cop/MercPanel$Weapon;)Ljava/lang/String;

    move-result-object v14

    if-eqz v5, :cond_6

    const/16 v16, -0xb26

    goto :goto_6

    :cond_6
    const v16, -0x1c263e

    :goto_6
    move/from16 v12, v16

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v1, v14, v2, v12, v10}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1237
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1238
    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1239
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1240
    iget v2, v4, Lru/stalker/cop/MercPanel$Weapon;->dmg:I

    const/4 v12, 0x5

    invoke-static {v12, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v14, v4, Lru/stalker/cop/MercPanel$Weapon;->range:I

    invoke-static {v12, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v10, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v15, "\u0443\u0440\u043e\u043d "

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0438\u0437 5 \u00b7 \u0434\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c "

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v12, 0x41280000    # 10.5f

    const v14, -0x646d81

    invoke-direct {v1, v2, v12, v14, v11}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1241
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v2, v11, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1242
    iget v2, v4, Lru/stalker/cop/MercPanel$Weapon;->price:I

    if-lez v2, :cond_7

    iget v2, v4, Lru/stalker/cop/MercPanel$Weapon;->price:I

    int-to-long v8, v2

    invoke-static {v8, v9}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v8, "+"

    invoke-direct {v4, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_7

    :cond_7
    const-string v2, "\u0432\u0445\u043e\u0434\u0438\u0442"

    :goto_7
    if-eqz v5, :cond_8

    const/16 v4, -0x7e86

    goto :goto_8

    :cond_8
    const v4, -0x46516e

    :goto_8
    const/high16 v5, 0x41480000    # 12.5f

    invoke-direct {v1, v2, v5, v4, v10}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1244
    new-instance v2, Lru/stalker/cop/Armory$$ExternalSyntheticLambda21;

    invoke-direct {v2, v1, v3}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda21;-><init>(Lru/stalker/cop/Armory;I)V

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1249
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42300000    # 44.0f

    invoke-direct {v1, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40800000    # 4.0f

    .line 1250
    invoke-direct {v1, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    iput v8, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1251
    iget-object v8, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    move v2, v4

    move v12, v5

    goto/16 :goto_3

    :cond_9
    return-void
.end method

.method private mercEntries(Ljava/util/List;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cop/ShopPage$Item;",
            ">;)V"
        }
    .end annotation

    .line 1097
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->merc()Lru/stalker/cop/MercPanel;

    move-result-object v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 1099
    :cond_0
    invoke-virtual {v0}, Lru/stalker/cop/MercPanel;->typeList()Ljava/util/List;

    move-result-object v1

    .line 1100
    invoke-virtual {v0}, Lru/stalker/cop/MercPanel;->weaponList()Ljava/util/List;

    move-result-object v2

    .line 1101
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_2

    .line 1102
    :cond_1
    iget v3, p0, Lru/stalker/cop/Armory;->mercWeapon:I

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ltz v3, :cond_2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v6

    if-lt v3, v6, :cond_3

    :cond_2
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    sub-int/2addr v3, v5

    invoke-virtual {v0}, Lru/stalker/cop/MercPanel;->defaultWeapon()I

    move-result v6

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    iput v3, p0, Lru/stalker/cop/Armory;->mercWeapon:I

    .line 1103
    :cond_3
    iget v3, p0, Lru/stalker/cop/Armory;->mercWeapon:I

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/MercPanel$Weapon;

    .line 1104
    :goto_0
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v4, v3, :cond_5

    .line 1105
    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/MercPanel$Type;

    .line 1106
    new-instance v6, Lru/stalker/cop/ShopPage$Item;

    invoke-direct {v6}, Lru/stalker/cop/ShopPage$Item;-><init>()V

    .line 1107
    iget-object v7, v3, Lru/stalker/cop/MercPanel$Type;->id:Ljava/lang/String;

    iget-object v8, v2, Lru/stalker/cop/MercPanel$Weapon;->id:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "merc:"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ":"

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    .line 1108
    iget-object v7, v3, Lru/stalker/cop/MercPanel$Type;->name:Ljava/lang/String;

    iput-object v7, v6, Lru/stalker/cop/ShopPage$Item;->name:Ljava/lang/String;

    .line 1109
    iget-object v7, v3, Lru/stalker/cop/MercPanel$Type;->desc:Ljava/lang/String;

    if-nez v7, :cond_4

    const-string v7, ""

    goto :goto_1

    :cond_4
    iget-object v7, v3, Lru/stalker/cop/MercPanel$Type;->desc:Ljava/lang/String;

    :goto_1
    iput-object v7, v6, Lru/stalker/cop/ShopPage$Item;->desc:Ljava/lang/String;

    .line 1110
    iget v7, v3, Lru/stalker/cop/MercPanel$Type;->price:I

    iget v8, v2, Lru/stalker/cop/MercPanel$Weapon;->price:I

    add-int/2addr v7, v8

    iput v7, v6, Lru/stalker/cop/ShopPage$Item;->price:I

    .line 1111
    invoke-virtual {v0}, Lru/stalker/cop/MercPanel;->maxQty()I

    move-result v7

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iput v7, v6, Lru/stalker/cop/ShopPage$Item;->maxQty:I

    const/4 v7, -0x1

    .line 1112
    iput v7, v6, Lru/stalker/cop/ShopPage$Item;->cat:I

    .line 1113
    iput v4, v6, Lru/stalker/cop/ShopPage$Item;->merc:I

    .line 1114
    iget-object v7, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    iget-object v8, v3, Lru/stalker/cop/MercPanel$Type;->id:Ljava/lang/String;

    invoke-static {v8}, Lru/stalker/cop/MercPanel;->artIndex(Ljava/lang/String;)I

    move-result v8

    invoke-static {v7, v8}, Lru/stalker/cop/MercPanel;->portrait(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v7

    iput-object v7, v6, Lru/stalker/cop/ShopPage$Item;->art:Landroid/graphics/Bitmap;

    .line 1115
    iget-object v7, v3, Lru/stalker/cop/MercPanel$Type;->id:Ljava/lang/String;

    invoke-static {v7}, Lru/stalker/cop/MercPanel;->visualFor(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v6, Lru/stalker/cop/ShopPage$Item;->actorVisual:Ljava/lang/String;

    .line 1116
    iget-object v3, v3, Lru/stalker/cop/MercPanel$Type;->name:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lru/stalker/cop/MercPanel;->weaponLabel(Lru/stalker/cop/MercPanel$Weapon;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v6, Lru/stalker/cop/ShopPage$Item;->buyLabel:Ljava/lang/String;

    .line 1117
    invoke-interface {p1, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_5
    :goto_2
    return-void
.end method

.method private modelMatches(Lru/stalker/cop/ShopPage$Item;)Z
    .locals 1

    .line 690
    iget-object v0, p0, Lru/stalker/cop/Armory;->modelVisual:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-static {p1}, Lru/stalker/cop/Armory;->visualOf(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method private nextCompare()V
    .locals 5

    .line 708
    iget-object v0, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    if-nez v0, :cond_0

    goto :goto_1

    .line 709
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 710
    iget-object v1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v1}, Lru/stalker/cop/Armory$Host;->items()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ShopPage$Item;

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->cat:I

    iget-object v4, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    iget v4, v4, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-ne v3, v4, :cond_1

    iget-object v3, v2, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    iget-object v4, v4, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    iget v3, v3, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-nez v3, :cond_2

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->sub:I

    iget-object v4, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    iget v4, v4, Lru/stalker/cop/ShopPage$Item;->sub:I

    if-ne v3, v4, :cond_1

    :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 711
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    :goto_1
    return-void

    .line 712
    :cond_4
    new-instance v1, Lru/stalker/cop/Armory$$ExternalSyntheticLambda15;

    invoke-direct {v1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda15;-><init>()V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 713
    iget-object v1, p0, Lru/stalker/cop/Armory;->cmp:Lru/stalker/cop/ShopPage$Item;

    if-nez v1, :cond_5

    const/4 v1, -0x1

    goto :goto_2

    :cond_5
    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    :goto_2
    add-int/lit8 v1, v1, 0x1

    .line 714
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    rem-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/cop/ShopPage$Item;

    iput-object v0, p0, Lru/stalker/cop/Armory;->cmp:Lru/stalker/cop/ShopPage$Item;

    .line 715
    iget-object v0, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->showRight(Lru/stalker/cop/ShopPage$Item;)V

    return-void
.end method

.method private offerEntry(Lru/stalker/cop/ShopHome$Offer;)Lru/stalker/cop/ShopPage$Item;
    .locals 2

    .line 1084
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0, p1}, Lru/stalker/cop/Armory$Host;->offerItem(Lru/stalker/cop/ShopHome$Offer;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v0

    .line 1085
    iput-object p1, v0, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    .line 1086
    iget v1, p1, Lru/stalker/cop/ShopHome$Offer;->old:I

    iput v1, v0, Lru/stalker/cop/ShopPage$Item;->old:I

    .line 1087
    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    iget-object p1, p1, Lru/stalker/cop/ShopHome$Offer;->art:Ljava/lang/String;

    invoke-static {v1, p1}, Lru/stalker/cop/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, v0, Lru/stalker/cop/ShopPage$Item;->art:Landroid/graphics/Bitmap;

    .line 1088
    iget-object p1, v0, Lru/stalker/cop/ShopPage$Item;->desc:Ljava/lang/String;

    if-nez p1, :cond_0

    const-string p1, ""

    iput-object p1, v0, Lru/stalker/cop/ShopPage$Item;->desc:Ljava/lang/String;

    :cond_0
    return-object v0
.end method

.method private static parse(Ljava/lang/String;)I
    .locals 0

    .line 1855
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method

.method private pickStart(Ljava/util/List;)Lru/stalker/cop/ShopPage$Item;
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cop/ShopPage$Item;",
            ">;)",
            "Lru/stalker/cop/ShopPage$Item;"
        }
    .end annotation

    .line 475
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    invoke-static {v0}, Lru/stalker/cop/Armory;->isOfferCat(I)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-object v2

    :cond_0
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    const/16 v2, 0x69

    if-ne v0, v2, :cond_1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x1

    if-le v0, v2, :cond_1

    move v1, v2

    :cond_1
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cop/ShopPage$Item;

    return-object p1

    .line 478
    :cond_2
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v4, v1

    move-object v3, v2

    :cond_3
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/ShopPage$Item;

    .line 479
    iget-object v6, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object v7, v5, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v6, v7}, Lru/stalker/cop/Armory$Host;->pop(Ljava/lang/String;)I

    move-result v6

    if-le v6, v4, :cond_3

    move-object v3, v5

    move v4, v6

    goto :goto_0

    :cond_4
    if-eqz v3, :cond_5

    return-object v3

    .line 483
    :cond_5
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    const/16 v3, 0x64

    if-ne v0, v3, :cond_7

    .line 484
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/ShopPage$Item;

    iget v4, v3, Lru/stalker/cop/ShopPage$Item;->price:I

    if-lez v4, :cond_6

    return-object v3

    .line 486
    :cond_7
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    return-object v2

    :cond_8
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    const/4 v2, 0x2

    if-le v0, v2, :cond_9

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    mul-int/2addr v0, v2

    div-int/lit8 v1, v0, 0x3

    :cond_9
    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cop/ShopPage$Item;

    return-object p1
.end method

.method private pickTop()Lru/stalker/cop/ShopPage$Item;
    .locals 9

    .line 1415
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->hit()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 1416
    :cond_0
    iget-object v2, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v2, v0}, Lru/stalker/cop/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_1

    return-object v0

    .line 1420
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->popular()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, -0x1

    move-object v3, v1

    move-object v4, v3

    :cond_2
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v6, 0x2

    if-eqz v5, :cond_6

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 1421
    iget-object v7, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v7, v5}, Lru/stalker/cop/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v7

    if-eqz v7, :cond_2

    .line 1422
    iget v8, v7, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-eqz v8, :cond_3

    iget v8, v7, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-ne v8, v6, :cond_2

    :cond_3
    iget v8, v7, Lru/stalker/cop/ShopPage$Item;->tier:I

    if-ge v8, v6, :cond_4

    goto :goto_1

    :cond_4
    if-nez v4, :cond_5

    move-object v4, v7

    .line 1424
    :cond_5
    iget-object v6, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v6, v5}, Lru/stalker/cop/Armory$Host;->pop(Ljava/lang/String;)I

    move-result v5

    if-le v5, v2, :cond_2

    move v2, v5

    move-object v3, v7

    goto :goto_1

    :cond_6
    if-eqz v3, :cond_7

    const/4 v0, 0x3

    if-lt v2, v0, :cond_7

    return-object v3

    :cond_7
    if-eqz v4, :cond_8

    return-object v4

    .line 1430
    :cond_8
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->items()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ShopPage$Item;

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-eqz v3, :cond_a

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-ne v3, v6, :cond_9

    :cond_a
    if-eqz v1, :cond_b

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->price:I

    iget v4, v1, Lru/stalker/cop/ShopPage$Item;->price:I

    if-le v3, v4, :cond_9

    :cond_b
    move-object v1, v2

    goto :goto_2

    :cond_c
    return-object v1
.end method

.method private place()V
    .locals 13

    .line 359
    iget v0, p0, Lru/stalker/cop/Armory;->w:I

    if-nez v0, :cond_0

    goto/16 :goto_2

    :cond_0
    const/high16 v0, 0x42800000    # 64.0f

    .line 360
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    const/high16 v2, 0x43960000    # 300.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    const/high16 v3, 0x43a00000    # 320.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    .line 361
    iget-object v5, p0, Lru/stalker/cop/Armory;->top:Landroid/widget/LinearLayout;

    iget v6, p0, Lru/stalker/cop/Armory;->w:I

    const/4 v7, 0x0

    invoke-static {v5, v7, v7, v6, v1}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    .line 362
    iget-object v5, p0, Lru/stalker/cop/Armory;->top:Landroid/widget/LinearLayout;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-virtual {v5, v4, v7, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 363
    iget-object v5, p0, Lru/stalker/cop/Armory;->top:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v7}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 364
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x43120000    # 146.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    const/high16 v9, 0x42300000    # 44.0f

    invoke-direct {p0, v9}, Lru/stalker/cop/Armory;->U(F)I

    move-result v10

    invoke-direct {v6, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v6}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 365
    check-cast v5, Landroid/widget/TextView;

    const/high16 v6, 0x41a80000    # 21.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v5, v7, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 366
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x432a0000    # 170.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    const/high16 v8, 0x42380000    # 46.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    invoke-direct {v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 367
    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 368
    iget-object v8, p0, Lru/stalker/cop/Armory;->balanceView:Landroid/widget/TextView;

    invoke-virtual {v8, v5}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    iget-object v5, p0, Lru/stalker/cop/Armory;->balanceView:Landroid/widget/TextView;

    const/high16 v8, 0x41a00000    # 20.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v10

    int-to-float v10, v10

    invoke-virtual {v5, v7, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 370
    iget-object v5, p0, Lru/stalker/cop/Armory;->balanceView:Landroid/widget/TextView;

    const/high16 v10, 0x42600000    # 56.0f

    invoke-direct {p0, v10}, Lru/stalker/cop/Armory;->U(F)I

    move-result v10

    const/high16 v11, 0x41f00000    # 30.0f

    invoke-direct {p0, v11}, Lru/stalker/cop/Armory;->U(F)I

    move-result v11

    invoke-virtual {v5, v10, v7, v11, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 371
    iget-object v5, p0, Lru/stalker/cop/Armory;->top:Landroid/widget/LinearLayout;

    const/4 v10, 0x3

    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 372
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42200000    # 40.0f

    invoke-direct {p0, v11}, Lru/stalker/cop/Armory;->U(F)I

    move-result v12

    invoke-direct {p0, v9}, Lru/stalker/cop/Armory;->U(F)I

    move-result v9

    invoke-direct {v10, v12, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 373
    check-cast v5, Landroid/widget/TextView;

    invoke-direct {p0, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v5, v7, v8}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v5, 0x40800000    # 4.0f

    .line 374
    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    add-int/2addr v5, v1

    iget v8, p0, Lru/stalker/cop/Armory;->h:I

    sub-int/2addr v8, v5

    sub-int/2addr v8, v4

    .line 375
    iput v4, p0, Lru/stalker/cop/Armory;->pM:I

    .line 376
    iput v2, p0, Lru/stalker/cop/Armory;->pLw:I

    .line 377
    iput v3, p0, Lru/stalker/cop/Armory;->pRw:I

    .line 378
    iput v5, p0, Lru/stalker/cop/Armory;->pTop:I

    .line 379
    iput v8, p0, Lru/stalker/cop/Armory;->pH:I

    .line 380
    iget-object v9, p0, Lru/stalker/cop/Armory;->left:Landroid/widget/LinearLayout;

    invoke-static {v9, v4, v5, v2, v8}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    .line 381
    iget-object v9, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    iget v10, p0, Lru/stalker/cop/Armory;->w:I

    sub-int/2addr v10, v4

    sub-int/2addr v10, v3

    invoke-static {v9, v10, v5, v3, v8}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    add-int/2addr v2, v4

    .line 382
    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    add-int/2addr v2, v5

    iget v5, p0, Lru/stalker/cop/Armory;->w:I

    sub-int/2addr v5, v4

    sub-int/2addr v5, v3

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    sub-int/2addr v5, v3

    .line 383
    iput v2, p0, Lru/stalker/cop/Armory;->pSl:I

    .line 384
    iput v5, p0, Lru/stalker/cop/Armory;->pSr:I

    .line 385
    iget-object v3, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    iget v6, p0, Lru/stalker/cop/Armory;->h:I

    sub-int/2addr v6, v4

    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    sub-int/2addr v6, v4

    sub-int/2addr v5, v2

    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v0

    invoke-static {v3, v2, v6, v5, v0}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    .line 386
    iget-object v0, p0, Lru/stalker/cop/Armory;->stage:Lru/stalker/cop/Armory$StageBg;

    invoke-virtual {v0}, Lru/stalker/cop/Armory$StageBg;->layoutPedestal()V

    .line 388
    iget-object v0, p0, Lru/stalker/cop/Armory;->stage:Lru/stalker/cop/Armory$StageBg;

    iget v0, v0, Lru/stalker/cop/Armory$StageBg;->pedY:F

    invoke-direct {p0, v11}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 389
    iput v2, p0, Lru/stalker/cop/Armory;->boxL:I

    .line 390
    iput v5, p0, Lru/stalker/cop/Armory;->boxW_:I

    .line 391
    iput v1, p0, Lru/stalker/cop/Armory;->actorTop:I

    const/high16 v3, 0x42c80000    # 100.0f

    .line 392
    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    sub-int/2addr v0, v1

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lru/stalker/cop/Armory;->actorH:I

    .line 394
    iget-object v0, p0, Lru/stalker/cop/Armory;->stage:Lru/stalker/cop/Armory$StageBg;

    iget v0, v0, Lru/stalker/cop/Armory$StageBg;->pedY:F

    const/high16 v4, 0x432f0000    # 175.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v0, v4

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lru/stalker/cop/Armory;->itemTop:I

    .line 395
    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v0

    iget-object v3, p0, Lru/stalker/cop/Armory;->stage:Lru/stalker/cop/Armory$StageBg;

    iget v3, v3, Lru/stalker/cop/Armory$StageBg;->pedY:F

    const/high16 v4, 0x42700000    # 60.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    int-to-float v6, v6

    add-float/2addr v3, v6

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iget v6, p0, Lru/stalker/cop/Armory;->itemTop:I

    sub-int/2addr v3, v6

    invoke-static {v0, v3}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lru/stalker/cop/Armory;->itemH:I

    .line 396
    iget-object v3, p0, Lru/stalker/cop/Armory;->modelBox:Landroid/widget/FrameLayout;

    iget-boolean v6, p0, Lru/stalker/cop/Armory;->modelItem:Z

    if-eqz v6, :cond_1

    iget v8, p0, Lru/stalker/cop/Armory;->itemTop:I

    goto :goto_0

    :cond_1
    iget v8, p0, Lru/stalker/cop/Armory;->actorTop:I

    :goto_0
    if-eqz v6, :cond_2

    goto :goto_1

    :cond_2
    iget v0, p0, Lru/stalker/cop/Armory;->actorH:I

    :goto_1
    invoke-static {v3, v2, v8, v5, v0}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    .line 397
    iget-object v0, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    iget v3, p0, Lru/stalker/cop/Armory;->actorH:I

    invoke-static {v0, v2, v1, v5, v3}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    .line 398
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v5, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 399
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 400
    iget-object v1, p0, Lru/stalker/cop/Armory;->stage:Lru/stalker/cop/Armory$StageBg;

    iget v1, v1, Lru/stalker/cop/Armory$StageBg;->pedY:F

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 401
    iget-object v1, p0, Lru/stalker/cop/Armory;->spinHint:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 402
    iget-object v0, p0, Lru/stalker/cop/Armory;->spinHint:Landroid/widget/TextView;

    const/high16 v1, 0x41300000    # 11.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v7, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 403
    iget-boolean v0, p0, Lru/stalker/cop/Armory;->homeMode:Z

    xor-int/lit8 v1, v0, 0x1

    iput-boolean v1, p0, Lru/stalker/cop/Armory;->homeMode:Z

    .line 404
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->setHomeMode(Z)V

    .line 405
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    if-ltz v0, :cond_3

    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->refresh(Z)V

    :cond_3
    :goto_2
    return-void
.end method

.method private proof(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    const/high16 v0, 0x41300000    # 11.0f

    const v1, -0x16203a

    const/4 v2, 0x1

    .line 1873
    invoke-direct {p0, p1, v0, v1, v2}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 1874
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1875
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v0, -0x80000000

    .line 1876
    invoke-virtual {v1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 1877
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    const v2, 0x24ffffff

    invoke-virtual {v1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1878
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x41000000    # 8.0f

    .line 1879
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v0

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1880
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40a00000    # 5.0f

    .line 1881
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1882
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method private refresh(Z)V
    .locals 4

    .line 423
    iget v0, p0, Lru/stalker/cop/Armory;->w:I

    if-nez v0, :cond_0

    return-void

    .line 424
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/Armory;->buildTabs()V

    .line 425
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    const/16 v1, 0x66

    if-ne v0, v1, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->setHomeMode(Z)V

    .line 426
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    if-ne v0, v1, :cond_2

    .line 427
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->showHome(Z)V

    return-void

    .line 430
    :cond_2
    invoke-direct {p0}, Lru/stalker/cop/Armory;->listFor()Ljava/util/List;

    move-result-object v0

    .line 433
    iget-object v1, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    if-eqz v1, :cond_4

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/ShopPage$Item;

    iget-object v3, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    invoke-static {v2, v3}, Lru/stalker/cop/Armory;->sameEntry(Lru/stalker/cop/ShopPage$Item;Lru/stalker/cop/ShopPage$Item;)Z

    move-result v3

    if-eqz v3, :cond_3

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_1
    if-eqz v2, :cond_5

    goto :goto_2

    .line 434
    :cond_5
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->pickStart(Ljava/util/List;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v2

    :goto_2
    iput-object v2, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    .line 435
    invoke-direct {p0}, Lru/stalker/cop/Armory;->buildChips()V

    .line 436
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->buildList(Ljava/util/List;)V

    .line 437
    invoke-direct {p0}, Lru/stalker/cop/Armory;->updateBalance()V

    .line 438
    iget-object v0, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    if-eqz v0, :cond_6

    invoke-direct {p0, v0, p1}, Lru/stalker/cop/Armory;->select(Lru/stalker/cop/ShopPage$Item;Z)V

    return-void

    .line 439
    :cond_6
    invoke-direct {p0}, Lru/stalker/cop/Armory;->showEmpty()V

    return-void
.end method

.method private releaseModel()V
    .locals 3

    .line 1837
    iget-object v0, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    const/4 v1, 0x0

    .line 1838
    iput-object v1, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    const/4 v2, 0x0

    .line 1839
    iput-boolean v2, p0, Lru/stalker/cop/Armory;->modelShown:Z

    if-nez v0, :cond_0

    goto :goto_0

    .line 1842
    :cond_0
    :try_start_0
    invoke-virtual {v0, v1}, Lru/stalker/cop/ModelView;->setListener(Lru/stalker/cop/ModelView$Listener;)V

    .line 1843
    iget-object v1, p0, Lru/stalker/cop/Armory;->modelBox:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 1844
    invoke-virtual {v0}, Lru/stalker/cop/ModelView;->release()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_0
    return-void
.end method

.method private static sameEntry(Lru/stalker/cop/ShopPage$Item;Lru/stalker/cop/ShopPage$Item;)Z
    .locals 1

    .line 1054
    iget v0, p0, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-gez v0, :cond_1

    iget v0, p1, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz v0, :cond_0

    goto :goto_0

    .line 1055
    :cond_0
    iget-object p0, p0, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0

    .line 1054
    :cond_1
    :goto_0
    iget p0, p0, Lru/stalker/cop/ShopPage$Item;->merc:I

    iget p1, p1, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ne p0, p1, :cond_2

    const/4 p0, 0x1

    return p0

    :cond_2
    const/4 p0, 0x0

    return p0
.end method

.method private select(Lru/stalker/cop/ShopPage$Item;Z)V
    .locals 9

    .line 657
    iget-object v0, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    iget-object v0, v0, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    iget-object v3, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->modelMatches(Lru/stalker/cop/ShopPage$Item;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move v0, v1

    goto :goto_1

    :cond_1
    :goto_0
    move v0, v2

    .line 658
    :goto_1
    iput-object p1, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    .line 659
    iput v2, p0, Lru/stalker/cop/Armory;->qty:I

    .line 660
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->defaultCompare(Lru/stalker/cop/ShopPage$Item;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v3

    iput-object v3, p0, Lru/stalker/cop/Armory;->cmp:Lru/stalker/cop/ShopPage$Item;

    const/4 v3, 0x0

    move v4, v1

    .line 662
    :goto_2
    iget-object v5, p0, Lru/stalker/cop/Armory;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v5

    if-ge v4, v5, :cond_5

    .line 663
    iget-object v5, p0, Lru/stalker/cop/Armory;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    .line 664
    instance-of v6, v5, Lru/stalker/cop/Armory$Row;

    if-eqz v6, :cond_2

    move-object v7, v5

    check-cast v7, Lru/stalker/cop/Armory$Row;

    iget-object v7, v7, Lru/stalker/cop/Armory$Row;->it:Lru/stalker/cop/ShopPage$Item;

    iget-object v7, v7, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    iget-object v8, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    move v7, v2

    goto :goto_3

    :cond_2
    move v7, v1

    :goto_3
    if-eqz v6, :cond_3

    .line 665
    move-object v6, v5

    check-cast v6, Lru/stalker/cop/Armory$Row;

    invoke-virtual {v6, v7}, Lru/stalker/cop/Armory$Row;->setOn(Z)V

    :cond_3
    if-eqz v7, :cond_4

    move-object v3, v5

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_2

    :cond_5
    if-eqz v3, :cond_6

    .line 671
    iget-object v1, p0, Lru/stalker/cop/Armory;->listScroll:Landroid/widget/ScrollView;

    new-instance v2, Lru/stalker/cop/Armory$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, v3}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda5;-><init>(Lru/stalker/cop/Armory;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 676
    :cond_6
    invoke-static {p1}, Lru/stalker/cop/Armory;->accent(Lru/stalker/cop/ShopPage$Item;)I

    move-result v1

    .line 677
    iget-object v2, p0, Lru/stalker/cop/Armory;->stage:Lru/stalker/cop/Armory$StageBg;

    invoke-virtual {v2, v1}, Lru/stalker/cop/Armory$StageBg;->setAccent(I)V

    .line 678
    iget-object v1, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    invoke-virtual {v1, p1}, Lru/stalker/cop/Armory$IconStage;->set(Lru/stalker/cop/ShopPage$Item;)V

    if-eqz v0, :cond_7

    .line 679
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->showModel(Lru/stalker/cop/ShopPage$Item;)V

    .line 680
    :cond_7
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->showRight(Lru/stalker/cop/ShopPage$Item;)V

    .line 681
    invoke-direct {p0}, Lru/stalker/cop/Armory;->updateKit()V

    if-eqz p2, :cond_8

    .line 683
    iget-object p1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    const p2, 0x3ecccccd    # 0.4f

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 684
    iget-object p1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xb4

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 685
    iget-object p1, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    invoke-virtual {p1}, Lru/stalker/cop/Armory$IconStage;->pop()V

    :cond_8
    return-void
.end method

.method private static set(Landroid/view/View;IIII)V
    .locals 1

    .line 409
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, p3, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 410
    iput p1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 411
    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 412
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private setHomeMode(Z)V
    .locals 9

    .line 1380
    iget v0, p0, Lru/stalker/cop/Armory;->w:I

    if-eqz v0, :cond_b

    iget v0, p0, Lru/stalker/cop/Armory;->pH:I

    if-nez v0, :cond_0

    goto/16 :goto_5

    .line 1384
    :cond_0
    iget-boolean v0, p0, Lru/stalker/cop/Armory;->homeMode:Z

    if-ne p1, v0, :cond_1

    goto/16 :goto_4

    .line 1385
    :cond_1
    iput-boolean p1, p0, Lru/stalker/cop/Armory;->homeMode:Z

    const/high16 v0, 0x42c80000    # 100.0f

    .line 1386
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    .line 1387
    iget v3, p0, Lru/stalker/cop/Armory;->pH:I

    if-eqz p1, :cond_2

    sub-int/2addr v3, v1

    sub-int/2addr v3, v2

    .line 1388
    :cond_2
    iget-object v4, p0, Lru/stalker/cop/Armory;->left:Landroid/widget/LinearLayout;

    iget v5, p0, Lru/stalker/cop/Armory;->pM:I

    iget v6, p0, Lru/stalker/cop/Armory;->pTop:I

    iget v7, p0, Lru/stalker/cop/Armory;->pLw:I

    invoke-static {v4, v5, v6, v7, v3}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    .line 1389
    iget-object v4, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    iget v5, p0, Lru/stalker/cop/Armory;->w:I

    iget v6, p0, Lru/stalker/cop/Armory;->pM:I

    sub-int/2addr v5, v6

    iget v6, p0, Lru/stalker/cop/Armory;->pRw:I

    sub-int/2addr v5, v6

    iget v7, p0, Lru/stalker/cop/Armory;->pTop:I

    invoke-static {v4, v5, v7, v6, v3}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    .line 1390
    iget-object v4, p0, Lru/stalker/cop/Armory;->homeCats:Landroid/widget/LinearLayout;

    iget v5, p0, Lru/stalker/cop/Armory;->pM:I

    iget v6, p0, Lru/stalker/cop/Armory;->pTop:I

    add-int/2addr v6, v3

    add-int/2addr v6, v2

    iget v7, p0, Lru/stalker/cop/Armory;->w:I

    mul-int/lit8 v8, v5, 0x2

    sub-int/2addr v7, v8

    invoke-static {v4, v5, v6, v7, v1}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    .line 1391
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v4, p0, Lru/stalker/cop/Armory;->pSr:I

    iget v5, p0, Lru/stalker/cop/Armory;->pSl:I

    sub-int/2addr v4, v5

    const/4 v5, -0x2

    invoke-direct {v1, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1392
    iget v4, p0, Lru/stalker/cop/Armory;->pSl:I

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1393
    iget v4, p0, Lru/stalker/cop/Armory;->pTop:I

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    add-int/2addr v4, v6

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1394
    iget-object v4, p0, Lru/stalker/cop/Armory;->homeTitle:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1395
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    iget v4, p0, Lru/stalker/cop/Armory;->pSr:I

    iget v6, p0, Lru/stalker/cop/Armory;->pSl:I

    sub-int/2addr v4, v6

    invoke-direct {v1, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1396
    iget v4, p0, Lru/stalker/cop/Armory;->pSl:I

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1397
    iget v4, p0, Lru/stalker/cop/Armory;->pTop:I

    add-int/2addr v4, v3

    add-int/2addr v4, v2

    .line 1398
    iget-object v2, p0, Lru/stalker/cop/Armory;->stage:Lru/stalker/cop/Armory$StageBg;

    iget v2, v2, Lru/stalker/cop/Armory$StageBg;->pedY:F

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x42480000    # 50.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    sub-int/2addr v4, v3

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1399
    iget-object v2, p0, Lru/stalker/cop/Armory;->homeAction:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 1401
    iget v1, p0, Lru/stalker/cop/Armory;->pTop:I

    if-eqz p1, :cond_3

    const/high16 v2, 0x42600000    # 56.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    add-int/2addr v1, v2

    goto :goto_0

    :cond_3
    const/high16 v2, 0x40800000    # 4.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    sub-int/2addr v1, v2

    :goto_0
    iput v1, p0, Lru/stalker/cop/Armory;->actorTop:I

    .line 1402
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v0

    iget-object v1, p0, Lru/stalker/cop/Armory;->stage:Lru/stalker/cop/Armory$StageBg;

    iget v1, v1, Lru/stalker/cop/Armory$StageBg;->pedY:F

    const/high16 v2, 0x42200000    # 40.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iget v2, p0, Lru/stalker/cop/Armory;->actorTop:I

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lru/stalker/cop/Armory;->actorH:I

    .line 1403
    iget-boolean v1, p0, Lru/stalker/cop/Armory;->modelItem:Z

    if-nez v1, :cond_4

    iget-object v1, p0, Lru/stalker/cop/Armory;->modelBox:Landroid/widget/FrameLayout;

    iget v2, p0, Lru/stalker/cop/Armory;->boxL:I

    iget v3, p0, Lru/stalker/cop/Armory;->actorTop:I

    iget v4, p0, Lru/stalker/cop/Armory;->boxW_:I

    invoke-static {v1, v2, v3, v4, v0}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    .line 1404
    :cond_4
    iget-object v0, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    iget v1, p0, Lru/stalker/cop/Armory;->boxL:I

    iget v2, p0, Lru/stalker/cop/Armory;->actorTop:I

    iget v3, p0, Lru/stalker/cop/Armory;->boxW_:I

    iget v4, p0, Lru/stalker/cop/Armory;->actorH:I

    invoke-static {v0, v1, v2, v3, v4}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    const/16 v0, 0x8

    if-eqz p1, :cond_5

    .line 1405
    iget-object v1, p0, Lru/stalker/cop/Armory;->spinHint:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1406
    :cond_5
    iget-object v1, p0, Lru/stalker/cop/Armory;->homeTitle:Landroid/widget/LinearLayout;

    const/4 v2, 0x0

    if-eqz p1, :cond_6

    move v3, v2

    goto :goto_1

    :cond_6
    move v3, v0

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1407
    iget-object v1, p0, Lru/stalker/cop/Armory;->homeAction:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_7

    move v3, v2

    goto :goto_2

    :cond_7
    move v3, v0

    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1408
    iget-object v1, p0, Lru/stalker/cop/Armory;->homeCats:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_8

    move v3, v2

    goto :goto_3

    :cond_8
    move v3, v0

    :goto_3
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1409
    iget-object v1, p0, Lru/stalker/cop/Armory;->chipScroll:Landroid/widget/HorizontalScrollView;

    if-eqz p1, :cond_9

    move v2, v0

    :cond_9
    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setVisibility(I)V

    if-eqz p1, :cond_a

    .line 1410
    iget-object p1, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_a
    :goto_4
    return-void

    .line 1381
    :cond_b
    :goto_5
    iput-boolean p1, p0, Lru/stalker/cop/Armory;->homeMode:Z

    return-void
.end method

.method private showEmpty()V
    .locals 4

    .line 640
    iget-object v0, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 641
    iget-object v0, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 642
    iget-object v0, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lru/stalker/cop/Armory$IconStage;->set(Lru/stalker/cop/ShopPage$Item;)V

    .line 643
    invoke-direct {p0}, Lru/stalker/cop/Armory;->releaseModel()V

    const v0, -0x464f64

    const/4 v1, 0x0

    .line 644
    const-string v2, "\u0412 \u044d\u0442\u043e\u043c \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u043f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u043e"

    const/high16 v3, 0x41600000    # 14.0f

    invoke-direct {p0, v2, v3, v0, v1}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x11

    .line 645
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 646
    iget-object v1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private showHome(Z)V
    .locals 23

    move-object/from16 v1, p0

    .line 1436
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 1437
    iget-object v2, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v2}, Lru/stalker/cop/Armory$Host;->items()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/ShopPage$Item;

    iget-object v4, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object v5, v3, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v4, v5}, Lru/stalker/cop/Armory$Host;->pop(Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_0

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1438
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    const/4 v8, 0x2

    if-nez v2, :cond_2

    .line 1439
    new-instance v3, Lru/stalker/cop/Armory$$ExternalSyntheticLambda31;

    invoke-direct {v3, v1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda31;-><init>(Lru/stalker/cop/Armory;)V

    invoke-static {v0, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_2

    .line 1442
    :cond_2
    iget-object v3, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v3}, Lru/stalker/cop/Armory$Host;->items()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_3
    :goto_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cop/ShopPage$Item;

    iget v5, v4, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-eqz v5, :cond_4

    iget v5, v4, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-eq v5, v8, :cond_4

    iget v5, v4, Lru/stalker/cop/ShopPage$Item;->cat:I

    const/4 v6, 0x7

    if-ne v5, v6, :cond_3

    :cond_4
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 1443
    :cond_5
    new-instance v3, Lru/stalker/cop/Armory$$ExternalSyntheticLambda34;

    invoke-direct {v3}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda34;-><init>()V

    invoke-static {v0, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 1445
    :goto_2
    iget-object v3, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v3}, Lru/stalker/cop/Armory$Host;->hit()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_6

    const/4 v3, 0x0

    goto :goto_3

    .line 1446
    :cond_6
    iget-object v4, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v4, v3}, Lru/stalker/cop/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v3

    :goto_3
    const/4 v10, 0x0

    if-eqz v3, :cond_7

    .line 1448
    invoke-interface {v0, v3}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 1449
    invoke-interface {v0, v10, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 1451
    :cond_7
    :goto_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    const/16 v5, 0x8

    const/4 v11, 0x1

    if-le v4, v5, :cond_8

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v4

    sub-int/2addr v4, v11

    invoke-interface {v0, v4}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_4

    .line 1452
    :cond_8
    iget-object v4, v1, Lru/stalker/cop/Armory;->listHead:Landroid/widget/TextView;

    if-nez v2, :cond_9

    const-string v5, "\u0425\u0418\u0422\u042b \u041f\u0420\u041e\u0414\u0410\u0416"

    goto :goto_5

    :cond_9
    const-string v5, "\u041b\u0423\u0427\u0428\u0415\u0415 \u0412 \u041c\u0410\u0413\u0410\u0417\u0418\u041d\u0415"

    :goto_5
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1453
    iget-object v4, v1, Lru/stalker/cop/Armory;->listHead:Landroid/widget/TextView;

    const/high16 v5, 0x41480000    # 12.5f

    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v4, v10, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1454
    iget-object v4, v1, Lru/stalker/cop/Armory;->listHead:Landroid/widget/TextView;

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v1, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    const/high16 v13, 0x41200000    # 10.0f

    invoke-direct {v1, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {v1, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    const/high16 v14, 0x40c00000    # 6.0f

    invoke-direct {v1, v14}, Lru/stalker/cop/Armory;->U(F)I

    move-result v15

    invoke-virtual {v4, v5, v6, v7, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1455
    iget-object v4, v1, Lru/stalker/cop/Armory;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v4}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1456
    iget-object v4, v1, Lru/stalker/cop/Armory;->list:Landroid/widget/LinearLayout;

    invoke-direct {v1, v14}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    invoke-direct {v1, v14}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {v1, v14}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-virtual {v4, v5, v10, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1458
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v4, v10

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const/4 v15, -0x1

    if-eqz v5, :cond_b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/ShopPage$Item;

    .line 1459
    new-instance v6, Lru/stalker/cop/Armory$Row;

    iget-object v7, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v6, v1, v7, v5}, Lru/stalker/cop/Armory$Row;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Item;)V

    if-nez v2, :cond_a

    if-eq v5, v3, :cond_a

    add-int/lit8 v4, v4, 0x1

    move v7, v4

    goto :goto_7

    :cond_a
    move v7, v4

    move v4, v10

    .line 1460
    :goto_7
    iput v4, v6, Lru/stalker/cop/Armory$Row;->rank:I

    .line 1461
    new-instance v4, Lru/stalker/cop/Armory$$ExternalSyntheticLambda35;

    invoke-direct {v4, v1, v5}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda35;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v6, v4}, Lru/stalker/cop/Armory$Row;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1462
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42580000    # 54.0f

    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    invoke-direct {v4, v15, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40800000    # 4.0f

    .line 1463
    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1464
    iget-object v5, v1, Lru/stalker/cop/Armory;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v4, v7

    goto :goto_6

    .line 1466
    :cond_b
    iget-object v0, v1, Lru/stalker/cop/Armory;->listScroll:Landroid/widget/ScrollView;

    invoke-virtual {v0, v10, v10}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 1467
    invoke-direct {v1}, Lru/stalker/cop/Armory;->updateBalance()V

    .line 1470
    invoke-direct {v1}, Lru/stalker/cop/Armory;->pickTop()Lru/stalker/cop/ShopPage$Item;

    move-result-object v0

    .line 1471
    iget-object v2, v1, Lru/stalker/cop/Armory;->homeTitle:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1472
    iget-object v2, v1, Lru/stalker/cop/Armory;->homeAction:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/16 v2, 0x11

    .line 1473
    const-string v3, "+"

    const/4 v4, -0x2

    if-eqz v0, :cond_13

    .line 1474
    iget-object v5, v1, Lru/stalker/cop/Armory;->homeTop:Lru/stalker/cop/ShopPage$Item;

    if-eqz v5, :cond_d

    iget-object v5, v5, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    iget-object v6, v0, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_d

    invoke-direct {v1, v0}, Lru/stalker/cop/Armory;->modelMatches(Lru/stalker/cop/ShopPage$Item;)Z

    move-result v5

    if-nez v5, :cond_c

    goto :goto_8

    :cond_c
    move v5, v10

    goto :goto_9

    :cond_d
    :goto_8
    move v5, v11

    .line 1475
    :goto_9
    iput-object v0, v1, Lru/stalker/cop/Armory;->homeTop:Lru/stalker/cop/ShopPage$Item;

    .line 1476
    iput-object v0, v1, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    .line 1477
    sget-object v6, Lru/stalker/cop/ShopPage;->TIER_COLOR:[I

    iget v7, v0, Lru/stalker/cop/ShopPage$Item;->tier:I

    aget v6, v6, v7

    .line 1478
    iget-object v7, v1, Lru/stalker/cop/Armory;->stage:Lru/stalker/cop/Armory$StageBg;

    invoke-virtual {v7, v6}, Lru/stalker/cop/Armory$StageBg;->setAccent(I)V

    .line 1479
    iget-object v7, v1, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    invoke-virtual {v7, v0}, Lru/stalker/cop/Armory$IconStage;->set(Lru/stalker/cop/ShopPage$Item;)V

    if-eqz v5, :cond_e

    .line 1480
    invoke-direct {v1, v0}, Lru/stalker/cop/Armory;->showModel(Lru/stalker/cop/ShopPage$Item;)V

    .line 1481
    :cond_e
    iget-object v5, v0, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    iget-object v7, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v7}, Lru/stalker/cop/Armory$Host;->hit()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_f

    .line 1482
    const-string v7, "\u0425\u0418\u0422 \u041c\u0410\u0413\u0410\u0417\u0418\u041d\u0410  \u00b7  "

    goto :goto_a

    :cond_f
    const-string v7, "\u0422\u041e\u041f \u041d\u0415\u0414\u0415\u041b\u0418  \u00b7  "

    :goto_a
    sget-object v16, Lru/stalker/cop/ShopPage;->TIER_NAME:[Ljava/lang/String;

    iget v9, v0, Lru/stalker/cop/ShopPage$Item;->tier:I

    aget-object v9, v16, v9

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v9, v8}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v1, v7, v12, v6, v11}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const v8, 0x3e23d70a    # 0.16f

    .line 1483
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1484
    invoke-direct {v1, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    int-to-float v8, v8

    const/high16 v9, 0x3f000000    # 0.5f

    invoke-static {v6, v9}, Lru/stalker/cop/SettingsWidgets;->alpha(IF)I

    move-result v6

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9, v9, v6}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 1485
    invoke-virtual {v7, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1486
    iget-object v6, v1, Lru/stalker/cop/Armory;->homeTitle:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1487
    iget-object v6, v0, Lru/stalker/cop/ShopPage$Item;->name:Ljava/lang/String;

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41f00000    # 30.0f

    const/16 v8, -0xb26

    invoke-direct {v1, v6, v7, v8, v11}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const v7, 0x3d4ccccd    # 0.05f

    .line 1488
    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1489
    invoke-virtual {v6, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1490
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1491
    invoke-direct {v1, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    int-to-float v7, v7

    const/high16 v8, 0x40400000    # 3.0f

    invoke-direct {v1, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    int-to-float v8, v8

    const/high16 v15, -0x10000000

    invoke-virtual {v6, v7, v9, v8, v15}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 1492
    invoke-virtual {v6, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1493
    iget-object v7, v1, Lru/stalker/cop/Armory;->homeTitle:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1494
    iget-object v6, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object v7, v0, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v6, v7}, Lru/stalker/cop/Armory$Host;->pop(Ljava/lang/String;)I

    move-result v6

    const/4 v7, 0x5

    if-lt v6, v7, :cond_10

    .line 1495
    iget-object v5, v1, Lru/stalker/cop/Armory;->homeAction:Landroid/widget/LinearLayout;

    int-to-long v7, v6

    const-string v15, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"

    const-string v2, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432"

    move/from16 v18, v9

    const-string v9, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-static {v7, v8, v9, v15, v2}, Lru/stalker/cop/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\ud83d\udd25 \u0412\u0437\u044f\u043b\u0438 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lru/stalker/cop/Armory;->proof(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_b

    :cond_10
    move/from16 v18, v9

    if-eqz v5, :cond_11

    .line 1496
    iget-object v2, v1, Lru/stalker/cop/Armory;->homeAction:Landroid/widget/LinearLayout;

    const-string v5, "\u041d\u043e\u0432\u0438\u043d\u043a\u0430"

    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->proof(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1497
    :cond_11
    :goto_b
    const-string v2, "additional_inventory_weight"

    invoke-virtual {v0, v2}, Lru/stalker/cop/ShopPage$Item;->num(Ljava/lang/String;)F

    move-result v2

    cmpl-float v5, v2, v18

    if-lez v5, :cond_12

    const/high16 v5, 0x43fa0000    # 500.0f

    cmpg-float v5, v2, v5

    if-gez v5, :cond_12

    .line 1498
    iget-object v5, v1, Lru/stalker/cop/Armory;->homeAction:Landroid/widget/LinearLayout;

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u043a\u0433 \u043f\u0435\u0440\u0435\u043d\u043e\u0441\u043a\u0438"

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Lru/stalker/cop/Armory;->proof(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1500
    :cond_12
    iget-object v2, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-static {v2}, Lru/stalker/cop/ShopHome;->buyButton(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v2

    .line 1501
    iget v5, v0, Lru/stalker/cop/ShopPage$Item;->price:I

    int-to-long v5, v5

    invoke-static {v5, v6}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u041a\u0423\u041f\u0418\u0422\u042c \u00b7 "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v5, 0x41700000    # 15.0f

    .line 1502
    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v2, v10, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v5, 0x42200000    # 40.0f

    .line 1503
    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 1504
    new-instance v5, Lru/stalker/cop/Armory$$ExternalSyntheticLambda36;

    invoke-direct {v5, v1, v0, v2}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda36;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;Landroid/widget/TextView;)V

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1509
    iget-object v5, v1, Lru/stalker/cop/Armory;->homeTitle:Landroid/widget/LinearLayout;

    new-instance v6, Lru/stalker/cop/Armory$$ExternalSyntheticLambda37;

    invoke-direct {v6, v1, v0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda37;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1510
    iget-object v5, v1, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    new-instance v6, Lru/stalker/cop/Armory$$ExternalSyntheticLambda38;

    invoke-direct {v6, v1, v0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda38;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v5, v6}, Lru/stalker/cop/Armory$IconStage;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1511
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42280000    # 42.0f

    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    invoke-direct {v0, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40800000    # 4.0f

    .line 1512
    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    iput v5, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1513
    iget-object v5, v1, Lru/stalker/cop/Armory;->homeAction:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1517
    :cond_13
    iget-object v0, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1518
    iget-object v0, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-direct {v1, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-direct {v1, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    invoke-direct {v1, v12}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {v1, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-virtual {v0, v2, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v0, 0x41480000    # 12.5f

    const v2, -0x1d7176

    .line 1519
    const-string v5, "\u041f\u041e\u041f\u041e\u041b\u041d\u0418\u0422\u042c"

    invoke-direct {v1, v5, v0, v2, v11}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const v2, 0x3e0f5c29    # 0.14f

    .line 1520
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1521
    iget-object v2, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v0, 0x41380000    # 11.5f

    const v2, -0x475168

    .line 1522
    const-string v5, "\u0418\u0441\u0442\u043e\u0440\u0438\u044f \u043f\u043e\u043a\u0443\u043f\u043e\u043a \u203a"

    invoke-direct {v1, v5, v0, v2, v10}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v2, 0x40000000    # 2.0f

    .line 1523
    invoke-direct {v1, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-direct {v1, v14}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    invoke-virtual {v0, v10, v2, v10, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1524
    new-instance v2, Lru/stalker/cop/Armory$$ExternalSyntheticLambda39;

    invoke-direct {v2, v1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda39;-><init>(Lru/stalker/cop/Armory;)V

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1525
    iget-object v2, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1526
    iget-object v0, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->promo()Lorg/json/JSONObject;

    move-result-object v0

    .line 1527
    const-string v8, "%"

    const/16 v9, 0x10

    const/high16 v15, 0x3f800000    # 1.0f

    const/high16 v2, 0x41000000    # 8.0f

    if-eqz v0, :cond_1a

    .line 1528
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1529
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1530
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1531
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v12, -0x143dcde1

    const v9, -0x1987e7f0

    filled-new-array {v12, v9}, [I

    move-result-object v9

    invoke-direct {v6, v7, v9}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    .line 1532
    invoke-direct {v1, v14}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1533
    invoke-direct {v1, v15}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-static {v11, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const v9, -0x7f007392

    invoke-virtual {v6, v7, v9}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1534
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1535
    invoke-direct {v1, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {v1, v13}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-virtual {v5, v6, v10, v7, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1536
    const-string v6, "percent"

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    .line 1537
    const-string v7, "kind"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1538
    const-string v9, ""

    if-lez v6, :cond_15

    const-string v12, "bonus"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_14

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_c
    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_d

    :cond_14
    const-string v12, "sale"

    invoke-virtual {v12, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_15

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v12, "\u2212"

    invoke-direct {v7, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_c

    :cond_15
    move-object v6, v9

    .line 1539
    :goto_d
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_16

    const/high16 v7, 0x41c00000    # 24.0f

    const/4 v12, -0x1

    .line 1540
    invoke-direct {v1, v6, v7, v12, v11}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 1541
    invoke-direct {v1, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-virtual {v6, v10, v10, v7, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1542
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1544
    :cond_16
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1545
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1546
    const-string v7, "title"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const/high16 v12, 0x41500000    # 13.0f

    const/4 v13, -0x1

    invoke-direct {v1, v7, v12, v13, v11}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 1547
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1548
    sget-object v12, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v12}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1549
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1550
    const-string v7, "subtitle"

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1551
    const-string v12, "ends"

    invoke-virtual {v0, v12}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v12

    .line 1552
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v19

    sub-long v12, v12, v19

    const-wide/16 v19, 0x0

    cmp-long v0, v12, v19

    if-lez v0, :cond_19

    const-wide/32 v19, 0x240c8400

    cmp-long v0, v12, v19

    if-gez v0, :cond_19

    const-wide/32 v19, 0x36ee80

    move-object v0, v3

    .line 1554
    div-long v2, v12, v19

    const-wide/16 v19, 0x18

    move-object/from16 v22, v5

    div-long v4, v2, v19

    .line 1555
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v19

    if-eqz v19, :cond_17

    goto :goto_e

    :cond_17
    const-string v9, " \u00b7 "

    :goto_e
    const-wide/16 v19, 0x0

    cmp-long v19, v4, v19

    if-lez v19, :cond_18

    const-wide/16 v12, 0x18

    rem-long/2addr v2, v12

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v4, " \u0434 "

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u0447"

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_f

    :cond_18
    const-wide/32 v4, 0xea60

    div-long/2addr v12, v4

    const-wide/16 v4, 0x3c

    rem-long/2addr v12, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u0447 "

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u043c\u0438\u043d"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_f
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u0435\u0449\u0451 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_10

    :cond_19
    move-object v0, v3

    move-object/from16 v22, v5

    :goto_10
    const/high16 v2, 0x41280000    # 10.5f

    const/16 v3, -0x2631

    .line 1557
    invoke-direct {v1, v7, v2, v3, v11}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x2

    .line 1558
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1559
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1560
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v10, v3, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v4, v22

    invoke-virtual {v4, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1561
    new-instance v2, Lru/stalker/cop/Armory$$ExternalSyntheticLambda40;

    invoke-direct {v2, v1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda40;-><init>(Lru/stalker/cop/Armory;)V

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1562
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42400000    # 48.0f

    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    const/4 v12, -0x1

    invoke-direct {v2, v12, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 1563
    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    iput v6, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1564
    iget-object v6, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_11

    :cond_1a
    move v5, v2

    move-object v0, v3

    move v3, v4

    .line 1566
    :goto_11
    iget-object v2, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v2}, Lru/stalker/cop/Armory$Host;->packs()[[I

    move-result-object v9

    .line 1567
    new-instance v12, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v12, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1568
    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1569
    array-length v2, v9

    const/4 v13, 0x3

    sub-int/2addr v2, v13

    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    move v4, v2

    .line 1570
    :goto_12
    array-length v6, v9

    if-ge v4, v6, :cond_20

    move/from16 v21, v3

    .line 1571
    aget-object v3, v9, v4

    .line 1572
    array-length v6, v9

    sub-int/2addr v6, v11

    if-ne v4, v6, :cond_1b

    array-length v6, v3

    if-le v6, v13, :cond_1b

    aget v6, v3, v13

    if-lez v6, :cond_1b

    const/16 v16, 0x2

    aget v6, v3, v16

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_13

    :cond_1b
    if-ne v4, v2, :cond_1c

    const-string v6, "\u0427\u0410\u0429\u0415 \u0412\u0421\u0415\u0413\u041e"

    goto :goto_13

    :cond_1c
    const-string v6, "\u0412\u042b\u0413\u041e\u0414\u041d\u041e"

    :goto_13
    move-object v7, v0

    .line 1573
    new-instance v0, Lru/stalker/cop/Armory$PackTile;

    iget-object v5, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    sub-int v19, v4, v2

    const/16 v16, 0x2

    add-int/lit8 v19, v19, 0x2

    move/from16 v20, v2

    if-ne v4, v2, :cond_1d

    move-object v2, v5

    move-object v5, v6

    move v6, v11

    goto :goto_14

    :cond_1d
    move-object v2, v5

    move-object v5, v6

    move v6, v10

    :goto_14
    array-length v14, v9

    sub-int/2addr v14, v11

    if-ne v4, v14, :cond_1e

    array-length v14, v3

    if-le v14, v13, :cond_1e

    aget v14, v3, v13

    if-lez v14, :cond_1e

    move v13, v4

    move/from16 v4, v19

    move-object/from16 v19, v7

    move v7, v11

    goto :goto_15

    :cond_1e
    move v13, v4

    move/from16 v4, v19

    move-object/from16 v19, v7

    move v7, v10

    :goto_15
    move/from16 v14, v20

    move/from16 v11, v21

    invoke-direct/range {v0 .. v7}, Lru/stalker/cop/Armory$PackTile;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;[IILjava/lang/String;ZZ)V

    .line 1575
    new-instance v2, Lru/stalker/cop/Armory$$ExternalSyntheticLambda41;

    invoke-direct {v2, v1, v13}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda41;-><init>(Lru/stalker/cop/Armory;I)V

    invoke-virtual {v0, v2}, Lru/stalker/cop/Armory$PackTile;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1576
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42c00000    # 96.0f

    invoke-direct {v1, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-direct {v2, v10, v3, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-le v13, v14, :cond_1f

    const/high16 v3, 0x40e00000    # 7.0f

    .line 1577
    invoke-direct {v1, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1578
    :cond_1f
    invoke-virtual {v12, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v13, 0x1

    move v3, v11

    move v2, v14

    move-object/from16 v0, v19

    const/high16 v5, 0x41000000    # 8.0f

    const/4 v11, 0x1

    const/4 v13, 0x3

    const/high16 v14, 0x40c00000    # 6.0f

    goto/16 :goto_12

    :cond_20
    move v11, v3

    .line 1580
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x1

    invoke-direct {v0, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1581
    invoke-direct {v1, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1582
    iget-object v2, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1583
    iget-object v0, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->payNote()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_21

    .line 1584
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_22

    :cond_21
    const-string v0, "\u041a\u0430\u0440\u0442\u0430, \u0421\u0431\u0435\u0440\u041f\u044d\u0439, \u0422-\u041f\u044d\u0439"

    :cond_22
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u0441\u0432\u043e\u044f \u0441\u0443\u043c\u043c\u0430 \u203a"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0x646d81

    const/4 v4, 0x1

    invoke-direct {v1, v0, v2, v3, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v4, 0x11

    .line 1585
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v4, 0x2

    .line 1586
    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1587
    new-instance v4, Lru/stalker/cop/Armory$$ExternalSyntheticLambda42;

    invoke-direct {v4, v1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda42;-><init>(Lru/stalker/cop/Armory;)V

    invoke-virtual {v0, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1588
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v4, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40c00000    # 6.0f

    .line 1589
    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1590
    iget-object v5, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1591
    iget-object v0, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->bags()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const v4, 0x7fffffff

    if-nez v0, :cond_27

    .line 1592
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v0, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1593
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 1594
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1595
    invoke-direct {v1}, Lru/stalker/cop/Armory;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 1596
    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-virtual {v0, v6, v10, v7, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1597
    new-instance v6, Landroid/widget/ImageView;

    iget-object v7, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1598
    iget-object v7, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    const-string v8, "sh_bp3"

    invoke-static {v7, v8}, Lru/stalker/cop/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1599
    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1600
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42300000    # 44.0f

    invoke-direct {v1, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    const/high16 v9, 0x42400000    # 48.0f

    invoke-direct {v1, v9}, Lru/stalker/cop/Armory;->U(F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1601
    new-instance v6, Landroid/widget/LinearLayout;

    iget-object v7, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 1602
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1603
    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-virtual {v6, v7, v10, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1604
    iget-object v7, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v7}, Lru/stalker/cop/Armory$Host;->bagKg()I

    move-result v7

    if-lez v7, :cond_23

    iget-object v7, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v7}, Lru/stalker/cop/Armory$Host;->bagKg()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0420\u042e\u041a\u0417\u0410\u041a: +"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u041a\u0413"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_16

    :cond_23
    const-string v7, "\u041d\u041e\u0412\u041e\u0415: \u0420\u042e\u041a\u0417\u0410\u041a\u0418"

    :goto_16
    const/high16 v8, 0x41500000    # 13.0f

    const v9, -0x400f5c

    const/4 v12, 0x1

    invoke-direct {v1, v7, v8, v9, v12}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1606
    iget-object v7, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v7}, Lru/stalker/cop/Armory$Host;->bags()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v8, v4

    :cond_24
    :goto_17
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_25

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lru/stalker/cop/ShopPage$Item;

    iget v12, v9, Lru/stalker/cop/ShopPage$Item;->price:I

    if-lez v12, :cond_24

    iget v9, v9, Lru/stalker/cop/ShopPage$Item;->price:I

    invoke-static {v8, v9}, Ljava/lang/Math;->min(II)I

    move-result v8

    goto :goto_17

    :cond_25
    if-ne v8, v4, :cond_26

    .line 1607
    const-string v7, "\u0421\u0430\u043c\u044b\u0439 \u0431\u043e\u043b\u044c\u0448\u043e\u0439 \u0443\u0436\u0435 \u0443 \u0432\u0430\u0441"

    goto :goto_18

    :cond_26
    int-to-long v7, v8

    invoke-static {v7, v8}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0434\u043e +50 \u043a\u0433 \u043d\u0430\u0432\u0441\u0435\u0433\u0434\u0430 \u00b7 \u043e\u0442 "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_18
    invoke-direct {v1, v7, v2, v3, v10}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1608
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v10, v11, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1609
    new-instance v6, Lru/stalker/cop/Armory$$ExternalSyntheticLambda32;

    invoke-direct {v6, v1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda32;-><init>(Lru/stalker/cop/Armory;)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1610
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x42700000    # 60.0f

    invoke-direct {v1, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    const/4 v12, -0x1

    invoke-direct {v6, v12, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 1611
    invoke-direct {v1, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1612
    iget-object v7, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_19

    :cond_27
    const/high16 v5, 0x41000000    # 8.0f

    .line 1614
    :goto_19
    iget-object v0, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Lru/stalker/cop/Armory;->addDailyCard(Landroid/widget/LinearLayout;)V

    .line 1617
    iget-object v0, v1, Lru/stalker/cop/Armory;->homeCats:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1618
    iget-object v0, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->cats()[Ljava/lang/String;

    move-result-object v0

    const/4 v6, 0x6

    .line 1619
    new-array v6, v6, [I

    fill-array-data v6, :array_0

    move v7, v10

    move v8, v7

    :goto_1a
    const/4 v9, 0x6

    if-ge v7, v9, :cond_32

    .line 1621
    aget v9, v6, v7

    const/16 v12, 0x64

    if-ne v9, v12, :cond_2a

    .line 1624
    iget-object v12, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v12}, Lru/stalker/cop/Armory$Host;->bags()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_28

    goto :goto_1c

    .line 1627
    :cond_28
    iget-object v12, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v12}, Lru/stalker/cop/Armory$Host;->bagKg()I

    move-result v12

    const/16 v13, 0x32

    if-lt v12, v13, :cond_29

    const-string v12, "\u0443 \u0432\u0430\u0441 \u043b\u0443\u0447\u0448\u0438\u0439"

    goto :goto_1b

    :cond_29
    const-string v12, "\u0434\u043e +50 \u043a\u0433 \u043d\u0430\u0432\u0441\u0435\u0433\u0434\u0430"

    :goto_1b
    const-string v13, "\u0420\u042e\u041a\u0417\u0410\u041a\u0418"

    const-string v14, "sh_bp3"

    goto/16 :goto_1f

    .line 1629
    :cond_2a
    invoke-direct {v1, v9}, Lru/stalker/cop/Armory;->hasItems(I)Z

    move-result v12

    if-nez v12, :cond_2b

    :goto_1c
    move v13, v2

    move v9, v8

    move v14, v11

    const/4 v4, 0x1

    const/4 v12, -0x1

    move v8, v5

    move v11, v10

    const/high16 v5, 0x41200000    # 10.0f

    move v10, v3

    goto/16 :goto_22

    .line 1630
    :cond_2b
    aget-object v12, v0, v9

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v12, v13}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    .line 1631
    sget-object v12, Lru/stalker/cop/ShopHome;->CAT_ICON:[Ljava/lang/String;

    array-length v12, v12

    if-ge v9, v12, :cond_2c

    sget-object v12, Lru/stalker/cop/ShopHome;->CAT_ICON:[Ljava/lang/String;

    aget-object v12, v12, v9

    move-object v14, v12

    goto :goto_1d

    :cond_2c
    const/4 v14, 0x0

    .line 1633
    :goto_1d
    iget-object v12, v1, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v12}, Lru/stalker/cop/Armory$Host;->items()Ljava/util/List;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move v11, v4

    move v4, v10

    :goto_1e
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_2e

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v2, v17

    check-cast v2, Lru/stalker/cop/ShopPage$Item;

    iget v3, v2, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-ne v3, v9, :cond_2d

    add-int/lit8 v4, v4, 0x1

    iget v2, v2, Lru/stalker/cop/ShopPage$Item;->price:I

    invoke-static {v11, v2}, Ljava/lang/Math;->min(II)I

    move-result v11

    :cond_2d
    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0x646d81

    goto :goto_1e

    :cond_2e
    int-to-long v2, v11

    .line 1634
    invoke-static {v2, v3}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 \u043e\u0442 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 1637
    :goto_1f
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-direct {v1, v2}, Lru/stalker/cop/Armory;->glass(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 1638
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v3, 0x10

    .line 1639
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 1640
    invoke-direct {v1, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v11

    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    invoke-virtual {v2, v11, v10, v4, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1641
    new-instance v4, Landroid/widget/FrameLayout;

    iget-object v11, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v4, v11}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1642
    new-instance v11, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v10, 0x22ffffff

    const v5, 0xaffffff

    filled-new-array {v10, v5}, [I

    move-result-object v5

    invoke-direct {v11, v3, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v3, 0x40a00000    # 5.0f

    .line 1643
    invoke-direct {v1, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v11, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1644
    invoke-direct {v1, v15}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    const/4 v5, 0x1

    invoke-static {v5, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v5, 0x24ffffff

    invoke-virtual {v11, v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1645
    invoke-virtual {v4, v11}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    if-nez v14, :cond_2f

    const/4 v3, 0x0

    goto :goto_20

    .line 1646
    :cond_2f
    iget-object v3, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-static {v3, v14}, Lru/stalker/cop/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    :goto_20
    if-eqz v3, :cond_30

    .line 1648
    new-instance v5, Landroid/widget/ImageView;

    iget-object v10, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v5, v10}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1649
    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1650
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v5, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 1651
    invoke-direct {v1, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v10

    invoke-direct {v1, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v11

    invoke-direct {v1, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v14

    invoke-direct {v1, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v15

    invoke-virtual {v5, v10, v11, v14, v15}, Landroid/widget/ImageView;->setPadding(IIII)V

    .line 1652
    invoke-virtual {v4, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 1654
    :cond_30
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x42780000    # 62.0f

    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    const/high16 v10, 0x42780000    # 62.0f

    invoke-direct {v1, v10}, Lru/stalker/cop/Armory;->U(F)I

    move-result v10

    invoke-direct {v3, v5, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1655
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1656
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41200000    # 10.0f

    .line 1657
    invoke-direct {v1, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v3, v10, v11, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v10, 0x41600000    # 14.0f

    const/16 v14, -0xe31

    .line 1658
    invoke-direct {v1, v13, v10, v14, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const v13, 0x3d75c28f    # 0.06f

    .line 1659
    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1660
    invoke-virtual {v10, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1661
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v10, -0x646d81

    const/high16 v13, 0x41300000    # 11.0f

    .line 1662
    invoke-direct {v1, v12, v13, v10, v11}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    .line 1663
    invoke-virtual {v12, v4}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1664
    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v12, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1665
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1666
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v12, v11, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1667
    new-instance v3, Lru/stalker/cop/Armory$$ExternalSyntheticLambda33;

    invoke-direct {v3, v1, v9}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda33;-><init>(Lru/stalker/cop/Armory;I)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1668
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v3, v11, v12, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    add-int/lit8 v9, v8, 0x1

    if-lez v8, :cond_31

    const/high16 v8, 0x41000000    # 8.0f

    .line 1669
    invoke-direct {v1, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v15

    iput v15, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    goto :goto_21

    :cond_31
    const/high16 v8, 0x41000000    # 8.0f

    .line 1670
    :goto_21
    iget-object v15, v1, Lru/stalker/cop/Armory;->homeCats:Landroid/widget/LinearLayout;

    invoke-virtual {v15, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_22
    add-int/lit8 v7, v7, 0x1

    move v5, v8

    move v8, v9

    move v3, v10

    move v10, v11

    move v2, v13

    move v11, v14

    const v4, 0x7fffffff

    const/high16 v15, 0x3f800000    # 1.0f

    goto/16 :goto_1a

    .line 1672
    :cond_32
    iget-object v0, v1, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-eqz p1, :cond_33

    .line 1674
    iget-object v0, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    const v2, 0x3ecccccd    # 0.4f

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 1675
    iget-object v0, v1, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-virtual {v0, v15}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1676
    iget-object v0, v1, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    invoke-virtual {v0}, Lru/stalker/cop/Armory$IconStage;->pop()V

    :cond_33
    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x2
        0x64
        0x7
        0x1
        0x3
    .end array-data
.end method

.method private showModel(Lru/stalker/cop/ShopPage$Item;)V
    .locals 8

    .line 1772
    iget-object v0, p0, Lru/stalker/cop/Armory;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/Armory;->modelTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    .line 1773
    iput-boolean v0, p0, Lru/stalker/cop/Armory;->modelShown:Z

    .line 1774
    iget-object v1, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    invoke-virtual {v1}, Lru/stalker/cop/Armory$IconStage;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 1775
    iget-object v1, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Lru/stalker/cop/Armory$IconStage;->setAlpha(F)V

    .line 1776
    iget-object v1, p0, Lru/stalker/cop/Armory;->spinHint:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1777
    invoke-static {p1}, Lru/stalker/cop/Armory;->visualOf(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;

    move-result-object v1

    .line 1778
    iput-object v1, p0, Lru/stalker/cop/Armory;->modelVisual:Ljava/lang/String;

    const/4 v2, 0x0

    if-eqz v1, :cond_7

    .line 1779
    invoke-direct {p0}, Lru/stalker/cop/Armory;->can3d()Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_2

    .line 1785
    :cond_0
    :try_start_0
    iget-object v3, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    const/4 v4, 0x1

    if-nez v3, :cond_2

    .line 1786
    new-instance v3, Lru/stalker/cop/ModelView;

    iget-object v5, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    iget-object v6, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-static {v6}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v7, Lru/stalker/cop/Armory$$ExternalSyntheticLambda16;

    invoke-direct {v7, v6}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cop/Armory$Host;)V

    invoke-direct {v3, v5, v7}, Lru/stalker/cop/ModelView;-><init>(Landroid/content/Context;Ljava/util/function/Supplier;)V

    iput-object v3, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    .line 1787
    invoke-virtual {v3}, Lru/stalker/cop/ModelView;->supported()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1788
    iput-object v2, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    return-void

    .line 1791
    :cond_1
    iget-object v2, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    iput-boolean v4, v2, Lru/stalker/cop/ModelView;->transparent:Z

    .line 1792
    iget-object v2, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    const/16 v3, 0x3c

    iput v3, v2, Lru/stalker/cop/ModelView;->fps:I

    .line 1794
    iget-object v2, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    new-instance v3, Lru/stalker/cop/Armory$$ExternalSyntheticLambda17;

    invoke-direct {v3, p0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda17;-><init>(Lru/stalker/cop/Armory;)V

    invoke-virtual {v2, v3}, Lru/stalker/cop/ModelView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1795
    iget-object v2, p0, Lru/stalker/cop/Armory;->modelBox:Landroid/widget/FrameLayout;

    iget-object v3, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1797
    :cond_2
    iget-object v2, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    const/4 v3, 0x0

    .line 1798
    invoke-virtual {v2, v3}, Lru/stalker/cop/ModelView;->setAlpha(F)V

    .line 1799
    iget v3, p1, Lru/stalker/cop/ShopPage$Item;->cat:I

    const/4 v5, 0x2

    if-eq v3, v5, :cond_3

    iget v3, p1, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-gez v3, :cond_3

    move v0, v4

    :cond_3
    iput-boolean v0, v2, Lru/stalker/cop/ModelView;->item:Z

    .line 1800
    iget-boolean v0, p0, Lru/stalker/cop/Armory;->modelItem:Z

    iget-boolean v3, v2, Lru/stalker/cop/ModelView;->item:Z

    if-eq v0, v3, :cond_6

    iget v0, p0, Lru/stalker/cop/Armory;->boxW_:I

    if-lez v0, :cond_6

    .line 1801
    iget-boolean v0, v2, Lru/stalker/cop/ModelView;->item:Z

    iput-boolean v0, p0, Lru/stalker/cop/Armory;->modelItem:Z

    .line 1802
    iget-object v3, p0, Lru/stalker/cop/Armory;->modelBox:Landroid/widget/FrameLayout;

    iget v4, p0, Lru/stalker/cop/Armory;->boxL:I

    if-eqz v0, :cond_4

    iget v5, p0, Lru/stalker/cop/Armory;->itemTop:I

    goto :goto_0

    :cond_4
    iget v5, p0, Lru/stalker/cop/Armory;->actorTop:I

    :goto_0
    iget v6, p0, Lru/stalker/cop/Armory;->boxW_:I

    if-eqz v0, :cond_5

    iget v0, p0, Lru/stalker/cop/Armory;->itemH:I

    goto :goto_1

    :cond_5
    iget v0, p0, Lru/stalker/cop/Armory;->actorH:I

    :goto_1
    invoke-static {v3, v4, v5, v6, v0}, Lru/stalker/cop/Armory;->set(Landroid/view/View;IIII)V

    .line 1804
    :cond_6
    invoke-static {p1}, Lru/stalker/cop/Armory;->accent(Lru/stalker/cop/ShopPage$Item;)I

    move-result p1

    invoke-virtual {v2, p1}, Lru/stalker/cop/ModelView;->setAccent(I)V

    .line 1805
    new-instance p1, Lru/stalker/cop/Armory$$ExternalSyntheticLambda18;

    invoke-direct {p1, p0, v2, v1}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda18;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ModelView;Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Lru/stalker/cop/ModelView;->setListener(Lru/stalker/cop/ModelView$Listener;)V

    .line 1818
    invoke-virtual {v2, v1}, Lru/stalker/cop/ModelView;->show(Ljava/lang/String;)V

    .line 1820
    iget-object p1, p0, Lru/stalker/cop/Armory;->ui:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/cop/Armory;->modelTimeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x4e20

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    .line 1822
    :catchall_0
    invoke-direct {p0}, Lru/stalker/cop/Armory;->dropModel()V

    return-void

    .line 1780
    :cond_7
    :goto_2
    invoke-direct {p0}, Lru/stalker/cop/Armory;->releaseModel()V

    .line 1781
    iput-object v2, p0, Lru/stalker/cop/Armory;->modelVisual:Ljava/lang/String;

    return-void
.end method

.method private showRight(Lru/stalker/cop/ShopPage$Item;)V
    .locals 8

    .line 721
    iget-object v0, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/high16 v0, 0x41600000    # 14.0f

    .line 722
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->U(F)I

    move-result v0

    .line 723
    iget-object v1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-virtual {v1, v0, v3, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 725
    iget-object v0, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    .line 726
    new-instance v1, Lru/stalker/cop/SocialViews$Scroll;

    iget-object v2, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Lru/stalker/cop/SocialViews$Scroll;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 727
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/high16 v3, 0x41800000    # 16.0f

    .line 728
    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    const/4 v3, 0x1

    .line 729
    invoke-virtual {v1, v3}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    .line 730
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 731
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 732
    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 733
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 734
    iput-object v4, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    .line 736
    :try_start_0
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->fillRight(Lru/stalker/cop/ShopPage$Item;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 738
    iput-object v0, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    .line 740
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, 0x24ffffff

    .line 741
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 742
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {v1, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 743
    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 744
    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 745
    iget-object v2, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 746
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->buyBlock(Lru/stalker/cop/ShopPage$Item;)V

    return-void

    :catchall_0
    move-exception p1

    .line 738
    iput-object v0, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    .line 739
    throw p1
.end method

.method private static stackLabel(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;
    .locals 1

    .line 1256
    iget v0, p0, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz v0, :cond_0

    const-string p0, "\u0426\u0435\u043d\u0430 \u0437\u0430 \u0431\u043e\u0439\u0446\u0430"

    return-object p0

    :cond_0
    iget-object p0, p0, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    if-eqz p0, :cond_1

    const-string p0, "\u0426\u0435\u043d\u0430 \u0437\u0430 \u043d\u0430\u0431\u043e\u0440"

    return-object p0

    :cond_1
    const-string p0, "\u0426\u0435\u043d\u0430 \u0437\u0430 \u0448\u0442\u0443\u043a\u0443"

    return-object p0
.end method

.method private stats(Lru/stalker/cop/ShopPage$Item;)V
    .locals 5

    .line 792
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 793
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 794
    invoke-direct {p0}, Lru/stalker/cop/Armory;->card()Landroid/graphics/drawable/GradientDrawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 795
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    const/high16 v3, 0x41000000    # 8.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v3

    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    invoke-virtual {v0, v2, v3, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 796
    iget-object v1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    .line 797
    iput-object v0, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    .line 799
    :try_start_0
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->statsIn(Lru/stalker/cop/ShopPage$Item;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 801
    iput-object v1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    .line 803
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    if-lez p1, :cond_0

    iget-object p1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_0
    return-void

    :catchall_0
    move-exception p1

    .line 801
    iput-object v1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    .line 802
    throw p1
.end method

.method private statsIn(Lru/stalker/cop/ShopPage$Item;)V
    .locals 13

    .line 807
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0, p1}, Lru/stalker/cop/Armory$Host;->rows(Lru/stalker/cop/ShopPage$Item;)Ljava/util/List;

    move-result-object v0

    .line 808
    iget-object v1, p0, Lru/stalker/cop/Armory;->cmp:Lru/stalker/cop/ShopPage$Item;

    if-eqz v1, :cond_0

    iget-object v2, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v2, v1}, Lru/stalker/cop/Armory$Host;->rows(Lru/stalker/cop/ShopPage$Item;)Ljava/util/List;

    move-result-object v1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 809
    :goto_0
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 810
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 811
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 812
    const-string v4, "\u0425\u0410\u0420\u0410\u041a\u0422\u0415\u0420\u0418\u0421\u0422\u0418\u041a\u0418"

    const v5, -0x404b64

    const/high16 v6, 0x41380000    # 11.5f

    const/4 v7, 0x1

    invoke-direct {p0, v4, v6, v5, v7}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const v5, 0x3df5c28f    # 0.12f

    .line 813
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 814
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 815
    iget-object v4, p0, Lru/stalker/cop/Armory;->cmp:Lru/stalker/cop/ShopPage$Item;

    if-eqz v4, :cond_1

    .line 816
    iget-object v4, v4, Lru/stalker/cop/ShopPage$Item;->name:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "  \u043f\u0440\u043e\u0442\u0438\u0432: "

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u25be"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const v5, -0x1db7c0

    invoke-direct {p0, v4, v6, v5, v7}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 817
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 818
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 819
    new-instance v5, Lru/stalker/cop/Armory$$ExternalSyntheticLambda6;

    invoke-direct {v5, p0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda6;-><init>(Lru/stalker/cop/Armory;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 820
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v5, v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 822
    :cond_1
    iget-object v4, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 824
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    move v2, v3

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x5

    if-eqz v4, :cond_5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v10, v4

    check-cast v10, Lru/stalker/cop/ShopPage$Row;

    if-lt v2, v5, :cond_2

    goto :goto_3

    :cond_2
    if-eqz v1, :cond_4

    .line 828
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_4

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/cop/ShopPage$Row;

    iget-object v7, v5, Lru/stalker/cop/ShopPage$Row;->label:Ljava/lang/String;

    iget-object v8, v10, Lru/stalker/cop/ShopPage$Row;->label:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    iget v4, v5, Lru/stalker/cop/ShopPage$Row;->frac:F

    goto :goto_2

    :cond_4
    const/high16 v4, -0x40800000    # -1.0f

    :goto_2
    move v11, v4

    .line 829
    iget-object v4, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    new-instance v7, Lru/stalker/cop/Armory$StatLine;

    iget-object v9, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    sget-object v5, Lru/stalker/cop/ShopPage;->TIER_COLOR:[I

    iget v8, p1, Lru/stalker/cop/ShopPage$Item;->tier:I

    aget v12, v5, v8

    move-object v8, p0

    invoke-direct/range {v7 .. v12}, Lru/stalker/cop/Armory$StatLine;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Row;FI)V

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41a80000    # 21.0f

    invoke-direct {p0, v9}, Lru/stalker/cop/Armory;->U(F)I

    move-result v9

    const/4 v10, -0x1

    invoke-direct {v5, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_5
    :goto_3
    move-object v8, p0

    if-nez v2, :cond_6

    .line 832
    iget-object v0, p1, Lru/stalker/cop/ShopPage$Item;->desc:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_6

    .line 833
    iget-object p1, p1, Lru/stalker/cop/ShopPage$Item;->desc:Ljava/lang/String;

    const v0, -0x474b5e

    invoke-direct {p0, p1, v6, v0, v3}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 834
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 835
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 836
    iget-object v0, v8, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_6
    return-void
.end method

.method private tab(Ljava/lang/String;Ljava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 10

    .line 531
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 532
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x11

    .line 533
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v3, 0x40400000    # 3.0f

    .line 534
    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v5

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-virtual {v0, v4, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v4, 0x41000000    # 8.0f

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz p3, :cond_0

    .line 535
    new-instance v6, Lru/stalker/cop/ShopHome$FrameBg;

    iget-object v7, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    sget-object v8, Lru/stalker/cop/ShopHome;->TAB_SEL:Lru/stalker/cop/ShopHome$Frame;

    invoke-direct {v6, v7, v8, v4}, Lru/stalker/cop/ShopHome$FrameBg;-><init>(Landroid/content/Context;Lru/stalker/cop/ShopHome$Frame;F)V

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 537
    :cond_0
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    sget-object v7, Landroid/graphics/drawable/GradientDrawable$Orientation;->TOP_BOTTOM:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v8, -0x47dfe2e9

    const v9, -0x3fedf0f5

    filled-new-array {v8, v9}, [I

    move-result-object v8

    invoke-direct {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    const/high16 v7, 0x40a00000    # 5.0f

    .line 538
    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 539
    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    const v8, 0x2effffff

    invoke-virtual {v6, v7, v8}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 540
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    :goto_0
    if-nez p2, :cond_1

    const/4 p2, 0x0

    goto :goto_1

    .line 542
    :cond_1
    iget-object v6, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-static {v6, p2}, Lru/stalker/cop/ShopHome;->bmp(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object p2

    :goto_1
    if-eqz p2, :cond_3

    .line 544
    new-instance v6, Landroid/widget/ImageView;

    iget-object v7, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 545
    invoke-virtual {v6, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 546
    sget-object p2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, p2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    if-eqz p3, :cond_2

    move p2, v5

    goto :goto_2

    :cond_2
    const p2, 0x3f59999a    # 0.85f

    .line 547
    :goto_2
    invoke-virtual {v6, p2}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 548
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41c00000    # 24.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    invoke-direct {p0, v7}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    invoke-direct {p2, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v6, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 550
    :cond_3
    new-instance p2, Landroid/widget/TextView;

    iget-object v6, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {p2, v6}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 551
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 552
    sget-object p1, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 553
    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 554
    invoke-virtual {p2, v2}, Landroid/widget/TextView;->setGravity(I)V

    const p1, 0x3cf5c28f    # 0.03f

    .line 555
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    if-eqz p3, :cond_4

    const/16 p1, -0xc31

    goto :goto_3

    :cond_4
    const p1, -0x363f54

    .line 556
    :goto_3
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 p1, 0x6

    .line 557
    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    const/high16 v2, 0x41480000    # 12.5f

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    const/4 v4, 0x7

    invoke-static {v4, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const/4 v4, 0x0

    invoke-virtual {p2, p1, v2, v1, v4}, Landroid/widget/TextView;->setAutoSizeTextTypeUniformWithConfiguration(IIII)V

    if-eqz p3, :cond_5

    .line 558
    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, v5}, Lru/stalker/cop/Armory;->U(F)I

    move-result p3

    int-to-float p3, p3

    const/high16 v1, -0x1000000

    const/4 v2, 0x0

    invoke-virtual {p2, p1, v2, p3, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 559
    :cond_5
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x41880000    # 17.0f

    invoke-direct {p0, p3}, Lru/stalker/cop/Armory;->U(F)I

    move-result p3

    const/4 v1, -0x1

    invoke-direct {p1, v1, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 560
    invoke-virtual {v0, p4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 561
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42580000    # 54.0f

    invoke-direct {p0, p2}, Lru/stalker/cop/Armory;->U(F)I

    move-result p2

    invoke-direct {p1, v4, p2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 p2, 0x40000000    # 2.0f

    .line 562
    invoke-direct {p0, p2}, Lru/stalker/cop/Armory;->U(F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 563
    invoke-direct {p0, p2}, Lru/stalker/cop/Armory;->U(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 564
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private static tagOf(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;
    .locals 3

    .line 1068
    iget v0, p0, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz v0, :cond_0

    const-string p0, "\u041d\u0410\u0401\u041c\u041d\u0418\u041a"

    return-object p0

    .line 1069
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    if-eqz v0, :cond_2

    .line 1070
    iget-object v0, p0, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    invoke-virtual {v0}, Lru/stalker/cop/ShopHome$Offer;->discount()I

    move-result v0

    .line 1071
    iget-object p0, p0, Lru/stalker/cop/ShopPage$Item;->offer:Lru/stalker/cop/ShopHome$Offer;

    invoke-virtual {p0}, Lru/stalker/cop/ShopHome$Offer;->label()Ljava/lang/String;

    move-result-object p0

    if-lez v0, :cond_1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "  \u00b7  \u2212"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1073
    :cond_2
    sget-object v0, Lru/stalker/cop/ShopPage;->TIER_NAME:[Ljava/lang/String;

    iget p0, p0, Lru/stalker/cop/ShopPage$Item;->tier:I

    aget-object p0, v0, p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 1863
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1864
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_0

    .line 1865
    sget-object p1, Lru/stalker/cop/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/cop/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1866
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1867
    iget p1, p0, Lru/stalker/cop/Armory;->u:F

    mul-float/2addr p2, p1

    const/4 p1, 0x0

    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1868
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private together(Lru/stalker/cop/ShopPage$Item;)V
    .locals 9

    .line 916
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 917
    iget-object v1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object v2, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v1, v2}, Lru/stalker/cop/Armory$Host;->together(Ljava/lang/String;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x3

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 918
    iget-object v4, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v4, v2}, Lru/stalker/cop/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v2

    if-eqz v2, :cond_1

    .line 919
    iget-object v4, v2, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    iget-object v5, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 920
    :cond_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-lt v2, v3, :cond_0

    .line 922
    :cond_2
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_3

    return-void

    :cond_3
    const/high16 p1, 0x41380000    # 11.5f

    const v1, -0x404b64

    .line 923
    const-string v2, "\u0421 \u041d\u0418\u041c \u0427\u0410\u0429\u0415 \u0412\u0421\u0415\u0413\u041e \u0411\u0415\u0420\u0423\u0422"

    const/4 v4, 0x1

    invoke-direct {p0, v2, p1, v1, v4}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const v1, 0x3df5c28f    # 0.12f

    .line 924
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 925
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 926
    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 927
    iget-object v4, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v4, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 928
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {p1, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 929
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_6

    .line 931
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x429c0000    # 78.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v4, :cond_4

    const/high16 v6, 0x40c00000    # 6.0f

    .line 932
    invoke-direct {p0, v6}, Lru/stalker/cop/Armory;->U(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 933
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v6

    if-ge v4, v6, :cond_5

    .line 934
    new-instance v6, Lru/stalker/cop/Armory$Mini;

    iget-object v7, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lru/stalker/cop/ShopPage$Item;

    invoke-direct {v6, p0, v7, v8}, Lru/stalker/cop/Armory$Mini;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Item;)V

    .line 935
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/cop/ShopPage$Item;

    .line 936
    new-instance v8, Lru/stalker/cop/Armory$$ExternalSyntheticLambda3;

    invoke-direct {v8, p0, v7}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/Armory;Lru/stalker/cop/ShopPage$Item;)V

    invoke-virtual {v6, v8}, Lru/stalker/cop/Armory$Mini;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 937
    invoke-virtual {p1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 938
    :cond_5
    new-instance v6, Landroid/view/View;

    iget-object v7, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 940
    :cond_6
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40a00000    # 5.0f

    .line 941
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 942
    iget-object v1, p0, Lru/stalker/cop/Armory;->right:Landroid/widget/LinearLayout;

    invoke-virtual {v1, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private updateBalance()V
    .locals 5

    .line 650
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->balance()J

    move-result-wide v0

    .line 651
    iget-object v2, p0, Lru/stalker/cop/Armory;->balanceView:Landroid/widget/TextView;

    const-wide/16 v3, 0x0

    cmp-long v3, v0, v3

    if-ltz v3, :cond_0

    invoke-static {v0, v1}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, "\u2014"

    :goto_0
    invoke-virtual {v2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private updateKit()V
    .locals 15

    .line 1286
    iget-object v0, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1287
    iget-object v0, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 1288
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {v0}, Lru/stalker/cop/Armory$Host;->bundleOff()I

    move-result v0

    .line 1289
    iget-object v1, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    const/16 v2, 0x8

    if-lez v0, :cond_c

    if-eqz v1, :cond_c

    .line 1290
    iget-object v3, v1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    const-string v4, "pack:"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_c

    iget v3, v1, Lru/stalker/cop/ShopPage$Item;->cat:I

    const/4 v4, 0x2

    if-eqz v3, :cond_0

    iget v3, v1, Lru/stalker/cop/ShopPage$Item;->cat:I

    if-eq v3, v4, :cond_0

    iget v3, v1, Lru/stalker/cop/ShopPage$Item;->cat:I

    const/4 v5, 0x7

    if-ne v3, v5, :cond_c

    :cond_0
    iget-object v3, v1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    const-string v5, ":"

    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto/16 :goto_6

    .line 1294
    :cond_1
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 1295
    iget-object v5, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {v5, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v5, 0x1

    .line 1296
    filled-new-array {v5}, [I

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1297
    iget v6, v1, Lru/stalker/cop/ShopPage$Item;->cat:I

    const-string v7, "medkit"

    const-string v8, "medkit_army"

    const/4 v9, 0x3

    const/4 v10, 0x0

    if-nez v6, :cond_4

    .line 1298
    const-string v6, "ammo_class"

    invoke-virtual {v1, v6}, Lru/stalker/cop/ShopPage$Item;->str(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_3

    .line 1300
    const-string v11, ","

    invoke-virtual {v6, v11}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v11, v6

    move v12, v10

    :goto_0
    if-ge v12, v11, :cond_3

    aget-object v13, v6, v12

    .line 1301
    iget-object v14, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v14, v13}, Lru/stalker/cop/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v13

    if-eqz v13, :cond_2

    .line 1302
    iget-object v6, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {v6, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget v6, v13, Lru/stalker/cop/ShopPage$Item;->maxQty:I

    invoke-static {v9, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    filled-new-array {v6}, [I

    move-result-object v6

    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :cond_2
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    .line 1304
    :cond_3
    :goto_1
    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v9}, Lru/stalker/cop/Armory;->addKit(Ljava/util/List;[Ljava/lang/String;I)V

    goto :goto_2

    .line 1305
    :cond_4
    iget v6, v1, Lru/stalker/cop/ShopPage$Item;->cat:I

    const-string v11, "antirad"

    if-ne v6, v4, :cond_5

    .line 1306
    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v9}, Lru/stalker/cop/Armory;->addKit(Ljava/util/List;[Ljava/lang/String;I)V

    .line 1307
    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v9}, Lru/stalker/cop/Armory;->addKit(Ljava/util/List;[Ljava/lang/String;I)V

    goto :goto_2

    .line 1309
    :cond_5
    filled-new-array {v11}, [Ljava/lang/String;

    move-result-object v6

    const/4 v9, 0x5

    invoke-direct {p0, v3, v6, v9}, Lru/stalker/cop/Armory;->addKit(Ljava/util/List;[Ljava/lang/String;I)V

    .line 1310
    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v6

    invoke-direct {p0, v3, v6, v4}, Lru/stalker/cop/Armory;->addKit(Ljava/util/List;[Ljava/lang/String;I)V

    .line 1312
    :goto_2
    iget-object v6, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v6, v4, :cond_6

    .line 1313
    iget-object v0, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 1316
    :cond_6
    iget-object v2, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-array v2, v2, [I

    iput-object v2, p0, Lru/stalker/cop/Armory;->kitQty:[I

    move v2, v10

    move v4, v2

    move v6, v4

    .line 1318
    :goto_3
    iget-object v7, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-ge v2, v7, :cond_7

    .line 1319
    iget-object v7, p0, Lru/stalker/cop/Armory;->kitQty:[I

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [I

    aget v8, v8, v10

    aput v8, v7, v2

    .line 1320
    iget-object v7, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/cop/ShopPage$Item;

    iget v7, v7, Lru/stalker/cop/ShopPage$Item;->price:I

    iget-object v8, p0, Lru/stalker/cop/Armory;->kitQty:[I

    aget v8, v8, v2

    mul-int/2addr v7, v8

    add-int/2addr v4, v7

    .line 1321
    iget-object v7, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {v7, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/cop/ShopPage$Item;

    iget v7, v7, Lru/stalker/cop/ShopPage$Item;->price:I

    rsub-int/lit8 v8, v0, 0x64

    mul-int/2addr v7, v8

    div-int/lit8 v7, v7, 0x64

    invoke-static {v5, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    iget-object v8, p0, Lru/stalker/cop/Armory;->kitQty:[I

    aget v8, v8, v2

    mul-int/2addr v7, v8

    add-int/2addr v6, v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 1323
    :cond_7
    iget-object v2, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    invoke-virtual {v2, v7, v10, v8, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1324
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v7, "\u041a\u041e\u041c\u041f\u041b\u0415\u041a\u0422\n\u2212"

    invoke-direct {v2, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Lru/stalker/cop/ShopPage;->TIER_COLOR:[I

    iget v1, v1, Lru/stalker/cop/ShopPage$Item;->tier:I

    aget v1, v2, v1

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {p0, v0, v2, v1, v5}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const v1, 0x3da3d70a    # 0.08f

    .line 1325
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 v1, 0x0

    const v7, 0x3f733333    # 0.95f

    .line 1326
    invoke-virtual {v0, v1, v7}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1327
    iget-object v1, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x429c0000    # 78.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    const/4 v9, -0x2

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v0, v10

    .line 1328
    :goto_4
    iget-object v1, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const v7, -0x757d90

    if-ge v0, v1, :cond_b

    if-lez v0, :cond_8

    .line 1329
    iget-object v1, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    const-string v8, "+"

    const/high16 v9, 0x41900000    # 18.0f

    invoke-direct {p0, v8, v9, v7, v5}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1330
    :cond_8
    new-instance v1, Lru/stalker/cop/Armory$IconView;

    iget-object v7, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    iget-object v8, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-interface {v8, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lru/stalker/cop/ShopPage$Item;

    invoke-direct {v1, p0, v7, v8}, Lru/stalker/cop/Armory$IconView;-><init>(Lru/stalker/cop/Armory;Landroid/content/Context;Lru/stalker/cop/ShopPage$Item;)V

    .line 1331
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v0, :cond_9

    const/high16 v8, 0x42940000    # 74.0f

    goto :goto_5

    :cond_9
    const/high16 v8, 0x42380000    # 46.0f

    :goto_5
    invoke-direct {p0, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    const/high16 v9, 0x42300000    # 44.0f

    invoke-direct {p0, v9}, Lru/stalker/cop/Armory;->U(F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v8, 0x40800000    # 4.0f

    .line 1332
    invoke-direct {p0, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/high16 v8, 0x40000000    # 2.0f

    .line 1333
    invoke-direct {p0, v8}, Lru/stalker/cop/Armory;->U(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1334
    iget-object v8, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1335
    iget-object v1, p0, Lru/stalker/cop/Armory;->kitQty:[I

    aget v1, v1, v0

    if-le v1, v5, :cond_a

    iget-object v7, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u00d7"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v8, -0x222c43

    invoke-direct {p0, v1, v2, v8, v5}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_a
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    .line 1337
    :cond_b
    iget-object v0, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v2, v10, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1338
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1339
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, 0x800005

    .line 1340
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    int-to-long v1, v4

    .line 1341
    invoke-static {v1, v2}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41480000    # 12.5f

    invoke-direct {p0, v1, v2, v7, v5}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1342
    new-instance v2, Landroid/text/SpannableStringBuilder;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1343
    new-instance v4, Landroid/text/style/StrikethroughSpan;

    invoke-direct {v4}, Landroid/text/style/StrikethroughSpan;-><init>()V

    invoke-virtual {v2}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v7

    const/16 v8, 0x21

    invoke-virtual {v2, v4, v10, v7, v8}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1344
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1345
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    int-to-long v1, v6

    .line 1346
    invoke-static {v1, v2}, Lru/stalker/cop/ShopPage;->fmt(J)Ljava/lang/String;

    move-result-object v1

    const/high16 v2, 0x41800000    # 16.0f

    const v4, -0x8a92

    invoke-direct {p0, v1, v2, v4, v5}, Lru/stalker/cop/Armory;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1347
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1348
    iget-object v1, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1350
    iget-object v0, p0, Lru/stalker/cop/Armory;->ctx:Landroid/content/Context;

    invoke-static {v0}, Lru/stalker/cop/ShopHome;->buyButton(Landroid/content/Context;)Landroid/widget/TextView;

    move-result-object v0

    .line 1351
    const-string v1, "\u0412\u0417\u042f\u0422\u042c"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 1352
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v10, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v1, 0x42180000    # 38.0f

    .line 1353
    invoke-direct {p0, v1}, Lru/stalker/cop/Armory;->U(F)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 1354
    new-instance v1, Lru/stalker/cop/Armory$$ExternalSyntheticLambda30;

    invoke-direct {v1, p0, v6, v0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda30;-><init>(Lru/stalker/cop/Armory;ILandroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1359
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42b80000    # 92.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    const/high16 v4, 0x42200000    # 40.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/Armory;->U(F)I

    move-result v4

    invoke-direct {v1, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1360
    invoke-direct {p0, v3}, Lru/stalker/cop/Armory;->U(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1361
    iget-object v2, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1362
    iget-object v0, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 1291
    :cond_c
    :goto_6
    iget-object v0, p0, Lru/stalker/cop/Armory;->kitBar:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private static visualOf(Lru/stalker/cop/ShopPage$Item;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 1734
    :cond_0
    iget v1, p0, Lru/stalker/cop/ShopPage$Item;->merc:I

    if-ltz v1, :cond_1

    iget-object p0, p0, Lru/stalker/cop/ShopPage$Item;->actorVisual:Ljava/lang/String;

    return-object p0

    .line 1735
    :cond_1
    iget v1, p0, Lru/stalker/cop/ShopPage$Item;->cat:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    iget-object v1, p0, Lru/stalker/cop/ShopPage$Item;->actorVisual:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p0, Lru/stalker/cop/ShopPage$Item;->actorVisual:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2

    iget-object p0, p0, Lru/stalker/cop/ShopPage$Item;->actorVisual:Ljava/lang/String;

    goto :goto_0

    :cond_2
    iget-object p0, p0, Lru/stalker/cop/ShopPage$Item;->visual:Ljava/lang/String;

    :goto_0
    if-eqz p0, :cond_4

    .line 1736
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_3

    goto :goto_1

    :cond_3
    return-object p0

    :cond_4
    :goto_1
    return-object v0
.end method


# virtual methods
.method balanceChanged()V
    .locals 2

    .line 319
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    if-gez v0, :cond_0

    goto :goto_0

    .line 320
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/Armory;->updateBalance()V

    .line 321
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    const/16 v1, 0x66

    if-ne v0, v1, :cond_2

    .line 323
    invoke-virtual {p0}, Lru/stalker/cop/Armory;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lru/stalker/cop/Armory;->w:I

    if-lez v0, :cond_1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->showHome(Z)V

    :cond_1
    :goto_0
    return-void

    .line 326
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    if-eqz v0, :cond_3

    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->showRight(Lru/stalker/cop/ShopPage$Item;)V

    .line 327
    :cond_3
    invoke-direct {p0}, Lru/stalker/cop/Armory;->updateKit()V

    return-void
.end method

.method dataChanged()V
    .locals 2

    .line 310
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    if-ltz v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cop/Armory;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_1

    .line 311
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    if-eqz v0, :cond_2

    .line 312
    iget-object v0, v0, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    const-string v1, "pack:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    iget-object v0, v0, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->findBag(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v0

    goto :goto_0

    :cond_1
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object v1, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    iget-object v1, v1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v0, v1}, Lru/stalker/cop/Armory$Host;->item(Ljava/lang/String;)Lru/stalker/cop/ShopPage$Item;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_2

    .line 313
    iput-object v0, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    :cond_2
    const/4 v0, 0x0

    .line 315
    invoke-direct {p0, v0}, Lru/stalker/cop/Armory;->refresh(Z)V

    :cond_3
    :goto_1
    return-void
.end method

.method isHome()Z
    .locals 2

    .line 286
    iget v0, p0, Lru/stalker/cop/Armory;->cat:I

    const/16 v1, 0x66

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$addDailyCard$40$ru-stalker-cop-Armory(Landroid/widget/TextView;Ljava/util/function/Consumer;Landroid/view/View;)V
    .locals 1

    .line 0
    const/4 p3, 0x0

    .line 2385
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 2386
    const-string p3, "\u2026"

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2387
    iget-object p3, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    new-instance v0, Lru/stalker/cop/Armory$$ExternalSyntheticLambda19;

    invoke-direct {v0, p1, p2}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda19;-><init>(Landroid/widget/TextView;Ljava/util/function/Consumer;)V

    const/4 p1, 0x1

    invoke-interface {p3, p1, v0}, Lru/stalker/cop/Armory$Host;->daily(ZLjava/util/function/Consumer;)V

    return-void
.end method

.method synthetic lambda$ammoFor$14$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 0

    .line 894
    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openItem(Lru/stalker/cop/ShopPage$Item;)V

    return-void
.end method

.method synthetic lambda$ammoFor$15$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 1

    .line 906
    iget-object p2, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    const/4 v0, 0x1

    invoke-interface {p2, p1, v0}, Lru/stalker/cop/Armory$Host;->topupFor(Lru/stalker/cop/ShopPage$Item;I)V

    return-void
.end method

.method synthetic lambda$ammoFor$16$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 907
    iget-object p3, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    const/4 v0, 0x1

    invoke-interface {p3, p1, v0, p2}, Lru/stalker/cop/Armory$Host;->buy(Lru/stalker/cop/ShopPage$Item;ILandroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$buildChips$7$ru-stalker-cop-Armory(ILandroid/view/View;)V
    .locals 0

    .line 577
    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openCat(I)V

    return-void
.end method

.method synthetic lambda$buildChips$8$ru-stalker-cop-Armory(ILandroid/view/View;)V
    .locals 0

    .line 583
    iput p1, p0, Lru/stalker/cop/Armory;->sub:I

    const/4 p1, 0x0

    iput-object p1, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->refresh(Z)V

    return-void
.end method

.method synthetic lambda$buildChips$9$ru-stalker-cop-Armory(ILandroid/view/View;)V
    .locals 0

    .line 589
    iput p1, p0, Lru/stalker/cop/Armory;->sort:I

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->refresh(Z)V

    return-void
.end method

.method synthetic lambda$buildList$10$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x1

    .line 632
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/Armory;->select(Lru/stalker/cop/ShopPage$Item;Z)V

    return-void
.end method

.method synthetic lambda$buildTabs$6$ru-stalker-cop-Armory(ILandroid/view/View;)V
    .locals 0

    .line 525
    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openCat(I)V

    return-void
.end method

.method synthetic lambda$buyBlock$18$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 1

    .line 998
    iget p2, p0, Lru/stalker/cop/Armory;->qty:I

    const/4 v0, 0x1

    if-le p2, v0, :cond_0

    sub-int/2addr p2, v0

    iput p2, p0, Lru/stalker/cop/Armory;->qty:I

    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->showRight(Lru/stalker/cop/ShopPage$Item;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buyBlock$19$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 2

    .line 999
    iget p2, p0, Lru/stalker/cop/Armory;->qty:I

    const/16 v0, 0xa

    iget v1, p1, Lru/stalker/cop/ShopPage$Item;->maxQty:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-ge p2, v0, :cond_0

    iget p2, p0, Lru/stalker/cop/Armory;->qty:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Lru/stalker/cop/Armory;->qty:I

    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->showRight(Lru/stalker/cop/ShopPage$Item;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buyBlock$20$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 1

    .line 1012
    iget-object p2, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget v0, p0, Lru/stalker/cop/Armory;->qty:I

    invoke-interface {p2, p1, v0}, Lru/stalker/cop/Armory$Host;->topupFor(Lru/stalker/cop/ShopPage$Item;I)V

    return-void
.end method

.method synthetic lambda$buyBlock$21$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 1

    .line 1016
    iget-object p3, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget v0, p0, Lru/stalker/cop/Armory;->qty:I

    invoke-interface {p3, p1, v0, p2}, Lru/stalker/cop/Armory$Host;->buy(Lru/stalker/cop/ShopPage$Item;ILandroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$kitContents$22$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 0

    .line 1180
    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openItem(Lru/stalker/cop/ShopPage$Item;)V

    return-void
.end method

.method synthetic lambda$listFor$4$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Lru/stalker/cop/ShopPage$Item;)I
    .locals 1

    .line 467
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object p2, p2, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v0, p2}, Lru/stalker/cop/Armory$Host;->pop(Ljava/lang/String;)I

    move-result p2

    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object p1, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v0, p1}, Lru/stalker/cop/Armory$Host;->pop(Ljava/lang/String;)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

.method synthetic lambda$listFor$5$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Lru/stalker/cop/ShopPage$Item;)I
    .locals 2

    .line 468
    iget v0, p0, Lru/stalker/cop/Armory;->sort:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    iget p2, p2, Lru/stalker/cop/ShopPage$Item;->price:I

    iget p1, p1, Lru/stalker/cop/ShopPage$Item;->price:I

    invoke-static {p2, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1

    :cond_0
    iget p1, p1, Lru/stalker/cop/ShopPage$Item;->price:I

    iget p2, p2, Lru/stalker/cop/ShopPage$Item;->price:I

    invoke-static {p1, p2}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

.method synthetic lambda$mercDetails$23$ru-stalker-cop-Armory(ILandroid/view/View;)V
    .locals 0

    .line 1245
    iget p2, p0, Lru/stalker/cop/Armory;->mercWeapon:I

    if-ne p2, p1, :cond_0

    return-void

    .line 1246
    :cond_0
    iput p1, p0, Lru/stalker/cop/Armory;->mercWeapon:I

    const/4 p1, 0x0

    .line 1247
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->refresh(Z)V

    return-void
.end method

.method synthetic lambda$new$0$ru-stalker-cop-Armory()V
    .locals 3

    .line 153
    iget-object v0, p0, Lru/stalker/cop/Armory;->modelVisual:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "no 3d: timeout 20 s ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "shop3d"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-direct {p0}, Lru/stalker/cop/Armory;->dropModel()V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-cop-Armory(Landroid/view/View;)V
    .locals 0

    .line 0
    const/16 p1, 0x66

    .line 181
    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openCat(I)V

    return-void
.end method

.method synthetic lambda$select$11$ru-stalker-cop-Armory(Landroid/view/View;)V
    .locals 4

    .line 672
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v0

    iget-object v1, p0, Lru/stalker/cop/Armory;->listScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x3

    sub-int/2addr v0, v1

    .line 673
    iget-object v1, p0, Lru/stalker/cop/Armory;->listScroll:Landroid/widget/ScrollView;

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v1

    iget-object v2, p0, Lru/stalker/cop/Armory;->listScroll:Landroid/widget/ScrollView;

    invoke-virtual {v2}, Landroid/widget/ScrollView;->getHeight()I

    move-result v2

    add-int/2addr v2, v1

    .line 674
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result v3

    if-lt v3, v1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getBottom()I

    move-result p1

    if-le p1, v2, :cond_0

    goto :goto_0

    :cond_0
    return-void

    :cond_1
    :goto_0
    iget-object p1, p0, Lru/stalker/cop/Armory;->listScroll:Landroid/widget/ScrollView;

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1, v1, v0}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    return-void
.end method

.method synthetic lambda$showHome$25$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Lru/stalker/cop/ShopPage$Item;)I
    .locals 1

    .line 1439
    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object p2, p2, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v0, p2}, Lru/stalker/cop/Armory$Host;->pop(Ljava/lang/String;)I

    move-result p2

    iget-object v0, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    iget-object p1, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    invoke-interface {v0, p1}, Lru/stalker/cop/Armory$Host;->pop(Ljava/lang/String;)I

    move-result p1

    invoke-static {p2, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p1

    return p1
.end method

.method synthetic lambda$showHome$27$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 0

    .line 1461
    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openItem(Lru/stalker/cop/ShopPage$Item;)V

    return-void
.end method

.method synthetic lambda$showHome$28$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 5

    .line 1505
    iget-object p3, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {p3}, Lru/stalker/cop/Armory$Host;->balance()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p3, v0, v2

    const/4 v2, 0x1

    if-ltz p3, :cond_0

    .line 1506
    iget p3, p1, Lru/stalker/cop/ShopPage$Item;->price:I

    int-to-long v3, p3

    cmp-long p3, v3, v0

    if-lez p3, :cond_0

    iget-object p2, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {p2, p1, v2}, Lru/stalker/cop/Armory$Host;->topupFor(Lru/stalker/cop/ShopPage$Item;I)V

    return-void

    .line 1507
    :cond_0
    iget-object p3, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {p3, p1, v2, p2}, Lru/stalker/cop/Armory$Host;->buy(Lru/stalker/cop/ShopPage$Item;ILandroid/widget/TextView;)V

    return-void
.end method

.method synthetic lambda$showHome$29$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 0

    .line 1509
    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openItem(Lru/stalker/cop/ShopPage$Item;)V

    return-void
.end method

.method synthetic lambda$showHome$30$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 0

    .line 1510
    iget-boolean p2, p0, Lru/stalker/cop/Armory;->homeMode:Z

    if-eqz p2, :cond_0

    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openItem(Lru/stalker/cop/ShopPage$Item;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showHome$31$ru-stalker-cop-Armory(Landroid/view/View;)V
    .locals 0

    .line 1524
    iget-object p1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {p1}, Lru/stalker/cop/Armory$Host;->history()V

    return-void
.end method

.method synthetic lambda$showHome$32$ru-stalker-cop-Armory(Landroid/view/View;)V
    .locals 2

    .line 1561
    iget-object p1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lru/stalker/cop/Armory$Host;->topupFor(Lru/stalker/cop/ShopPage$Item;I)V

    return-void
.end method

.method synthetic lambda$showHome$33$ru-stalker-cop-Armory(ILandroid/view/View;)V
    .locals 0

    .line 1575
    iget-object p2, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {p2, p1}, Lru/stalker/cop/Armory$Host;->payPack(I)V

    return-void
.end method

.method synthetic lambda$showHome$34$ru-stalker-cop-Armory(Landroid/view/View;)V
    .locals 2

    .line 1587
    iget-object p1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Lru/stalker/cop/Armory$Host;->topupFor(Lru/stalker/cop/ShopPage$Item;I)V

    return-void
.end method

.method synthetic lambda$showHome$35$ru-stalker-cop-Armory(Landroid/view/View;)V
    .locals 0

    .line 0
    const/16 p1, 0x64

    .line 1609
    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openCat(I)V

    return-void
.end method

.method synthetic lambda$showHome$36$ru-stalker-cop-Armory(ILandroid/view/View;)V
    .locals 0

    .line 1667
    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openCat(I)V

    return-void
.end method

.method synthetic lambda$showModel$37$ru-stalker-cop-Armory(Landroid/view/View;)V
    .locals 0

    .line 1794
    iget-boolean p1, p0, Lru/stalker/cop/Armory;->homeMode:Z

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/cop/Armory;->homeTop:Lru/stalker/cop/ShopPage$Item;

    if-eqz p1, :cond_0

    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openItem(Lru/stalker/cop/ShopPage$Item;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showModel$38$ru-stalker-cop-Armory(Lru/stalker/cop/ModelView;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 1806
    iget-object v0, p0, Lru/stalker/cop/Armory;->model:Lru/stalker/cop/ModelView;

    if-eq p1, v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 1808
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "no 3d: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, " ("

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ")"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "shop3d"

    invoke-static {p2, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 1809
    invoke-direct {p0}, Lru/stalker/cop/Armory;->dropModel()V

    return-void

    .line 1812
    :cond_1
    iget-object p2, p0, Lru/stalker/cop/Armory;->ui:Landroid/os/Handler;

    iget-object p3, p0, Lru/stalker/cop/Armory;->modelTimeout:Ljava/lang/Runnable;

    invoke-virtual {p2, p3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p2, 0x1

    .line 1813
    iput-boolean p2, p0, Lru/stalker/cop/Armory;->modelShown:Z

    .line 1814
    invoke-virtual {p1}, Lru/stalker/cop/ModelView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 p2, 0x17c

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1815
    iget-object p1, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    invoke-virtual {p1}, Lru/stalker/cop/Armory$IconStage;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 p2, 0x12c

    invoke-virtual {p1, p2, p3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 1816
    iget-boolean p1, p0, Lru/stalker/cop/Armory;->homeMode:Z

    if-nez p1, :cond_2

    iget-object p1, p0, Lru/stalker/cop/Armory;->spinHint:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method synthetic lambda$statsIn$13$ru-stalker-cop-Armory(Landroid/view/View;)V
    .locals 0

    .line 819
    invoke-direct {p0}, Lru/stalker/cop/Armory;->nextCompare()V

    return-void
.end method

.method synthetic lambda$together$17$ru-stalker-cop-Armory(Lru/stalker/cop/ShopPage$Item;Landroid/view/View;)V
    .locals 0

    .line 936
    invoke-virtual {p0, p1}, Lru/stalker/cop/Armory;->openItem(Lru/stalker/cop/ShopPage$Item;)V

    return-void
.end method

.method synthetic lambda$updateKit$24$ru-stalker-cop-Armory(ILandroid/widget/TextView;Landroid/view/View;)V
    .locals 4

    .line 1355
    iget-object p3, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    invoke-interface {p3}, Lru/stalker/cop/Armory$Host;->balance()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p3, v0, v2

    if-ltz p3, :cond_0

    int-to-long v2, p1

    cmp-long p3, v2, v0

    if-lez p3, :cond_0

    .line 1356
    iget-object p1, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    const/4 p2, 0x0

    const/4 p3, 0x0

    invoke-interface {p1, p2, p3}, Lru/stalker/cop/Armory$Host;->topupFor(Lru/stalker/cop/ShopPage$Item;I)V

    return-void

    .line 1357
    :cond_0
    iget-object p3, p0, Lru/stalker/cop/Armory;->host:Lru/stalker/cop/Armory$Host;

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lru/stalker/cop/Armory;->kitItems:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iget-object v1, p0, Lru/stalker/cop/Armory;->kitQty:[I

    invoke-virtual {v1}, [I->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    invoke-interface {p3, v0, v1, p1, p2}, Lru/stalker/cop/Armory$Host;->buyBundle(Ljava/util/List;[IILandroid/widget/TextView;)V

    return-void
.end method

.method onHide()V
    .locals 2

    .line 331
    iget-object v0, p0, Lru/stalker/cop/Armory;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/Armory;->modelTimeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 332
    invoke-direct {p0}, Lru/stalker/cop/Armory;->releaseModel()V

    const/4 v0, 0x0

    .line 334
    iput-object v0, p0, Lru/stalker/cop/Armory;->modelVisual:Ljava/lang/String;

    .line 335
    iget-object v0, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    invoke-virtual {v0}, Lru/stalker/cop/Armory$IconStage;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 336
    iget-object v0, p0, Lru/stalker/cop/Armory;->iconStage:Lru/stalker/cop/Armory$IconStage;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lru/stalker/cop/Armory$IconStage;->setAlpha(F)V

    .line 337
    iget-object v0, p0, Lru/stalker/cop/Armory;->spinHint:Landroid/widget/TextView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0

    .line 348
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 349
    iput p1, p0, Lru/stalker/cop/Armory;->w:I

    .line 350
    iput p2, p0, Lru/stalker/cop/Armory;->h:I

    int-to-float p1, p1

    const/high16 p3, 0x44960000    # 1200.0f

    div-float/2addr p1, p3

    int-to-float p2, p2

    const/high16 p3, 0x44070000    # 540.0f

    div-float/2addr p2, p3

    .line 352
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lru/stalker/cop/Armory;->u:F

    .line 353
    iget-object p1, p0, Lru/stalker/cop/Armory;->ui:Landroid/os/Handler;

    new-instance p2, Lru/stalker/cop/Armory$$ExternalSyntheticLambda29;

    invoke-direct {p2, p0}, Lru/stalker/cop/Armory$$ExternalSyntheticLambda29;-><init>(Lru/stalker/cop/Armory;)V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method openCat(I)V
    .locals 1

    const/16 v0, 0x65

    if-ne p1, v0, :cond_0

    .line 289
    invoke-direct {p0}, Lru/stalker/cop/Armory;->firstMore()I

    move-result p1

    :cond_0
    if-gez p1, :cond_1

    return-void

    .line 291
    :cond_1
    iput p1, p0, Lru/stalker/cop/Armory;->cat:I

    const/4 p1, 0x0

    .line 292
    iput p1, p0, Lru/stalker/cop/Armory;->sub:I

    .line 293
    iput p1, p0, Lru/stalker/cop/Armory;->sort:I

    const/4 p1, 0x0

    .line 294
    iput-object p1, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    const/4 p1, 0x1

    .line 295
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->refresh(Z)V

    return-void
.end method

.method openItem(Lru/stalker/cop/ShopPage$Item;)V
    .locals 2

    if-nez p1, :cond_0

    return-void

    .line 301
    :cond_0
    iget-object v0, p1, Lru/stalker/cop/ShopPage$Item;->s:Ljava/lang/String;

    const-string v1, "pack:"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x64

    goto :goto_0

    :cond_1
    iget v0, p1, Lru/stalker/cop/ShopPage$Item;->cat:I

    :goto_0
    iput v0, p0, Lru/stalker/cop/Armory;->cat:I

    const/4 v0, 0x0

    .line 302
    iput v0, p0, Lru/stalker/cop/Armory;->sub:I

    .line 303
    iput v0, p0, Lru/stalker/cop/Armory;->sort:I

    .line 304
    iput-object p1, p0, Lru/stalker/cop/Armory;->cur:Lru/stalker/cop/ShopPage$Item;

    const/4 p1, 0x1

    .line 305
    invoke-direct {p0, p1}, Lru/stalker/cop/Armory;->refresh(Z)V

    return-void
.end method
