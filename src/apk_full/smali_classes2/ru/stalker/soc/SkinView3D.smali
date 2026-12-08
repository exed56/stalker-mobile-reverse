.class final Lru/stalker/soc/SkinView3D;
.super Landroid/widget/FrameLayout;
.source "SkinView3D.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/SkinView3D$Actions;,
        Lru/stalker/soc/SkinView3D$Item;
    }
.end annotation


# static fields
.field private static final ACCENT:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static visuals:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field private final act:Lru/stalker/soc/SkinView3D$Actions;

.field private final action:Lru/stalker/soc/MpLobby$Plate;

.field private final balanceLabel:Landroid/widget/TextView;

.field private final cardImage:Landroid/widget/ImageView;

.field private final counter:Landroid/widget/TextView;

.field private final ctx:Landroid/content/Context;

.field private final descLabel:Landroid/widget/TextView;

.field private final hint:Landroid/widget/TextView;

.field private index:I

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/SkinView3D$Item;",
            ">;"
        }
    .end annotation
.end field

.field private final loading:Landroid/widget/FrameLayout;

.field private final loadingText:Landroid/widget/TextView;

.field private final model:Lru/stalker/soc/ModelView;

.field private final nameLabel:Landroid/widget/TextView;

.field private final pistol:Lru/stalker/soc/MpLobby$Plate;

.field private final rankLabel:Landroid/widget/TextView;

.field private final rifle:Lru/stalker/soc/MpLobby$Plate;


