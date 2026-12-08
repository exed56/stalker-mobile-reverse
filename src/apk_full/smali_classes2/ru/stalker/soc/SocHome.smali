.class final Lru/stalker/soc/SocHome;
.super Ljava/lang/Object;
.source "SocHome.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/SocHome$GlowButton;,
        Lru/stalker/soc/SocHome$Sep;,
        Lru/stalker/soc/SocHome$GlowLink;,
        Lru/stalker/soc/SocHome$Actions;,
        Lru/stalker/soc/SocHome$Hud;,
        Lru/stalker/soc/SocHome$BetaBadge;,
        Lru/stalker/soc/SocHome$CommunityCard;,
        Lru/stalker/soc/SocHome$GameCard;,
        Lru/stalker/soc/SocHome$GlobeDrawable;,
        Lru/stalker/soc/SocHome$VkIcon;,
        Lru/stalker/soc/SocHome$GoogleChip;,
        Lru/stalker/soc/SocHome$Summary;,
        Lru/stalker/soc/SocHome$GoogleIcon;,
        Lru/stalker/soc/SocHome$DockButton;,
        Lru/stalker/soc/SocHome$Signal;,
        Lru/stalker/soc/SocHome$Rule;
    }
.end annotation


# static fields
.field static final ACC:I = -0x491fc6

.field static final ACC_GLOW:I = -0x22825ce8

.field static final ACC_PRESS_TEXT:I = -0x4001a

.field static final ACC_TEXT:I = -0x1d0f58

.field static final COND:Landroid/graphics/Typeface;

.field static final COND_REG:Landroid/graphics/Typeface;

.field private static final DST:Landroid/graphics/RectF;

.field static final GLASS_BOTTOM:I = -0x27f9f4f0

.field static final GLASS_TOP:I = -0x3bf4e8de

.field static final ICE:I = -0x170c08

.field static final ICON_CONTROLS:I = 0x2

.field static final ICON_GAMEPAD:I = 0x3

.field static final ICON_LOG:I = 0x4

.field static final ICON_PLAY:I = 0x0

.field static final ICON_SETTINGS:I = 0x1

.field static final LINE:I = 0x5540a8df

.field static final MIST:I = -0x6c564b

.field static final SKY:I = -0xb04712

.field static final SKY_DEEP:I = -0xe5925a

.field static final SKY_HI:I = -0x592205

.field private static final SRC:Landroid/graphics/Rect;

.field private static btnBmp:Landroid/graphics/Bitmap;

