.class final Lru/stalker/anomaly/ControlsEditBar;
.super Landroid/widget/FrameLayout;
.source "ControlsEditBar.java"


# static fields
.field private static final ACCENT:I = -0x491fc6

.field private static final DIM:I = -0x565c6f

.field private static final INK:I = -0xeaecf5

.field private static final PANEL:I = -0xdf1f1f4

.field private static final TEXT:I = -0x131826


# instance fields
.field private bottomPlaced:Z

.field private final copy:Landroid/widget/TextView;

.field private grabX:F

.field private grabY:F

.field private final hide:Landroid/widget/TextView;

.field private final hint:Landroid/widget/TextView;

.field private final keyChip:Landroid/widget/TextView;

.field private final label:Landroid/widget/TextView;

.field private final nameChip:Landroid/widget/TextView;

.field private final opacity:Landroid/widget/TextView;

.field private final panel:Landroid/widget/LinearLayout;

.field private place:Landroid/widget/TextView;

.field private scroll:Landroid/widget/HorizontalScrollView;

.field private final size:Landroid/widget/TextView;

.field private final sizeMinus:Landroid/view/View;

.field private final sizePlus:Landroid/view/View;

.field private snapChip:Landroid/widget/TextView;

.field private final tc:Lru/stalker/anomaly/TouchControls;

.field private topMargin:I

.field private final undo:Landroid/widget/TextView;

