.class final Lru/stalker/anomaly/CopWidgets$PdaCard;
.super Landroid/widget/LinearLayout;
.source "CopWidgets.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CopWidgets;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "PdaCard"
.end annotation


# instance fields
.field private final bg:Landroid/graphics/Paint;

.field private final born:J

.field final clock:Landroid/widget/TextView;

.field private final corner:Landroid/graphics/Paint;

.field private final frame:Landroid/graphics/Paint;

.field private final led:Landroid/graphics/Paint;

.field final place:Landroid/widget/TextView;

.field private final rows:Landroid/widget/LinearLayout;

.field private final scan:Landroid/graphics/Paint;

.field final sub:Landroid/widget/TextView;

.field final tag:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 13

    .line 871
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 864
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->frame:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v2, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->corner:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3}, Landroid/graphics/Paint;-><init>()V

    iput-object v3, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->bg:Landroid/graphics/Paint;

    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4}, Landroid/graphics/Paint;-><init>()V

    iput-object v4, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->scan:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/Paint;

    invoke-direct {v5, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->led:Landroid/graphics/Paint;

    .line 868
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    iput-wide v5, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->born:J

    .line 872
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/CopWidgets$PdaCard;->setOrientation(I)V

    const/4 v5, 0x0

    .line 873
    invoke-virtual {p0, v5}, Lru/stalker/anomaly/CopWidgets$PdaCard;->setWillNotDraw(Z)V

    const/high16 v6, 0x41600000    # 14.0f

    .line 874
    invoke-static {p1, v6}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    .line 875
    invoke-static {p1, v8}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v8

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {p1, v9}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v9

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-virtual {p0, v7, v8, v7, v9}, Lru/stalker/anomaly/CopWidgets$PdaCard;->setPadding(IIII)V

    .line 876
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 877
    invoke-virtual {v7, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v8, 0x10

    .line 878
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v8, -0x3561

    .line 879
    const-string v9, "\u041a\u041f\u041a \u00b7 \u0421\u0412\u042f\u0417\u042c \u0421 \u0417\u041e\u041d\u041e\u0419"

    const/high16 v10, 0x41280000    # 10.5f

    invoke-static {p1, v9, v10, v8}, Lru/stalker/anomaly/CopWidgets$PdaCard;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->tag:Landroid/widget/TextView;

    const v9, 0x3e8f5c29    # 0.28f

    .line 880
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 881
    invoke-static {p1, v6}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v8, v6, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 882
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v6, v5, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 883
    const-string v5, ""

    const v6, -0x636879

    invoke-static {p1, v5, v10, v6}, Lru/stalker/anomaly/CopWidgets$PdaCard;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->clock:Landroid/widget/TextView;

    const v10, 0x3e19999a    # 0.15f

    .line 884
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 885
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 886
    invoke-virtual {p0, v7}, Lru/stalker/anomaly/CopWidgets$PdaCard;->addView(Landroid/view/View;)V

    const/high16 v7, 0x41b00000    # 22.0f

    const v8, -0x141b11

    .line 887
    invoke-static {p1, v5, v7, v8}, Lru/stalker/anomaly/CopWidgets$PdaCard;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    iput-object v7, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->place:Landroid/widget/TextView;

    const v8, 0x3df5c28f    # 0.12f

    .line 888
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 889
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v8, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v9, 0x40c00000    # 6.0f

    .line 890
    invoke-static {p1, v9}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v12

    invoke-static {v12}, Ljava/lang/Math;->round(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 891
    invoke-virtual {p0, v7, v8}, Lru/stalker/anomaly/CopWidgets$PdaCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v7, 0x41380000    # 11.5f

    .line 892
    invoke-static {p1, v5, v7, v6}, Lru/stalker/anomaly/CopWidgets$PdaCard;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->sub:Landroid/widget/TextView;

    .line 893
    sget-object v6, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v6, 0x3d23d70a    # 0.04f

    .line 894
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 895
    invoke-virtual {p0, v5}, Lru/stalker/anomaly/CopWidgets$PdaCard;->addView(Landroid/view/View;)V

    .line 896
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v6, 0x40e8893c

    .line 897
    invoke-virtual {v5, v6}, Landroid/view/View;->setBackgroundColor(I)V

    .line 898
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p1, v11}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v1, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    invoke-direct {v6, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v7, 0x41100000    # 9.0f

    .line 899
    invoke-static {p1, v7}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 900
    invoke-static {p1, v9}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v7

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    iput v7, v6, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 901
    invoke-virtual {p0, v5, v6}, Lru/stalker/anomaly/CopWidgets$PdaCard;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 902
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->rows:Landroid/widget/LinearLayout;

    .line 903
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 904
    invoke-virtual {p0, v5}, Lru/stalker/anomaly/CopWidgets$PdaCard;->addView(Landroid/view/View;)V

    .line 905
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 906
    invoke-static {p1, v11}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const v1, 0x55e8893c

    .line 907
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 908
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 909
    invoke-static {p1, v0}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const p1, -0x1776c4

    .line 910
    invoke-virtual {v2, p1}, Landroid/graphics/Paint;->setColor(I)V

    const p1, -0x33f5f4f3    # -3.6187188E7f

    .line 911
    invoke-virtual {v3, p1}, Landroid/graphics/Paint;->setColor(I)V

    const p1, 0xcffffff

    .line 912
    invoke-virtual {v4, p1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method static label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;
    .locals 1

    .line 916
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 917
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p0, 0x2

    .line 918
    invoke-virtual {v0, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 919
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 920
    sget-object p0, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x1

    .line 921
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 922
    sget-object p0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    return-object v0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 22

    move-object/from16 v0, p0

    .line 947
    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$PdaCard;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$PdaCard;->getHeight()I

    move-result v2

    .line 948
    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$PdaCard;->getContext()Landroid/content/Context;

    move-result-object v3

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v3, v4}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v6

    int-to-float v10, v1

    int-to-float v15, v2

    .line 949
    iget-object v12, v0, Lru/stalker/anomaly/CopWidgets$PdaCard;->bg:Landroid/graphics/Paint;

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v7, p1

    move v11, v15

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/4 v1, 0x0

    move v9, v1

    :goto_0
    cmpg-float v1, v9, v15

    if-gez v1, :cond_0

    const/4 v8, 0x0

    .line 950
    iget-object v12, v0, Lru/stalker/anomaly/CopWidgets$PdaCard;->scan:Landroid/graphics/Paint;

    move v11, v9

    move-object/from16 v7, p1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v1, v10

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v2, v6

    add-float/2addr v9, v2

    goto :goto_0

    :cond_0
    move v1, v10

    const/high16 v2, 0x40000000    # 2.0f

    div-float v17, v6, v2

    sub-float v19, v1, v17

    sub-float v20, v15, v17

    .line 951
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$PdaCard;->frame:Landroid/graphics/Paint;

    move/from16 v18, v17

    move-object/from16 v16, p1

    move-object/from16 v21, v2

    invoke-virtual/range {v16 .. v21}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    const/high16 v2, 0x41600000    # 14.0f

    mul-float v8, v6, v2

    move v7, v6

    const/4 v6, 0x0

    .line 953
    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$PdaCard;->corner:Landroid/graphics/Paint;

    move v9, v7

    move-object/from16 v5, p1

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const/4 v2, 0x0

    .line 954
    iget-object v10, v0, Lru/stalker/anomaly/CopWidgets$PdaCard;->corner:Landroid/graphics/Paint;

    move v9, v8

    move v8, v7

    move v6, v7

    move v7, v2

    invoke-virtual/range {v5 .. v10}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v2, v9

    sub-float v8, v1, v2

    sub-float v9, v15, v6

    .line 955
    iget-object v12, v0, Lru/stalker/anomaly/CopWidgets$PdaCard;->corner:Landroid/graphics/Paint;

    move v11, v9

    move-object/from16 v7, p1

    move v10, v1

    invoke-virtual/range {v7 .. v12}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v12, v10, v6

    sub-float v13, v15, v2

    .line 956
    iget-object v1, v0, Lru/stalker/anomaly/CopWidgets$PdaCard;->corner:Landroid/graphics/Paint;

    move v14, v12

    move-object/from16 v11, p1

    move-object/from16 v16, v1

    invoke-virtual/range {v11 .. v16}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 957
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-wide v3, v0, Lru/stalker/anomaly/CopWidgets$PdaCard;->born:J

    sub-long/2addr v1, v3

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    const v2, 0x3fcccccd    # 1.6f

    rem-float/2addr v1, v2

    const v2, 0x3f8ccccd    # 1.1f

    cmpg-float v1, v1, v2

    if-gez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    .line 959
    :goto_1
    iget-object v2, v0, Lru/stalker/anomaly/CopWidgets$PdaCard;->led:Landroid/graphics/Paint;

    if-eqz v1, :cond_2

    const v1, -0x930050

    goto :goto_2

    :cond_2
    const v1, -0xe1a5c6

    :goto_2
    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 960
    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$PdaCard;->getPaddingLeft()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40800000    # 4.0f

    mul-float/2addr v2, v6

    add-float/2addr v1, v2

    invoke-virtual {v0}, Lru/stalker/anomaly/CopWidgets$PdaCard;->getPaddingTop()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x40f00000    # 7.5f

    mul-float/2addr v3, v6

    add-float/2addr v2, v3

    const v3, 0x404ccccd    # 3.2f

    mul-float/2addr v6, v3

    iget-object v3, v0, Lru/stalker/anomaly/CopWidgets$PdaCard;->led:Landroid/graphics/Paint;

    move-object/from16 v7, p1

    invoke-virtual {v7, v1, v2, v6, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 961
    invoke-super/range {p0 .. p1}, Landroid/widget/LinearLayout;->onDraw(Landroid/graphics/Canvas;)V

    const-wide/16 v1, 0x190

    .line 962
    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/CopWidgets$PdaCard;->postInvalidateDelayed(J)V

    return-void
.end method

.method setRows([[Ljava/lang/String;)V
    .locals 11

    .line 927
    iget-object v0, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 928
    invoke-virtual {p0}, Lru/stalker/anomaly/CopWidgets$PdaCard;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 929
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, p1, v3

    .line 930
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 931
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v6, 0x10

    .line 932
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 933
    aget-object v7, v4, v2

    const/high16 v8, 0x41280000    # 10.5f

    const v9, -0x636879

    invoke-static {v0, v7, v8, v9}, Lru/stalker/anomaly/CopWidgets$PdaCard;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v7

    const v8, 0x3e4ccccd    # 0.2f

    .line 934
    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 935
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42ac0000    # 86.0f

    invoke-static {v0, v9}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v9

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    const/4 v10, -0x2

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 936
    array-length v7, v4

    const/4 v8, 0x2

    if-le v7, v8, :cond_0

    aget-object v7, v4, v8

    invoke-static {v7, v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;I)J

    move-result-wide v6

    long-to-int v6, v6

    goto :goto_1

    :cond_0
    const v6, -0x141b11

    :goto_1
    const/4 v7, 0x1

    .line 937
    aget-object v4, v4, v7

    const/high16 v7, 0x41480000    # 12.5f

    invoke-static {v0, v4, v7, v6}, Lru/stalker/anomaly/CopWidgets$PdaCard;->label(Landroid/content/Context;Ljava/lang/String;FI)Landroid/widget/TextView;

    move-result-object v4

    .line 938
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 939
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v4, v6, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x40400000    # 3.0f

    .line 940
    invoke-static {v0, v6}, Lru/stalker/anomaly/CopWidgets;->dp(Landroid/content/Context;F)F

    move-result v6

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 941
    iget-object v6, p0, Lru/stalker/anomaly/CopWidgets$PdaCard;->rows:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method