.field private static selBmp:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    const/4 v0, 0x1

    .line 33
    const-string v1, "sans-serif-condensed"

    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/SocHome;->COND:Landroid/graphics/Typeface;

    const/4 v0, 0x0

    .line 34
    invoke-static {v1, v0}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/SocHome;->COND_REG:Landroid/graphics/Typeface;

    .line 613
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    sput-object v0, Lru/stalker/soc/SocHome;->SRC:Landroid/graphics/Rect;

    .line 614
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    sput-object v0, Lru/stalker/soc/SocHome;->DST:Landroid/graphics/RectF;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 42
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static addDialogAction(Landroid/widget/LinearLayout;Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/Runnable;ZZ)V
    .locals 3

    .line 1101
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz p4, :cond_0

    .line 1102
    new-instance v1, Lru/stalker/soc/SocHome$GlowButton;

    invoke-direct {v1, v0, p2}, Lru/stalker/soc/SocHome$GlowButton;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v1, Lru/stalker/soc/SocHome$GlowLink;

    invoke-direct {v1, v0, p2}, Lru/stalker/soc/SocHome$GlowLink;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    :goto_0
    if-eqz p4, :cond_1

    const/high16 p2, 0x41600000    # 14.0f

    goto :goto_1

    :cond_1
    const/high16 p2, 0x41480000    # 12.5f

    :goto_1
    const/4 v2, 0x2

    .line 1103
    invoke-virtual {v1, v2, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 p2, 0x42300000    # 44.0f

    .line 1104
    invoke-static {v0, p2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setMinHeight(I)V

    const/4 p2, 0x0

    .line 1105
    invoke-virtual {v1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 1106
    invoke-static {v0, v2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 1107
    invoke-virtual {v1, v0, v0, v0, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1108
    new-instance v2, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda1;

    invoke-direct {v2, p1, p3}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda1;-><init>(Landroid/app/Dialog;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1112
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz p5, :cond_2

    const/4 p2, -0x1

    :cond_2
    if-eqz p5, :cond_3

    const/4 p3, 0x0

    goto :goto_2

    :cond_3
    if-eqz p4, :cond_4

    const/high16 p3, 0x3fc00000    # 1.5f

    goto :goto_2

    :cond_4
    const/high16 p3, 0x3f800000    # 1.0f

    :goto_2
    const/4 p4, -0x2

    .line 1113
    invoke-direct {p1, p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1114
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    if-lez p2, :cond_6

    if-eqz p5, :cond_5

    .line 1115
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    goto :goto_3

    .line 1116
    :cond_5
    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1118
    :cond_6
    :goto_3
    invoke-virtual {p0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;
    .locals 2

    .line 525
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x0

    .line 526
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    .line 527
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-static {p0, p1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static btn(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 1

    .line 530
    sget-object v0, Lru/stalker/soc/SocHome;->btnBmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    invoke-static {}, Lru/stalker/soc/SocHome;->resBtn()I

    move-result v0

    invoke-static {p0, v0}, Lru/stalker/soc/SocHome;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p0

    sput-object p0, Lru/stalker/soc/SocHome;->btnBmp:Landroid/graphics/Bitmap;

    :cond_0
    sget-object p0, Lru/stalker/soc/SocHome;->btnBmp:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static build(Landroid/content/Context;Lru/stalker/soc/SocHome$Hud;Lru/stalker/soc/SocHome$Actions;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;ILjava/lang/String;)Landroid/widget/FrameLayout;
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v6, p1

    move-object/from16 v7, p2

    .line 1217
    new-instance v8, Landroid/widget/FrameLayout;

    invoke-direct {v8, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 1218
    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1219
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1220
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, -0x47fdfbf9

    const v5, 0x70020407

    const v10, 0x10020407

    const v11, 0x20407

    filled-new-array {v4, v5, v10, v11}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1222
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v2, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1223
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1224
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    sget-object v3, Landroid/graphics/drawable/GradientDrawable$Orientation;->BOTTOM_TOP:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v4, -0x2ffdfbf9

    filled-new-array {v4, v11}, [I

    move-result-object v4

    invoke-direct {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1226
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x42b40000    # 90.0f

    invoke-static {v0, v3}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/16 v4, 0x50

    invoke-direct {v2, v10, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v8, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1228
    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1229
    invoke-virtual {v11, v9}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1230
    invoke-virtual {v11, v9}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 1231
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v2, 0x44480000    # 800.0f

    invoke-static {v0, v2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x43c80000    # 400.0f

    invoke-static {v0, v3}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/16 v4, 0x11

    invoke-direct {v1, v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v8, v11, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1236
    new-instance v12, Landroid/widget/ImageView;

    invoke-direct {v12, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1237
    invoke-static {}, Lru/stalker/soc/SocHome;->resLogo()I

    move-result v1

    invoke-virtual {v12, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v1, 0x1

    .line 1238
    invoke-virtual {v12, v1}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 1239
    sget-object v2, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v12, v2}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    const/high16 v15, 0x437a0000    # 250.0f

    const/high16 v16, 0x42c00000    # 96.0f

    const/high16 v13, 0x42040000    # 33.0f

    const/high16 v14, 0x41400000    # 12.0f

    .line 1240
    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1241
    sget-object v2, Landroid/view/View;->ALPHA:Landroid/util/Property;

    const/4 v3, 0x2

    new-array v5, v3, [F

    fill-array-data v5, :array_0

    invoke-static {v12, v2, v5}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Landroid/util/Property;[F)Landroid/animation/ObjectAnimator;

    move-result-object v2

    const-wide/16 v12, 0xc80

    .line 1242
    invoke-virtual {v2, v12, v13}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    .line 1243
    invoke-virtual {v2, v3}, Landroid/animation/ObjectAnimator;->setRepeatMode(I)V

    .line 1244
    invoke-virtual {v2, v10}, Landroid/animation/ObjectAnimator;->setRepeatCount(I)V

    .line 1245
    invoke-virtual {v2}, Landroid/animation/ObjectAnimator;->start()V

    .line 1247
    new-instance v12, Lru/stalker/soc/SocHome$GlowButton;

    const-string v2, "\u0418\u0433\u0440\u0430\u0442\u044c"

    invoke-direct {v12, v0, v2}, Lru/stalker/soc/SocHome$GlowButton;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1248
    new-instance v2, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda2;

    invoke-direct {v2, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v12, v2}, Lru/stalker/soc/SocHome$GlowButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1249
    iput-object v12, v6, Lru/stalker/soc/SocHome$Hud;->play:Landroid/widget/TextView;

    const/high16 v15, 0x43780000    # 248.0f

    const/high16 v16, 0x42480000    # 50.0f

    const/high16 v13, 0x42080000    # 34.0f

    const/high16 v14, 0x42e80000    # 116.0f

    .line 1250
    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1251
    new-instance v12, Lru/stalker/soc/SocHome$GlowButton;

    const-string v2, "\u0414\u0430\u0442\u044c \u0434\u043e\u0441\u0442\u0443\u043f"

    invoke-direct {v12, v0, v2}, Lru/stalker/soc/SocHome$GlowButton;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 1252
    invoke-virtual {v12, v3, v2}, Lru/stalker/soc/SocHome$GlowButton;->setTextSize(IF)V

    const v2, 0x3e6147ae    # 0.22f

    .line 1253
    invoke-virtual {v12, v2}, Lru/stalker/soc/SocHome$GlowButton;->setLetterSpacing(F)V

    .line 1254
    new-instance v5, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda8;

    invoke-direct {v5, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda8;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v12, v5}, Lru/stalker/soc/SocHome$GlowButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v5, 0x8

    .line 1255
    invoke-virtual {v12, v5}, Lru/stalker/soc/SocHome$GlowButton;->setVisibility(I)V

    .line 1256
    iput-object v12, v6, Lru/stalker/soc/SocHome$Hud;->permButton:Landroid/widget/TextView;

    .line 1257
    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1260
    new-instance v12, Lru/stalker/soc/SocHome$GlowButton;

    const-string v13, "\u0421\u0435\u0442\u0435\u0432\u0430\u044f \u0438\u0433\u0440\u0430"

    invoke-direct {v12, v0, v13}, Lru/stalker/soc/SocHome$GlowButton;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/high16 v13, 0x41600000    # 14.0f

    .line 1261
    invoke-virtual {v12, v3, v13}, Lru/stalker/soc/SocHome$GlowButton;->setTextSize(IF)V

    .line 1262
    invoke-virtual {v12, v2}, Lru/stalker/soc/SocHome$GlowButton;->setLetterSpacing(F)V

    .line 1263
    new-instance v2, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda9;

    invoke-direct {v2, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda9;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v12, v2}, Lru/stalker/soc/SocHome$GlowButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1264
    iput-object v12, v6, Lru/stalker/soc/SocHome$Hud;->mp:Landroid/widget/TextView;

    const/high16 v16, 0x42100000    # 36.0f

    const/high16 v13, 0x42080000    # 34.0f

    const/high16 v14, 0x432c0000    # 172.0f

    .line 1265
    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1266
    new-instance v12, Lru/stalker/soc/SocHome$BetaBadge;

    const v2, 0x7f010f4c

    invoke-direct {v12, v0, v2}, Lru/stalker/soc/SocHome$BetaBadge;-><init>(Landroid/content/Context;I)V

    .line 1267
    new-instance v2, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda10;

    invoke-direct {v2, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda10;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v12, v2}, Lru/stalker/soc/SocHome$BetaBadge;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v15, 0x42d80000    # 108.0f

    const/high16 v16, 0x42000000    # 32.0f

    const/high16 v13, 0x438f0000    # 286.0f

    const/high16 v14, 0x432a0000    # 170.0f

    .line 1268
    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1270
    new-instance v12, Lru/stalker/soc/SocHome$GlowButton;

    const-string v2, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d"

    invoke-direct {v12, v0, v2}, Lru/stalker/soc/SocHome$GlowButton;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/high16 v2, 0x41480000    # 12.5f

    .line 1271
    invoke-virtual {v12, v3, v2}, Lru/stalker/soc/SocHome$GlowButton;->setTextSize(IF)V

    const v13, 0x3e4ccccd    # 0.2f

    .line 1272
    invoke-virtual {v12, v13}, Lru/stalker/soc/SocHome$GlowButton;->setLetterSpacing(F)V

    .line 1273
    new-instance v13, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda11;

    invoke-direct {v13, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda11;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v12, v13}, Lru/stalker/soc/SocHome$GlowButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1274
    iput-object v12, v6, Lru/stalker/soc/SocHome$Hud;->shop:Landroid/widget/TextView;

    const/high16 v15, 0x42ee0000    # 119.0f

    const/high16 v16, 0x42100000    # 36.0f

    const/high16 v13, 0x42080000    # 34.0f

    const/high16 v14, 0x43560000    # 214.0f

    .line 1275
    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1276
    new-instance v12, Lru/stalker/soc/SocHome$GlowButton;

    const-string v13, "\u041f\u043e\u0436\u0435\u0440\u0442\u0432\u043e\u0432\u0430\u0442\u044c"

    invoke-direct {v12, v0, v13}, Lru/stalker/soc/SocHome$GlowButton;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1277
    invoke-virtual {v12, v3, v2}, Lru/stalker/soc/SocHome$GlowButton;->setTextSize(IF)V

    const v2, 0x3df5c28f    # 0.12f

    .line 1278
    invoke-virtual {v12, v2}, Lru/stalker/soc/SocHome$GlowButton;->setLetterSpacing(F)V

    .line 1279
    new-instance v2, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda12;

    invoke-direct {v2, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda12;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v12, v2}, Lru/stalker/soc/SocHome$GlowButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1280
    iput-object v12, v6, Lru/stalker/soc/SocHome$Hud;->give:Landroid/widget/TextView;

    .line 1281
    iput-object v12, v6, Lru/stalker/soc/SocHome$Hud;->donate:Landroid/widget/TextView;

    const/high16 v13, 0x43230000    # 163.0f

    .line 1282
    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1286
    const-string v2, "\u041c\u043e\u0434\u044b"

    const-string v12, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f"

    const-string v13, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    filled-new-array {v13, v2, v12}, [Ljava/lang/String;

    move-result-object v2

    const/4 v12, 0x4

    const/4 v13, 0x5

    .line 1287
    filled-new-array {v9, v12, v13}, [I

    move-result-object v17

    move v12, v9

    :goto_0
    const/4 v13, 0x3

    if-ge v12, v13, :cond_1

    .line 1290
    new-instance v13, Lru/stalker/soc/SocHome$GlowLink;

    aget-object v14, v2, v12

    invoke-direct {v13, v0, v14}, Lru/stalker/soc/SocHome$GlowLink;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/high16 v14, 0x41580000    # 13.5f

    .line 1291
    invoke-virtual {v13, v3, v14}, Lru/stalker/soc/SocHome$GlowLink;->setTextSize(IF)V

    .line 1292
    aget v14, v17, v12

    .line 1293
    new-instance v15, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda13;

    invoke-direct {v15, v7, v14}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda13;-><init>(Lru/stalker/soc/SocHome$Actions;I)V

    invoke-virtual {v13, v15}, Lru/stalker/soc/SocHome$GlowLink;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1294
    iget-object v15, v6, Lru/stalker/soc/SocHome$Hud;->menu:[Landroid/widget/TextView;

    aput-object v13, v15, v14

    int-to-float v14, v12

    const/high16 v15, 0x41c00000    # 24.0f

    mul-float/2addr v14, v15

    const/high16 v15, 0x43800000    # 256.0f

    add-float/2addr v14, v15

    const/high16 v15, 0x435c0000    # 220.0f

    const/high16 v16, 0x41a80000    # 21.0f

    move/from16 v18, v12

    move-object v12, v13

    const/high16 v13, 0x42400000    # 48.0f

    move/from16 v4, v18

    .line 1295
    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    if-ge v4, v3, :cond_0

    .line 1296
    new-instance v12, Lru/stalker/soc/SocHome$Sep;

    invoke-direct {v12, v0}, Lru/stalker/soc/SocHome$Sep;-><init>(Landroid/content/Context;)V

    const/high16 v13, 0x41a80000    # 21.0f

    add-float/2addr v14, v13

    const/high16 v15, 0x43480000    # 200.0f

    const/high16 v16, 0x40a00000    # 5.0f

    const/high16 v13, 0x42680000    # 58.0f

    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    :cond_0
    add-int/lit8 v12, v4, 0x1

    const/16 v4, 0x11

    goto :goto_0

    .line 1299
    :cond_1
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1300
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1301
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1302
    sget-object v4, Lru/stalker/soc/SocHome;->COND:Landroid/graphics/Typeface;

    move v2, v5

    const v5, 0x3ca3d70a    # 0.02f

    move v14, v1

    const-string v1, "\u041d\u0443\u0436\u0435\u043d \u0434\u043e\u0441\u0442\u0443\u043f \u043a \u0444\u0430\u0439\u043b\u0430\u043c, \u0447\u0442\u043e\u0431\u044b \u0447\u0438\u0442\u0430\u0442\u044c \u0430\u0440\u0445\u0438\u0432\u044b \u0438\u0433\u0440\u044b"

    move v15, v2

    const/high16 v2, 0x41200000    # 10.0f

    move/from16 v16, v3

    const/16 v3, -0x6596

    const/16 v19, 0x11

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lru/stalker/soc/SocHome$Hud;->perm:Landroid/widget/TextView;

    const v3, -0x170c08

    .line 1303
    const-string v1, ""

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lru/stalker/soc/SocHome$Hud;->status:Landroid/widget/TextView;

    .line 1304
    sget-object v4, Lru/stalker/soc/SocHome;->COND_REG:Landroid/graphics/Typeface;

    const-string v1, ""

    const/high16 v2, 0x41180000    # 9.5f

    const/16 v3, -0x6596

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lru/stalker/soc/SocHome$Hud;->info:Landroid/widget/TextView;

    .line 1305
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->perm:Landroid/widget/TextView;

    iget-object v1, v6, Lru/stalker/soc/SocHome$Hud;->status:Landroid/widget/TextView;

    iget-object v2, v6, Lru/stalker/soc/SocHome$Hud;->info:Landroid/widget/TextView;

    filled-new-array {v0, v1, v2}, [Landroid/widget/TextView;

    move-result-object v0

    move v1, v9

    :goto_1
    const/4 v2, -0x2

    if-ge v1, v13, :cond_2

    aget-object v3, v0, v1

    .line 1306
    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1307
    invoke-virtual {v3, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1308
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1309
    invoke-virtual {v3, v15}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1310
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v12, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_2
    const/high16 v0, 0x43960000    # 300.0f

    move/from16 v1, v16

    const/high16 v16, -0x40800000    # -1.0f

    const/high16 v13, 0x41000000    # 8.0f

    move v3, v14

    const/high16 v14, 0x43a70000    # 334.0f

    move v10, v15

    move v15, v0

    move v0, v10

    move/from16 v10, v19

    .line 1312
    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1315
    sget-object v4, Lru/stalker/soc/SocHome;->COND:Landroid/graphics/Typeface;

    const v5, 0x3ec28f5c    # 0.38f

    move v12, v2

    const/high16 v2, 0x41400000    # 12.0f

    move v14, v3

    const v3, -0x231712

    move/from16 v16, v1

    const-string v1, ""

    move v15, v0

    move v13, v14

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    move-object/from16 v17, v4

    iput-object v1, v6, Lru/stalker/soc/SocHome$Hud;->place:Landroid/widget/TextView;

    .line 1316
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->place:Landroid/widget/TextView;

    const v1, 0x800005

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1317
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->place:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    move v0, v12

    .line 1318
    iget-object v12, v6, Lru/stalker/soc/SocHome$Hud;->place:Landroid/widget/TextView;

    move v2, v15

    const/high16 v15, 0x43960000    # 300.0f

    move/from16 v1, v16

    const/high16 v16, -0x40800000    # -1.0f

    const/high16 v13, 0x43eb0000    # 470.0f

    move v3, v14

    const/high16 v14, 0x41900000    # 18.0f

    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1319
    sget-object v4, Lru/stalker/soc/SocHome;->COND_REG:Landroid/graphics/Typeface;

    const v5, 0x3da3d70a    # 0.08f

    move v15, v2

    const/high16 v2, 0x41200000    # 10.0f

    move v14, v3

    const v3, -0x3d312b

    move/from16 v16, v1

    const-string v1, ""

    move v12, v0

    move v13, v14

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lru/stalker/soc/SocHome$Hud;->sub:Landroid/widget/TextView;

    .line 1320
    iget-object v1, v6, Lru/stalker/soc/SocHome$Hud;->sub:Landroid/widget/TextView;

    const v2, 0x800005

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 1321
    iget-object v1, v6, Lru/stalker/soc/SocHome$Hud;->sub:Landroid/widget/TextView;

    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    move v1, v12

    .line 1322
    iget-object v12, v6, Lru/stalker/soc/SocHome$Hud;->sub:Landroid/widget/TextView;

    move v2, v15

    const/high16 v15, 0x43960000    # 300.0f

    move/from16 v3, v16

    const/high16 v16, -0x40800000    # -1.0f

    const/high16 v13, 0x43eb0000    # 470.0f

    move v4, v14

    const/high16 v14, 0x42100000    # 36.0f

    move/from16 v20, v4

    move v4, v2

    move v2, v3

    move/from16 v3, v20

    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1324
    new-instance v5, Lru/stalker/soc/SocHome$CommunityCard;

    invoke-direct {v5, v0}, Lru/stalker/soc/SocHome$CommunityCard;-><init>(Landroid/content/Context;)V

    iput-object v5, v6, Lru/stalker/soc/SocHome$Hud;->community:Lru/stalker/soc/SocHome$CommunityCard;

    .line 1325
    iget-object v5, v6, Lru/stalker/soc/SocHome$Hud;->community:Lru/stalker/soc/SocHome$CommunityCard;

    new-instance v12, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda14;

    invoke-direct {v12, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda14;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v5, v12}, Lru/stalker/soc/SocHome$CommunityCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1326
    iget-object v12, v6, Lru/stalker/soc/SocHome$Hud;->community:Lru/stalker/soc/SocHome$CommunityCard;

    const/high16 v15, 0x439b0000    # 310.0f

    const/high16 v16, 0x42840000    # 66.0f

    const/high16 v13, 0x43e60000    # 460.0f

    const/high16 v14, 0x43160000    # 150.0f

    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    move v14, v3

    const v3, -0x1d0f58

    const v5, 0x3ca3d70a    # 0.02f

    move/from16 v16, v2

    const/high16 v2, 0x41280000    # 10.5f

    move v12, v1

    .line 1327
    const-string v1, ""

    move v15, v4

    move/from16 v13, v16

    move-object/from16 v4, v17

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v6, Lru/stalker/soc/SocHome$Hud;->banner:Landroid/widget/TextView;

    .line 1328
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->banner:Landroid/widget/TextView;

    const v1, 0x800005

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 1329
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->banner:Landroid/widget/TextView;

    invoke-virtual {v0, v13}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1330
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->banner:Landroid/widget/TextView;

    sget-object v1, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1331
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->banner:Landroid/widget/TextView;

    invoke-virtual {v0, v15}, Landroid/widget/TextView;->setVisibility(I)V

    move v0, v12

    .line 1332
    iget-object v12, v6, Lru/stalker/soc/SocHome$Hud;->banner:Landroid/widget/TextView;

    move v2, v15

    const/high16 v15, 0x439b0000    # 310.0f

    const/high16 v16, -0x40800000    # -1.0f

    move v1, v13

    const/high16 v13, 0x43e60000    # 460.0f

    move v3, v14

    const/high16 v14, 0x42e00000    # 112.0f

    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    move v14, v3

    const v3, -0x604c42

    const v5, 0x3eae147b    # 0.34f

    move v15, v2

    const/high16 v2, 0x41100000    # 9.0f

    move/from16 v16, v1

    .line 1334
    const-string v1, "\u0414\u0420\u0423\u0413\u0418\u0415 \u0427\u0410\u0421\u0422\u0418"

    move v12, v0

    move-object/from16 v0, p0

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    const v2, 0x800005

    .line 1335
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    move v2, v15

    const/high16 v15, 0x43960000    # 300.0f

    move/from16 v13, v16

    const/high16 v16, -0x40800000    # -1.0f

    move v3, v13

    const/high16 v13, 0x43eb0000    # 470.0f

    move v5, v14

    const/high16 v14, 0x43600000    # 224.0f

    move/from16 v20, v12

    move-object v12, v1

    move/from16 v1, v20

    move/from16 v20, v5

    move v5, v2

    move v2, v3

    move/from16 v3, v20

    .line 1336
    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1338
    new-instance v12, Lru/stalker/soc/SocHome$GameCard;

    const-string v13, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    move-object/from16 v14, p3

    move/from16 v15, p4

    invoke-direct {v12, v0, v15, v14, v13}, Lru/stalker/soc/SocHome$GameCard;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    iput-object v12, v6, Lru/stalker/soc/SocHome$Hud;->soc:Lru/stalker/soc/SocHome$GameCard;

    .line 1339
    iget-object v12, v6, Lru/stalker/soc/SocHome$Hud;->soc:Lru/stalker/soc/SocHome$GameCard;

    new-instance v14, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda15;

    move-object/from16 v15, p5

    invoke-direct {v14, v7, v15}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda15;-><init>(Lru/stalker/soc/SocHome$Actions;Ljava/lang/String;)V

    invoke-virtual {v12, v14}, Lru/stalker/soc/SocHome$GameCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1340
    iget-object v12, v6, Lru/stalker/soc/SocHome$Hud;->soc:Lru/stalker/soc/SocHome$GameCard;

    move-object v14, v13

    const/high16 v13, 0x43e60000    # 460.0f

    const/high16 v15, 0x43160000    # 150.0f

    const/high16 v16, 0x42b80000    # 92.0f

    move-object/from16 v17, v14

    const/high16 v14, 0x436e0000    # 238.0f

    move-object/from16 v10, v17

    invoke-static/range {v11 .. v16}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1341
    new-instance v12, Lru/stalker/soc/SocHome$GameCard;

    move-object/from16 v13, p6

    move/from16 v14, p7

    invoke-direct {v12, v0, v14, v13, v10}, Lru/stalker/soc/SocHome$GameCard;-><init>(Landroid/content/Context;ILjava/lang/String;Ljava/lang/String;)V

    iput-object v12, v6, Lru/stalker/soc/SocHome$Hud;->cop:Lru/stalker/soc/SocHome$GameCard;

    .line 1342
    iget-object v10, v6, Lru/stalker/soc/SocHome$Hud;->cop:Lru/stalker/soc/SocHome$GameCard;

    new-instance v12, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda16;

    move-object/from16 v13, p8

    invoke-direct {v12, v7, v13}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda16;-><init>(Lru/stalker/soc/SocHome$Actions;Ljava/lang/String;)V

    invoke-virtual {v10, v12}, Lru/stalker/soc/SocHome$GameCard;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1343
    iget-object v10, v6, Lru/stalker/soc/SocHome$Hud;->cop:Lru/stalker/soc/SocHome$GameCard;

    const/high16 v12, 0x441b0000    # 620.0f

    const/high16 v13, 0x43160000    # 150.0f

    const/high16 v14, 0x42b80000    # 92.0f

    const/high16 v15, 0x436e0000    # 238.0f

    move-object/from16 p4, v10

    move-object/from16 p3, v11

    move/from16 p5, v12

    move/from16 p7, v13

    move/from16 p8, v14

    move/from16 p6, v15

    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1346
    new-instance v10, Lru/stalker/soc/SocHome$Sep;

    invoke-direct {v10, v0}, Lru/stalker/soc/SocHome$Sep;-><init>(Landroid/content/Context;)V

    const/high16 v12, 0x44390000    # 740.0f

    const/high16 v13, 0x40c00000    # 6.0f

    const/high16 v14, 0x41f00000    # 30.0f

    const v15, 0x43ae8000    # 349.0f

    move-object/from16 p4, v10

    move/from16 p7, v12

    move/from16 p8, v13

    move/from16 p5, v14

    move/from16 p6, v15

    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    const v10, -0x604c42

    const v12, 0x3e4ccccd    # 0.2f

    const/high16 v13, 0x41200000    # 10.0f

    .line 1347
    const-string v14, ""

    move-object/from16 p3, v0

    move-object/from16 p7, v4

    move/from16 p6, v10

    move/from16 p8, v12

    move/from16 p5, v13

    move-object/from16 p4, v14

    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->version:Landroid/widget/TextView;

    .line 1348
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->version:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1349
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->version:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAllCaps(Z)V

    .line 1350
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->version:Landroid/widget/TextView;

    const/16 v10, 0x10

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 1351
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->version:Landroid/widget/TextView;

    const/high16 v10, 0x43820000    # 260.0f

    const/high16 v12, 0x41f00000    # 30.0f

    const/high16 v13, 0x41f00000    # 30.0f

    const/high16 v14, 0x43b30000    # 358.0f

    move-object/from16 p4, v0

    move/from16 p7, v10

    move-object/from16 p3, v11

    move/from16 p8, v12

    move/from16 p5, v13

    move/from16 p6, v14

    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    const v0, -0x1d0f58

    const v10, 0x3e4ccccd    # 0.2f

    const/high16 v12, 0x41200000    # 10.0f

    .line 1353
    const-string v13, ""

    move-object/from16 p3, p0

    move/from16 p6, v0

    move-object/from16 p7, v4

    move/from16 p8, v10

    move/from16 p5, v12

    move-object/from16 p4, v13

    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    move-object/from16 v4, p3

    move-object/from16 v17, p7

    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->mode:Landroid/widget/TextView;

    .line 1354
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->mode:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1355
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->mode:Landroid/widget/TextView;

    const/16 v10, 0x10

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 1356
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->mode:Landroid/widget/TextView;

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1357
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->mode:Landroid/widget/TextView;

    const/high16 v10, 0x43480000    # 200.0f

    const/high16 v12, 0x41f00000    # 30.0f

    const/high16 v13, 0x43140000    # 148.0f

    move-object/from16 p4, v0

    move/from16 p7, v10

    move-object/from16 p3, v11

    move/from16 p8, v12

    move/from16 p5, v13

    move/from16 p6, v14

    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1358
    new-instance v0, Lru/stalker/soc/SocHome$GlowButton;

    const-string v10, "\u041e\u0431\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-direct {v0, v4, v10}, Lru/stalker/soc/SocHome$GlowButton;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/high16 v10, 0x41300000    # 11.0f

    .line 1359
    invoke-virtual {v0, v2, v10}, Lru/stalker/soc/SocHome$GlowButton;->setTextSize(IF)V

    const v10, 0x3e23d70a    # 0.16f

    .line 1360
    invoke-virtual {v0, v10}, Lru/stalker/soc/SocHome$GlowButton;->setLetterSpacing(F)V

    .line 1361
    invoke-virtual {v0, v5}, Lru/stalker/soc/SocHome$GlowButton;->setVisibility(I)V

    .line 1362
    new-instance v5, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda3;

    invoke-direct {v5, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda3;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v0, v5}, Lru/stalker/soc/SocHome$GlowButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1363
    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->update:Lru/stalker/soc/SocHome$GlowButton;

    const/high16 v5, 0x43440000    # 196.0f

    const/high16 v10, 0x42000000    # 32.0f

    const/high16 v12, 0x41d00000    # 26.0f

    const v13, 0x43b28000    # 357.0f

    move-object/from16 p4, v0

    move/from16 p7, v5

    move/from16 p8, v10

    move/from16 p5, v12

    move/from16 p6, v13

    .line 1364
    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    const v0, -0x231712

    const v5, 0x3e0f5c29    # 0.14f

    const/high16 v10, 0x41300000    # 11.0f

    .line 1366
    const-string v12, "stalker-mobile.ru"

    move/from16 p6, v0

    move-object/from16 p3, v4

    move/from16 p8, v5

    move/from16 p5, v10

    move-object/from16 p4, v12

    move-object/from16 p7, v17

    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    .line 1367
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/16 v5, 0x10

    .line 1368
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setGravity(I)V

    .line 1369
    new-instance v5, Lru/stalker/soc/SocHome$GlobeDrawable;

    const v10, -0x1d0f58

    invoke-direct {v5, v4, v10}, Lru/stalker/soc/SocHome$GlobeDrawable;-><init>(Landroid/content/Context;I)V

    const/4 v10, 0x0

    .line 1370
    invoke-virtual {v0, v5, v10, v10, v10}, Landroid/widget/TextView;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 v5, 0x40e00000    # 7.0f

    .line 1371
    invoke-static {v4, v5}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setCompoundDrawablePadding(I)V

    .line 1372
    new-instance v5, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda4;

    invoke-direct {v5, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda4;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1373
    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->site:Landroid/widget/TextView;

    .line 1374
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v10, 0x41f00000    # 30.0f

    invoke-static {v4, v10}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v10

    invoke-static {v10}, Ljava/lang/Math;->round(F)I

    move-result v10

    const/16 v12, 0x31

    invoke-direct {v5, v1, v10, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v1, 0x43b30000    # 358.0f

    .line 1376
    invoke-static {v4, v1}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    iput v1, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1377
    invoke-virtual {v11, v0, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v0, -0x4b3932

    const v1, 0x3d4ccccd    # 0.05f

    const/high16 v5, 0x41000000    # 8.0f

    .line 1381
    const-string v10, ""

    move/from16 p6, v0

    move/from16 p8, v1

    move/from16 p5, v5

    move-object/from16 p4, v10

    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    .line 1382
    new-instance v1, Landroid/text/SpannableStringBuilder;

    const-string v5, "\u041f\u041e\u0414\u041f\u0418\u0428\u0418\u0422\u0415\u0421\u042c \u041e\u0411\u042f\u0417\u0410\u0422\u0415\u041b\u042c\u041d\u041e\n"

    invoke-direct {v1, v5}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    .line 1383
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    const v10, -0xd0807

    invoke-direct {v5, v10}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v10

    sub-int/2addr v10, v3

    invoke-virtual {v1, v5, v9, v10, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1384
    new-instance v5, Landroid/text/style/RelativeSizeSpan;

    const v10, 0x3f8ccccd    # 1.1f

    invoke-direct {v5, v10}, Landroid/text/style/RelativeSizeSpan;-><init>(F)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v10

    sub-int/2addr v10, v3

    invoke-virtual {v1, v5, v9, v10, v9}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    .line 1385
    const-string v3, "\u043f\u0440\u0438 \u0431\u043b\u043e\u043a\u0438\u0440\u043e\u0432\u043a\u0435 \u0442\u0430\u043c \u0431\u0443\u0434\u0443\u0442 \u0441\u0441\u044b\u043b\u043a\u0438 \u0438 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f"

    invoke-virtual {v1, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 1386
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v10, 0x11

    .line 1387
    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x0

    const v3, 0x3f866666    # 1.05f

    .line 1388
    invoke-virtual {v0, v1, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1389
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setMaxLines(I)V

    const/high16 v1, 0x435c0000    # 220.0f

    const/high16 v2, -0x40800000    # -1.0f

    const v3, 0x440a8000    # 554.0f

    const/high16 v5, 0x43a60000    # 332.0f

    move-object/from16 p4, v0

    move/from16 p7, v1

    move/from16 p8, v2

    move/from16 p5, v3

    move/from16 p6, v5

    move-object/from16 p3, v11

    .line 1390
    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    const v0, 0x7f010fdd

    .line 1391
    invoke-virtual {v4, v0}, Landroid/content/Context;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const-string v1, "\u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c"

    invoke-static {v4, v1, v0}, Lru/stalker/soc/SocHome;->socialButton(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Lru/stalker/soc/SocHome$GlowButton;

    move-result-object v0

    .line 1392
    new-instance v1, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda5;

    invoke-direct {v1, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda5;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v0, v1}, Lru/stalker/soc/SocHome$GlowButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1393
    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->tg:Landroid/widget/TextView;

    .line 1394
    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->news:Landroid/widget/TextView;

    const/high16 v1, 0x42d80000    # 108.0f

    const/high16 v2, 0x42000000    # 32.0f

    const v5, 0x43b28000    # 357.0f

    move-object/from16 p4, v0

    move/from16 p7, v1

    move/from16 p8, v2

    move/from16 p6, v5

    .line 1395
    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1396
    new-instance v0, Lru/stalker/soc/SocHome$VkIcon;

    invoke-direct {v0}, Lru/stalker/soc/SocHome$VkIcon;-><init>()V

    const-string v1, "\u0412\u041a\u043e\u043d\u0442\u0430\u043a\u0442\u0435"

    invoke-static {v4, v1, v0}, Lru/stalker/soc/SocHome;->socialButton(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Lru/stalker/soc/SocHome$GlowButton;

    move-result-object v0

    .line 1397
    new-instance v1, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda6;

    invoke-direct {v1, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda6;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v0, v1}, Lru/stalker/soc/SocHome$GlowButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v1, 0x42d80000    # 108.0f

    const v3, 0x44268000    # 666.0f

    move-object/from16 p4, v0

    move/from16 p7, v1

    move/from16 p5, v3

    .line 1398
    invoke-static/range {p3 .. p8}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1400
    new-instance v0, Lru/stalker/soc/SocHome$GoogleChip;

    invoke-direct {v0, v4}, Lru/stalker/soc/SocHome$GoogleChip;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    .line 1401
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    iget-object v0, v0, Lru/stalker/soc/SocHome$GoogleChip;->view:Lru/stalker/soc/SocHome$GlowButton;

    new-instance v1, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda7;

    invoke-direct {v1, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda7;-><init>(Lru/stalker/soc/SocHome$Actions;)V

    invoke-virtual {v0, v1}, Lru/stalker/soc/SocHome$GlowButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1402
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->google:Lru/stalker/soc/SocHome$GoogleChip;

    iget-object v0, v0, Lru/stalker/soc/SocHome$GoogleChip;->view:Lru/stalker/soc/SocHome$GlowButton;

    const/high16 v1, 0x42980000    # 76.0f

    const/high16 v3, 0x43ed0000    # 474.0f

    move-object/from16 p3, v0

    move/from16 p6, v1

    move/from16 p7, v2

    move/from16 p4, v3

    move/from16 p5, v5

    move-object/from16 p2, v11

    invoke-static/range {p2 .. p7}, Lru/stalker/soc/SocHome;->put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V

    .line 1405
    iget-object v0, v6, Lru/stalker/soc/SocHome$Hud;->version:Landroid/widget/TextView;

    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->beta:Landroid/widget/TextView;

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/high16 v2, 0x3f800000    # 1.0f

    .line 1406
    const-string v3, ""

    move/from16 p5, v0

    move/from16 p7, v1

    move/from16 p4, v2

    move-object/from16 p3, v3

    move-object/from16 p2, v4

    move-object/from16 p6, v17

    invoke-static/range {p2 .. p7}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    move-object/from16 v4, p6

    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->clock:Landroid/widget/TextView;

    const/4 v0, 0x0

    .line 1407
    const-string v3, ""

    move-object/from16 p2, p0

    move/from16 p5, v0

    move-object/from16 p3, v3

    invoke-static/range {p2 .. p7}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->tag:Landroid/widget/TextView;

    const/4 v0, 0x0

    .line 1408
    const-string v3, ""

    move/from16 p5, v0

    move-object/from16 p3, v3

    invoke-static/range {p2 .. p7}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v0

    move-object/from16 v4, p2

    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->tagline:Landroid/widget/TextView;

    .line 1409
    new-instance v0, Lru/stalker/soc/SocHome$Summary;

    invoke-direct {v0, v4}, Lru/stalker/soc/SocHome$Summary;-><init>(Landroid/content/Context;)V

    iput-object v0, v6, Lru/stalker/soc/SocHome$Hud;->summary:Lru/stalker/soc/SocHome$Summary;

    return-object v8

    nop

    :array_0
    .array-data 4
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method static dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 18

    move-object/from16 v0, p0

    .line 1034
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-nez v1, :cond_b

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v1

    if-eqz v1, :cond_0

    goto/16 :goto_7

    .line 1035
    :cond_0
    new-instance v6, Landroid/app/Dialog;

    invoke-direct {v6, v0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 1036
    invoke-virtual {v6, v7}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1038
    invoke-virtual {v0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    .line 1039
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 1040
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v3

    goto :goto_0

    :cond_1
    iget v3, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 1041
    :goto_0
    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    if-lez v4, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    goto :goto_1

    :cond_2
    iget v1, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    :goto_1
    const/high16 v2, 0x41c00000    # 24.0f

    .line 1042
    invoke-static {v0, v2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    sub-int/2addr v3, v2

    const/high16 v2, 0x43fa0000    # 500.0f

    invoke-static {v0, v2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v7, v2}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/high16 v2, 0x41800000    # 16.0f

    .line 1043
    invoke-static {v0, v2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    sub-int/2addr v1, v3

    const/high16 v3, 0x43d70000    # 430.0f

    invoke-static {v0, v3}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v9

    int-to-float v1, v8

    const v3, 0x43d98000    # 435.0f

    .line 1045
    invoke-static {v0, v3}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v3

    cmpg-float v1, v1, v3

    const v10, 0x3f933333    # 1.15f

    if-ltz v1, :cond_4

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->fontScale:F

    cmpl-float v1, v1, v10

    if-lez v1, :cond_3

    goto :goto_2

    :cond_3
    const/4 v12, 0x0

    goto :goto_3

    :cond_4
    :goto_2
    move v12, v7

    .line 1046
    :goto_3
    invoke-static {v0}, Lru/stalker/soc/SocHome;->neonBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v13

    .line 1047
    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/4 v14, -0x2

    const/4 v15, -0x1

    if-eqz v12, :cond_5

    .line 1050
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1051
    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 1052
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v15, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v13, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1053
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1054
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1055
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v15, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object v1, v3

    goto :goto_4

    :cond_5
    move-object v1, v13

    :goto_4
    const/high16 v3, 0x41b00000    # 22.0f

    .line 1057
    invoke-static {v0, v3}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    const/high16 v4, 0x41900000    # 18.0f

    .line 1058
    invoke-static {v0, v4}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v4

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v4

    invoke-static {v0, v2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v2

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {v1, v3, v4, v3, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1059
    sget-object v4, Lru/stalker/soc/SocHome;->COND:Landroid/graphics/Typeface;

    const v5, 0x3e23d70a    # 0.16f

    const/high16 v2, 0x41900000    # 18.0f

    const v3, -0xd0806

    move-object/from16 v16, v6

    move-object v6, v1

    move-object/from16 v1, p1

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    .line 1060
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 v2, 0x41100000    # 9.0f

    .line 1061
    invoke-static {v0, v2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v2

    const v3, -0x22825ce8

    const/4 v7, 0x0

    invoke-virtual {v1, v2, v7, v7, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 1062
    invoke-virtual {v6, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1063
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x41000000    # 8.0f

    invoke-static {v0, v2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    invoke-direct {v1, v15, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 1064
    invoke-static {v0, v3}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1065
    new-instance v3, Lru/stalker/soc/SocHome$Sep;

    invoke-direct {v3, v0}, Lru/stalker/soc/SocHome$Sep;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1066
    sget-object v4, Lru/stalker/soc/SocHome;->COND_REG:Landroid/graphics/Typeface;

    const v5, 0x3c23d70a    # 0.01f

    const-string v1, ""

    move v3, v2

    const/high16 v2, 0x41480000    # 12.5f

    move/from16 v17, v3

    const v3, -0x291f1b

    move/from16 v11, v17

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    move-object/from16 v2, p2

    .line 1067
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1068
    invoke-virtual {v1, v7, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1069
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1070
    invoke-static {v0, v11}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    if-eqz v12, :cond_6

    .line 1071
    invoke-virtual {v6, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5

    .line 1073
    :cond_6
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1074
    invoke-virtual {v3, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    const/4 v1, 0x0

    .line 1075
    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->height:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 1076
    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    .line 1077
    invoke-virtual {v6, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1080
    :goto_5
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1081
    invoke-virtual {v2, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 1082
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    if-eqz p7, :cond_7

    const/4 v5, 0x0

    move-object v3, v6

    const/4 v6, 0x0

    move-object/from16 v4, p7

    move-object v1, v3

    move v7, v12

    move-object/from16 v3, v16

    .line 1083
    invoke-static/range {v2 .. v7}, Lru/stalker/soc/SocHome;->addDialogAction(Landroid/widget/LinearLayout;Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/Runnable;ZZ)V

    goto :goto_6

    :cond_7
    move-object v1, v6

    move v7, v12

    move-object/from16 v3, v16

    :goto_6
    if-eqz p5, :cond_8

    const/4 v6, 0x0

    move-object/from16 v4, p5

    move-object/from16 v5, p6

    .line 1084
    invoke-static/range {v2 .. v7}, Lru/stalker/soc/SocHome;->addDialogAction(Landroid/widget/LinearLayout;Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/Runnable;ZZ)V

    :cond_8
    if-eqz p3, :cond_9

    const/4 v6, 0x1

    move-object/from16 v4, p3

    move-object/from16 v5, p4

    .line 1085
    invoke-static/range {v2 .. v7}, Lru/stalker/soc/SocHome;->addDialogAction(Landroid/widget/LinearLayout;Landroid/app/Dialog;Ljava/lang/String;Ljava/lang/Runnable;ZZ)V

    .line 1086
    :cond_9
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v15, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41400000    # 12.0f

    .line 1087
    invoke-static {v0, v5}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1088
    invoke-virtual {v1, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1089
    invoke-virtual {v3, v13}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1090
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 1092
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const v1, 0x3f333333    # 0.7f

    .line 1093
    invoke-virtual {v0, v1}, Landroid/view/Window;->setDimAmount(F)V

    .line 1095
    :cond_a
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    if-eqz v0, :cond_b

    .line 1096
    invoke-virtual {v0, v8, v9}, Landroid/view/Window;->setLayout(II)V

    :cond_b
    :goto_7
    return-void
.end method

.method static dp(Landroid/content/Context;F)F
    .locals 1

    .line 45
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method static glass(Landroid/graphics/Canvas;Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V
    .locals 17

    move-object/from16 v0, p1

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v7, p4

    .line 113
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 114
    new-instance v8, Landroid/graphics/LinearGradient;

    iget v10, v0, Landroid/graphics/RectF;->top:F

    iget v12, v0, Landroid/graphics/RectF;->bottom:F

    const v14, -0x27f9f4f0

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v9, 0x0

    const/4 v11, 0x0

    const v13, -0x3bf4e8de

    invoke-direct/range {v8 .. v15}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v7, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    move-object/from16 v3, p0

    .line 115
    invoke-virtual {v3, v0, v7}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/4 v4, 0x0

    .line 116
    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v4, 0x14ffffff

    .line 117
    invoke-virtual {v7, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 118
    iget v4, v0, Landroid/graphics/RectF;->left:F

    iget v5, v0, Landroid/graphics/RectF;->top:F

    iget v6, v0, Landroid/graphics/RectF;->right:F

    iget v8, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v8, v1

    move/from16 v16, v8

    move-object v8, v7

    move/from16 v7, v16

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v7, v8

    .line 119
    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 120
    invoke-virtual {v7, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v3, 0x5540a8df

    const v4, -0x33903409    # -6.2861276E7f

    .line 121
    invoke-static {v3, v4, v2}, Lru/stalker/soc/SocHome;->mix(IIF)I

    move-result v3

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 122
    iget v3, v0, Landroid/graphics/RectF;->left:F

    const/high16 v9, 0x40000000    # 2.0f

    div-float v4, v1, v9

    add-float/2addr v3, v4

    iget v5, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v4

    iget v6, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v6, v4

    iget v8, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v8, v4

    move v4, v8

    move-object v8, v7

    move v7, v4

    move v4, v3

    move-object/from16 v3, p0

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object v7, v8

    mul-float v3, v1, v9

    .line 123
    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v3, -0x33b04712    # -5.4453176E7f

    const v4, -0x401801

    .line 124
    invoke-static {v3, v4, v2}, Lru/stalker/soc/SocHome;->mix(IIF)I

    move-result v2

    invoke-virtual {v7, v2}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v2, 0x41100000    # 9.0f

    mul-float v8, v1, v2

    .line 126
    iget v2, v0, Landroid/graphics/RectF;->left:F

    add-float v3, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->top:F

    add-float v4, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->left:F

    add-float v5, v2, v8

    iget v2, v0, Landroid/graphics/RectF;->top:F

    add-float v6, v2, v1

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 127
    iget v2, v0, Landroid/graphics/RectF;->left:F

    add-float v3, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->top:F

    add-float v4, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->left:F

    add-float v5, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->top:F

    add-float v6, v2, v8

    move-object/from16 v2, p0

    move-object/from16 v7, p4

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 128
    iget v2, v0, Landroid/graphics/RectF;->right:F

    sub-float v3, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->top:F

    add-float v4, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->right:F

    sub-float v5, v2, v8

    iget v2, v0, Landroid/graphics/RectF;->top:F

    add-float v6, v2, v1

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 129
    iget v2, v0, Landroid/graphics/RectF;->right:F

    sub-float v3, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->top:F

    add-float v4, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->right:F

    sub-float v5, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->top:F

    add-float v6, v2, v8

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 130
    iget v2, v0, Landroid/graphics/RectF;->left:F

    add-float v3, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->left:F

    add-float v5, v2, v8

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v6, v2, v1

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 131
    iget v2, v0, Landroid/graphics/RectF;->left:F

    add-float v3, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->left:F

    add-float v5, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v6, v2, v8

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 132
    iget v2, v0, Landroid/graphics/RectF;->right:F

    sub-float v3, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v4, v2, v1

    iget v2, v0, Landroid/graphics/RectF;->right:F

    sub-float v5, v2, v8

    iget v2, v0, Landroid/graphics/RectF;->bottom:F

    sub-float v6, v2, v1

    move-object/from16 v2, p0

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 133
    iget v2, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v2, v1

    iget v3, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v3, v1

    iget v4, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v1

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, v8

    move-object/from16 v5, p4

    move v1, v2

    move v2, v3

    move v3, v4

    move v4, v0

    move-object/from16 v0, p0

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move-object v7, v5

    .line 134
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method static label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;
    .locals 1

    .line 188
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 189
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    .line 190
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 191
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 192
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 193
    invoke-virtual {v0, p5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 p1, 0x0

    .line 194
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    const/high16 p1, 0x40400000    # 3.0f

    .line 195
    invoke-static {p0, p1}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-static {p0, p2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p0

    const/high16 p2, -0x1a000000

    const/4 p3, 0x0

    invoke-virtual {v0, p1, p3, p0, p2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-object v0
.end method

.method static synthetic lambda$addDialogAction$1(Landroid/app/Dialog;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1109
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    if-eqz p1, :cond_0

    .line 1110
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$build$10(Lru/stalker/soc/SocHome$Actions;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1339
    invoke-interface {p0, p1}, Lru/stalker/soc/SocHome$Actions;->game(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$build$11(Lru/stalker/soc/SocHome$Actions;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1342
    invoke-interface {p0, p1}, Lru/stalker/soc/SocHome$Actions;->game(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$build$12(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1362
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->update()V

    return-void
.end method

.method static synthetic lambda$build$13(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1372
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->site()V

    return-void
.end method

.method static synthetic lambda$build$14(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1392
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->news()V

    return-void
.end method

.method static synthetic lambda$build$15(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1397
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->vk()V

    return-void
.end method

.method static synthetic lambda$build$16(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1401
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->google()V

    return-void
.end method

.method static synthetic lambda$build$2(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1248
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->play()V

    return-void
.end method

.method static synthetic lambda$build$3(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1254
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->perm()V

    return-void
.end method

.method static synthetic lambda$build$4(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1263
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->mp()V

    return-void
.end method

.method static synthetic lambda$build$5(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1267
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->mp()V

    return-void
.end method

.method static synthetic lambda$build$6(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1273
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->shop()V

    return-void
.end method

.method static synthetic lambda$build$7(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1279
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->donate()V

    return-void
.end method

.method static synthetic lambda$build$8(Lru/stalker/soc/SocHome$Actions;ILandroid/view/View;)V
    .locals 0

    .line 1293
    invoke-interface {p0, p1}, Lru/stalker/soc/SocHome$Actions;->menu(I)V

    return-void
.end method

.method static synthetic lambda$build$9(Lru/stalker/soc/SocHome$Actions;Landroid/view/View;)V
    .locals 0

    .line 1325
    invoke-interface {p0}, Lru/stalker/soc/SocHome$Actions;->social()V

    return-void
.end method

.method static synthetic lambda$menu$0(Landroid/app/Dialog;ZLjava/util/function/IntConsumer;ILandroid/view/View;)V
    .locals 0

    .line 1018
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    if-nez p1, :cond_0

    invoke-interface {p2, p3}, Ljava/util/function/IntConsumer;->accept(I)V

    :cond_0
    return-void
.end method

.method static menu(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;[Ljava/lang/String;Ljava/util/function/IntConsumer;)V
    .locals 15

    move-object/from16 v0, p2

    move-object/from16 v1, p3

    .line 988
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_8

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_4

    .line 989
    :cond_0
    new-instance v2, Landroid/app/Dialog;

    invoke-direct {v2, p0}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x1

    .line 990
    invoke-virtual {v2, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 992
    invoke-static {p0}, Lru/stalker/soc/SocHome;->neonBox(Landroid/content/Context;)Landroid/widget/LinearLayout;

    move-result-object v4

    .line 993
    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41a00000    # 20.0f

    .line 994
    invoke-static {p0, v5}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v5

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v5

    const/high16 v6, 0x41800000    # 16.0f

    .line 995
    invoke-static {p0, v6}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    const/high16 v7, 0x41200000    # 10.0f

    invoke-static {p0, v7}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-virtual {v4, v5, v6, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 996
    sget-object v12, Lru/stalker/soc/SocHome;->COND:Landroid/graphics/Typeface;

    const v13, 0x3e23d70a    # 0.16f

    const/high16 v10, 0x41800000    # 16.0f

    const v11, -0xd0806

    move-object v8, p0

    move-object/from16 v9, p1

    invoke-static/range {v8 .. v13}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    .line 997
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setAllCaps(Z)V

    const/high16 v7, 0x41100000    # 9.0f

    .line 998
    invoke-static {p0, v7}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v7

    const v8, -0x22825ce8

    const/4 v12, 0x0

    invoke-virtual {v5, v7, v12, v12, v8}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 999
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1000
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41000000    # 8.0f

    invoke-static {p0, v7}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/4 v13, -0x1

    invoke-direct {v5, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v14, 0x40c00000    # 6.0f

    .line 1001
    invoke-static {p0, v14}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1002
    new-instance v7, Lru/stalker/soc/SocHome$Sep;

    invoke-direct {v7, p0}, Lru/stalker/soc/SocHome$Sep;-><init>(Landroid/content/Context;)V

    invoke-virtual {v4, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v5, -0x2

    if-eqz v0, :cond_1

    .line 1004
    sget-object v10, Lru/stalker/soc/SocHome;->COND_REG:Landroid/graphics/Typeface;

    const v11, 0x3c23d70a    # 0.01f

    const-string v7, ""

    const/high16 v8, 0x41380000    # 11.5f

    const v9, -0x362b26

    move-object v6, p0

    invoke-static/range {v6 .. v11}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v7

    .line 1005
    invoke-virtual {v7, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v0, 0x3f8f5c29    # 1.12f

    .line 1006
    invoke-virtual {v7, v12, v0}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1007
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1008
    invoke-static {p0, v14}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1009
    invoke-static {p0, v14}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    iput v8, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1010
    invoke-virtual {v4, v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_1
    const/4 v0, 0x0

    move v7, v0

    .line 1012
    :goto_0
    array-length v8, v1

    if-ge v7, v8, :cond_6

    .line 1014
    array-length v8, v1

    sub-int/2addr v8, v3

    if-ne v7, v8, :cond_2

    move v8, v3

    goto :goto_1

    :cond_2
    move v8, v0

    .line 1015
    :goto_1
    new-instance v9, Lru/stalker/soc/SocHome$GlowLink;

    aget-object v10, v1, v7

    invoke-direct {v9, p0, v10}, Lru/stalker/soc/SocHome$GlowLink;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    if-eqz v8, :cond_3

    const/high16 v10, 0x41400000    # 12.0f

    goto :goto_2

    :cond_3
    const/high16 v10, 0x41580000    # 13.5f

    :goto_2
    const/4 v11, 0x2

    .line 1016
    invoke-virtual {v9, v11, v10}, Landroid/widget/TextView;->setTextSize(IF)V

    if-nez v8, :cond_4

    const v10, -0x1d1512

    .line 1017
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1018
    :cond_4
    new-instance v10, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda0;

    move-object/from16 v11, p4

    invoke-direct {v10, v2, v8, v11, v7}, Lru/stalker/soc/SocHome$$ExternalSyntheticLambda0;-><init>(Landroid/app/Dialog;ZLjava/util/function/IntConsumer;I)V

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1019
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v8, :cond_5

    const/high16 v8, 0x42080000    # 34.0f

    goto :goto_3

    :cond_5
    const/high16 v8, 0x42200000    # 40.0f

    :goto_3
    invoke-static {p0, v8}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-direct {v10, v13, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 1021
    :cond_6
    invoke-virtual {v2, v4}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1022
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_7

    .line 1024
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v3, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v1, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x43be0000    # 380.0f

    .line 1025
    invoke-static {p0, v0}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v1, p0, v5}, Landroid/view/Window;->setLayout(II)V

    const p0, 0x3f333333    # 0.7f

    .line 1026
    invoke-virtual {v1, p0}, Landroid/view/Window;->setDimAmount(F)V

    .line 1028
    :cond_7
    invoke-virtual {v2}, Landroid/app/Dialog;->show()V

    :cond_8
    :goto_4
    return-void
.end method

.method static mix(IIF)I
    .locals 7

    const/high16 v0, 0x3f800000    # 1.0f

    .line 138
    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    ushr-int/lit8 v0, p0, 0x18

    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    and-int/lit16 p0, p0, 0xff

    ushr-int/lit8 v3, p1, 0x18

    shr-int/lit8 v4, p1, 0x10

    and-int/lit16 v4, v4, 0xff

    shr-int/lit8 v5, p1, 0x8

    and-int/lit16 v5, v5, 0xff

    and-int/lit16 p1, p1, 0xff

    int-to-float v6, v0

    sub-int/2addr v3, v0

    int-to-float v0, v3

    mul-float/2addr v0, p2

    add-float/2addr v6, v0

    .line 141
    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v0

    shl-int/lit8 v0, v0, 0x18

    int-to-float v3, v1

    sub-int/2addr v4, v1

    int-to-float v1, v4

    mul-float/2addr v1, p2

    add-float/2addr v3, v1

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    int-to-float v1, v2

    sub-int/2addr v5, v2

    int-to-float v2, v5

    mul-float/2addr v2, p2

    add-float/2addr v1, v2

    .line 142
    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    int-to-float v1, p0

    sub-int/2addr p1, p0

    int-to-float p0, p1

    mul-float/2addr p0, p2

    add-float/2addr v1, p0

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p0

    or-int/2addr p0, v0

    return p0
.end method

.method static neonBox(Landroid/content/Context;)Landroid/widget/LinearLayout;
    .locals 1

    .line 961
    new-instance v0, Lru/stalker/soc/SocHome$1;

    invoke-direct {v0, p0}, Lru/stalker/soc/SocHome$1;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method static put(Landroid/widget/FrameLayout;Landroid/view/View;FFFF)V
    .locals 5

    .line 201
    invoke-virtual {p0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 202
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v2, 0x0

    cmpg-float v3, p4, v2

    const/4 v4, -0x2

    if-gez v3, :cond_0

    move p4, v4

    goto :goto_0

    .line 203
    :cond_0
    invoke-static {v0, p4}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p4

    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    :goto_0
    cmpg-float v2, p5, v2

    if-gez v2, :cond_1

    goto :goto_1

    .line 204
    :cond_1
    invoke-static {v0, p5}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p5

    invoke-static {p5}, Ljava/lang/Math;->round(F)I

    move-result v4

    :goto_1
    const p5, 0x800033

    invoke-direct {v1, p4, v4, p5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 205
    invoke-static {v0, p2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 206
    invoke-static {v0, p3}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p2

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    iput p2, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 207
    invoke-virtual {p0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static resBtn()I
    .locals 1

    const v0, 0x7f010fcf

    return v0
.end method

.method static resLogo()I
    .locals 1

    const v0, 0x7f010fd5

    return v0
.end method

.method static resSel()I
    .locals 1

    const v0, 0x7f010fd6

    return v0
.end method

.method static sel(Landroid/content/Context;)Landroid/graphics/Bitmap;
    .locals 1

    .line 531
    sget-object v0, Lru/stalker/soc/SocHome;->selBmp:Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    invoke-static {}, Lru/stalker/soc/SocHome;->resSel()I

    move-result v0

    invoke-static {p0, v0}, Lru/stalker/soc/SocHome;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p0

    sput-object p0, Lru/stalker/soc/SocHome;->selBmp:Landroid/graphics/Bitmap;

    :cond_0
    sget-object p0, Lru/stalker/soc/SocHome;->selBmp:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static slice3(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V
    .locals 9

    .line 618
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v2, v0

    const v3, 0x3db851ec    # 0.09f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/high16 v3, 0x40000000    # 2.0f

    div-float v3, p2, v3

    int-to-float v4, v2

    mul-float/2addr v4, p3

    int-to-float v5, v1

    div-float/2addr v4, v5

    .line 619
    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 620
    sget-object v4, Lru/stalker/soc/SocHome;->SRC:Landroid/graphics/Rect;

    const/4 v5, 0x0

    invoke-virtual {v4, v5, v5, v2, v1}, Landroid/graphics/Rect;->set(IIII)V

    sget-object v6, Lru/stalker/soc/SocHome;->DST:Landroid/graphics/RectF;

    const/4 v7, 0x0

    invoke-virtual {v6, v7, v7, v3, p3}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0, p1, v4, v6, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    sub-int v8, v0, v2

    .line 621
    invoke-virtual {v4, v2, v5, v8, v1}, Landroid/graphics/Rect;->set(IIII)V

    sub-float v2, p2, v3

    invoke-virtual {v6, v3, v7, v2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0, p1, v4, v6, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 622
    invoke-virtual {v4, v8, v5, v0, v1}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {v6, v2, v7, p2, p3}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0, p1, v4, v6, p4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method static socialButton(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Lru/stalker/soc/SocHome$GlowButton;
    .locals 3

    .line 147
    new-instance v0, Lru/stalker/soc/SocHome$GlowButton;

    invoke-direct {v0, p0, p1}, Lru/stalker/soc/SocHome$GlowButton;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const/4 p1, 0x2

    const/high16 v1, 0x41200000    # 10.0f

    .line 148
    invoke-virtual {v0, p1, v1}, Lru/stalker/soc/SocHome$GlowButton;->setTextSize(IF)V

    const p1, 0x3d75c28f    # 0.06f

    .line 149
    invoke-virtual {v0, p1}, Lru/stalker/soc/SocHome$GlowButton;->setLetterSpacing(F)V

    const p1, -0x190e0a

    .line 150
    invoke-virtual {v0, p1}, Lru/stalker/soc/SocHome$GlowButton;->setTextColor(I)V

    if-eqz p2, :cond_0

    const/high16 p1, 0x41700000    # 15.0f

    .line 152
    invoke-static {p0, p1}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v2, 0x0

    .line 153
    invoke-virtual {p2, v2, v2, p1, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    const/4 p1, 0x0

    .line 154
    invoke-virtual {v0, p2, p1, p1, p1}, Lru/stalker/soc/SocHome$GlowButton;->setCompoundDrawables(Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    const/high16 p1, 0x40c00000    # 6.0f

    .line 155
    invoke-static {p0, p1}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-virtual {v0, p1}, Lru/stalker/soc/SocHome$GlowButton;->setCompoundDrawablePadding(I)V

    .line 156
    invoke-static {p0, v1}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/high16 p2, 0x41000000    # 8.0f

    invoke-static {p0, p2}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    invoke-virtual {v0, p1, v2, p0, v2}, Lru/stalker/soc/SocHome$GlowButton;->setPadding(IIII)V

    :cond_0
    return-object v0
.end method
