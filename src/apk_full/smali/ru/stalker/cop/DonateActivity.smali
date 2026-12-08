.class public Lru/stalker/cop/DonateActivity;
.super Landroid/app/Activity;
.source "DonateActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/DonateActivity$Backdrop;,
        Lru/stalker/cop/DonateActivity$Btn;,
        Lru/stalker/cop/DonateActivity$Podium;,
        Lru/stalker/cop/DonateActivity$Crate;,
        Lru/stalker/cop/DonateActivity$Watcher;,
        Lru/stalker/cop/DonateActivity$RecentRow;,
        Lru/stalker/cop/DonateActivity$DonorRow;
    }
.end annotation


# static fields
.field static final AMBER:I = -0xf4ab8

.field static final BONE:I = -0x121c3a

.field static final BRASS:I = -0x365da6

.field static final DIM_BONE:I = -0x4c5772

.field static K:F = 0.0f

.field private static final MEDAL:[I

.field private static final MEDALLION:[[F

.field private static final PLAQUE:[[F

.field private static final REQ_PAY:I = 0x7

.field static final TIER:[I


# instance fields
.field private amount:I

.field private amounts:Landroid/widget/LinearLayout;

.field private board:Lorg/json/JSONObject;

.field private custom:Landroid/widget/EditText;

.field private error:Landroid/widget/TextView;

.field private form:Landroid/widget/LinearLayout;

.field private formScroll:Landroid/widget/ScrollView;

.field private go:Lru/stalker/cop/DonateActivity$Btn;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private kBoard:F

.field private kForm:F

.field private list:Landroid/widget/LinearLayout;

.field private me:Lorg/json/JSONObject;

.field private message:Landroid/widget/EditText;

.field private nameField:Landroid/widget/EditText;

.field private offset:I

.field private ownName:Z

.field private pendingId:Ljava/lang/String;

.field private podium:Lru/stalker/cop/DonateActivity$Podium;

.field private refits:I

.field private root:Landroid/widget/FrameLayout;

.field private showRecent:Z

.field private signLine:Landroid/widget/TextView;

.field private stats:Landroid/widget/TextView;

.field private tabRecent:Lru/stalker/cop/DonateActivity$Btn;

.field private tabTop:Lru/stalker/cop/DonateActivity$Btn;

.field private tierHint:Landroid/widget/TextView;

.field private final ui:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetform(Lru/stalker/cop/DonateActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetformScroll(Lru/stalker/cop/DonateActivity;)Landroid/widget/ScrollView;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/DonateActivity;->formScroll:Landroid/widget/ScrollView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetkBoard(Lru/stalker/cop/DonateActivity;)F
    .locals 0

    iget p0, p0, Lru/stalker/cop/DonateActivity;->kBoard:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetkForm(Lru/stalker/cop/DonateActivity;)F
    .locals 0

    iget p0, p0, Lru/stalker/cop/DonateActivity;->kForm:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrefits(Lru/stalker/cop/DonateActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/cop/DonateActivity;->refits:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetstats(Lru/stalker/cop/DonateActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/DonateActivity;->stats:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/cop/DonateActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/DonateActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputkForm(Lru/stalker/cop/DonateActivity;F)V
    .locals 0

    iput p1, p0, Lru/stalker/cop/DonateActivity;->kForm:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrefits(Lru/stalker/cop/DonateActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/cop/DonateActivity;->refits:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mavatar(Lru/stalker/cop/DonateActivity;Landroid/graphics/Canvas;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V
    .locals 0

    invoke-direct/range {p0 .. p7}, Lru/stalker/cop/DonateActivity;->avatar(Landroid/graphics/Canvas;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mbuild(Lru/stalker/cop/DonateActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->build()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpx(Lru/stalker/cop/DonateActivity;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetMEDAL()[I
    .locals 1

    sget-object v0, Lru/stalker/cop/DonateActivity;->MEDAL:[I

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetMEDALLION()[[F
    .locals 1

    sget-object v0, Lru/stalker/cop/DonateActivity;->MEDALLION:[[F

    return-object v0
.end method

.method static bridge synthetic -$$Nest$sfgetPLAQUE()[[F
    .locals 1

    sget-object v0, Lru/stalker/cop/DonateActivity;->PLAQUE:[[F

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 5

    const v0, -0x655852

    const v1, -0xb04712

    const v2, -0xb3269c

    const v3, -0x4a8301

    const v4, -0xd4dcd

    .line 49
    filled-new-array {v0, v1, v2, v3, v4}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/cop/DonateActivity;->TIER:[I

    const v0, -0x362c26

    const v1, -0x2f75b2

    .line 50
    filled-new-array {v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/cop/DonateActivity;->MEDAL:[I

    const/4 v0, 0x3

    .line 54
    new-array v1, v0, [F

    fill-array-data v1, :array_0

    new-array v2, v0, [F

    fill-array-data v2, :array_1

    new-array v0, v0, [F

    fill-array-data v0, :array_2

    filled-new-array {v1, v2, v0}, [[F

    move-result-object v0

    sput-object v0, Lru/stalker/cop/DonateActivity;->MEDALLION:[[F

    const/4 v0, 0x4

    .line 55
    new-array v1, v0, [F

    fill-array-data v1, :array_3

    new-array v2, v0, [F

    fill-array-data v2, :array_4

    new-array v0, v0, [F

    fill-array-data v0, :array_5

    filled-new-array {v1, v2, v0}, [[F

    move-result-object v0

    sput-object v0, Lru/stalker/cop/DonateActivity;->PLAQUE:[[F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 62
    sput v0, Lru/stalker/cop/DonateActivity;->K:F

    return-void

    :array_0
    .array-data 4
        0x3efd14e4    # 0.4943f
        0x3e7487fd    # 0.2388f
        0x3da8f5c3    # 0.0825f
    .end array-data

    :array_1
    .array-data 4
        0x3e1d2f1b    # 0.1535f
        0x3ec83127    # 0.391f
        0x3d858794    # 0.0652f
    .end array-data

    :array_2
    .array-data 4
        0x3f52fec5    # 0.8242f
        0x3edb573f    # 0.4284f
        0x3d7df3b6    # 0.062f
    .end array-data

    :array_3
    .array-data 4
        0x3ecb4396    # 0.397f
        0x3ee4dd2f    # 0.447f
        0x3f17ced9    # 0.593f
        0x3f0dd2f2    # 0.554f
    .end array-data

    :array_4
    .array-data 4
        0x3d872b02    # 0.066f
        0x3f0ed917    # 0.558f
        0x3e74bc6a    # 0.239f
        0x3f256042    # 0.646f
    .end array-data

    :array_5
    .array-data 4
        0x3f400000    # 0.75f
        0x3f143958    # 0.579f
        0x3f67ae14    # 0.905f
        0x3f2c49ba    # 0.673f
    .end array-data
.end method

.method public constructor <init>()V
    .locals 2

    .line 47
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 71
    invoke-static {}, Lru/stalker/cop/DonateActivity;->quietExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/DonateActivity;->io:Ljava/util/concurrent/ExecutorService;

    .line 72
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cop/DonateActivity;->ui:Landroid/os/Handler;

    const/16 v0, 0x1f4

    .line 75
    iput v0, p0, Lru/stalker/cop/DonateActivity;->amount:I

    return-void
.end method

.method static ago(J)Ljava/lang/String;
    .locals 5

    .line 1077
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sub-long/2addr v0, p0

    const-wide/16 p0, 0x3e8

    div-long/2addr v0, p0

    const-wide/16 p0, 0x0

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    const-wide/16 v0, 0x3c

    cmp-long v2, p0, v0

    if-gez v2, :cond_0

    .line 1078
    const-string p0, "\u0422\u041e\u041b\u042c\u041a\u041e \u0427\u0422\u041e"

    return-object p0

    :cond_0
    const-wide/16 v2, 0xe10

    cmp-long v4, p0, v2

    if-gez v4, :cond_1

    .line 1079
    div-long/2addr p0, v0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u041c\u0418\u041d \u041d\u0410\u0417\u0410\u0414"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-wide/32 v0, 0x15180

    cmp-long v4, p0, v0

    if-gez v4, :cond_2

    .line 1080
    div-long/2addr p0, v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " \u0427 \u041d\u0410\u0417\u0410\u0414"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1081
    :cond_2
    div-long/2addr p0, v0

    long-to-int v0, p0

    .line 1082
    const-string v1, "\u0414\u041d\u042f"

    const-string v2, "\u0414\u041d\u0415\u0419"

    const-string v3, "\u0414\u0415\u041d\u042c"

    invoke-static {v0, v3, v1, v2}, Lru/stalker/cop/DonateActivity;->plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p0, " "

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u041d\u0410\u0417\u0410\u0414"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private avatar(Landroid/graphics/Canvas;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V
    .locals 12

    .line 952
    const-string v0, "profile"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    move-object v1, p0

    move-object v0, p1

    move v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    .line 954
    invoke-static/range {v0 .. v7}, Lru/stalker/cop/MpHq;->drawAvatar(Landroid/graphics/Canvas;Landroid/content/Context;Lorg/json/JSONObject;FFFILandroid/graphics/Paint;)V

    return-void

    :cond_0
    move/from16 v8, p4

    move/from16 v9, p5

    move/from16 v10, p6

    move-object/from16 v11, p7

    .line 957
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 958
    new-instance v0, Landroid/graphics/LinearGradient;

    sub-float v2, v8, v9

    add-float v4, v8, v9

    const v6, -0xebedf1

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v5, -0xd4d8de

    move v3, p3

    move v1, p3

    invoke-direct/range {v0 .. v7}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 959
    invoke-virtual {p1, p3, v8, v9, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    const/4 v0, 0x0

    .line 960
    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 961
    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v0, 0x3dcccccd    # 0.1f

    mul-float/2addr v0, v9

    const/high16 v2, 0x3fc00000    # 1.5f

    .line 962
    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 963
    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 964
    invoke-virtual {p1, p3, v8, v9, v11}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 965
    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 966
    const-string v0, "nick"

    const-string v2, "?"

    invoke-virtual {p2, v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 967
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-virtual {p2, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p2

    sget-object v0, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {p2, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 968
    :goto_0
    invoke-virtual {v11}, Landroid/graphics/Paint;->getTextAlign()Landroid/graphics/Paint$Align;

    move-result-object p2

    .line 969
    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 970
    sget-object v0, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    const v0, 0x3f8ccccd    # 1.1f

    mul-float/2addr v0, v9

    .line 971
    invoke-virtual {v11, v0}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 972
    invoke-virtual {v11, v10}, Landroid/graphics/Paint;->setColor(I)V

    const v0, 0x3ec28f5c    # 0.38f

    mul-float/2addr v0, v9

    add-float/2addr v0, v8

    .line 973
    invoke-virtual {p1, v2, p3, v0, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 974
    invoke-virtual {v11, p2}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    return-void
.end method

.method private bindBoard()V
    .locals 5

    .line 358
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    const-string v1, "stats"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    .line 359
    :cond_0
    const-string v2, "donors"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    :goto_0
    invoke-direct {p0, v0}, Lru/stalker/cop/DonateActivity;->countUp(I)V

    .line 360
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    const-string v2, "amounts"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 361
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_2

    .line 362
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    new-array v3, v2, [I

    :goto_1
    if-ge v1, v2, :cond_1

    .line 363
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optInt(I)I

    move-result v4

    aput v4, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 364
    :cond_1
    invoke-direct {p0, v3}, Lru/stalker/cop/DonateActivity;->buildAmounts([I)V

    .line 366
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->podium:Lru/stalker/cop/DonateActivity$Podium;

    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    const-string v2, "top"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    invoke-virtual {v0, v1}, Lru/stalker/cop/DonateActivity$Podium;->set(Lorg/json/JSONArray;)V

    .line 367
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->bindList()V

    .line 368
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->refreshGo()V

    return-void
.end method

.method private bindList()V
    .locals 10

    .line 388
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->tabTop:Lru/stalker/cop/DonateActivity$Btn;

    iget-boolean v1, p0, Lru/stalker/cop/DonateActivity;->showRecent:Z

    const v2, 0x7f010438

    const v3, 0x7f010437

    if-eqz v1, :cond_0

    move v1, v3

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Lru/stalker/cop/DonateActivity$Btn;->setImage(I)V

    .line 389
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->tabRecent:Lru/stalker/cop/DonateActivity$Btn;

    iget-boolean v1, p0, Lru/stalker/cop/DonateActivity;->showRecent:Z

    if-eqz v1, :cond_1

    goto :goto_1

    :cond_1
    move v2, v3

    :goto_1
    invoke-virtual {v0, v2}, Lru/stalker/cop/DonateActivity$Btn;->setImage(I)V

    .line 390
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 391
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    if-nez v0, :cond_2

    goto/16 :goto_7

    .line 392
    :cond_2
    iget-boolean v1, p0, Lru/stalker/cop/DonateActivity;->showRecent:Z

    if-eqz v1, :cond_3

    const-string v1, "recent"

    goto :goto_2

    :cond_3
    const-string v1, "top"

    :goto_2
    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    if-eqz v0, :cond_b

    .line 393
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-nez v1, :cond_4

    goto/16 :goto_8

    .line 398
    :cond_4
    iget-boolean v1, p0, Lru/stalker/cop/DonateActivity;->showRecent:Z

    const/4 v2, 0x0

    const/4 v4, 0x1

    if-nez v1, :cond_5

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_5

    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    const-string v5, "total"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 399
    :cond_5
    :goto_3
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v5, -0x1

    if-ge v2, v1, :cond_9

    .line 400
    invoke-virtual {v0, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    if-nez v1, :cond_6

    goto :goto_6

    .line 402
    :cond_6
    iget-boolean v6, p0, Lru/stalker/cop/DonateActivity;->showRecent:Z

    if-eqz v6, :cond_7

    new-instance v6, Lru/stalker/cop/DonateActivity$RecentRow;

    invoke-direct {v6, p0, p0, v1}, Lru/stalker/cop/DonateActivity$RecentRow;-><init>(Lru/stalker/cop/DonateActivity;Landroid/content/Context;Lorg/json/JSONObject;)V

    goto :goto_4

    :cond_7
    new-instance v6, Lru/stalker/cop/DonateActivity$DonorRow;

    invoke-direct {v6, p0, p0, v1, v4}, Lru/stalker/cop/DonateActivity$DonorRow;-><init>(Lru/stalker/cop/DonateActivity;Landroid/content/Context;Lorg/json/JSONObject;I)V

    .line 403
    :goto_4
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    .line 404
    iget-boolean v8, p0, Lru/stalker/cop/DonateActivity;->showRecent:Z

    if-eqz v8, :cond_8

    const-string v8, ""

    const-string v9, "message"

    invoke-virtual {v1, v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_8

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_8

    const/high16 v1, 0x42800000    # 64.0f

    goto :goto_5

    :cond_8
    const/high16 v1, 0x42380000    # 46.0f

    :goto_5
    invoke-direct {p0, v1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v1

    invoke-direct {v7, v5, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 405
    invoke-direct {p0, v1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v1

    iput v1, v7, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 406
    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_6
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 408
    :cond_9
    iget-boolean v1, p0, Lru/stalker/cop/DonateActivity;->showRecent:Z

    if-nez v1, :cond_a

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v2, 0x32

    if-lt v1, v2, :cond_a

    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v1

    rem-int/2addr v1, v2

    if-nez v1, :cond_a

    .line 409
    new-instance v1, Lru/stalker/cop/DonateActivity$Btn;

    const-string v2, "\u041f\u041e\u041a\u0410\u0417\u0410\u0422\u042c \u0415\u0429\u0401"

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {v1, p0, v3, v2, v4}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    .line 410
    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda13;-><init>(Lru/stalker/cop/DonateActivity;Lorg/json/JSONArray;)V

    invoke-virtual {v1, v2}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 411
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->list:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42080000    # 34.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_a
    :goto_7
    return-void

    .line 394
    :cond_b
    :goto_8
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->list:Landroid/widget/LinearLayout;

    sget-object v5, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v6, 0x3d23d70a    # 0.04f

    const-string v2, "\u041f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u043e \u2014 \u0441\u0442\u0430\u043d\u044c\u0442\u0435 \u043f\u0435\u0440\u0432\u044b\u043c \u043d\u0430 \u0434\u043e\u0441\u043a\u0435!"

    const/high16 v3, 0x41500000    # 13.0f

    const v4, -0x4c5772

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private bindSign()V
    .locals 5

    .line 459
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->me:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v2, p0, Lru/stalker/cop/DonateActivity;->ownName:Z

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    move v2, v1

    :goto_0
    if-eqz v0, :cond_2

    .line 461
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->signLine:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 462
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->signLine:Landroid/widget/TextView;

    if-eqz v2, :cond_1

    iget-object v3, p0, Lru/stalker/cop/DonateActivity;->me:Lorg/json/JSONObject;

    const-string v4, "nick"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  \u00b7  \u0418\u0417 \u00ab\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u041e\u0412\u00bb  \u00b7  \u041f\u041e\u0414\u041f\u0418\u0421\u0410\u0422\u042c\u0421\u042f \u0418\u041d\u0410\u0427\u0415 \u203a"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_1

    .line 463
    :cond_1
    const-string v3, "\u2039  \u041f\u041e\u0414\u041f\u0418\u0421\u0410\u0422\u042c\u0421\u042f \u041d\u0418\u041a\u041e\u041c \u0418\u0417 \u00ab\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u041e\u0412\u00bb"

    .line 462
    :goto_1
    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 465
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->nameField:Landroid/widget/EditText;

    if-eqz v2, :cond_3

    const/16 v1, 0x8

    :cond_3
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setVisibility(I)V

    .line 466
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->refreshGo()V

    return-void
.end method

.method private build()V
    .locals 18

    move-object/from16 v0, p0

    .line 109
    iget v1, v0, Lru/stalker/cop/DonateActivity;->kBoard:F

    sput v1, Lru/stalker/cop/DonateActivity;->K:F

    .line 110
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->root:Landroid/widget/FrameLayout;

    .line 111
    const-string v2, "cop"

    invoke-static {v0, v2}, Lru/stalker/hub/Skin;->backdrop(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    invoke-static {}, Lru/stalker/cop/DonateActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->root:Landroid/widget/FrameLayout;

    new-instance v2, Lru/stalker/cop/DonateActivity$Backdrop;

    invoke-direct {v2, v0}, Lru/stalker/cop/DonateActivity$Backdrop;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lru/stalker/cop/DonateActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 113
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x0

    .line 114
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 115
    invoke-direct {v0, v1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v4

    invoke-direct {v0, v1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v1

    invoke-direct {v0, v3}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    invoke-virtual {v6, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 116
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cop/DonateActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v6, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 119
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 120
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 121
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 122
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v11, 0x10

    .line 123
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 124
    new-instance v1, Lru/stalker/cop/DonateActivity$Btn;

    const-string v2, "\u2039  \u041d\u0410\u0417\u0410\u0414"

    const/high16 v3, 0x41300000    # 11.0f

    const v4, 0x7f01042c

    invoke-direct {v1, v0, v4, v2, v3}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    .line 125
    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda15;-><init>(Lru/stalker/cop/DonateActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 126
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42d00000    # 104.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    const/high16 v4, 0x42100000    # 36.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 127
    new-instance v12, Landroid/widget/LinearLayout;

    invoke-direct {v12, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 128
    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v13, 0x41400000    # 12.0f

    .line 129
    invoke-direct {v0, v13}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v1

    invoke-virtual {v12, v1, v7, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 130
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3dcccccd    # 0.1f

    const-string v1, "\u0414\u041e\u0421\u041a\u0410 \u041f\u041e\u0414\u0414\u0415\u0420\u0416\u041a\u0418"

    const/high16 v2, 0x41c80000    # 25.0f

    const v3, -0x121c3a

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v14, 0x40c00000    # 6.0f

    .line 131
    invoke-direct {v0, v14}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v0, v15}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    int-to-float v3, v3

    const/4 v4, 0x0

    const/high16 v5, -0x1a000000

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 132
    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v1, v4

    .line 133
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    move v2, v5

    const v5, 0x3e0f5c29    # 0.14f

    move v3, v1

    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u0435\u043c\u2026"

    move/from16 v16, v2

    const/high16 v2, 0x41300000    # 11.0f

    move/from16 v17, v3

    const v3, -0xf4ab8

    move/from16 v13, v16

    move/from16 v11, v17

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->stats:Landroid/widget/TextView;

    const/high16 v2, 0x40800000    # 4.0f

    .line 134
    invoke-direct {v0, v2}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3, v11, v11, v13}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 135
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->stats:Landroid/widget/TextView;

    invoke-virtual {v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 136
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v7, v3, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v12, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 137
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 138
    new-instance v1, Lru/stalker/cop/DonateActivity$Podium;

    invoke-direct {v1, v0, v0}, Lru/stalker/cop/DonateActivity$Podium;-><init>(Lru/stalker/cop/DonateActivity;Landroid/content/Context;)V

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->podium:Lru/stalker/cop/DonateActivity$Podium;

    .line 139
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x43440000    # 196.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v4

    const/4 v10, -0x1

    invoke-direct {v1, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 140
    invoke-direct {v0, v2}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 141
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->podium:Lru/stalker/cop/DonateActivity$Podium;

    invoke-virtual {v8, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 142
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 143
    invoke-virtual {v1, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 144
    new-instance v2, Lru/stalker/cop/DonateActivity$Btn;

    const v4, 0x7f010438

    const-string v5, "\u041b\u0423\u0427\u0428\u0418\u0415"

    const/high16 v12, 0x41380000    # 11.5f

    invoke-direct {v2, v0, v4, v5, v12}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    iput-object v2, v0, Lru/stalker/cop/DonateActivity;->tabTop:Lru/stalker/cop/DonateActivity$Btn;

    .line 145
    new-instance v2, Lru/stalker/cop/DonateActivity$Btn;

    const v4, 0x7f010437

    const-string v5, "\u041f\u041e\u0421\u041b\u0415\u0414\u041d\u0418\u0415"

    invoke-direct {v2, v0, v4, v5, v12}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    iput-object v2, v0, Lru/stalker/cop/DonateActivity;->tabRecent:Lru/stalker/cop/DonateActivity$Btn;

    .line 146
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->tabTop:Lru/stalker/cop/DonateActivity$Btn;

    new-instance v4, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda16;

    invoke-direct {v4, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cop/DonateActivity;)V

    invoke-virtual {v2, v4}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->tabRecent:Lru/stalker/cop/DonateActivity$Btn;

    new-instance v4, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda17;

    invoke-direct {v4, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda17;-><init>(Lru/stalker/cop/DonateActivity;)V

    invoke-virtual {v2, v4}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 148
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x43000000    # 128.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v5

    const/high16 v12, 0x42000000    # 32.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    invoke-direct {v2, v5, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 149
    invoke-direct {v0, v14}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 150
    iget-object v3, v0, Lru/stalker/cop/DonateActivity;->tabTop:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 151
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->tabRecent:Lru/stalker/cop/DonateActivity$Btn;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v4}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v4

    invoke-direct {v0, v12}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 152
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 154
    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 155
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/cop/DonateActivity;->list:Landroid/widget/LinearLayout;

    .line 156
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 157
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->list:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 158
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v10, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 159
    invoke-direct {v0, v14}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 160
    invoke-virtual {v8, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 161
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3f147ae1    # 0.58f

    invoke-direct {v1, v7, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 164
    iget v1, v0, Lru/stalker/cop/DonateActivity;->kForm:F

    sput v1, Lru/stalker/cop/DonateActivity;->K:F

    .line 165
    new-instance v8, Lru/stalker/cop/DonateActivity$Crate;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {v0, v1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    invoke-direct {v8, v0, v2}, Lru/stalker/cop/DonateActivity$Crate;-><init>(Landroid/content/Context;I)V

    .line 166
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->formScroll:Landroid/widget/ScrollView;

    .line 167
    invoke-virtual {v1, v7}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 168
    invoke-virtual {v1, v9}, Landroid/widget/ScrollView;->setFillViewport(Z)V

    .line 169
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v2, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    .line 170
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 171
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    const/16 v3, 0x10

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 172
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 173
    invoke-virtual {v8, v1}, Lru/stalker/cop/DonateActivity$Crate;->addView(Landroid/view/View;)V

    .line 174
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3da3d70a    # 0.08f

    const-string v1, "\u041f\u041e\u0414\u0414\u0415\u0420\u0416\u0410\u0422\u042c \u041f\u0420\u041e\u0415\u041a\u0422"

    const/high16 v2, 0x41a80000    # 21.0f

    const v3, -0x121c3a

    const/4 v12, -0x2

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x40a00000    # 5.0f

    .line 175
    invoke-direct {v0, v2}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    int-to-float v2, v2

    invoke-direct {v0, v15}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v2, v11, v3, v13}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 176
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 177
    sget-object v4, Lru/stalker/cop/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v5, 0x3ca3d70a    # 0.02f

    const-string v1, "\u041a\u0430\u0436\u0434\u044b\u0439 \u0434\u043e\u043d\u0430\u0442 \u2014 \u043d\u0430 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f, \u043d\u043e\u0432\u044b\u0435 \u043f\u043e\u0440\u0442\u044b \u0438 \u0441\u0435\u0440\u0432\u0435\u0440\u044b \u0434\u043b\u044f \u0441\u0435\u0442\u0435\u0432\u043e\u0439 \u0438\u0433\u0440\u044b. \u0418\u043c\u044f \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u043d\u0430 \u0434\u043e\u0441\u043a\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0438."

    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x4c5772

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    .line 179
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 180
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 181
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    const-string v2, "\u0421\u0423\u041c\u041c\u0410"

    invoke-direct {v0, v2}, Lru/stalker/cop/DonateActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 182
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->amounts:Landroid/widget/LinearLayout;

    .line 183
    invoke-virtual {v1, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 184
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->amounts:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 185
    const-string v1, "\u0421\u0432\u043e\u044f \u0441\u0443\u043c\u043c\u0430, \u20bd"

    const/4 v2, 0x2

    const/4 v9, 0x6

    invoke-direct {v0, v1, v2, v9}, Lru/stalker/cop/DonateActivity;->field(Ljava/lang/String;II)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->custom:Landroid/widget/EditText;

    .line 186
    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda18;

    invoke-direct {v2, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda18;-><init>(Lru/stalker/cop/DonateActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 187
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->custom:Landroid/widget/EditText;

    new-instance v2, Lru/stalker/cop/DonateActivity$Watcher;

    new-instance v3, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda19;

    invoke-direct {v3, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda19;-><init>(Lru/stalker/cop/DonateActivity;)V

    invoke-direct {v2, v3}, Lru/stalker/cop/DonateActivity$Watcher;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 194
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x42180000    # 38.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    invoke-direct {v1, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 195
    invoke-direct {v0, v14}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 196
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/cop/DonateActivity;->custom:Landroid/widget/EditText;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 197
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    const-string v2, "\u041f\u041e\u0414\u041f\u0418\u0421\u042c \u041d\u0410 \u0414\u041e\u0421\u041a\u0415"

    invoke-direct {v0, v2}, Lru/stalker/cop/DonateActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 198
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3d75c28f    # 0.06f

    const-string v1, ""

    const/high16 v2, 0x41500000    # 13.0f

    const v3, -0xf4ab8

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->signLine:Landroid/widget/TextView;

    const/16 v13, 0x8

    .line 199
    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 200
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->signLine:Landroid/widget/TextView;

    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda20;

    invoke-direct {v2, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cop/DonateActivity;)V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->signLine:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/16 v1, 0x2001

    const/16 v2, 0x18

    .line 202
    const-string v3, "\u041a\u0430\u043a \u0432\u0430\u0441 \u043f\u043e\u0434\u043f\u0438\u0441\u0430\u0442\u044c"

    invoke-direct {v0, v3, v1, v2}, Lru/stalker/cop/DonateActivity;->field(Ljava/lang/String;II)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->nameField:Landroid/widget/EditText;

    .line 203
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v11}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v4

    invoke-direct {v3, v10, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    const-string v2, "\u041f\u041e\u0416\u0415\u041b\u0410\u041d\u0418\u0415 (\u041f\u041e \u0416\u0415\u041b\u0410\u041d\u0418\u042e)"

    invoke-direct {v0, v2}, Lru/stalker/cop/DonateActivity;->caption(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v1, 0x24001

    const/16 v2, 0xf0

    .line 205
    const-string v3, "\u041f\u0430\u0440\u0430 \u0441\u043b\u043e\u0432 \u0440\u0430\u0437\u0440\u0430\u0431\u043e\u0442\u0447\u0438\u043a\u0430\u043c"

    invoke-direct {v0, v3, v1, v2}, Lru/stalker/cop/DonateActivity;->field(Ljava/lang/String;II)Landroid/widget/EditText;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->message:Landroid/widget/EditText;

    const/4 v2, 0x3

    .line 206
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMaxLines(I)V

    .line 207
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->message:Landroid/widget/EditText;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3da3d70a    # 0.08f

    const-string v1, ""

    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0x4c5772

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->tierHint:Landroid/widget/TextView;

    .line 209
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 210
    invoke-direct {v0, v2}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 211
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/cop/DonateActivity;->tierHint:Landroid/widget/TextView;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    new-instance v1, Lru/stalker/cop/DonateActivity$Btn;

    const-string v2, ""

    const/high16 v3, 0x41980000    # 19.0f

    const v4, 0x7f01042e

    invoke-direct {v1, v0, v4, v2, v3}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    .line 213
    const-string v2, "\u041e\u041f\u041b\u0410\u0422\u0410 \u041a\u0410\u0420\u0422\u041e\u0419 \u0418\u041b\u0418 \u0427\u0415\u0420\u0415\u0417 \u0421\u0411\u041f"

    iput-object v2, v1, Lru/stalker/cop/DonateActivity$Btn;->sub:Ljava/lang/String;

    .line 214
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda21;

    invoke-direct {v2, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda21;-><init>(Lru/stalker/cop/DonateActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42780000    # 62.0f

    invoke-direct {v0, v2}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    invoke-direct {v1, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 216
    invoke-direct {v0, v14}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 217
    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    iget-object v3, v0, Lru/stalker/cop/DonateActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v2, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 218
    sget-object v4, Lru/stalker/cop/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v5, 0x3ca3d70a    # 0.02f

    const-string v1, ""

    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x85a4

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/DonateActivity;->error:Landroid/widget/TextView;

    .line 219
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 220
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->error:Landroid/widget/TextView;

    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 221
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    iget-object v2, v0, Lru/stalker/cop/DonateActivity;->error:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 222
    new-array v1, v9, [I

    fill-array-data v1, :array_0

    invoke-direct {v0, v1}, Lru/stalker/cop/DonateActivity;->buildAmounts([I)V

    .line 223
    iget v1, v0, Lru/stalker/cop/DonateActivity;->kBoard:F

    sput v1, Lru/stalker/cop/DonateActivity;->K:F

    .line 224
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3ed70a3d    # 0.42f

    invoke-direct {v1, v7, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 225
    invoke-direct {v0, v2}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 226
    invoke-virtual {v6, v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 228
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Lru/stalker/cop/DonateActivity;->setContentView(Landroid/view/View;)V

    .line 229
    invoke-direct {v0}, Lru/stalker/cop/DonateActivity;->hideBars()V

    .line 230
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1e

    if-lt v1, v2, :cond_0

    .line 231
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->root:Landroid/widget/FrameLayout;

    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda22;

    invoke-direct {v2}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda22;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 235
    :cond_0
    iget-object v1, v0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    if-eqz v1, :cond_1

    invoke-direct {v0}, Lru/stalker/cop/DonateActivity;->bindBoard()V

    .line 236
    :cond_1
    invoke-direct {v0}, Lru/stalker/cop/DonateActivity;->refreshGo()V

    .line 237
    invoke-direct {v0}, Lru/stalker/cop/DonateActivity;->bindSign()V

    .line 238
    invoke-direct {v0}, Lru/stalker/cop/DonateActivity;->fitForm()V

    return-void

    nop

    :array_0
    .array-data 4
        0x64
        0xc8
        0x1f4
        0x3e8
        0x7d0
        0x1388
    .end array-data
.end method

.method private buildAmounts([I)V
    .locals 12

    .line 418
    sget v0, Lru/stalker/cop/DonateActivity;->K:F

    .line 419
    iget v1, p0, Lru/stalker/cop/DonateActivity;->kForm:F

    sput v1, Lru/stalker/cop/DonateActivity;->K:F

    .line 420
    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->amounts:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    .line 422
    :goto_0
    array-length v4, p1

    if-ge v3, v4, :cond_3

    .line 423
    rem-int/lit8 v4, v3, 0x3

    const/high16 v5, 0x40a00000    # 5.0f

    const/4 v6, -0x1

    if-nez v4, :cond_0

    .line 424
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 425
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 426
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x42180000    # 38.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v8

    invoke-direct {v7, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 427
    invoke-direct {p0, v5}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v8

    iput v8, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 428
    iget-object v8, p0, Lru/stalker/cop/DonateActivity;->amounts:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 430
    :cond_0
    aget v7, p1, v3

    .line 431
    new-instance v8, Lru/stalker/cop/DonateActivity$Btn;

    iget v9, p0, Lru/stalker/cop/DonateActivity;->amount:I

    if-ne v7, v9, :cond_1

    const v9, 0x7f01042b

    goto :goto_1

    :cond_1
    const v9, 0x7f01042a

    :goto_1
    int-to-long v10, v7

    invoke-static {v10, v11}, Lru/stalker/cop/DonateActivity;->money(J)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " \u20bd"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/high16 v11, 0x41600000    # 14.0f

    invoke-direct {v8, p0, v9, v10, v11}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    .line 432
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v8, v9}, Lru/stalker/cop/DonateActivity$Btn;->setTag(Ljava/lang/Object;)V

    .line 433
    new-instance v9, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda0;

    invoke-direct {v9, p0, v7}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/DonateActivity;I)V

    invoke-virtual {v8, v9}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 439
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v6, 0x2

    if-eq v4, v6, :cond_2

    .line 440
    invoke-direct {p0, v5}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v4

    iput v4, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 441
    :cond_2
    invoke-virtual {v1, v8, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 443
    :cond_3
    sput v0, Lru/stalker/cop/DonateActivity;->K:F

    return-void
.end method

.method private caption(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 6

    .line 1052
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3e4ccccd    # 0.2f

    const/high16 v2, 0x41200000    # 10.0f

    const v3, -0x365da6

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v1, 0x41200000    # 10.0f

    .line 1053
    invoke-direct {p0, v1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {p1, v3, v1, v3, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method static contentHeight(Landroid/widget/LinearLayout;)I
    .locals 5

    .line 264
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingTop()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getPaddingBottom()I

    move-result v1

    add-int/2addr v0, v1

    const/4 v1, 0x0

    .line 265
    :goto_0
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 266
    invoke-virtual {p0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 267
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v3

    const/16 v4, 0x8

    if-ne v3, v4, :cond_0

    goto :goto_1

    .line 268
    :cond_0
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 269
    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    iget v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    add-int/2addr v2, v4

    iget v3, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    add-int/2addr v2, v3

    add-int/2addr v0, v2

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private countUp(I)V
    .locals 4

    .line 373
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 374
    iget-object v2, p0, Lru/stalker/cop/DonateActivity;->ui:Landroid/os/Handler;

    const-string v3, "count"

    invoke-virtual {v2, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 375
    new-instance v2, Lru/stalker/cop/DonateActivity$2;

    invoke-direct {v2, p0, v0, v1, p1}, Lru/stalker/cop/DonateActivity$2;-><init>(Lru/stalker/cop/DonateActivity;JI)V

    .line 384
    iget-object p1, p0, Lru/stalker/cop/DonateActivity;->ui:Landroid/os/Handler;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    invoke-virtual {p1, v2, v3, v0, v1}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    return-void
.end method

.method private donate()V
    .locals 10

    .line 490
    const-string v0, "id"

    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->error:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 491
    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->me:Lorg/json/JSONObject;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-boolean v3, p0, Lru/stalker/cop/DonateActivity;->ownName:Z

    if-nez v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    move v3, v2

    .line 492
    :goto_0
    const-string v4, "nick"

    if-eqz v3, :cond_1

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_1
    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->nameField:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    :goto_1
    const/4 v5, 0x2

    if-nez v3, :cond_2

    .line 493
    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v6, v5, :cond_2

    .line 494
    const-string v0, "\u041f\u0440\u0435\u0434\u0441\u0442\u0430\u0432\u044c\u0442\u0435\u0441\u044c \u2014 \u0442\u0430\u043a \u0432\u0430\u0441 \u043f\u043e\u0434\u043f\u0438\u0448\u0443\u0442 \u043d\u0430 \u0434\u043e\u0441\u043a\u0435 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0438"

    invoke-direct {p0, v0}, Lru/stalker/cop/DonateActivity;->showError(Ljava/lang/String;)V

    .line 495
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->nameField:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->requestFocus()Z

    return-void

    .line 498
    :cond_2
    iget-object v6, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    const/16 v7, 0x32

    if-nez v6, :cond_3

    goto :goto_2

    :cond_3
    const-string v8, "min"

    invoke-virtual {v6, v8, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v7

    :goto_2
    iget-object v6, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    const v8, 0xc350

    if-nez v6, :cond_4

    goto :goto_3

    :cond_4
    const-string v9, "max"

    invoke-virtual {v6, v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    .line 499
    :goto_3
    iget v6, p0, Lru/stalker/cop/DonateActivity;->amount:I

    if-lt v6, v7, :cond_7

    if-le v6, v8, :cond_5

    goto :goto_4

    .line 503
    :cond_5
    iget-object v6, p0, Lru/stalker/cop/DonateActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v6, v2}, Lru/stalker/cop/DonateActivity$Btn;->setEnabled(Z)V

    .line 504
    iget-object v2, p0, Lru/stalker/cop/DonateActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    const v6, 0x3f19999a    # 0.6f

    invoke-virtual {v2, v6}, Lru/stalker/cop/DonateActivity$Btn;->setAlpha(F)V

    .line 505
    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    .line 507
    :try_start_0
    const-string v6, "rub"

    iget v7, p0, Lru/stalker/cop/DonateActivity;->amount:I

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 508
    invoke-virtual {v2, v4, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 509
    const-string v1, "pv"

    invoke-virtual {v2, v1, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 510
    const-string v1, "message"

    iget-object v4, p0, Lru/stalker/cop/DonateActivity;->message:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 511
    const-string v1, "game"

    const-string v4, "cop"

    invoke-virtual {v2, v1, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v3, :cond_6

    .line 512
    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->me:Lorg/json/JSONObject;

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 514
    :catch_0
    :cond_6
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0, v2}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda11;-><init>(Lru/stalker/cop/DonateActivity;Lorg/json/JSONObject;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_7
    :goto_4
    int-to-long v0, v8

    .line 500
    invoke-static {v0, v1}, Lru/stalker/cop/DonateActivity;->money(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u0443\u043c\u043c\u0430 \u2014 \u043e\u0442 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0434\u043e "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u20bd"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cop/DonateActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method private field(Ljava/lang/String;II)Landroid/widget/EditText;
    .locals 2

    .line 1033
    new-instance v0, Landroid/widget/EditText;

    invoke-direct {v0, p0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1034
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    const p1, -0x664c5772

    .line 1035
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setHintTextColor(I)V

    const p1, -0x121c3a

    .line 1036
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTextColor(I)V

    .line 1037
    sget-object p1, Lru/stalker/cop/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 1038
    sget v1, Lru/stalker/cop/DonateActivity;->K:F

    mul-float/2addr v1, p1

    const/4 p1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 1039
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setInputType(I)V

    const/high16 p2, 0x12000000

    .line 1040
    invoke-virtual {v0, p2}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1041
    new-array p1, p1, [Landroid/text/InputFilter;

    new-instance p2, Landroid/text/InputFilter$LengthFilter;

    invoke-direct {p2, p3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    const/4 p3, 0x0

    aput-object p2, p1, p3

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    const/high16 p1, 0x41200000    # 10.0f

    .line 1042
    invoke-direct {p0, p1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result p2

    const/high16 p3, 0x40c00000    # 6.0f

    invoke-direct {p0, p3}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v1

    invoke-direct {p0, p1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result p1

    invoke-direct {p0, p3}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result p3

    invoke-virtual {v0, p2, v1, p1, p3}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 1043
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const p2, -0x73f5f7fa

    .line 1044
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 1045
    invoke-direct {p0, p2}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result p2

    const p3, -0x365da6

    const/16 v1, 0x99

    invoke-static {p3, v1}, Lru/stalker/cop/MpLobby;->tint(II)I

    move-result p3

    invoke-virtual {p1, p2, p3}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 1046
    invoke-direct {p0, p2}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1047
    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private fitForm()V
    .locals 3

    .line 246
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->form:Landroid/widget/LinearLayout;

    .line 247
    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/DonateActivity$1;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/DonateActivity$1;-><init>(Lru/stalker/cop/DonateActivity;Landroid/view/View;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method static fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 3

    const/4 v0, 0x1

    .line 288
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 289
    invoke-virtual {p0, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 290
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    .line 291
    new-instance v1, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda7;-><init>(Landroid/widget/TextView;F)V

    .line 300
    new-instance v0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, v1}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda8;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 301
    new-instance v0, Lru/stalker/cop/DonateActivity$Watcher;

    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0, v1}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda9;-><init>(Landroid/widget/TextView;Ljava/lang/Runnable;)V

    invoke-direct {v0, v2}, Lru/stalker/cop/DonateActivity$Watcher;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    return-object p0
.end method

.method static fitPanel(IIFF)F
    .locals 2

    if-lez p0, :cond_2

    if-gtz p1, :cond_0

    goto :goto_0

    :cond_0
    int-to-float v0, p1

    const v1, 0x3f7851ec    # 0.97f

    mul-float/2addr v0, v1

    int-to-float v1, p0

    div-float/2addr v0, v1

    if-gt p0, p1, :cond_1

    const p0, 0x3f851eb8    # 1.04f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_1

    goto :goto_0

    :cond_1
    const p0, 0x3fa66666    # 1.3f

    mul-float/2addr p3, p0

    const p0, 0x3fb33333    # 1.4f

    .line 279
    invoke-static {p0, p3}, Ljava/lang/Math;->min(FF)F

    move-result p0

    mul-float/2addr p2, v0

    invoke-static {p0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const p1, 0x3ee66666    # 0.45f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0

    :cond_2
    :goto_0
    return p2
.end method

.method static fitScale(Landroid/content/Context;F)F
    .locals 2

    .line 66
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    .line 67
    iget v0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v1, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, p0

    const/high16 p0, 0x41000000    # 8.0f

    sub-float/2addr v0, p0

    div-float/2addr v0, p1

    const/high16 p0, 0x3f800000    # 1.0f

    .line 68
    invoke-static {p0, v0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const p1, 0x3f0ccccd    # 0.55f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method private hideBars()V
    .locals 0

    .line 1098
    invoke-static {p0}, Lru/stalker/cop/DonateActivity;->immersive(Landroid/app/Activity;)V

    return-void
.end method

.method static immersive(Landroid/app/Activity;)V
    .locals 4

    .line 1105
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    const/16 v0, 0x400

    .line 1106
    invoke-virtual {p0, v0}, Landroid/view/Window;->addFlags(I)V

    .line 1107
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/16 v2, 0x1e

    if-lt v0, v1, :cond_1

    .line 1109
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 1111
    :goto_0
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 1112
    iget v3, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    if-eq v3, v0, :cond_1

    .line 1113
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 1114
    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1117
    :cond_1
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v0, v2, :cond_3

    const/4 v0, 0x0

    .line 1118
    invoke-virtual {p0, v0}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 1119
    invoke-virtual {p0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 1121
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v0

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v1

    or-int/2addr v0, v1

    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v0, 0x2

    .line 1122
    invoke-interface {p0, v0}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_2
    return-void

    .line 1125
    :cond_3
    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    const/16 v0, 0x1706

    invoke-virtual {p0, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method static intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;
    .locals 2

    .line 93
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cop/DonateActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-nez p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string p1, "shop"

    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$build$7(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 2

    .line 232
    invoke-static {}, Landroid/view/WindowInsets$Type;->ime()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Insets;->bottom:I

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v1, v1, v0}, Landroid/view/View;->setPadding(IIII)V

    return-object p1
.end method

.method static synthetic lambda$fitLine$10(Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0

    .line 301
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$fitLine$8(Landroid/widget/TextView;F)V
    .locals 3

    .line 292
    invoke-virtual {p0}, Landroid/widget/TextView;->getWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundPaddingLeft()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/TextView;->getCompoundPaddingRight()I

    move-result v1

    sub-int/2addr v0, v1

    int-to-float v0, v0

    const/4 v1, 0x0

    cmpg-float v1, v0, v1

    if-gtz v1, :cond_0

    goto :goto_0

    .line 294
    :cond_0
    new-instance v1, Landroid/text/TextPaint;

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    .line 295
    invoke-virtual {v1, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 296
    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v1

    cmpl-float v2, v1, v0

    if-lez v2, :cond_1

    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr v2, p1

    mul-float/2addr p1, v0

    div-float/2addr p1, v1

    const v0, 0x3f7851ec    # 0.97f

    mul-float/2addr p1, v0

    .line 297
    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 298
    :cond_1
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result v0

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v1, 0x3f000000    # 0.5f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p0, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_2
    :goto_0
    return-void
.end method

.method static synthetic lambda$fitLine$9(Ljava/lang/Runnable;Landroid/view/View;IIIIIIII)V
    .locals 0

    sub-int/2addr p4, p2

    sub-int/2addr p8, p6

    if-eq p4, p8, :cond_0

    .line 300
    invoke-virtual {p1, p0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    :cond_0
    return-void
.end method

.method private lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;
    .locals 0

    .line 1089
    invoke-static/range {p0 .. p5}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    .line 1090
    sget p3, Lru/stalker/cop/DonateActivity;->K:F

    mul-float/2addr p2, p3

    const/4 p3, 0x1

    invoke-virtual {p1, p3, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    return-object p1
.end method

.method private load()V
    .locals 3

    .line 318
    iget v0, p0, Lru/stalker/cop/DonateActivity;->offset:I

    .line 319
    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/DonateActivity;I)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private loadMe()V
    .locals 2

    .line 343
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/DonateActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private static match()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 1095
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method static money(J)Ljava/lang/String;
    .locals 1

    .line 1066
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%,d"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2c

    const/16 v0, 0x20

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1069
    rem-int/lit8 v0, p0, 0x64

    rem-int/lit8 p0, p0, 0xa

    const/16 v1, 0xb

    if-lt v0, v1, :cond_0

    const/16 v1, 0xe

    if-gt v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    return-object p1

    :cond_1
    const/4 p1, 0x2

    if-lt p0, p1, :cond_2

    const/4 p1, 0x4

    if-gt p0, p1, :cond_2

    return-object p2

    :cond_2
    :goto_0
    return-object p3
.end method

.method private poll(Ljava/lang/String;I)V
    .locals 2

    .line 543
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/cop/DonateActivity;Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private px(F)I
    .locals 1

    .line 1085
    invoke-static {p0, p1}, Lru/stalker/cop/CopHome;->dp(Landroid/content/Context;F)F

    move-result p1

    sget v0, Lru/stalker/cop/DonateActivity;->K:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static quietExecutor()Ljava/util/concurrent/ExecutorService;
    .locals 8

    .line 1143
    new-instance v0, Ljava/util/concurrent/ThreadPoolExecutor;

    sget-object v5, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    new-instance v6, Ljava/util/concurrent/LinkedBlockingQueue;

    invoke-direct {v6}, Ljava/util/concurrent/LinkedBlockingQueue;-><init>()V

    new-instance v7, Ljava/util/concurrent/ThreadPoolExecutor$DiscardPolicy;

    invoke-direct {v7}, Ljava/util/concurrent/ThreadPoolExecutor$DiscardPolicy;-><init>()V

    const/4 v1, 0x1

    const/4 v2, 0x1

    const-wide/16 v3, 0x0

    invoke-direct/range {v0 .. v7}, Ljava/util/concurrent/ThreadPoolExecutor;-><init>(IIJLjava/util/concurrent/TimeUnit;Ljava/util/concurrent/BlockingQueue;Ljava/util/concurrent/RejectedExecutionHandler;)V

    return-object v0
.end method

.method private refreshGo()V
    .locals 10

    .line 470
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    const/16 v1, 0x32

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "min"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    :goto_0
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    const v2, 0xc350

    if-nez v0, :cond_1

    goto :goto_1

    :cond_1
    const-string v3, "max"

    invoke-virtual {v0, v3, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 471
    :goto_1
    iget v0, p0, Lru/stalker/cop/DonateActivity;->amount:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lt v0, v1, :cond_2

    if-gt v0, v2, :cond_2

    move v5, v3

    goto :goto_2

    :cond_2
    move v5, v4

    .line 472
    :goto_2
    iget-object v6, p0, Lru/stalker/cop/DonateActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    const-string v7, " \u20bd"

    if-eqz v5, :cond_3

    int-to-long v0, v0

    invoke-static {v0, v1}, Lru/stalker/cop/DonateActivity;->money(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041f\u041e\u0414\u0414\u0415\u0420\u0416\u0410\u0422\u042c \u2014 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    :cond_3
    int-to-long v8, v2

    invoke-static {v8, v9}, Lru/stalker/cop/DonateActivity;->money(J)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v8, "\u041e\u0422 "

    invoke-direct {v2, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0414\u041e "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_3
    iput-object v0, v6, Lru/stalker/cop/DonateActivity$Btn;->title:Ljava/lang/String;

    .line 473
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    if-eqz v5, :cond_4

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_4

    :cond_4
    const v1, 0x3f19999a    # 0.6f

    :goto_4
    invoke-virtual {v0, v1}, Lru/stalker/cop/DonateActivity$Btn;->setAlpha(F)V

    .line 474
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v0}, Lru/stalker/cop/DonateActivity$Btn;->invalidate()V

    .line 477
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    if-eqz v0, :cond_6

    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->me:Lorg/json/JSONObject;

    if-eqz v1, :cond_6

    iget-boolean v1, p0, Lru/stalker/cop/DonateActivity;->ownName:Z

    if-nez v1, :cond_6

    .line 478
    const-string v1, "top"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    move v1, v4

    move v2, v1

    :goto_5
    if-eqz v0, :cond_7

    .line 479
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v1, v5, :cond_7

    .line 480
    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_5

    .line 481
    iget-object v6, p0, Lru/stalker/cop/DonateActivity;->me:Lorg/json/JSONObject;

    const-string v7, "id"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "key"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_5

    const-string v2, "total"

    invoke-virtual {v5, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    :cond_5
    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_6
    move v2, v4

    .line 484
    :cond_7
    iget v0, p0, Lru/stalker/cop/DonateActivity;->amount:I

    invoke-static {v4, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/2addr v2, v0

    invoke-static {v2}, Lru/stalker/cop/DonateActivity;->tier(I)[Ljava/lang/String;

    move-result-object v0

    .line 485
    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->tierHint:Landroid/widget/TextView;

    aget-object v2, v0, v4

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u0421 \u042d\u0422\u0418\u041c \u0414\u041e\u041d\u0410\u0422\u041e\u041c \u0412\u042b \u2014 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 486
    iget-object v1, p0, Lru/stalker/cop/DonateActivity;->tierHint:Landroid/widget/TextView;

    sget-object v2, Lru/stalker/cop/DonateActivity;->TIER:[I

    aget-object v0, v0, v3

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    aget v0, v2, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    return-void
.end method

.method private selectAmount(I)V
    .locals 7

    const/4 v0, 0x0

    move v1, v0

    .line 447
    :goto_0
    iget-object v2, p0, Lru/stalker/cop/DonateActivity;->amounts:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 448
    iget-object v2, p0, Lru/stalker/cop/DonateActivity;->amounts:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    move v3, v0

    .line 449
    :goto_1
    invoke-virtual {v2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 450
    invoke-virtual {v2, v3}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lru/stalker/cop/DonateActivity$Btn;

    .line 451
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4}, Lru/stalker/cop/DonateActivity$Btn;->getTag()Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/Integer;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    const v5, 0x7f01042b

    goto :goto_2

    :cond_0
    const v5, 0x7f01042a

    :goto_2
    invoke-virtual {v4, v5}, Lru/stalker/cop/DonateActivity$Btn;->setImage(I)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 454
    :cond_2
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->refreshGo()V

    return-void
.end method

.method private showError(Ljava/lang/String;)V
    .locals 1

    .line 602
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->error:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 603
    iget-object p1, p0, Lru/stalker/cop/DonateActivity;->error:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method static slice3(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;FFFFLandroid/graphics/Paint;)V
    .locals 8

    if-nez p1, :cond_0

    return-void

    .line 685
    :cond_0
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v0, p5, v0

    .line 686
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x3

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3f666666    # 0.9f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v2, v1

    mul-float/2addr v2, v0

    const/high16 v0, 0x40400000    # 3.0f

    div-float v0, p4, v0

    .line 687
    invoke-static {v2, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 688
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 689
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    .line 690
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v2, v5, v5, v1, v4}, Landroid/graphics/Rect;->set(IIII)V

    add-float v4, p2, v0

    add-float/2addr p5, p3

    invoke-virtual {v3, p2, p3, v4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0, p1, v2, v3, p6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 691
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    sub-int/2addr v6, v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    invoke-virtual {v2, v1, v5, v6, v7}, Landroid/graphics/Rect;->set(IIII)V

    add-float/2addr p2, p4

    sub-float p4, p2, v0

    invoke-virtual {v3, v4, p3, p4, p5}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0, p1, v2, v3, p6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 692
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {v2, v0, v5, v1, v4}, Landroid/graphics/Rect;->set(IIII)V

    invoke-virtual {v3, p4, p3, p2, p5}, Landroid/graphics/RectF;->set(FFFF)V

    invoke-virtual {p0, p1, v2, v3, p6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method private thanks(Lorg/json/JSONObject;)V
    .locals 13

    .line 570
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v1, -0x28000000

    .line 571
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v1, 0x1

    .line 572
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 573
    new-instance v2, Lru/stalker/cop/DonateActivity$Crate;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v4

    invoke-direct {v2, p0, v4}, Lru/stalker/cop/DonateActivity$Crate;-><init>(Landroid/content/Context;I)V

    .line 574
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 575
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 576
    invoke-virtual {v4, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 577
    invoke-direct {p0, v1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v7

    invoke-direct {p0, v1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v8

    invoke-direct {p0, v6}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v6

    invoke-virtual {v4, v5, v7, v8, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 578
    invoke-virtual {v2, v4}, Lru/stalker/cop/DonateActivity$Crate;->addView(Landroid/view/View;)V

    .line 579
    const-string v5, "nick"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v5, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0421\u041f\u0410\u0421\u0418\u0411\u041e, "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "!"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    sget-object v11, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v12, 0x3d75c28f    # 0.06f

    const/high16 v9, 0x41d00000    # 26.0f

    const v10, -0xf4ab8

    move-object v7, p0

    invoke-direct/range {v7 .. v12}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v5

    move-object v6, v7

    .line 580
    invoke-direct {p0, v1}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v1

    int-to-float v1, v1

    const v7, -0x330f4ab8

    const/4 v12, 0x0

    invoke-virtual {v5, v1, v12, v12, v7}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/16 v1, 0x11

    .line 581
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setGravity(I)V

    .line 582
    invoke-static {v5}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 583
    const-string v5, "tier"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 584
    const-string v7, "place"

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    const-string v9, ""

    if-eqz v8, :cond_0

    move-object v7, v9

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "\u0412\u044b \u043d\u0430 "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u043c\u0435\u0441\u0442\u0435 \u0434\u043e\u0441\u043a\u0438 \u043f\u043e\u0434\u0434\u0435\u0440\u0436\u043a\u0438. "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 585
    :goto_0
    const-string v8, "rub"

    invoke-virtual {p1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    int-to-long v10, p1

    invoke-static {v10, v11}, Lru/stalker/cop/DonateActivity;->money(J)Ljava/lang/String;

    move-result-object p1

    if-eqz v5, :cond_1

    .line 586
    const-string v8, "title"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0412\u0430\u0448\u0430 \u0441\u0442\u0443\u043f\u0435\u043d\u044c \u2014 \u00ab"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u00bb."

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "\u0414\u043e\u043d\u0430\u0442 "

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u20bd \u043f\u043e\u043b\u0443\u0447\u0435\u043d. "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    sget-object v10, Lru/stalker/cop/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v11, 0x3ca3d70a    # 0.02f

    const/high16 v8, 0x41600000    # 14.0f

    const v9, -0x121c3a

    .line 585
    invoke-direct/range {v6 .. v11}, Lru/stalker/cop/DonateActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    .line 587
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v5, 0x0

    .line 588
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 589
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x1

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v8, v5, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 590
    invoke-direct {p0, v3}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    iput v3, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 591
    invoke-virtual {v4, p1, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 592
    new-instance p1, Lru/stalker/cop/DonateActivity$Btn;

    const-string v3, "\u041a \u0414\u041e\u0421\u041a\u0415"

    const/high16 v5, 0x41800000    # 16.0f

    const v7, 0x7f01042e

    invoke-direct {p1, p0, v7, v3, v5}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    .line 593
    new-instance v3, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda10;

    invoke-direct {v3, p0, v0}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cop/DonateActivity;Landroid/widget/FrameLayout;)V

    invoke-virtual {p1, v3}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 594
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x435c0000    # 220.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v5

    const/high16 v7, 0x42480000    # 50.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v7

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 595
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v3, 0x43eb0000    # 470.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v3

    const/high16 v4, 0x43820000    # 260.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/DonateActivity;->px(F)I

    move-result v4

    invoke-direct {p1, v3, v4, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 596
    invoke-virtual {v0, v12}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 597
    iget-object p1, v6, Lru/stalker/cop/DonateActivity;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/cop/DonateActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 598
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0x104

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    return-void
.end method

.method static tier(I)[Ljava/lang/String;
    .locals 1

    const/16 v0, 0x1388

    if-lt p0, v0, :cond_0

    .line 1059
    const-string p0, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u0417\u041e\u041d\u042b"

    const-string v0, "4"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v0, 0x7d0

    if-lt p0, v0, :cond_1

    .line 1060
    const-string p0, "\u041c\u0415\u0426\u0415\u041d\u0410\u0422"

    const-string v0, "3"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/16 v0, 0x3e8

    if-lt p0, v0, :cond_2

    .line 1061
    const-string p0, "\u041f\u041e\u041a\u0420\u041e\u0412\u0418\u0422\u0415\u041b\u042c"

    const-string v0, "2"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/16 v0, 0x12c

    if-lt p0, v0, :cond_3

    .line 1062
    const-string p0, "\u0421\u041e\u0420\u0410\u0422\u041d\u0418\u041a"

    const-string v0, "1"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1063
    :cond_3
    const-string p0, "\u041f\u041e\u0414\u0414\u0415\u0420\u0416\u0410\u041b"

    const-string v0, "0"

    filled-new-array {p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$bindList$15$ru-stalker-cop-DonateActivity(Lorg/json/JSONArray;Landroid/view/View;)V
    .locals 0

    .line 410
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    iput p1, p0, Lru/stalker/cop/DonateActivity;->offset:I

    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->load()V

    return-void
.end method

.method synthetic lambda$build$0$ru-stalker-cop-DonateActivity(Landroid/view/View;)V
    .locals 0

    .line 125
    invoke-virtual {p0}, Lru/stalker/cop/DonateActivity;->finish()V

    return-void
.end method

.method synthetic lambda$build$1$ru-stalker-cop-DonateActivity(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 146
    iput-boolean p1, p0, Lru/stalker/cop/DonateActivity;->showRecent:Z

    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->bindList()V

    return-void
.end method

.method synthetic lambda$build$2$ru-stalker-cop-DonateActivity(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x1

    .line 147
    iput-boolean p1, p0, Lru/stalker/cop/DonateActivity;->showRecent:Z

    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->bindList()V

    return-void
.end method

.method synthetic lambda$build$3$ru-stalker-cop-DonateActivity(Landroid/view/View;Z)V
    .locals 0

    .line 0
    if-eqz p2, :cond_0

    const/4 p1, -0x1

    .line 186
    invoke-direct {p0, p1}, Lru/stalker/cop/DonateActivity;->selectAmount(I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$build$4$ru-stalker-cop-DonateActivity()V
    .locals 2

    .line 188
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->custom:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    .line 189
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 190
    :try_start_0
    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lru/stalker/cop/DonateActivity;->amount:I
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v0, 0x0

    iput v0, p0, Lru/stalker/cop/DonateActivity;->amount:I

    .line 191
    :goto_0
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->refreshGo()V

    :cond_0
    return-void
.end method

.method synthetic lambda$build$5$ru-stalker-cop-DonateActivity(Landroid/view/View;)V
    .locals 0

    .line 200
    iget-boolean p1, p0, Lru/stalker/cop/DonateActivity;->ownName:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lru/stalker/cop/DonateActivity;->ownName:Z

    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->bindSign()V

    return-void
.end method

.method synthetic lambda$build$6$ru-stalker-cop-DonateActivity(Landroid/view/View;)V
    .locals 0

    .line 214
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->donate()V

    return-void
.end method

.method synthetic lambda$buildAmounts$16$ru-stalker-cop-DonateActivity(ILandroid/view/View;)V
    .locals 1

    .line 434
    iget-object p2, p0, Lru/stalker/cop/DonateActivity;->custom:Landroid/widget/EditText;

    const-string v0, ""

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 435
    iget-object p2, p0, Lru/stalker/cop/DonateActivity;->custom:Landroid/widget/EditText;

    invoke-virtual {p2}, Landroid/widget/EditText;->clearFocus()V

    .line 436
    iput p1, p0, Lru/stalker/cop/DonateActivity;->amount:I

    .line 437
    invoke-direct {p0, p1}, Lru/stalker/cop/DonateActivity;->selectAmount(I)V

    return-void
.end method

.method synthetic lambda$donate$17$ru-stalker-cop-DonateActivity(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 3

    .line 519
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lru/stalker/cop/DonateActivity$Btn;->setEnabled(Z)V

    .line 520
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->refreshGo()V

    if-nez p1, :cond_1

    .line 522
    invoke-static {p0}, Lru/stalker/cop/PayActivity;->vpnActive(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c. \u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0412\u041f\u041d \u0438 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    goto :goto_0

    :cond_0
    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u2014 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    :goto_0
    invoke-direct {p0, p1}, Lru/stalker/cop/DonateActivity;->showError(Ljava/lang/String;)V

    return-void

    .line 525
    :cond_1
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "url"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    .line 529
    :cond_2
    iget-object v0, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "id"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/DonateActivity;->pendingId:Ljava/lang/String;

    .line 530
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lru/stalker/cop/PayActivity;

    invoke-direct {v0, p0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v2, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "\u0414\u043e\u043d\u0430\u0442 \u043d\u0430 \u0440\u0430\u0437\u0432\u0438\u0442\u0438\u0435 \u043f\u0440\u043e\u0435\u043a\u0442\u0430"

    .line 531
    const-string v2, "title"

    invoke-virtual {p1, v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x7

    .line 530
    invoke-virtual {p0, p1, v0}, Lru/stalker/cop/DonateActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void

    .line 526
    :cond_3
    :goto_1
    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "error"

    const-string v1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u043b\u0430\u0442\u0451\u0436 \u2014 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/DonateActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$donate$18$ru-stalker-cop-DonateActivity(Lorg/json/JSONObject;)V
    .locals 2

    .line 516
    :try_start_0
    const-string v0, "donate"

    invoke-static {v0, p1}, Lru/stalker/cop/SocialApi;->site(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object p1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p1, 0x0

    .line 518
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda6;-><init>(Lru/stalker/cop/DonateActivity;Lru/stalker/cop/ShopApi$Reply;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$load$11$ru-stalker-cop-DonateActivity(Lorg/json/JSONObject;I)V
    .locals 2

    .line 327
    invoke-virtual {p0}, Lru/stalker/cop/DonateActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 329
    iget-object p1, p0, Lru/stalker/cop/DonateActivity;->stats:Landroid/widget/TextView;

    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u2014 \u0434\u043e\u0441\u043a\u0430 \u0437\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u0441\u044f \u043f\u043e\u0437\u0436\u0435"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    if-lez p2, :cond_2

    .line 332
    iget-object p2, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    if-eqz p2, :cond_2

    .line 334
    const-string v0, "top"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    const/4 v0, 0x0

    :goto_0
    if-eqz p1, :cond_3

    if-eqz p2, :cond_3

    .line 335
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v1

    if-ge v0, v1, :cond_3

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 336
    :cond_2
    iput-object p1, p0, Lru/stalker/cop/DonateActivity;->board:Lorg/json/JSONObject;

    .line 337
    :cond_3
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->bindBoard()V

    return-void
.end method

.method synthetic lambda$load$12$ru-stalker-cop-DonateActivity(I)V
    .locals 3

    .line 0
    const-string v0, "donate?v=board&limit=50&offset="

    const/4 v1, 0x0

    .line 322
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lru/stalker/cop/SocialApi;->site(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    .line 323
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 326
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0, v1, p1}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cop/DonateActivity;Lorg/json/JSONObject;I)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$loadMe$13$ru-stalker-cop-DonateActivity(Lorg/json/JSONObject;)V
    .locals 0

    .line 351
    iput-object p1, p0, Lru/stalker/cop/DonateActivity;->me:Lorg/json/JSONObject;

    .line 352
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->bindSign()V

    return-void
.end method

.method synthetic lambda$loadMe$14$ru-stalker-cop-DonateActivity()V
    .locals 4

    .line 0
    const-string v0, "me?id="

    const/4 v1, 0x0

    .line 346
    :try_start_0
    invoke-static {p0}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->get(Ljava/lang/String;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    .line 347
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "profile"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 350
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda2;

    invoke-direct {v2, p0, v1}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/DonateActivity;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$poll$19$ru-stalker-cop-DonateActivity(Ljava/lang/String;I)V
    .locals 0

    .line 0
    add-int/lit8 p2, p2, 0x1

    .line 563
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/DonateActivity;->poll(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$poll$20$ru-stalker-cop-DonateActivity(Lorg/json/JSONObject;ILjava/lang/String;)V
    .locals 4

    .line 551
    invoke-virtual {p0}, Lru/stalker/cop/DonateActivity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 552
    :cond_0
    const-string v0, ""

    if-nez p1, :cond_1

    move-object v1, v0

    goto :goto_0

    :cond_1
    const-string v1, "status"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 553
    :goto_0
    const-string v2, "succeeded"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_2

    .line 554
    iput-object v3, p0, Lru/stalker/cop/DonateActivity;->pendingId:Ljava/lang/String;

    .line 555
    iget-object p2, p0, Lru/stalker/cop/DonateActivity;->message:Landroid/widget/EditText;

    invoke-virtual {p2, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 556
    invoke-direct {p0, p1}, Lru/stalker/cop/DonateActivity;->thanks(Lorg/json/JSONObject;)V

    const/4 p1, 0x0

    .line 557
    iput p1, p0, Lru/stalker/cop/DonateActivity;->offset:I

    .line 558
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->load()V

    return-void

    .line 559
    :cond_2
    const-string p1, "canceled"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 560
    iput-object v3, p0, Lru/stalker/cop/DonateActivity;->pendingId:Ljava/lang/String;

    .line 561
    const-string p1, "\u041e\u043f\u043b\u0430\u0442\u0430 \u043e\u0442\u043c\u0435\u043d\u0435\u043d\u0430 \u2014 \u0434\u0435\u043d\u044c\u0433\u0438 \u043d\u0435 \u0441\u043f\u0438\u0441\u0430\u043d\u044b"

    invoke-direct {p0, p1}, Lru/stalker/cop/DonateActivity;->showError(Ljava/lang/String;)V

    return-void

    :cond_3
    const/16 p1, 0x14

    if-ge p2, p1, :cond_4

    .line 563
    iget-object p1, p0, Lru/stalker/cop/DonateActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0, p3, p2}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/cop/DonateActivity;Ljava/lang/String;I)V

    const-wide/16 p2, 0x7d0

    invoke-virtual {p1, v0, p2, p3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 564
    :cond_4
    const-string p1, "\u041f\u043b\u0430\u0442\u0451\u0436 \u0435\u0449\u0451 \u043f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u0442\u0441\u044f \u2014 \u0434\u043e\u043d\u0430\u0442 \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u043d\u0430 \u0434\u043e\u0441\u043a\u0435, \u043a\u043e\u0433\u0434\u0430 \u043e\u043f\u043b\u0430\u0442\u0430 \u043f\u043e\u0434\u0442\u0432\u0435\u0440\u0434\u0438\u0442\u0441\u044f"

    invoke-direct {p0, p1}, Lru/stalker/cop/DonateActivity;->showError(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$poll$21$ru-stalker-cop-DonateActivity(Ljava/lang/String;I)V
    .locals 3

    .line 0
    const-string v0, "donate?v=status&d="

    const/4 v1, 0x0

    .line 546
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, v1}, Lru/stalker/cop/SocialApi;->site(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/cop/ShopApi$Reply;

    move-result-object v0

    .line 547
    invoke-virtual {v0}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v0, v0, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, v0

    .line 550
    :catch_0
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0, v1, p2, p1}, Lru/stalker/cop/DonateActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cop/DonateActivity;Lorg/json/JSONObject;ILjava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$thanks$22$ru-stalker-cop-DonateActivity(Landroid/widget/FrameLayout;Landroid/view/View;)V
    .locals 0

    .line 593
    iget-object p2, p0, Lru/stalker/cop/DonateActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p2, p1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 0

    .line 537
    invoke-super {p0, p1, p2, p3}, Landroid/app/Activity;->onActivityResult(IILandroid/content/Intent;)V

    const/4 p2, 0x7

    if-ne p1, p2, :cond_0

    .line 538
    iget-object p1, p0, Lru/stalker/cop/DonateActivity;->pendingId:Ljava/lang/String;

    if-eqz p1, :cond_0

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/DonateActivity;->poll(Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 97
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/high16 p1, 0x43fa0000    # 500.0f

    .line 98
    invoke-static {p0, p1}, Lru/stalker/cop/DonateActivity;->fitScale(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lru/stalker/cop/DonateActivity;->kForm:F

    iput p1, p0, Lru/stalker/cop/DonateActivity;->kBoard:F

    sput p1, Lru/stalker/cop/DonateActivity;->K:F

    .line 99
    invoke-virtual {p0}, Lru/stalker/cop/DonateActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "shop"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 100
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object p1, v0

    :goto_0
    invoke-static {p0, p1}, Lru/stalker/cop/SocialApi;->init(Landroid/content/Context;Ljava/io/File;)V

    .line 101
    invoke-static {p0}, Lru/stalker/cop/ShopApi;->wallet(Landroid/content/Context;)Ljava/lang/String;

    .line 102
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->build()V

    .line 103
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->load()V

    .line 104
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->loadMe()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 311
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 312
    iget-object v0, p0, Lru/stalker/cop/DonateActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 306
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 307
    invoke-direct {p0}, Lru/stalker/cop/DonateActivity;->hideBars()V

    :cond_0
    return-void
.end method