.field private final wheel:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/TouchControls;)V
    .locals 10

    .line 34
    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 35
    iput-object p2, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    .line 36
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/anomaly/ControlsEditBar;->panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 37
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 38
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 39
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v3

    const/high16 v4, 0x40a00000    # 5.0f

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v2

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 40
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x41400000    # 12.0f

    .line 41
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v3, -0xdf1f1f4

    .line 42
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 43
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v4

    const v5, 0x33ece7da

    invoke-virtual {v2, v4, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 44
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 45
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 48
    new-instance v4, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda0;

    invoke-direct {v4, p0}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ControlsEditBar;)V

    .line 59
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 60
    const-string v5, "\u2725"

    invoke-direct {p0, v5, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v5

    const/high16 v6, 0x41800000    # 16.0f

    .line 61
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextSize(F)V

    const v6, -0x565c6f

    .line 62
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 63
    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 64
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 66
    const-string v4, "\uff0b \u041a\u041d\u041e\u041f\u041a\u0418"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    const v5, -0x491fc6

    .line 67
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 68
    new-instance v7, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda9;

    invoke-direct {v7, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda9;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsEditBar;->divider()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 71
    const-string v4, "\u2212"

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ControlsEditBar;->square(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->sizeMinus:Landroid/view/View;

    .line 72
    new-instance v7, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda10;

    invoke-direct {v7, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda10;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 74
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->size:Landroid/widget/TextView;

    .line 75
    sget-object v7, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v7, 0x41500000    # 13.0f

    .line 76
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextSize(F)V

    .line 77
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 v7, 0x11

    .line 78
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 79
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42380000    # 46.0f

    invoke-direct {p0, v8}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v8

    const/high16 v9, 0x42100000    # 36.0f

    invoke-direct {p0, v9}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 80
    const-string v4, "+"

    invoke-direct {p0, v4}, Lru/stalker/anomaly/ControlsEditBar;->square(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->sizePlus:Landroid/view/View;

    .line 81
    new-instance v7, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda11;

    invoke-direct {v7, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda11;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 82
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 83
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsEditBar;->divider()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 84
    const-string v4, "\u25d0 100%"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->opacity:Landroid/widget/TextView;

    .line 85
    sget-object v7, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 86
    new-instance v7, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda12;

    invoke-direct {v7, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda12;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 87
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsEditBar;->divider()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 89
    const-string v4, "\u041f\u041e\u0414\u041f\u0418\u0421\u042c"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->label:Landroid/widget/TextView;

    .line 90
    new-instance v7, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda13;

    invoke-direct {v7, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda13;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 92
    const-string v4, "\u041a\u041e\u041f\u0418\u042f"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->copy:Landroid/widget/TextView;

    .line 93
    new-instance v7, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda14;

    invoke-direct {v7, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda14;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 95
    const-string v4, "\u0421\u041a\u0420\u042b\u0422\u042c"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->hide:Landroid/widget/TextView;

    .line 96
    new-instance v7, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda15;

    invoke-direct {v7, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda15;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 97
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 98
    const-string v4, "\u0427\u0422\u041e \u0412\u041d\u0423\u0422\u0420\u0418"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->wheel:Landroid/widget/TextView;

    .line 99
    new-instance v7, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda16;

    invoke-direct {v7, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda16;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 100
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 102
    const-string v4, "\u041a\u041b\u0410\u0412\u0418\u0428\u0410"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->keyChip:Landroid/widget/TextView;

    .line 103
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextColor(I)V

    .line 104
    new-instance v5, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda17;

    invoke-direct {v5, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda17;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 106
    const-string v4, "\u041d\u0410\u0417\u0412\u0410\u041d\u0418\u0415"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->nameChip:Landroid/widget/TextView;

    .line 107
    new-instance v5, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda1;

    invoke-direct {v5, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 109
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsEditBar;->divider()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    const-string v4, "\u041f\u0420\u0418\u041b\u0418\u041f\u0410\u041d\u0418\u0415"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->snapChip:Landroid/widget/TextView;

    .line 111
    new-instance v5, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/ControlsEditBar;Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 112
    iget-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->snapChip:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 113
    const-string v4, "\u041f\u0410\u041d\u0415\u041b\u042c \u25bc"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->place:Landroid/widget/TextView;

    .line 114
    new-instance v5, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda3;

    invoke-direct {v5, p0}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/ControlsEditBar;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 115
    iget-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->place:Landroid/widget/TextView;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 116
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsEditBar;->divider()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 117
    const-string v4, "\u21b6"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->undo:Landroid/widget/TextView;

    const/high16 v5, 0x41880000    # 17.0f

    .line 118
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setTextSize(F)V

    .line 119
    new-instance v5, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda4;

    invoke-direct {v5, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 120
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    const-string v4, "\u0421\u0411\u0420\u041e\u0421"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 122
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 123
    new-instance v5, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda5;

    invoke-direct {v5, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 124
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    invoke-virtual {p2}, Lru/stalker/anomaly/TouchControls;->canOpenPanel()Z

    move-result v4

    if-eqz v4, :cond_0

    .line 126
    const-string v4, "\u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 127
    new-instance v5, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda6;

    invoke-direct {v5, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda6;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 128
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    :cond_0
    const-string v4, "\u041e\u0422\u041c\u0415\u041d\u0410"

    invoke-direct {p0, v4, v1}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 131
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    new-instance v5, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda7;

    invoke-direct {v5, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 133
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 134
    const-string v4, "\u0413\u041e\u0422\u041e\u0412\u041e"

    const/4 v5, 0x1

    invoke-direct {p0, v4, v5}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v4

    .line 135
    new-instance v5, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda8;

    invoke-direct {v5, p2}, Lru/stalker/anomaly/ControlsEditBar$$ExternalSyntheticLambda8;-><init>(Lru/stalker/anomaly/TouchControls;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 136
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 139
    new-instance p2, Landroid/widget/HorizontalScrollView;

    invoke-direct {p2, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    .line 140
    invoke-virtual {p2, v1}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 141
    iget-object p2, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p2, v1}, Landroid/widget/HorizontalScrollView;->setClipToPadding(Z)V

    .line 142
    iget-object p2, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v4

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v5

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v6

    const/high16 v7, 0x41600000    # 14.0f

    invoke-direct {p0, v7}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v8

    invoke-virtual {p2, v4, v5, v6, v8}, Landroid/widget/HorizontalScrollView;->setPadding(IIII)V

    .line 143
    iget-object p2, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p2, v0}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 144
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x31

    const/4 v4, -0x2

    invoke-direct {p2, v4, v4, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 147
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsEditBar;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    const v5, 0x3e2e147b    # 0.17f

    mul-float/2addr v0, v5

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/ControlsEditBar;->topMargin:I

    iput v0, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 148
    iget-object v0, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p0, v0, p2}, Lru/stalker/anomaly/ControlsEditBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 150
    new-instance p2, Landroid/widget/TextView;

    invoke-direct {p2, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lru/stalker/anomaly/ControlsEditBar;->hint:Landroid/widget/TextView;

    .line 151
    sget-object p1, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41280000    # 10.5f

    .line 152
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, 0x3da3d70a    # 0.08f

    .line 153
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const p1, -0x363d52

    .line 154
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 155
    invoke-direct {p0, v7}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result p1

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v0

    invoke-direct {p0, v7}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v5

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v6

    invoke-virtual {p2, p1, v0, v5, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 156
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 157
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v0, -0x2df1f1f4

    .line 158
    invoke-virtual {p1, v0}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 159
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v0

    const v2, 0x24ece7da

    invoke-virtual {p1, v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 160
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 161
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v0, 0x51

    invoke-direct {p1, v4, v4, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 162
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 163
    invoke-virtual {p0, p2, p1}, Lru/stalker/anomaly/ControlsEditBar;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsEditBar;->update()V

    return-void
.end method

.method private chip(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 4

    .line 214
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsEditBar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 215
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 216
    const-string p1, "sans-serif-condensed"

    const/4 v1, 0x1

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41400000    # 12.0f

    .line 217
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    const p1, 0x3d75c28f    # 0.06f

    .line 218
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    if-eqz p2, :cond_0

    const p1, -0xeaecf5

    goto :goto_0

    :cond_0
    const p1, -0x131826

    .line 219
    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x11

    .line 220
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 221
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 p1, 0x41600000    # 14.0f

    const/high16 v2, 0x41000000    # 8.0f

    if-eqz p2, :cond_1

    move v3, p1

    goto :goto_1

    :cond_1
    move v3, v2

    .line 222
    :goto_1
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v3

    if-eqz p2, :cond_2

    goto :goto_2

    :cond_2
    move p1, v2

    :goto_2
    invoke-direct {p0, p1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result p1

    const/4 v2, 0x0

    invoke-virtual {v0, v3, v2, p1, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 223
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v3, 0x40c00000    # 6.0f

    .line 224
    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_3

    const p2, -0x491fc6

    goto :goto_3

    :cond_3
    move p2, v2

    .line 225
    :goto_3
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 226
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 227
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setClickable(Z)V

    .line 228
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p2, 0x42100000    # 36.0f

    invoke-direct {p0, p2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result p2

    const/4 v1, -0x2

    invoke-direct {p1, v1, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 p2, 0x40000000    # 2.0f

    .line 229
    invoke-direct {p0, p2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v1

    invoke-direct {p0, p2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result p2

    invoke-virtual {p1, v1, v2, p2, v2}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 230
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private divider()Landroid/view/View;
    .locals 5

    .line 247
    new-instance v0, Landroid/view/View;

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsEditBar;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v1, 0x29ece7da

    .line 248
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 249
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v2

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-direct {p0, v3}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x40400000    # 3.0f

    .line 250
    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {p0, v2}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v2

    invoke-virtual {v1, v3, v4, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 251
    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private dp(F)I
    .locals 2

    .line 256
    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsEditBar;->getResources()Landroid/content/res/Resources;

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

.method private static enable(Landroid/view/View;Z)V
    .locals 0

    .line 209
    invoke-virtual {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    if-eqz p1, :cond_0

    const/high16 p1, 0x3f800000    # 1.0f

    goto :goto_0

    :cond_0
    const p1, 0x3ec28f5c    # 0.38f

    .line 210
    :goto_0
    invoke-virtual {p0, p1}, Landroid/view/View;->setAlpha(F)V

    return-void
.end method

.method static synthetic lambda$new$1(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 68
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->chooseButtons()V

    return-void
.end method

.method static synthetic lambda$new$10(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 107
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->renameSelected()V

    return-void
.end method

.method static synthetic lambda$new$13(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 119
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->undoEdit()V

    return-void
.end method

.method static synthetic lambda$new$14(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 123
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->resetLayout()V

    return-void
.end method

.method static synthetic lambda$new$15(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 127
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->openPanel()V

    return-void
.end method

.method static synthetic lambda$new$16(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 132
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/TouchControls;->endEdit(Z)V

    return-void
.end method

.method static synthetic lambda$new$17(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x1

    .line 135
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/TouchControls;->endEdit(Z)V

    return-void
.end method

.method static synthetic lambda$new$2(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    const p1, 0x3f68ba2e

    .line 72
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/TouchControls;->resizeSelected(F)V

    return-void
.end method

.method static synthetic lambda$new$3(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    const p1, 0x3f8ccccd    # 1.1f

    .line 81
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/TouchControls;->resizeSelected(F)V

    return-void
.end method

.method static synthetic lambda$new$4(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 86
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->cycleSelectedOpacity()V

    return-void
.end method

.method static synthetic lambda$new$5(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 90
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->toggleSelectedLabel()V

    return-void
.end method

.method static synthetic lambda$new$6(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 93
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->copySelected()V

    return-void
.end method

.method static synthetic lambda$new$7(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 96
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->hideSelected()V

    return-void
.end method

.method static synthetic lambda$new$8(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 99
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->chooseSelectedContents()V

    return-void
.end method

.method static synthetic lambda$new$9(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 104
    invoke-virtual {p0}, Lru/stalker/anomaly/TouchControls;->chooseSelectedKey()V

    return-void
.end method

.method private square(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 3

    const/4 v0, 0x0

    .line 235
    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/ControlsEditBar;->chip(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v1, 0x41980000    # 19.0f

    .line 236
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v1, 0x40000000    # 2.0f

    .line 237
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v1

    invoke-virtual {p1, v0, v0, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 238
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x40c00000    # 6.0f

    .line 239
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v1, 0x3f800000    # 1.0f

    .line 240
    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v1

    const v2, 0x38ece7da

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 241
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 242
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42100000    # 36.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v1

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object p1
.end method

.method private toggleBarPlace()V
    .locals 3

    .line 169
    iget-boolean v0, p0, Lru/stalker/anomaly/ControlsEditBar;->bottomPlaced:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lru/stalker/anomaly/ControlsEditBar;->bottomPlaced:Z

    .line 170
    iget-object v0, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 171
    iget-boolean v1, p0, Lru/stalker/anomaly/ControlsEditBar;->bottomPlaced:Z

    if-eqz v1, :cond_0

    const/16 v1, 0x50

    goto :goto_0

    :cond_0
    const/16 v1, 0x30

    :goto_0
    or-int/lit8 v1, v1, 0x1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 172
    iget-boolean v1, p0, Lru/stalker/anomaly/ControlsEditBar;->bottomPlaced:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    iget v1, p0, Lru/stalker/anomaly/ControlsEditBar;->topMargin:I

    :goto_1
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 173
    iget-boolean v1, p0, Lru/stalker/anomaly/ControlsEditBar;->bottomPlaced:Z

    if-eqz v1, :cond_2

    const/high16 v1, 0x42300000    # 44.0f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/ControlsEditBar;->dp(F)I

    move-result v2

    :cond_2
    iput v2, v0, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 174
    iget-object v1, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setTranslationX(F)V

    .line 175
    iget-object v1, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setTranslationY(F)V

    .line 176
    iget-object v1, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v1, v0}, Landroid/widget/HorizontalScrollView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 177
    iget-object v0, p0, Lru/stalker/anomaly/ControlsEditBar;->place:Landroid/widget/TextView;

    iget-boolean v1, p0, Lru/stalker/anomaly/ControlsEditBar;->bottomPlaced:Z

    if-eqz v1, :cond_3

    const-string v1, "\u041f\u0410\u041d\u0415\u041b\u042c \u25b2"

    goto :goto_2

    :cond_3
    const-string v1, "\u041f\u0410\u041d\u0415\u041b\u042c \u25bc"

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$ru-stalker-anomaly-ControlsEditBar(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 49
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    .line 50
    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 51
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget-object v0, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {v0}, Landroid/widget/HorizontalScrollView;->getTranslationX()F

    move-result v0

    sub-float/2addr p1, v0

    iput p1, p0, Lru/stalker/anomaly/ControlsEditBar;->grabX:F

    .line 52
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget-object p2, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p2}, Landroid/widget/HorizontalScrollView;->getTranslationY()F

    move-result p2

    sub-float/2addr p1, p2

    iput p1, p0, Lru/stalker/anomaly/ControlsEditBar;->grabY:F

    goto :goto_0

    .line 53
    :cond_0
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_1

    .line 54
    iget-object p1, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v2, p0, Lru/stalker/anomaly/ControlsEditBar;->grabX:F

    sub-float/2addr v0, v2

    invoke-virtual {p1, v0}, Landroid/widget/HorizontalScrollView;->setTranslationX(F)V

    .line 55
    iget-object p1, p0, Lru/stalker/anomaly/ControlsEditBar;->scroll:Landroid/widget/HorizontalScrollView;

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iget v0, p0, Lru/stalker/anomaly/ControlsEditBar;->grabY:F

    sub-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/widget/HorizontalScrollView;->setTranslationY(F)V

    :cond_1
    :goto_0
    return v1
.end method

.method synthetic lambda$new$11$ru-stalker-anomaly-ControlsEditBar(Lru/stalker/anomaly/TouchControls;Landroid/view/View;)V
    .locals 0

    .line 111
    invoke-virtual {p1}, Lru/stalker/anomaly/TouchControls;->toggleSnap()V

    invoke-virtual {p0}, Lru/stalker/anomaly/ControlsEditBar;->update()V

    return-void
.end method

.method synthetic lambda$new$12$ru-stalker-anomaly-ControlsEditBar(Landroid/view/View;)V
    .locals 0

    .line 114
    invoke-direct {p0}, Lru/stalker/anomaly/ControlsEditBar;->toggleBarPlace()V

    return-void
.end method

.method update()V
    .locals 8

    .line 182
    iget-object v0, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->selectedInfo()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    move v0, v1

    .line 183
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/ControlsEditBar;->size:Landroid/widget/TextView;

    const-string v3, "%"

    const-string v4, "\u2014"

    if-eqz v0, :cond_1

    iget-object v5, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v5}, Lru/stalker/anomaly/TouchControls;->selectedSizePct()I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_1

    :cond_1
    move-object v5, v4

    :goto_1
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 184
    iget-object v2, p0, Lru/stalker/anomaly/ControlsEditBar;->sizeMinus:Landroid/view/View;

    invoke-static {v2, v0}, Lru/stalker/anomaly/ControlsEditBar;->enable(Landroid/view/View;Z)V

    .line 185
    iget-object v2, p0, Lru/stalker/anomaly/ControlsEditBar;->sizePlus:Landroid/view/View;

    invoke-static {v2, v0}, Lru/stalker/anomaly/ControlsEditBar;->enable(Landroid/view/View;Z)V

    .line 186
    iget-object v2, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v2}, Lru/stalker/anomaly/TouchControls;->canTuneSelected()Z

    move-result v2

    .line 187
    iget-object v5, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v5}, Lru/stalker/anomaly/TouchControls;->canFadeSelected()Z

    move-result v5

    .line 188
    iget-object v6, p0, Lru/stalker/anomaly/ControlsEditBar;->opacity:Landroid/widget/TextView;

    if-eqz v5, :cond_2

    iget-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v4}, Lru/stalker/anomaly/TouchControls;->selectedOpacity()I

    move-result v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v7, "\u25d0 "

    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v6, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 189
    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->opacity:Landroid/widget/TextView;

    invoke-static {v3, v5}, Lru/stalker/anomaly/ControlsEditBar;->enable(Landroid/view/View;Z)V

    .line 190
    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->label:Landroid/widget/TextView;

    iget-object v4, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v4}, Lru/stalker/anomaly/TouchControls;->selectedLabel()Z

    move-result v4

    if-eqz v4, :cond_3

    const-string v4, "\u041f\u041e\u0414\u041f\u0418\u0421\u042c \u2713"

    goto :goto_2

    :cond_3
    const-string v4, "\u041f\u041e\u0414\u041f\u0418\u0421\u042c"

    :goto_2
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 191
    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->label:Landroid/widget/TextView;

    invoke-static {v3, v2}, Lru/stalker/anomaly/ControlsEditBar;->enable(Landroid/view/View;Z)V

    .line 192
    iget-object v2, p0, Lru/stalker/anomaly/ControlsEditBar;->copy:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->canCopySelected()Z

    move-result v3

    invoke-static {v2, v3}, Lru/stalker/anomaly/ControlsEditBar;->enable(Landroid/view/View;Z)V

    .line 193
    iget-object v2, p0, Lru/stalker/anomaly/ControlsEditBar;->hide:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->selectedIsCopy()Z

    move-result v3

    if-eqz v3, :cond_4

    const-string v3, "\u0423\u0414\u0410\u041b\u0418\u0422\u042c"

    goto :goto_3

    :cond_4
    const-string v3, "\u0421\u041a\u0420\u042b\u0422\u042c"

    :goto_3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 194
    iget-object v2, p0, Lru/stalker/anomaly/ControlsEditBar;->hide:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->canHideSelected()Z

    move-result v3

    invoke-static {v2, v3}, Lru/stalker/anomaly/ControlsEditBar;->enable(Landroid/view/View;Z)V

    .line 195
    iget-object v2, p0, Lru/stalker/anomaly/ControlsEditBar;->wheel:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->selectedHasContents()Z

    move-result v3

    const/16 v4, 0x8

    if-eqz v3, :cond_5

    move v3, v1

    goto :goto_4

    :cond_5
    move v3, v4

    :goto_4
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 196
    iget-object v2, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v2}, Lru/stalker/anomaly/TouchControls;->selectedIsModKey()Z

    move-result v2

    .line 197
    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->keyChip:Landroid/widget/TextView;

    if-eqz v2, :cond_6

    move v5, v1

    goto :goto_5

    :cond_6
    move v5, v4

    :goto_5
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 198
    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->nameChip:Landroid/widget/TextView;

    if-eqz v2, :cond_7

    goto :goto_6

    :cond_7
    move v1, v4

    :goto_6
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v2, :cond_8

    .line 199
    iget-object v1, p0, Lru/stalker/anomaly/ControlsEditBar;->keyChip:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->selectedKeyName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041a\u041b\u0410\u0412\u0418\u0428\u0410: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u25be"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 200
    :cond_8
    iget-object v1, p0, Lru/stalker/anomaly/ControlsEditBar;->undo:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->canUndo()Z

    move-result v3

    invoke-static {v1, v3}, Lru/stalker/anomaly/ControlsEditBar;->enable(Landroid/view/View;Z)V

    .line 201
    iget-object v1, p0, Lru/stalker/anomaly/ControlsEditBar;->snapChip:Landroid/widget/TextView;

    iget-object v3, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->snapEnabled()Z

    move-result v3

    if-eqz v3, :cond_9

    const-string v3, "\u041f\u0420\u0418\u041b\u0418\u041f\u0410\u041d\u0418\u0415 \u2713"

    goto :goto_7

    :cond_9
    const-string v3, "\u041f\u0420\u0418\u041b\u0418\u041f\u0410\u041d\u0418\u0415"

    :goto_7
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 202
    iget-object v1, p0, Lru/stalker/anomaly/ControlsEditBar;->hint:Landroid/widget/TextView;

    if-eqz v2, :cond_a

    .line 203
    iget-object v0, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    .line 202
    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->selectedKeyName()Ljava/lang/String;

    move-result-object v0

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041a\u041d\u041e\u041f\u041a\u0410 \u041d\u0410\u0416\u0418\u041c\u0410\u0415\u0422 \u041a\u041b\u0410\u0412\u0418\u0428\u0423 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u0412 \u0418\u0413\u0420\u0415 (\u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418 \u0423\u041f\u0420\u0410\u0412\u041b\u0415\u041d\u0418\u042f \u0418\u041b\u0418 MCM) \u041d\u0410\u0417\u041d\u0410\u0427\u042c\u0422\u0415 \u041d\u0410 \u041d\u0415\u0401 \u0414\u0415\u0419\u0421\u0422\u0412\u0418\u0415 \u041c\u041e\u0414\u0410"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    :cond_a
    if-eqz v0, :cond_c

    .line 204
    iget-object v0, p0, Lru/stalker/anomaly/ControlsEditBar;->tc:Lru/stalker/anomaly/TouchControls;

    invoke-virtual {v0}, Lru/stalker/anomaly/TouchControls;->snapEnabled()Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, " \u00b7 \u041f\u0420\u0418\u041b\u0418\u041f\u0410\u0415\u0422 \u041a \u041a\u0420\u0410\u042f\u041c \u0418 \u0421\u041e\u0421\u0415\u0414\u042f\u041c"

    goto :goto_8

    :cond_b
    const-string v0, ""

    :goto_8
    const-string v2, "\u0422\u0410\u0429\u0418\u0422\u0415 \u00b7 \u0414\u0412\u0410 \u041f\u0410\u041b\u042c\u0426\u0410 \u2014 \u0420\u0410\u0417\u041c\u0415\u0420"

    invoke-virtual {v2, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_9

    .line 205
    :cond_c
    const-string v0, "\u041a\u041e\u0421\u041d\u0418\u0422\u0415\u0421\u042c \u041a\u041d\u041e\u041f\u041a\u0418 \u0418\u041b\u0418 \u0414\u0416\u041e\u0419\u0421\u0422\u0418\u041a\u0410, \u0427\u0422\u041e\u0411\u042b \u0412\u042b\u0411\u0420\u0410\u0422\u042c \u00b7 \u0421\u0422\u0420\u041e\u041a\u0423 \u0414\u0412\u0418\u0413\u0410\u0419\u0422\u0415 \u0417\u0410 \u2725 \u0418\u041b\u0418 \u041f\u0415\u0420\u0415\u041d\u0415\u0421\u0418\u0422\u0415 \u0412\u041d\u0418\u0417"

    .line 202
    :goto_9
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
