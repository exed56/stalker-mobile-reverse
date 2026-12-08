.class final Lru/stalker/soc/BetaCredits;
.super Landroid/widget/FrameLayout;
.source "BetaCredits.java"


# static fields
.field private static final ACCENT:I = -0x861fd0

.field private static final ASH:I = -0x576078

.field private static final COND:Landroid/graphics/Typeface;

.field private static final CREAM:I = -0x131c38

.field private static final HOLD_MS:J = 0x1b58L

.field static final SITE:Ljava/lang/String; = "stalker-mobile.ru"


# instance fields
.field private gone:Z


# direct methods
.method public static synthetic $r8$lambda$QnIh2nCuz2_OV_MOEjm2g9rIO24(Lru/stalker/soc/BetaCredits;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/BetaCredits;->dismiss()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 22
    const-string v0, "sans-serif-condensed"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/BetaCredits;->COND:Landroid/graphics/Typeface;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Z)V
    .locals 32

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 28
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v2, -0x4cfafafc

    .line 30
    invoke-virtual {v0, v2}, Lru/stalker/soc/BetaCredits;->setBackgroundColor(I)V

    const/4 v7, 0x1

    .line 31
    invoke-virtual {v0, v7}, Lru/stalker/soc/BetaCredits;->setClickable(Z)V

    .line 32
    new-instance v2, Lru/stalker/soc/BetaCredits$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lru/stalker/soc/BetaCredits$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/BetaCredits;)V

    invoke-virtual {v0, v2}, Lru/stalker/soc/BetaCredits;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 34
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 35
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 36
    invoke-virtual {v8, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 37
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v3, 0x11

    const/4 v9, -0x2

    invoke-direct {v2, v9, v9, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v8, v2}, Lru/stalker/soc/BetaCredits;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p3, :cond_0

    .line 39
    const-string v2, "\u041c\u044b \u0432\u0438\u0434\u0438\u043c \u0432\u0441\u0435 \u0432\u044b\u043b\u0435\u0442\u044b \u0438 \u0441\u0431\u043e\u0438 \u0438 \u0431\u044b\u0441\u0442\u0440\u043e \u0438\u0445 \u0438\u0441\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u043c"

    goto :goto_0

    .line 40
    :cond_0
    const-string v2, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u043e\u0442\u0447\u0451\u0442\u044b \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u0430 \u2014 \u0442\u043e\u0433\u0434\u0430 \u043c\u044b \u0443\u0432\u0438\u0434\u0438\u043c \u0432\u0430\u0448 \u0441\u0431\u043e\u0439 \u0438 \u0438\u0441\u043f\u0440\u0430\u0432\u0438\u043c \u0435\u0433\u043e"

    .line 39
    :goto_0
    const-string v3, "credits.crash"

    invoke-static {v1, v3, v2}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/high16 v2, 0x41700000    # 15.0f

    .line 42
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    const v3, -0x861fd0

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const v4, 0x3ed70a3d    # 0.42f

    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    sget-object v22, Lru/stalker/soc/BetaCredits;->COND:Landroid/graphics/Typeface;

    const/16 v24, 0x0

    invoke-static/range {v24 .. v24}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const-string v12, "credits.brand"

    const-string v13, "STALKER MOBILE"

    move-object/from16 v17, v22

    filled-new-array/range {v12 .. v18}, [Ljava/lang/Object;

    move-result-object v25

    const/high16 v4, 0x42080000    # 34.0f

    .line 43
    invoke-static {v4}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v19

    const v4, -0x131c38

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const v5, 0x3e0f5c29    # 0.14f

    invoke-static {v5}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v21

    const/4 v5, 0x6

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const-string v17, "credits.title"

    const-string v18, "\u0411\u0415\u0422\u0410-\u0422\u0415\u0421\u0422"

    filled-new-array/range {v17 .. v23}, [Ljava/lang/Object;

    move-result-object v26

    .line 44
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    const v6, -0x576078

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v19, 0x0

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v16

    const/16 v10, 0x12

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v18

    const-string v12, "credits.version"

    const-string v13, "\u0412\u0435\u0440\u0441\u0438\u044f {version} \u2014 \u0440\u0430\u043d\u043d\u044f\u044f \u0441\u0431\u043e\u0440\u043a\u0430: \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u044b \u043e\u0448\u0438\u0431\u043a\u0438 \u0438 \u0432\u044b\u043b\u0435\u0442\u044b"

    const/16 v17, 0x0

    filled-new-array/range {v12 .. v18}, [Ljava/lang/Object;

    move-result-object v27

    .line 45
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    const/4 v15, 0x0

    const/16 v4, 0xe

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/4 v10, 0x0

    filled-new-array/range {v10 .. v16}, [Ljava/lang/Object;

    move-result-object v28

    .line 46
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v12

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-static/range {v19 .. v19}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const-string v10, "credits.news"

    const-string v11, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0432\u044b\u0445\u043e\u0434\u044f\u0442 \u043f\u043e\u0441\u0442\u043e\u044f\u043d\u043d\u043e \u2014 \u0432\u0441\u0435 \u043d\u043e\u0432\u043e\u0441\u0442\u0438 \u0438 \u0432\u0435\u0440\u0441\u0438\u0438 \u0432 \u0422\u0435\u043b\u0435\u0433\u0440\u0430\u043c-\u043a\u0430\u043d\u0430\u043b\u0435 @stalker_mobile_official"

    filled-new-array/range {v10 .. v16}, [Ljava/lang/Object;

    move-result-object v29

    const/high16 v2, 0x41c00000    # 24.0f

    .line 47
    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v19

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v20

    const v2, 0x3d75c28f    # 0.06f

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v21

    const/4 v10, 0x4

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v23

    const-string v17, "credits.site"

    const-string v18, "stalker-mobile.ru"

    filled-new-array/range {v17 .. v23}, [Ljava/lang/Object;

    move-result-object v30

    filled-new-array/range {v25 .. v30}, [[Ljava/lang/Object;

    move-result-object v11

    move v2, v7

    move/from16 v12, v24

    :goto_1
    if-ge v12, v5, :cond_4

    .line 50
    aget-object v3, v11, v12

    .line 51
    aget-object v4, v3, v24

    if-nez v4, :cond_1

    aget-object v4, v3, v7

    check-cast v4, Ljava/lang/String;

    goto :goto_2

    :cond_1
    check-cast v4, Ljava/lang/String;

    aget-object v6, v3, v7

    check-cast v6, Ljava/lang/String;

    invoke-static {v1, v4, v6}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 52
    :goto_2
    invoke-static {v4}, Lru/stalker/soc/RemoteConfig;->hidden(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    move-object/from16 v13, p2

    move v15, v5

    goto :goto_4

    .line 53
    :cond_2
    const-string v6, "{version}"

    move-object/from16 v13, p2

    invoke-virtual {v4, v6, v13}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 54
    new-instance v14, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v14, v9, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    if-eqz v2, :cond_3

    move/from16 v2, v24

    goto :goto_3

    .line 55
    :cond_3
    aget-object v2, v3, v5

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v2}, Lru/stalker/soc/BetaCredits;->dp(F)I

    move-result v2

    :goto_3
    iput v2, v14, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/4 v2, 0x2

    .line 57
    aget-object v2, v3, v2

    check-cast v2, Ljava/lang/Float;

    invoke-virtual {v2}, Ljava/lang/Float;->floatValue()F

    move-result v2

    const/4 v6, 0x3

    aget-object v6, v3, v6

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    aget-object v15, v3, v10

    check-cast v15, Ljava/lang/Float;

    invoke-virtual {v15}, Ljava/lang/Float;->floatValue()F

    move-result v15

    const/16 v16, 0x5

    aget-object v3, v3, v16

    check-cast v3, Landroid/graphics/Typeface;

    move-object/from16 v31, v3

    move v3, v2

    move-object v2, v4

    move v4, v6

    move-object/from16 v6, v31

    move/from16 v31, v15

    move v15, v5

    move/from16 v5, v31

    invoke-direct/range {v0 .. v6}, Lru/stalker/soc/BetaCredits;->line(Landroid/content/Context;Ljava/lang/String;FIFLandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v8, v2, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move/from16 v2, v24

    :goto_4
    add-int/lit8 v12, v12, 0x1

    move v5, v15

    goto :goto_1

    .line 61
    :cond_4
    :try_start_0
    const-string v2, "credits.seconds"

    const-string v3, "7"

    invoke-static {v1, v2, v3}, Lru/stalker/soc/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/16 v2, 0x14

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    int-to-long v1, v1

    const-wide/16 v3, 0x3e8

    mul-long/2addr v1, v3

    goto :goto_5

    :catch_0
    const-wide/16 v1, 0x1b58

    .line 63
    :goto_5
    new-instance v3, Lru/stalker/soc/BetaCredits$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0}, Lru/stalker/soc/BetaCredits$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/BetaCredits;)V

    invoke-virtual {v0, v3, v1, v2}, Lru/stalker/soc/BetaCredits;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private dismiss()V
    .locals 1

    .line 79
    iget-boolean v0, p0, Lru/stalker/soc/BetaCredits;->gone:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 80
    iput-boolean v0, p0, Lru/stalker/soc/BetaCredits;->gone:Z

    .line 83
    invoke-virtual {p0}, Lru/stalker/soc/BetaCredits;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 84
    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 88
    invoke-virtual {p0}, Lru/stalker/soc/BetaCredits;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private line(Landroid/content/Context;Ljava/lang/String;FIFLandroid/graphics/Typeface;)Landroid/widget/TextView;
    .locals 1

    .line 67
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 68
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 69
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 70
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x11

    .line 71
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 72
    invoke-virtual {v0, p5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    if-eqz p6, :cond_0

    .line 73
    invoke-virtual {v0, p6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_0
    const/high16 p1, 0x40800000    # 4.0f

    .line 74
    invoke-direct {p0, p1}, Lru/stalker/soc/BetaCredits;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lru/stalker/soc/BetaCredits;->dp(F)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, -0x34000000    # -3.3554432E7f

    const/4 p4, 0x0

    invoke-virtual {v0, p1, p4, p2, p3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$new$0$ru-stalker-soc-BetaCredits(Landroid/view/View;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lru/stalker/soc/BetaCredits;->dismiss()V

    return-void
.end method