# direct methods
.method public static synthetic $r8$lambda$AKUAdSJoyGXdx4i8gqCF3cfP7Pk(Lru/stalker/soc/SkinView3D;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/SkinView3D;->onShown(Ljava/lang/String;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 45

    .line 52
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/soc/SkinView3D;->ACCENT:Ljava/util/Map;

    .line 54
    const-string v43, "strelok"

    const-string v44, "f2b233"

    const-string v1, "dolg"

    const-string v2, "c0392b"

    const-string v3, "freedom"

    const-string v4, "3fae49"

    const-string v5, "monolith"

    const-string v6, "aab6c8"

    const-string v7, "merc"

    const-string v8, "3d7fd1"

    const-string v9, "nebo"

    const-string v10, "34a7d8"

    const-string v11, "zombied"

    const-string v12, "86b23a"

    const-string v13, "bandit"

    const-string v14, "a0703f"

    const-string v15, "military"

    const-string v16, "7a8a3c"

    const-string v17, "ecolog"

    const-string v18, "e07b22"

    const-string v19, "stalker"

    const-string v20, "b59a6a"

    const-string v21, "lukash"

    const-string v22, "3fae49"

    const-string v23, "voronin"

    const-string v24, "c0392b"

    const-string v25, "mono_boss"

    const-string v26, "aab6c8"

    const-string v27, "ucheniy"

    const-string v28, "4fb8ee"

    const-string v29, "prizrak"

    const-string v30, "f2b233"

    const-string v31, "borov"

    const-string v32, "a0703f"

    const-string v33, "izgoy"

    const-string v34, "8a7a5a"

    const-string v35, "beret"

    const-string v36, "7a8a3c"

    const-string v37, "novice"

    const-string v38, "6c9a6c"

    const-string v39, "marked"

    const-string v40, "f2b233"

    const-string v41, "degtyarev"

    const-string v42, "f2b233"

    filled-new-array/range {v1 .. v44}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_0
    const/16 v2, 0x2c

    if-ge v1, v2, :cond_0

    .line 59
    sget-object v2, Lru/stalker/soc/SkinView3D;->ACCENT:Ljava/util/Map;

    aget-object v3, v0, v1

    add-int/lit8 v4, v1, 0x1

    aget-object v4, v0, v4

    const/16 v5, 0x10

    invoke-static {v4, v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result v4

    const/high16 v5, -0x1000000

    or-int/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x2

    goto :goto_0

    :cond_0
    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/io/File;Ljava/util/List;ILru/stalker/soc/SkinView3D$Actions;)V
    .locals 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/List<",
            "Lru/stalker/soc/SkinView3D$Item;",
            ">;I",
            "Lru/stalker/soc/SkinView3D$Actions;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v7, p5

    .line 77
    invoke-direct/range {p0 .. p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 78
    iput-object v1, v0, Lru/stalker/soc/SkinView3D;->ctx:Landroid/content/Context;

    move-object/from16 v8, p3

    .line 79
    iput-object v8, v0, Lru/stalker/soc/SkinView3D;->items:Ljava/util/List;

    .line 80
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v2

    const/4 v9, 0x1

    sub-int/2addr v2, v9

    move/from16 v3, p4

    invoke-static {v3, v2}, Ljava/lang/Math;->min(II)I

    move-result v2

    const/4 v10, 0x0

    invoke-static {v10, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    iput v2, v0, Lru/stalker/soc/SkinView3D;->index:I

    .line 81
    iput-object v7, v0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    const v2, -0xfafafa

    .line 82
    invoke-virtual {v0, v2}, Lru/stalker/soc/SkinView3D;->setBackgroundColor(I)V

    .line 83
    invoke-virtual {v0, v9}, Lru/stalker/soc/SkinView3D;->setClickable(Z)V

    .line 86
    new-instance v3, Lru/stalker/soc/ModelView;

    move-object/from16 v4, p2

    invoke-direct {v3, v1, v4}, Lru/stalker/soc/ModelView;-><init>(Landroid/content/Context;Ljava/io/File;)V

    iput-object v3, v0, Lru/stalker/soc/SkinView3D;->model:Lru/stalker/soc/ModelView;

    const v4, 0x3ec28f5c    # 0.38f

    .line 87
    iput v4, v3, Lru/stalker/soc/ModelView;->pan:F

    const/16 v4, 0x3c

    .line 88
    iput v4, v3, Lru/stalker/soc/ModelView;->fps:I

    .line 89
    new-instance v4, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/SkinView3D;)V

    invoke-virtual {v3, v4}, Lru/stalker/soc/ModelView;->setListener(Lru/stalker/soc/ModelView$Listener;)V

    .line 90
    invoke-static {}, Lru/stalker/soc/SkinView3D;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Lru/stalker/soc/SkinView3D;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 93
    new-instance v11, Landroid/widget/FrameLayout;

    invoke-direct {v11, v1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v11, v0, Lru/stalker/soc/SkinView3D;->loading:Landroid/widget/FrameLayout;

    .line 94
    invoke-virtual {v11, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 95
    invoke-virtual {v11, v10}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 96
    new-instance v2, Landroid/widget/ImageView;

    invoke-direct {v2, v1}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/soc/SkinView3D;->cardImage:Landroid/widget/ImageView;

    .line 97
    sget-object v3, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 98
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x1

    invoke-direct {v3, v12, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 99
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3df5c28f    # 0.12f

    const-string v2, "\u0417\u0410\u0413\u0420\u0423\u0416\u0410\u0415\u041c 3D-\u041c\u041e\u0414\u0415\u041b\u042c\u2026"

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x17110e

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/SkinView3D;->loadingText:Landroid/widget/TextView;

    const/16 v13, 0x11

    .line 100
    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v14, 0x40800000    # 4.0f

    .line 101
    invoke-direct {v0, v14}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, -0x1000000

    const/4 v15, 0x0

    invoke-virtual {v2, v1, v15, v15, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 102
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    const/16 v4, 0x50

    invoke-direct {v1, v12, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v5, 0x41e00000    # 28.0f

    .line 104
    invoke-direct {v0, v5}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v5

    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 105
    invoke-virtual {v11, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 106
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v10, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v11, v1}, Lru/stalker/soc/SkinView3D;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 109
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3dcccccd    # 0.1f

    const-string v2, "\u041f\u041e\u0412\u0415\u0420\u041d\u0418\u0422\u0415 \u0411\u041e\u0419\u0426\u0410 \u041f\u0410\u041b\u042c\u0426\u0415\u041c  \u00b7  \u0414\u0412\u0410 \u041f\u0410\u041b\u042c\u0426\u0410 \u2014 \u041f\u0420\u0418\u0411\u041b\u0418\u0417\u0418\u0422\u042c  \u00b7  \u0414\u0412\u041e\u0419\u041d\u041e\u0415 \u041a\u0410\u0421\u0410\u041d\u0418\u0415 \u2014 \u041a\u0420\u0423\u041f\u041d\u041e"

    move v1, v3

    const/high16 v3, 0x41200000    # 10.0f

    move v11, v4

    const v4, -0x655852

    move v14, v11

    move v11, v1

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/SkinView3D;->hint:Landroid/widget/TextView;

    .line 111
    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 112
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v10, v11, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v14, 0x41200000    # 10.0f

    .line 113
    invoke-direct {v0, v14}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v3

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 114
    invoke-virtual {v0, v2, v1}, Lru/stalker/soc/SkinView3D;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 116
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3e0f5c29    # 0.14f

    const-string v2, ""

    const/high16 v3, 0x41300000    # 11.0f

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/SkinView3D;->counter:Landroid/widget/TextView;

    .line 117
    invoke-virtual {v2, v13}, Landroid/widget/TextView;->setGravity(I)V

    .line 118
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v4, 0x30

    invoke-direct {v3, v10, v11, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v4, 0x41a00000    # 20.0f

    .line 119
    invoke-direct {v0, v4}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 120
    invoke-virtual {v0, v2, v3}, Lru/stalker/soc/SkinView3D;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    const-string v2, "\u2039"

    invoke-direct {v0, v2}, Lru/stalker/soc/SkinView3D;->arrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    const-string v3, "\u203a"

    invoke-direct {v0, v3}, Lru/stalker/soc/SkinView3D;->arrow(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v13

    .line 124
    new-instance v3, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda1;

    invoke-direct {v3, v0}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/SkinView3D;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 125
    new-instance v3, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda2;

    invoke-direct {v3, v0}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/SkinView3D;)V

    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x42600000    # 56.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v5

    const/high16 v6, 0x42dc0000    # 110.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v11

    const v12, 0x800013

    invoke-direct {v3, v5, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, v3}, Lru/stalker/soc/SkinView3D;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v0, v4}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    invoke-direct {v0, v6}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v5

    invoke-direct {v3, v4, v5, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v13, v3}, Lru/stalker/soc/SkinView3D;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    const/4 v8, 0x2

    if-ge v3, v8, :cond_0

    const/16 v3, 0x8

    .line 129
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 130
    invoke-virtual {v13, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 134
    :cond_0
    new-instance v2, Lru/stalker/soc/MpLobby$Plate;

    const-string v3, "\u2039  \u0421\u041d\u0410\u0420\u042f\u0416\u0415\u041d\u0418\u0415"

    const v11, 0x7f010fe8

    invoke-direct {v2, v1, v11, v3}, Lru/stalker/soc/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    const/high16 v12, 0x41400000    # 12.0f

    .line 135
    iput v12, v2, Lru/stalker/soc/MpLobby$Plate;->textSp:F

    .line 136
    new-instance v3, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda3;

    invoke-direct {v3, v7}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda3;-><init>(Lru/stalker/soc/SkinView3D$Actions;)V

    invoke-virtual {v2, v3}, Lru/stalker/soc/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 137
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v4, 0x43160000    # 150.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    const/high16 v7, 0x42180000    # 38.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v5

    const v6, 0x800033

    invoke-direct {v3, v4, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v4, 0x41600000    # 14.0f

    .line 138
    invoke-direct {v0, v4}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 139
    invoke-direct {v0, v12}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 140
    invoke-virtual {v0, v2, v3}, Lru/stalker/soc/SkinView3D;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 143
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 144
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v3, 0x42080000    # 34.0f

    .line 145
    invoke-direct {v0, v3}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v3

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-direct {v0, v5}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v5

    const/high16 v6, 0x41900000    # 18.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v6

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 146
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->LEFT_RIGHT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    const v5, -0x37f8f8f8

    const v6, -0xff8f8f8

    const v7, 0x50506

    filled-new-array {v7, v5, v6}, [I

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 148
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3e4ccccd    # 0.2f

    move-object v3, v2

    const-string v2, ""

    move-object v4, v3

    const/high16 v3, 0x41300000    # 11.0f

    move-object v7, v4

    const v4, -0xd4dcd

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/soc/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/soc/SkinView3D;->rankLabel:Landroid/widget/TextView;

    .line 149
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 151
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3d4ccccd    # 0.05f

    const-string v2, ""

    const/high16 v3, 0x41e00000    # 28.0f

    const v4, -0x17110e

    move-object/from16 v1, p1

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/SkinView3D;->nameLabel:Landroid/widget/TextView;

    .line 152
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 153
    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    const v3, 0x3f666666    # 0.9f

    .line 154
    invoke-virtual {v2, v15, v3}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 155
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 156
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v3, -0x491fc6

    .line 157
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 158
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42700000    # 60.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v0, v5}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v15, 0x40c00000    # 6.0f

    .line 159
    invoke-direct {v0, v15}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 160
    invoke-direct {v0, v14}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 161
    invoke-virtual {v7, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 162
    sget-object v5, Lru/stalker/soc/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v6, 0x3ca3d70a    # 0.02f

    const-string v2, ""

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x655852

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/SkinView3D;->descLabel:Landroid/widget/TextView;

    .line 163
    invoke-virtual {v2, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/4 v3, 0x5

    .line 164
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 165
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 167
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 168
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v3, v9, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3e3851ec    # 0.18f

    const-string v2, "\u041e\u0420\u0423\u0416\u0418\u0415 \u0412 \u0420\u0423\u041a\u0410\u0425"

    const/high16 v3, 0x41200000    # 10.0f

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/soc/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 170
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 171
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 172
    new-instance v3, Lru/stalker/soc/MpLobby$Plate;

    const-string v4, "\u041f\u0418\u0421\u0422\u041e\u041b\u0415\u0422"

    invoke-direct {v3, v1, v11, v4}, Lru/stalker/soc/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v3, v0, Lru/stalker/soc/SkinView3D;->pistol:Lru/stalker/soc/MpLobby$Plate;

    .line 173
    new-instance v4, Lru/stalker/soc/MpLobby$Plate;

    const-string v5, "\u0410\u0412\u0422\u041e\u041c\u0410\u0422"

    invoke-direct {v4, v1, v11, v5}, Lru/stalker/soc/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v4, v0, Lru/stalker/soc/SkinView3D;->rifle:Lru/stalker/soc/MpLobby$Plate;

    .line 174
    iput v12, v4, Lru/stalker/soc/MpLobby$Plate;->textSp:F

    iput v12, v3, Lru/stalker/soc/MpLobby$Plate;->textSp:F

    .line 175
    new-instance v5, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda4;

    invoke-direct {v5, v0}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda4;-><init>(Lru/stalker/soc/SkinView3D;)V

    invoke-virtual {v3, v5}, Lru/stalker/soc/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    new-instance v5, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda5;

    invoke-direct {v5, v0}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda5;-><init>(Lru/stalker/soc/SkinView3D;)V

    invoke-virtual {v4, v5}, Lru/stalker/soc/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 177
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v9

    invoke-direct {v5, v10, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 178
    invoke-direct {v0, v15}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 179
    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 180
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v5

    invoke-direct {v3, v10, v5, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 181
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    const/4 v11, -0x2

    invoke-direct {v3, v4, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x40800000    # 4.0f

    .line 182
    invoke-direct {v0, v4}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 183
    invoke-direct {v0, v12}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 184
    invoke-virtual {v7, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 185
    sget-object v5, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3dcccccd    # 0.1f

    const-string v2, ""

    const/high16 v3, 0x41400000    # 12.0f

    const v4, -0xd4dcd

    invoke-static/range {v1 .. v6}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/soc/MpLobby;->fit(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/soc/SkinView3D;->balanceLabel:Landroid/widget/TextView;

    .line 186
    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 187
    new-instance v2, Lru/stalker/soc/MpLobby$Plate;

    const v3, 0x7f010fe3

    const-string v4, ""

    invoke-direct {v2, v1, v3, v4}, Lru/stalker/soc/MpLobby$Plate;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    iput-object v2, v0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    const/high16 v1, 0x41800000    # 16.0f

    .line 188
    iput v1, v2, Lru/stalker/soc/MpLobby$Plate;->textSp:F

    .line 189
    new-instance v1, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda6;

    invoke-direct {v1, v0}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda6;-><init>(Lru/stalker/soc/SkinView3D;)V

    invoke-virtual {v2, v1}, Lru/stalker/soc/MpLobby$Plate;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 190
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42580000    # 54.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 191
    invoke-direct {v0, v15}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 192
    invoke-virtual {v7, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const v2, 0x800005

    invoke-direct {v1, v10, v4, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v7, v1}, Lru/stalker/soc/SkinView3D;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    new-instance v1, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda7;

    invoke-direct {v1, v0, v7, v13}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda7;-><init>(Lru/stalker/soc/SkinView3D;Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v0, v1}, Lru/stalker/soc/SkinView3D;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 207
    invoke-direct {v0, v8}, Lru/stalker/soc/SkinView3D;->setWeapon(I)V

    .line 208
    iget v1, v0, Lru/stalker/soc/SkinView3D;->index:I

    invoke-direct {v0, v1}, Lru/stalker/soc/SkinView3D;->show(I)V

    return-void
.end method

.method static accentOf(Ljava/lang/String;Ljava/lang/String;I)I
    .locals 1

    .line 337
    sget-object v0, Lru/stalker/soc/SkinView3D;->ACCENT:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-eqz p0, :cond_0

    .line 338
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    :cond_0
    if-lez p2, :cond_1

    .line 339
    invoke-static {p1}, Lru/stalker/soc/SkinView3D;->rankColor(Ljava/lang/String;)I

    move-result p0

    return p0

    :cond_1
    const p0, -0x93857a

    return p0
.end method

.method private arrow(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 6

    .line 361
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->ctx:Landroid/content/Context;

    sget-object v4, Lru/stalker/soc/MpLobby;->COND:Landroid/graphics/Typeface;

    const/4 v5, 0x0

    const/high16 v2, 0x42380000    # 46.0f

    const v3, -0x3317110e

    move-object v1, p1

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/SocHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 362
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v0, 0x40c00000    # 6.0f

    .line 363
    invoke-direct {p0, v0}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    const/high16 v2, -0x1000000

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    return-object p1
.end method

.method static synthetic lambda$new$2(Lru/stalker/soc/SkinView3D$Actions;Landroid/view/View;)V
    .locals 0

    .line 136
    invoke-interface {p0}, Lru/stalker/soc/SkinView3D$Actions;->close()V

    return-void
.end method

.method private static match()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 370
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private onAction()V
    .locals 4

    .line 319
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->items:Ljava/util/List;

    iget v1, p0, Lru/stalker/soc/SkinView3D;->index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/soc/SkinView3D$Item;

    .line 320
    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    invoke-interface {v1, v0}, Lru/stalker/soc/SkinView3D$Actions;->worn(Lru/stalker/soc/SkinView3D$Item;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 321
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    invoke-interface {v1, v0}, Lru/stalker/soc/SkinView3D$Actions;->owned(Lru/stalker/soc/SkinView3D$Item;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 322
    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    invoke-interface {v1, v0}, Lru/stalker/soc/SkinView3D$Actions;->wear(Lru/stalker/soc/SkinView3D$Item;)V

    .line 323
    invoke-direct {p0}, Lru/stalker/soc/SkinView3D;->refreshAction()V

    return-void

    .line 326
    :cond_1
    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    invoke-interface {v1}, Lru/stalker/soc/SkinView3D$Actions;->balance()I

    move-result v1

    iget v2, v0, Lru/stalker/soc/SkinView3D$Item;->price:I

    if-ge v1, v2, :cond_2

    .line 327
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    invoke-interface {v0}, Lru/stalker/soc/SkinView3D$Actions;->topup()V

    return-void

    .line 330
    :cond_2
    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lru/stalker/soc/MpLobby$Plate;->setEnabled(Z)V

    .line 331
    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    const v2, 0x3f19999a    # 0.6f

    invoke-virtual {v1, v2}, Lru/stalker/soc/MpLobby$Plate;->setAlpha(F)V

    .line 332
    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    new-instance v2, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda8;

    invoke-direct {v2, p0}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda8;-><init>(Lru/stalker/soc/SkinView3D;)V

    new-instance v3, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda9;

    invoke-direct {v3, p0}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda9;-><init>(Lru/stalker/soc/SkinView3D;)V

    invoke-interface {v1, v0, v2, v3}, Lru/stalker/soc/SkinView3D$Actions;->buy(Lru/stalker/soc/SkinView3D$Item;Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method private onShown(Ljava/lang/String;)V
    .locals 2

    if-eqz p1, :cond_0

    .line 214
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->loadingText:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 217
    :cond_0
    iget-object p1, p0, Lru/stalker/soc/SkinView3D;->loading:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x17c

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lru/stalker/soc/SkinView3D$$ExternalSyntheticLambda10;-><init>(Lru/stalker/soc/SkinView3D;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method private px(F)I
    .locals 1

    .line 367
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/soc/SocHome;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method static rankColor(Ljava/lang/String;)I
    .locals 2

    .line 352
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "elite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_1
    const-string v0, "base"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_2
    const-string v0, "legend"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    const p0, -0x655852

    return p0

    :pswitch_0
    const p0, -0x2700a6

    return p0

    :pswitch_1
    const p0, -0x804728

    return p0

    :pswitch_2
    const p0, -0xd4dcd

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x41f4fbf3 -> :sswitch_2
        0x2e06d1 -> :sswitch_1
        0x5c1f693 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static rankName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 343
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "elite"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_1
    const-string v0, "base"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_2
    const-string v0, "legend"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 347
    const-string p0, "\u041e\u0411\u042b\u0427\u041d\u0410\u042f"

    return-object p0

    .line 345
    :pswitch_0
    const-string p0, "\u042d\u041b\u0418\u0422\u041d\u0410\u042f"

    return-object p0

    .line 346
    :pswitch_1
    const-string p0, "\u041e\u0421\u041e\u0411\u0410\u042f"

    return-object p0

    .line 344
    :pswitch_2
    const-string p0, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410\u0420\u041d\u0410\u042f"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x41f4fbf3 -> :sswitch_2
        0x2e06d1 -> :sswitch_1
        0x5c1f693 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private refreshAction()V
    .locals 8

    .line 304
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->items:Ljava/util/List;

    iget v1, p0, Lru/stalker/soc/SkinView3D;->index:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/soc/SkinView3D$Item;

    .line 305
    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    invoke-interface {v1, v0}, Lru/stalker/soc/SkinView3D$Actions;->owned(Lru/stalker/soc/SkinView3D$Item;)Z

    move-result v1

    iget-object v2, p0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    invoke-interface {v2, v0}, Lru/stalker/soc/SkinView3D$Actions;->worn(Lru/stalker/soc/SkinView3D$Item;)Z

    move-result v2

    .line 306
    iget-object v3, p0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    invoke-interface {v3}, Lru/stalker/soc/SkinView3D$Actions;->balance()I

    move-result v3

    .line 307
    iget-object v4, p0, Lru/stalker/soc/SkinView3D;->balanceLabel:Landroid/widget/TextView;

    iget v5, v0, Lru/stalker/soc/SkinView3D$Item;->price:I

    if-lez v5, :cond_0

    if-nez v1, :cond_0

    const/4 v5, 0x0

    goto :goto_0

    :cond_0
    const/4 v5, 0x4

    :goto_0
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 308
    iget-object v4, p0, Lru/stalker/soc/SkinView3D;->balanceLabel:Landroid/widget/TextView;

    if-ltz v3, :cond_1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    goto :goto_1

    :cond_1
    const-string v5, "\u2014"

    :goto_1
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0416\u0415\u0422\u041e\u041d\u042b: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz v2, :cond_2

    .line 309
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    const-string v1, "\u041d\u0410\u0414\u0415\u0422\u0410"

    iput-object v1, v0, Lru/stalker/soc/MpLobby$Plate;->title:Ljava/lang/String;

    goto :goto_2

    :cond_2
    if-eqz v1, :cond_3

    .line 310
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    const-string v1, "\u041d\u0410\u0414\u0415\u0422\u042c"

    iput-object v1, v0, Lru/stalker/soc/MpLobby$Plate;->title:Ljava/lang/String;

    goto :goto_2

    .line 311
    :cond_3
    iget v1, v0, Lru/stalker/soc/SkinView3D$Item;->price:I

    if-lt v3, v1, :cond_4

    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    iget v0, v0, Lru/stalker/soc/SkinView3D$Item;->price:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041a\u0423\u041f\u0418\u0422\u042c \u0417\u0410 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lru/stalker/soc/MpLobby$Plate;->title:Ljava/lang/String;

    goto :goto_2

    .line 312
    :cond_4
    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    iget v0, v0, Lru/stalker/soc/SkinView3D$Item;->price:I

    if-ltz v3, :cond_5

    sub-int/2addr v0, v3

    :cond_5
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0415 \u0425\u0412\u0410\u0422\u0410\u0415\u0422 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u2014 \u041f\u041e\u041f\u041e\u041b\u041d\u0418\u0422\u042c"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Lru/stalker/soc/MpLobby$Plate;->title:Ljava/lang/String;

    .line 313
    :goto_2
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    xor-int/lit8 v1, v2, 0x1

    invoke-virtual {v0, v1}, Lru/stalker/soc/MpLobby$Plate;->setEnabled(Z)V

    .line 314
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    if-eqz v2, :cond_6

    const v1, 0x3f0ccccd    # 0.55f

    goto :goto_3

    :cond_6
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_3
    invoke-virtual {v0, v1}, Lru/stalker/soc/MpLobby$Plate;->setAlpha(F)V

    .line 315
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    invoke-virtual {v0}, Lru/stalker/soc/MpLobby$Plate;->invalidate()V

    return-void
.end method

.method private setWeapon(I)V
    .locals 4

    .line 238
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->model:Lru/stalker/soc/ModelView;

    iput p1, v0, Lru/stalker/soc/ModelView;->weapon:I

    .line 239
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->pistol:Lru/stalker/soc/MpLobby$Plate;

    const/4 v1, 0x2

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ee66666    # 0.45f

    if-ne p1, v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Lru/stalker/soc/MpLobby$Plate;->setAlpha(F)V

    .line 240
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->rifle:Lru/stalker/soc/MpLobby$Plate;

    const/4 v1, 0x3

    if-ne p1, v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Lru/stalker/soc/MpLobby$Plate;->setAlpha(F)V

    return-void
.end method

.method private setWidth(Landroid/view/View;I)V
    .locals 1

    .line 232
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 233
    iput p2, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 234
    invoke-virtual {p1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private show(I)V
    .locals 4

    .line 244
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 245
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/2addr p1, v0

    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    rem-int/2addr p1, v0

    iput p1, p0, Lru/stalker/soc/SkinView3D;->index:I

    .line 246
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->items:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/soc/SkinView3D$Item;

    .line 247
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->rankLabel:Landroid/widget/TextView;

    iget-object v1, p1, Lru/stalker/soc/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/soc/SkinView3D;->rankName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0424\u041e\u0420\u041c\u0410"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 248
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->rankLabel:Landroid/widget/TextView;

    iget-object v1, p1, Lru/stalker/soc/SkinView3D$Item;->rank:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/soc/SkinView3D;->rankColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 249
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->nameLabel:Landroid/widget/TextView;

    iget-object v1, p1, Lru/stalker/soc/SkinView3D$Item;->name:Ljava/lang/String;

    sget-object v2, Lru/stalker/soc/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 250
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->descLabel:Landroid/widget/TextView;

    iget v1, p1, Lru/stalker/soc/SkinView3D$Item;->price:I

    if-lez v1, :cond_1

    iget-object v1, p1, Lru/stalker/soc/SkinView3D$Item;->desc:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0412\u0438\u0434\u043d\u0430 \u0432\u0441\u0435\u043c \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0430\u043c \u0432 \u0431\u043e\u044e \u043d\u0430\u0441\u043c\u0435\u0440\u0442\u044c. \u041f\u043e\u043a\u0443\u043f\u0430\u0435\u0442\u0441\u044f \u043d\u0430\u0432\u0441\u0435\u0433\u0434\u0430."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 251
    :cond_1
    iget-object v1, p1, Lru/stalker/soc/SkinView3D$Item;->desc:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0411\u0435\u0441\u043f\u043b\u0430\u0442\u043d\u0430\u044f \u2014 \u043d\u0430\u0434\u0435\u0432\u0430\u0435\u0442\u0441\u044f \u0441\u0440\u0430\u0437\u0443."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 250
    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->counter:Landroid/widget/TextView;

    iget v1, p0, Lru/stalker/soc/SkinView3D;->index:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lru/stalker/soc/SkinView3D;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " / "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 253
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->model:Lru/stalker/soc/ModelView;

    iget-object v1, p1, Lru/stalker/soc/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object v2, p1, Lru/stalker/soc/SkinView3D$Item;->rank:Ljava/lang/String;

    iget v3, p1, Lru/stalker/soc/SkinView3D$Item;->price:I

    invoke-static {v1, v2, v3}, Lru/stalker/soc/SkinView3D;->accentOf(Ljava/lang/String;Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {v0, v1}, Lru/stalker/soc/ModelView;->setAccent(I)V

    .line 254
    invoke-direct {p0}, Lru/stalker/soc/SkinView3D;->refreshAction()V

    .line 257
    invoke-virtual {p0}, Lru/stalker/soc/SkinView3D;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p1, Lru/stalker/soc/SkinView3D$Item;->id:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "soc__skin_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "drawable"

    const-string v3, "ru.stalker.soc"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_2

    .line 259
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/soc/SkinView3D;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-static {v1, v0}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    :cond_2
    const/4 v0, 0x0

    .line 260
    :goto_1
    iget-object v1, p0, Lru/stalker/soc/SkinView3D;->cardImage:Landroid/widget/ImageView;

    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 261
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->loading:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 262
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->loading:Landroid/widget/FrameLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 263
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->loading:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 264
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->model:Lru/stalker/soc/ModelView;

    invoke-virtual {v0}, Lru/stalker/soc/ModelView;->supported()Z

    move-result v0

    if-nez v0, :cond_3

    .line 265
    iget-object p1, p0, Lru/stalker/soc/SkinView3D;->loadingText:Landroid/widget/TextView;

    const-string v0, "3D-\u041f\u0420\u041e\u0421\u041c\u041e\u0422\u0420 \u041d\u0415\u0414\u041e\u0421\u0422\u0423\u041f\u0415\u041d \u041d\u0410 \u042d\u0422\u041e\u041c \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 268
    :cond_3
    iget-object v0, p1, Lru/stalker/soc/SkinView3D$Item;->id:Ljava/lang/String;

    const-string v1, "free_"

    invoke-virtual {v0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget-object p1, p1, Lru/stalker/soc/SkinView3D$Item;->id:Ljava/lang/String;

    goto :goto_2

    :cond_4
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->ctx:Landroid/content/Context;

    iget-object p1, p1, Lru/stalker/soc/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-static {v0, p1}, Lru/stalker/soc/SkinView3D;->visualOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_2
    if-nez p1, :cond_5

    .line 270
    iget-object p1, p0, Lru/stalker/soc/SkinView3D;->loadingText:Landroid/widget/TextView;

    const-string v0, "\u041c\u041e\u0414\u0415\u041b\u042c \u042d\u0422\u041e\u0419 \u0424\u041e\u0420\u041c\u042b \u041d\u0415 \u041d\u0410\u0419\u0414\u0415\u041d\u0410"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 273
    :cond_5
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->loadingText:Landroid/widget/TextView;

    const-string v1, "\u0417\u0410\u0413\u0420\u0423\u0416\u0410\u0415\u041c 3D-\u041c\u041e\u0414\u0415\u041b\u042c\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 274
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->model:Lru/stalker/soc/ModelView;

    invoke-virtual {v0, p1}, Lru/stalker/soc/ModelView;->show(Ljava/lang/String;)V

    return-void
.end method

.method static visualOf(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 10

    .line 279
    const-string v0, "free_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p1

    .line 280
    :cond_0
    const-class v0, Lru/stalker/soc/SkinView3D;

    monitor-enter v0

    .line 281
    :try_start_0
    sget-object v1, Lru/stalker/soc/SkinView3D;->visuals:Ljava/util/Map;

    if-nez v1, :cond_6

    .line 282
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sput-object v1, Lru/stalker/soc/SkinView3D;->visuals:Ljava/util/Map;

    .line 283
    const-string v1, "soc/overlay/configs/mobile_mp_skins.ltx"

    const-string v2, "soc/overlay/config/mobile_mp_skins.ltx"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x2

    if-ge v3, v4, :cond_6

    aget-object v4, v1, v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 284
    :try_start_1
    new-instance v5, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v4

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v6, v4, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v5, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    move v4, v2

    .line 286
    :cond_1
    :goto_1
    :try_start_2
    invoke-virtual {v5}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v6

    if-eqz v6, :cond_5

    const/16 v7, 0x3b

    .line 287
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    if-ltz v7, :cond_2

    .line 288
    invoke-virtual {v6, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 289
    :cond_2
    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    .line 290
    const-string v7, "["

    invoke-virtual {v6, v7}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_3

    const-string v4, "[skins]"

    invoke-virtual {v6, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    goto :goto_1

    :cond_3
    const/16 v7, 0x3d

    .line 291
    invoke-virtual {v6, v7}, Ljava/lang/String;->indexOf(I)I

    move-result v7

    const/16 v8, 0x2c

    invoke-virtual {v6, v8}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    if-eqz v4, :cond_1

    if-ltz v7, :cond_1

    if-ge v8, v7, :cond_4

    goto :goto_1

    .line 293
    :cond_4
    sget-object v9, Lru/stalker/soc/SkinView3D;->visuals:Ljava/util/Map;

    invoke-virtual {v6, v2, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    add-int/lit8 v8, v8, 0x1

    invoke-virtual {v6, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v9, v7, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    .line 296
    :cond_5
    :try_start_3
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    goto :goto_3

    :catchall_0
    move-exception v4

    .line 284
    :try_start_4
    invoke-virtual {v5}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v5

    :try_start_5
    invoke-virtual {v4, v5}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v4
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catch_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 299
    :cond_6
    :goto_3
    :try_start_6
    sget-object p0, Lru/stalker/soc/SkinView3D;->visuals:Ljava/util/Map;

    invoke-interface {p0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    monitor-exit v0

    return-object p0

    :catchall_2
    move-exception p0

    .line 300
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    throw p0
.end method


# virtual methods
.method back()Z
    .locals 1

    .line 222
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->act:Lru/stalker/soc/SkinView3D$Actions;

    invoke-interface {v0}, Lru/stalker/soc/SkinView3D$Actions;->close()V

    const/4 v0, 0x1

    return v0
.end method

.method synthetic lambda$new$0$ru-stalker-soc-SkinView3D(Landroid/view/View;)V
    .locals 0

    .line 124
    iget p1, p0, Lru/stalker/soc/SkinView3D;->index:I

    add-int/lit8 p1, p1, -0x1

    invoke-direct {p0, p1}, Lru/stalker/soc/SkinView3D;->show(I)V

    return-void
.end method

.method synthetic lambda$new$1$ru-stalker-soc-SkinView3D(Landroid/view/View;)V
    .locals 0

    .line 125
    iget p1, p0, Lru/stalker/soc/SkinView3D;->index:I

    add-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Lru/stalker/soc/SkinView3D;->show(I)V

    return-void
.end method

.method synthetic lambda$new$3$ru-stalker-soc-SkinView3D(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x2

    .line 175
    invoke-direct {p0, p1}, Lru/stalker/soc/SkinView3D;->setWeapon(I)V

    return-void
.end method

.method synthetic lambda$new$4$ru-stalker-soc-SkinView3D(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x3

    .line 176
    invoke-direct {p0, p1}, Lru/stalker/soc/SkinView3D;->setWeapon(I)V

    return-void
.end method

.method synthetic lambda$new$5$ru-stalker-soc-SkinView3D(Landroid/view/View;)V
    .locals 0

    .line 189
    invoke-direct {p0}, Lru/stalker/soc/SkinView3D;->onAction()V

    return-void
.end method

.method synthetic lambda$new$6$ru-stalker-soc-SkinView3D(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 0
    sub-int/2addr p6, p4

    if-lez p6, :cond_1

    sub-int/2addr p10, p8

    if-ne p6, p10, :cond_0

    goto :goto_0

    :cond_0
    int-to-float p3, p6

    const p4, 0x3f1eb852    # 0.62f

    mul-float/2addr p4, p3

    .line 199
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result p4

    const p5, 0x3ecccccd    # 0.4f

    mul-float/2addr p3, p5

    invoke-static {p3}, Ljava/lang/Math;->round(F)I

    move-result p3

    .line 200
    iget-object p5, p0, Lru/stalker/soc/SkinView3D;->loading:Landroid/widget/FrameLayout;

    invoke-direct {p0, p5, p4}, Lru/stalker/soc/SkinView3D;->setWidth(Landroid/view/View;I)V

    .line 201
    iget-object p5, p0, Lru/stalker/soc/SkinView3D;->hint:Landroid/widget/TextView;

    invoke-direct {p0, p5, p4}, Lru/stalker/soc/SkinView3D;->setWidth(Landroid/view/View;I)V

    .line 202
    iget-object p5, p0, Lru/stalker/soc/SkinView3D;->counter:Landroid/widget/TextView;

    invoke-direct {p0, p5, p4}, Lru/stalker/soc/SkinView3D;->setWidth(Landroid/view/View;I)V

    .line 203
    invoke-direct {p0, p1, p3}, Lru/stalker/soc/SkinView3D;->setWidth(Landroid/view/View;I)V

    .line 204
    invoke-virtual {p2}, Landroid/widget/TextView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 p3, 0x42600000    # 56.0f

    invoke-direct {p0, p3}, Lru/stalker/soc/SkinView3D;->px(F)I

    move-result p3

    sub-int/2addr p4, p3

    iput p4, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 205
    invoke-virtual {p2}, Landroid/widget/TextView;->requestLayout()V

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$onAction$8$ru-stalker-soc-SkinView3D()V
    .locals 0

    .line 332
    invoke-direct {p0}, Lru/stalker/soc/SkinView3D;->refreshAction()V

    return-void
.end method

.method synthetic lambda$onAction$9$ru-stalker-soc-SkinView3D()V
    .locals 2

    .line 332
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lru/stalker/soc/MpLobby$Plate;->setEnabled(Z)V

    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->action:Lru/stalker/soc/MpLobby$Plate;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Lru/stalker/soc/MpLobby$Plate;->setAlpha(F)V

    return-void
.end method

.method synthetic lambda$onShown$7$ru-stalker-soc-SkinView3D()V
    .locals 2

    .line 217
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->loading:Landroid/widget/FrameLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setVisibility(I)V

    return-void
.end method

.method release()V
    .locals 1

    .line 228
    iget-object v0, p0, Lru/stalker/soc/SkinView3D;->model:Lru/stalker/soc/ModelView;

    invoke-virtual {v0}, Lru/stalker/soc/ModelView;->release()V

    return-void
.end method
