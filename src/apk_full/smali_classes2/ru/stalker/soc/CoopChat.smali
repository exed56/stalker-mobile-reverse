.class final Lru/stalker/soc/CoopChat;
.super Landroid/widget/FrameLayout;
.source "CoopChat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/CoopChat$Gate;
    }
.end annotation


# static fields
.field private static final AMBER:I = -0x174dc6

.field private static final COND:Landroid/graphics/Typeface;

.field private static final COND_REG:Landroid/graphics/Typeface;

.field private static final CREAM:I = -0xd1528

.field private static final GREY:I = -0x4f5768

.field private static final QUICK:[Ljava/lang/String;

.field private static final SHOW_MS:J = 0x2328L


# instance fields
.field private final d:F

.field private final feed:Landroid/widget/LinearLayout;

.field private final gate:Lru/stalker/soc/CoopChat$Gate;

.field private final h:Landroid/os/Handler;

.field private final hud:Lru/stalker/soc/SquadHud;

.field private final input:Landroid/widget/EditText;

.field private inputOpen:Z

.field private known:I

.field private final panel:Landroid/widget/LinearLayout;

.field private final poll:Ljava/lang/Runnable;

.field private running:Z

.field private unread:I


# direct methods
.method public static synthetic $r8$lambda$lZycf_cBlkhGu6b7xfnBxzdUZpo(Lru/stalker/soc/CoopChat;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/CoopChat;->toggleInput()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetgate(Lru/stalker/soc/CoopChat;)Lru/stalker/soc/CoopChat$Gate;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/CoopChat;->gate:Lru/stalker/soc/CoopChat$Gate;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/soc/CoopChat;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/CoopChat;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetinputOpen(Lru/stalker/soc/CoopChat;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/CoopChat;->inputOpen:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mpull(Lru/stalker/soc/CoopChat;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/CoopChat;->pull()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 9

    .line 36
    sget-object v0, Lru/stalker/soc/SocHome;->COND:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/soc/CoopChat;->COND:Landroid/graphics/Typeface;

    sget-object v0, Lru/stalker/soc/SocHome;->COND_REG:Landroid/graphics/Typeface;

    sput-object v0, Lru/stalker/soc/CoopChat;->COND_REG:Landroid/graphics/Typeface;

    .line 37
    const-string v7, "\u0413\u043e\u0442\u043e\u0432"

    const-string v8, "\u0421\u043f\u0430\u0441\u0438\u0431\u043e"

    const-string v1, "\u0418\u0434\u0443"

    const-string v2, "\u0416\u0434\u0438 \u043c\u0435\u043d\u044f"

    const-string v3, "\u0421\u044e\u0434\u0430!"

    const-string v4, "\u041f\u043e\u043c\u043e\u0433\u0438\u0442\u0435!"

    const-string v5, "\u0412\u0438\u0436\u0443 \u0432\u0440\u0430\u0433\u0430"

    const-string v6, "\u041e\u0442\u0445\u043e\u0434\u0438\u043c"

    filled-new-array/range {v1 .. v8}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/soc/CoopChat;->QUICK:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/soc/SquadHud;Lru/stalker/soc/CoopChat$Gate;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 59
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 40
    new-instance v3, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v3, v0, Lru/stalker/soc/CoopChat;->h:Landroid/os/Handler;

    .line 49
    new-instance v3, Lru/stalker/soc/CoopChat$1;

    invoke-direct {v3, v0}, Lru/stalker/soc/CoopChat$1;-><init>(Lru/stalker/soc/CoopChat;)V

    iput-object v3, v0, Lru/stalker/soc/CoopChat;->poll:Ljava/lang/Runnable;

    .line 60
    iput-object v2, v0, Lru/stalker/soc/CoopChat;->hud:Lru/stalker/soc/SquadHud;

    move-object/from16 v3, p3

    .line 61
    iput-object v3, v0, Lru/stalker/soc/CoopChat;->gate:Lru/stalker/soc/CoopChat$Gate;

    .line 62
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->density:F

    iput v3, v0, Lru/stalker/soc/CoopChat;->d:F

    .line 64
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    const/4 v4, 0x1

    .line 65
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 66
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v6, 0x43960000    # 300.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v6

    const v7, 0x800033

    const/4 v8, -0x2

    invoke-direct {v5, v6, v8, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v6, 0x42980000    # 76.0f

    .line 68
    invoke-direct {v0, v6}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v6, 0x42f40000    # 122.0f

    .line 69
    invoke-direct {v0, v6}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v6

    iput v6, v5, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 70
    invoke-virtual {v0, v3, v5}, Lru/stalker/soc/CoopChat;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 72
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lru/stalker/soc/CoopChat;->panel:Landroid/widget/LinearLayout;

    .line 73
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 74
    invoke-direct {v0, v5}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v6

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v9

    invoke-direct {v0, v5}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v10

    invoke-direct {v0, v5}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v11

    invoke-virtual {v3, v6, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v6, 0x41200000    # 10.0f

    .line 75
    invoke-direct {v0, v6}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v9

    const v10, -0x19eff1f5

    const v11, -0x66174dc6

    invoke-direct {v0, v10, v11, v9}, Lru/stalker/soc/CoopChat;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v9

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 76
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setClickable(Z)V

    const/16 v9, 0x8

    .line 77
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 79
    new-instance v3, Landroid/widget/HorizontalScrollView;

    invoke-direct {v3, v1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x0

    .line 80
    invoke-virtual {v3, v9}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 81
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 82
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 83
    sget-object v11, Lru/stalker/soc/CoopChat;->QUICK:[Ljava/lang/String;

    array-length v12, v11

    move v13, v9

    :goto_0
    const/high16 v14, 0x41500000    # 13.0f

    const v15, -0xd1528

    const/high16 v5, 0x41400000    # 12.0f

    if-ge v13, v12, :cond_0

    aget-object v4, v11, v13

    .line 84
    sget-object v9, Lru/stalker/soc/CoopChat;->COND:Landroid/graphics/Typeface;

    invoke-direct {v0, v1, v14, v15, v9}, Lru/stalker/soc/CoopChat;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v9

    .line 85
    invoke-virtual {v9, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 86
    invoke-direct {v0, v6}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v14

    const/high16 v15, 0x40a00000    # 5.0f

    invoke-direct {v0, v15}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v7

    invoke-direct {v0, v6}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v8

    invoke-direct {v0, v15}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v15

    invoke-virtual {v9, v14, v7, v8, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    const v7, 0x66e8b23a

    .line 87
    invoke-direct {v0, v5}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v5

    const v8, -0xd5dbe6

    invoke-direct {v0, v8, v7, v5}, Lru/stalker/soc/CoopChat;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 88
    new-instance v5, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda1;

    invoke-direct {v5, v0, v4}, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/CoopChat;Ljava/lang/String;)V

    invoke-virtual {v9, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 89
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v4, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40c00000    # 6.0f

    .line 90
    invoke-direct {v0, v5}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 91
    invoke-virtual {v10, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v13, v13, 0x1

    const/4 v4, 0x1

    const/high16 v5, 0x41000000    # 8.0f

    const/high16 v7, 0x40c00000    # 6.0f

    const/4 v8, -0x2

    const/4 v9, 0x0

    goto :goto_0

    .line 93
    :cond_0
    invoke-virtual {v3, v10}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 94
    iget-object v4, v0, Lru/stalker/soc/CoopChat;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 96
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 97
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 98
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 99
    new-instance v4, Landroid/widget/EditText;

    invoke-direct {v4, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/soc/CoopChat;->input:Landroid/widget/EditText;

    const/4 v7, 0x1

    .line 100
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setSingleLine(Z)V

    const/4 v8, 0x2

    const/high16 v9, 0x41600000    # 14.0f

    .line 101
    invoke-virtual {v4, v8, v9}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 102
    invoke-virtual {v4, v15}, Landroid/widget/EditText;->setTextColor(I)V

    const v8, -0x4f5768

    .line 103
    invoke-virtual {v4, v8}, Landroid/widget/EditText;->setHintTextColor(I)V

    .line 104
    const-string v9, "\u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u0435 \u043e\u0442\u0440\u044f\u0434\u0443"

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 105
    sget-object v9, Lru/stalker/soc/CoopChat;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v4, v9}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 106
    new-array v7, v7, [Landroid/text/InputFilter;

    new-instance v9, Landroid/text/InputFilter$LengthFilter;

    const/16 v10, 0xa0

    invoke-direct {v9, v10}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/16 v16, 0x0

    aput-object v9, v7, v16

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    const v7, 0x12000004

    .line 107
    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setImeOptions(I)V

    const v7, 0x55807060

    const/high16 v9, 0x41000000    # 8.0f

    .line 108
    invoke-direct {v0, v9}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v10

    const v9, -0xe5e8ee

    invoke-direct {v0, v9, v7, v10}, Lru/stalker/soc/CoopChat;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 109
    invoke-direct {v0, v6}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v7

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v0, v9}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v10

    invoke-direct {v0, v6}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v11

    invoke-direct {v0, v9}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v12

    invoke-virtual {v4, v7, v10, v11, v12}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 110
    new-instance v7, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda2;

    invoke-direct {v7, v0}, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/CoopChat;)V

    invoke-virtual {v4, v7}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 117
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    const/4 v11, 0x0

    invoke-direct {v7, v11, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    sget-object v4, Lru/stalker/soc/CoopChat;->COND:Landroid/graphics/Typeface;

    const v7, -0xe5ebf6

    invoke-direct {v0, v1, v14, v7, v4}, Lru/stalker/soc/CoopChat;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v7

    .line 119
    const-string v9, "\u041e\u0422\u041f\u0420\u0410\u0412\u0418\u0422\u042c"

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 120
    invoke-direct {v0, v5}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v0, v10}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v11

    invoke-direct {v0, v5}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v5

    invoke-direct {v0, v10}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v12

    invoke-virtual {v7, v9, v11, v5, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    const v5, -0x174dc6

    .line 121
    invoke-direct {v0, v10}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v9

    const/4 v11, 0x0

    invoke-direct {v0, v5, v11, v9}, Lru/stalker/soc/CoopChat;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 122
    new-instance v5, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda3;

    invoke-direct {v5, v0}, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda3;-><init>(Lru/stalker/soc/CoopChat;)V

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v5, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 124
    invoke-direct {v0, v9}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 125
    invoke-virtual {v3, v7, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v5, 0x41800000    # 16.0f

    .line 126
    invoke-direct {v0, v1, v5, v8, v4}, Lru/stalker/soc/CoopChat;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 127
    const-string v4, "\u2715"

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 128
    invoke-direct {v0, v6}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v4

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v6

    invoke-direct {v0, v9}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v7

    invoke-direct {v0, v5}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v5

    invoke-virtual {v1, v4, v6, v7, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 129
    new-instance v4, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda4;

    invoke-direct {v4, v0}, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda4;-><init>(Lru/stalker/soc/CoopChat;)V

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 131
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v10, -0x2

    invoke-direct {v1, v4, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 132
    invoke-direct {v0, v9}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v4

    iput v4, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 133
    iget-object v4, v0, Lru/stalker/soc/CoopChat;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 135
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x43e60000    # 460.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v3

    const/16 v4, 0x31

    invoke-direct {v1, v3, v10, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v3, 0x42380000    # 46.0f

    .line 136
    invoke-direct {v0, v3}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v3

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 137
    iget-object v3, v0, Lru/stalker/soc/CoopChat;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3, v1}, Lru/stalker/soc/CoopChat;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v2, :cond_1

    .line 138
    new-instance v1, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda5;

    invoke-direct {v1, v0}, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda5;-><init>(Lru/stalker/soc/CoopChat;)V

    invoke-virtual {v2, v1}, Lru/stalker/soc/SquadHud;->setOnChat(Ljava/lang/Runnable;)V

    :cond_1
    return-void
.end method

.method private add(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 226
    invoke-virtual {p0}, Lru/stalker/soc/CoopChat;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, -0xd1528

    sget-object v2, Lru/stalker/soc/CoopChat;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v3, 0x41500000    # 13.0f

    invoke-direct {p0, v0, v3, v1, v2}, Lru/stalker/soc/CoopChat;->text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 227
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 228
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_0

    .line 229
    invoke-static {p1}, Lru/stalker/soc/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    const-string v2, ": "

    invoke-virtual {p1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 230
    new-instance p1, Landroid/text/style/ForegroundColorSpan;

    const v2, -0x174dc6

    invoke-direct {p1, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v1}, Landroid/text/SpannableStringBuilder;->length()I

    move-result v2

    const/16 v4, 0x21

    invoke-virtual {v1, p1, v3, v2, v4}, Landroid/text/SpannableStringBuilder;->setSpan(Ljava/lang/Object;III)V

    goto :goto_0

    :cond_0
    const p1, -0x4f5768

    .line 231
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 232
    :goto_0
    invoke-static {p2}, Lru/stalker/soc/TalkOverlay;->clean(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 233
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p1, 0x40000000    # 2.0f

    .line 234
    invoke-direct {p0, p1}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result p1

    int-to-float p1, p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-direct {p0, p2}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result p2

    int-to-float p2, p2

    const/high16 v1, -0x1000000

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2, p2, v1}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/high16 p1, 0x41000000    # 8.0f

    .line 235
    invoke-direct {p0, p1}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result p2

    const/high16 v1, 0x40800000    # 4.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v2

    invoke-direct {p0, p1}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result p1

    invoke-direct {p0, v1}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result v1

    invoke-virtual {v0, p2, v2, p1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    const/high16 p1, 0x40c00000    # 6.0f

    .line 236
    invoke-direct {p0, p1}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result p1

    const/high16 p2, -0x67000000

    invoke-direct {p0, p2, v3, p1}, Lru/stalker/soc/CoopChat;->round(III)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 237
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 238
    invoke-direct {p0, p2}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result p2

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 239
    iget-object p2, p0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    invoke-virtual {p2, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 240
    :goto_1
    iget-object p1, p0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p1

    const/4 p2, 0x6

    if-le p1, p2, :cond_1

    iget-object p1, p0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->removeViewAt(I)V

    goto :goto_1

    .line 241
    :cond_1
    iget-boolean p1, p0, Lru/stalker/soc/CoopChat;->inputOpen:Z

    if-nez p1, :cond_2

    const-wide/16 p1, 0x2328

    invoke-direct {p0, v0, p1, p2}, Lru/stalker/soc/CoopChat;->schedule(Landroid/view/View;J)V

    :cond_2
    return-void
.end method

.method private closeInput()V
    .locals 4

    const/4 v0, 0x0

    .line 184
    iput-boolean v0, p0, Lru/stalker/soc/CoopChat;->inputOpen:Z

    .line 185
    iget-object v1, p0, Lru/stalker/soc/CoopChat;->panel:Landroid/widget/LinearLayout;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 186
    invoke-virtual {p0}, Lru/stalker/soc/CoopChat;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v1, :cond_0

    .line 187
    iget-object v2, p0, Lru/stalker/soc/CoopChat;->input:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getWindowToken()Landroid/os/IBinder;

    move-result-object v2

    invoke-virtual {v1, v2, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    .line 188
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/CoopChat;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->clearFocus()V

    .line 189
    :goto_0
    iget-object v1, p0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v1, p0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    const-wide/16 v2, 0x1194

    invoke-direct {p0, v1, v2, v3}, Lru/stalker/soc/CoopChat;->schedule(Landroid/view/View;J)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private dp(F)I
    .locals 1

    .line 268
    iget v0, p0, Lru/stalker/soc/CoopChat;->d:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private openInput()V
    .locals 4

    const/4 v0, 0x1

    .line 169
    iput-boolean v0, p0, Lru/stalker/soc/CoopChat;->inputOpen:Z

    const/4 v1, 0x0

    .line 170
    iput v1, p0, Lru/stalker/soc/CoopChat;->unread:I

    .line 171
    iget-object v2, p0, Lru/stalker/soc/CoopChat;->hud:Lru/stalker/soc/SquadHud;

    if-eqz v2, :cond_0

    invoke-virtual {v2, v1}, Lru/stalker/soc/SquadHud;->setChatUnread(I)V

    .line 172
    :cond_0
    iget-object v2, p0, Lru/stalker/soc/CoopChat;->panel:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 173
    :goto_0
    iget-object v2, p0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 174
    iget-object v2, p0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 175
    invoke-virtual {v2}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/ViewPropertyAnimator;->cancel()V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 176
    invoke-virtual {v2, v3}, Landroid/view/View;->setAlpha(F)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 178
    :cond_1
    iget-object v1, p0, Lru/stalker/soc/CoopChat;->input:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->requestFocus()Z

    .line 179
    invoke-virtual {p0}, Lru/stalker/soc/CoopChat;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "input_method"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/inputmethod/InputMethodManager;

    if-eqz v1, :cond_2

    .line 180
    iget-object v2, p0, Lru/stalker/soc/CoopChat;->input:Landroid/widget/EditText;

    invoke-virtual {v1, v2, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :cond_2
    return-void
.end method

.method private pull()V
    .locals 9

    .line 205
    :try_start_0
    iget v0, p0, Lru/stalker/soc/CoopChat;->known:I

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->nativeCoopChat(I)[B

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_6

    .line 209
    array-length v1, v0

    if-nez v1, :cond_0

    goto :goto_3

    .line 210
    :cond_0
    new-instance v1, Ljava/lang/String;

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 211
    const-string v0, "\u001e"

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_5

    aget-object v4, v0, v3

    .line 212
    const-string v5, "\u001f"

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v4

    .line 213
    array-length v5, v4

    const/4 v6, 0x3

    if-ge v5, v6, :cond_1

    goto :goto_2

    .line 215
    :cond_1
    :try_start_1
    aget-object v5, v4, v2

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 216
    iget v7, p0, Lru/stalker/soc/CoopChat;->known:I

    if-gt v5, v7, :cond_2

    goto :goto_2

    .line 217
    :cond_2
    iput v5, p0, Lru/stalker/soc/CoopChat;->known:I

    const/4 v5, 0x1

    .line 218
    aget-object v7, v4, v5

    const/4 v8, 0x2

    aget-object v8, v4, v8

    invoke-direct {p0, v7, v8}, Lru/stalker/soc/CoopChat;->add(Ljava/lang/String;Ljava/lang/String;)V

    .line 219
    array-length v7, v4

    if-le v7, v6, :cond_3

    const-string v7, "1"

    aget-object v6, v4, v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    move v6, v5

    goto :goto_1

    :cond_3
    move v6, v2

    .line 220
    :goto_1
    iget-boolean v7, p0, Lru/stalker/soc/CoopChat;->inputOpen:Z

    if-nez v7, :cond_4

    if-nez v6, :cond_4

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_4

    iget v4, p0, Lru/stalker/soc/CoopChat;->unread:I

    add-int/2addr v4, v5

    iput v4, p0, Lru/stalker/soc/CoopChat;->unread:I

    :catch_0
    :cond_4
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 222
    :cond_5
    iget-object v0, p0, Lru/stalker/soc/CoopChat;->hud:Lru/stalker/soc/SquadHud;

    if-eqz v0, :cond_6

    iget v1, p0, Lru/stalker/soc/CoopChat;->unread:I

    invoke-virtual {v0, v1}, Lru/stalker/soc/SquadHud;->setChatUnread(I)V

    :catchall_0
    :cond_6
    :goto_3
    return-void
.end method

.method private round(III)Landroid/graphics/drawable/GradientDrawable;
    .locals 1

    .line 261
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 262
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    int-to-float p1, p3

    .line 263
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    .line 264
    invoke-direct {p0, p1}, Lru/stalker/soc/CoopChat;->dp(F)I

    move-result p1

    const/4 p3, 0x1

    invoke-static {p3, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-virtual {v0, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    :cond_0
    return-object v0
.end method

.method private schedule(Landroid/view/View;J)V
    .locals 2

    .line 245
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 246
    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Landroid/view/ViewPropertyAnimator;->setStartDelay(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v0, 0x258

    invoke-virtual {p2, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    new-instance p3, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/CoopChat;Landroid/view/View;)V

    invoke-virtual {p2, p3}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    .line 248
    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private send(Ljava/lang/String;)V
    .locals 2

    .line 193
    const-string v0, ""

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 194
    :goto_0
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    return-void

    .line 196
    :cond_1
    :try_start_0
    invoke-static {p1}, Lru/stalker/soc/GameActivity;->nativeCoopChatSend(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 198
    :catchall_0
    iget-object p1, p0, Lru/stalker/soc/CoopChat;->input:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 199
    invoke-direct {p0}, Lru/stalker/soc/CoopChat;->closeInput()V

    return-void
.end method

.method private text(Landroid/content/Context;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    .locals 1

    .line 252
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x2

    .line 253
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 254
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 255
    invoke-virtual {v0, p4}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 256
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private toggleInput()V
    .locals 1

    .line 164
    iget-boolean v0, p0, Lru/stalker/soc/CoopChat;->inputOpen:Z

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lru/stalker/soc/CoopChat;->closeInput()V

    return-void

    .line 165
    :cond_0
    invoke-direct {p0}, Lru/stalker/soc/CoopChat;->openInput()V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$ru-stalker-soc-CoopChat(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 88
    invoke-direct {p0, p1}, Lru/stalker/soc/CoopChat;->send(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-soc-CoopChat(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    .line 0
    const/4 p1, 0x4

    if-eq p2, p1, :cond_1

    if-eqz p3, :cond_0

    .line 111
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result p1

    const/16 p2, 0x42

    if-ne p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    .line 112
    :cond_1
    :goto_0
    iget-object p1, p0, Lru/stalker/soc/CoopChat;->input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/soc/CoopChat;->send(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$new$2$ru-stalker-soc-CoopChat(Landroid/view/View;)V
    .locals 0

    .line 122
    iget-object p1, p0, Lru/stalker/soc/CoopChat;->input:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/soc/CoopChat;->send(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$new$3$ru-stalker-soc-CoopChat(Landroid/view/View;)V
    .locals 0

    .line 129
    invoke-direct {p0}, Lru/stalker/soc/CoopChat;->closeInput()V

    return-void
.end method

.method synthetic lambda$schedule$5$ru-stalker-soc-CoopChat(Landroid/view/View;)V
    .locals 1

    .line 247
    iget-boolean v0, p0, Lru/stalker/soc/CoopChat;->inputOpen:Z

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$system$4$ru-stalker-soc-CoopChat(Ljava/lang/String;)V
    .locals 1

    .line 159
    iget-boolean v0, p0, Lru/stalker/soc/CoopChat;->running:Z

    if-eqz v0, :cond_0

    const-string v0, ""

    invoke-direct {p0, v0, p1}, Lru/stalker/soc/CoopChat;->add(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method start()V
    .locals 2

    const/4 v0, 0x1

    .line 142
    iput-boolean v0, p0, Lru/stalker/soc/CoopChat;->running:Z

    .line 143
    iget-object v0, p0, Lru/stalker/soc/CoopChat;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/CoopChat;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 144
    iget-object v0, p0, Lru/stalker/soc/CoopChat;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/CoopChat;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method stop()V
    .locals 3

    const/4 v0, 0x0

    .line 151
    iput-boolean v0, p0, Lru/stalker/soc/CoopChat;->running:Z

    .line 152
    iget-object v1, p0, Lru/stalker/soc/CoopChat;->h:Landroid/os/Handler;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 153
    :goto_0
    iget-object v1, p0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v1, p0, Lru/stalker/soc/CoopChat;->feed:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method system(Ljava/lang/String;)V
    .locals 2

    .line 158
    iget-object v0, p0, Lru/stalker/soc/CoopChat;->h:Landroid/os/Handler;

    new-instance v1, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lru/stalker/soc/CoopChat$$ExternalSyntheticLambda6;-><init>(Lru/stalker/soc/CoopChat;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
