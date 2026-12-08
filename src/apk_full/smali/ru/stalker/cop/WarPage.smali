.class final Lru/stalker/cop/WarPage;
.super Ljava/lang/Object;
.source "WarPage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/WarPage$Bridge;,
        Lru/stalker/cop/WarPage$Callback;,
        Lru/stalker/cop/WarPage$Glass;,
        Lru/stalker/cop/WarPage$PickS;,
        Lru/stalker/cop/WarPage$Pick;
    }
.end annotation


# static fields
.field static final AMBER:I = -0xbb6c0

.field static final ASH:I = -0x716b65

.field private static final BOARDS:[[Ljava/lang/String;

.field static final BONE:I = -0x121724

.field static final DIM:I = -0x948e88

.field static final EMBER:I = -0x95d4

.field static final FOE:I = -0xaeb9

.field static final FRIEND:I = -0xb02974

.field static final GLASS_BOT:I = -0xff6f3f0

.field static final GLASS_TOP:I = -0xfebe4dd

.field private static final GOLD:I = -0x2ba6

.field static final HEART:I = -0xc0192e

.field static final LINE:I = 0x30ffffff

.field private static final MATCH:I = -0x1

.field static final PHONE:[Ljava/lang/String;

.field static final SERVER:[Ljava/lang/String;

.field private static final WRAP:I = -0x2


# instance fields
.field private final b:Lru/stalker/cop/WarPage$Bridge;

.field private cb:Lorg/json/JSONObject;

.field private final ctx:Landroid/content/Context;

.field private gatherRoot:Landroid/view/View;

.field private home:Lorg/json/JSONObject;

.field private mercTab:I

.field private final playable:Z

.field private shopTab:Ljava/lang/String;

.field private sideTab:I

.field private final ui:Landroid/os/Handler;

.field private waitTries:I


# direct methods
.method static bridge synthetic -$$Nest$mpx(Lru/stalker/cop/WarPage;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p0

    return p0
.end method

.method static constructor <clinit>()V
    .locals 13

    .line 404
    const-string v0, "serdce"

    const-string v1, "trofei"

    const-string v2, "koltso"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/WarPage;->SERVER:[Ljava/lang/String;

    .line 405
    const-string v0, "lihoradka"

    const-string v1, "vybros"

    const-string v2, "peredel"

    const-string v3, "shturm"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/WarPage;->PHONE:[Ljava/lang/String;

    .line 2120
    const-string v0, "rating"

    const-string v1, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "clans"

    const-string v1, "\u041a\u043b\u0430\u043d\u044b \u043e\u043d\u043b\u0430\u0439\u043d"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "cb_clans"

    const-string v1, "\u041a\u043b\u0430\u043d\u044b \u0431\u0438\u0442\u0432"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "cb_fighters"

    const-string v1, "\u0411\u043e\u0439\u0446\u044b \u0431\u0438\u0442\u0432"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "survived"

    const-string v1, "\u041a\u043e\u043b\u044c\u0446\u043e"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "kamen"

    const-string v1, "\u041a\u0430\u043c\u0435\u043d\u044c"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "deliveries"

    const-string v1, "\u0414\u043e\u0441\u0442\u0430\u0432\u043a\u0438"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "trophies"

    const-string v1, "\u0422\u0440\u043e\u0444\u0435\u0438"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "kd"

    const-string v1, "\u0423/\u0421"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "hs"

    const-string v1, "\u0412 \u0433\u043e\u043b\u043e\u0432\u0443"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "mvp"

    const-string v1, "\u041b\u0443\u0447\u0448\u0438\u0435"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    filled-new-array/range {v2 .. v12}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/WarPage;->BOARDS:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/cop/WarPage$Bridge;)V
    .locals 2

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cop/WarPage;->ui:Landroid/os/Handler;

    const/4 v0, 0x1

    .line 74
    iput-boolean v0, p0, Lru/stalker/cop/WarPage;->playable:Z

    const/4 v0, -0x1

    .line 804
    iput v0, p0, Lru/stalker/cop/WarPage;->sideTab:I

    .line 77
    iput-object p1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    .line 78
    iput-object p2, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    return-void
.end method

.method static accent(Ljava/lang/String;)I
    .locals 2

    if-nez p0, :cond_0

    .line 82
    const-string p0, ""

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "lihoradka"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_1
    const-string v0, "peredel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_2
    const-string v0, "vybros"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_3
    const-string v0, "trofei"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_4
    const-string v0, "shturm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_5
    const-string v0, "serdce"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_6
    const-string v0, "koltso"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    const p0, -0x168f96

    return p0

    :pswitch_0
    const p0, -0x9058

    return p0

    :pswitch_1
    const p0, -0x703496

    return p0

    :pswitch_2
    const p0, -0x4a7301

    return p0

    :pswitch_3
    const p0, -0xbb6c0

    return p0

    :pswitch_4
    const p0, -0x905701

    return p0

    :pswitch_5
    const p0, -0xc0192e

    return p0

    :pswitch_6
    const p0, -0x95d4

    return p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x431a6ab8 -> :sswitch_6
        -0x35fe149a -> :sswitch_5
        -0x35d2a3af -> :sswitch_4
        -0x33935fc7 -> :sswitch_3
        -0x2fccc489 -> :sswitch_2
        -0x2876b7dd -> :sswitch_1
        0x69a04f67 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static armorName(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p0, v0, :cond_2

    const/4 v0, 0x2

    if-eq p0, v0, :cond_1

    const/4 v0, 0x3

    if-eq p0, v0, :cond_0

    .line 2776
    const-string p0, "\u043d\u0435\u0442"

    return-object p0

    .line 2775
    :cond_0
    const-string p0, "\u0442\u044f\u0436\u0451\u043b\u0430\u044f"

    return-object p0

    .line 2774
    :cond_1
    const-string p0, "\u0441\u0440\u0435\u0434\u043d\u044f\u044f"

    return-object p0

    .line 2773
    :cond_2
    const-string p0, "\u043b\u0451\u0433\u043a\u0430\u044f"

    return-object p0
.end method

.method private bar(FII)Landroid/view/View;
    .locals 2

    .line 250
    new-instance v0, Lru/stalker/cop/WarPage$2;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, p0, v1, p1, p2}, Lru/stalker/cop/WarPage$2;-><init>(Lru/stalker/cop/WarPage;Landroid/content/Context;FI)V

    .line 264
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p2, p3

    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p2

    const/4 p3, -0x1

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private begin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    .line 1834
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v1, "begin"

    const-string v2, "battle"

    const-string v3, "action"

    filled-new-array {v3, v1, v2, p3}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda44;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda44;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "war"

    invoke-interface {v0, p1, p3, v1}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method private bounty(Lorg/json/JSONObject;)V
    .locals 6

    const/16 v0, 0x3e8

    const/16 v1, 0xbb8

    const/16 v2, 0x64

    const/16 v3, 0x12c

    .line 2211
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    const/4 v1, 0x4

    .line 2212
    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_0

    .line 2213
    aget v4, v0, v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432 (+10% \u0441\u0431\u043e\u0440 \u0417\u043e\u043d\u044b)"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 2214
    :cond_0
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v3, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "nick"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041d\u0430\u0433\u0440\u0430\u0434\u0430 \u0437\u0430 \u0433\u043e\u043b\u043e\u0432\u0443: "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda79;

    invoke-direct {v3, p0, p1, v0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda79;-><init>(Lru/stalker/cop/WarPage;Lorg/json/JSONObject;[I)V

    .line 2215
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v1, 0x0

    .line 2221
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 5

    if-eqz p3, :cond_0

    const/high16 v0, 0x41700000    # 15.0f

    goto :goto_0

    :cond_0
    const/high16 v0, 0x41500000    # 13.0f

    :goto_0
    if-eqz p3, :cond_1

    const v1, -0xf5f2f0

    goto :goto_1

    :cond_1
    const v1, -0x121724

    :goto_1
    const/4 v2, 0x1

    .line 168
    invoke-direct {p0, p1, v0, v1, v2}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 v0, 0x11

    .line 169
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setGravity(I)V

    const v0, 0x3d75c28f    # 0.06f

    .line 170
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 171
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 172
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v0, 0x41200000    # 10.0f

    .line 173
    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    const/high16 v2, 0x41300000    # 11.0f

    const/high16 v3, 0x41000000    # 8.0f

    if-eqz p3, :cond_2

    move v4, v2

    goto :goto_2

    :cond_2
    move v4, v3

    :goto_2
    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    if-eqz p3, :cond_3

    goto :goto_3

    :cond_3
    move v2, v3

    :goto_3
    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-virtual {p1, v1, v4, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 174
    new-instance v0, Lru/stalker/cop/WarPage$1;

    invoke-direct {v0, p0, p3, p2}, Lru/stalker/cop/WarPage$1;-><init>(Lru/stalker/cop/WarPage;ZI)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 202
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private buy(Ljava/lang/String;I)V
    .locals 3

    .line 2560
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u041f\u043e\u043a\u0443\u043f\u043a\u0430"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u043f\u0438\u0441\u0430\u0442\u044c "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432?"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda27;

    invoke-direct {v0, p0, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda27;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    .line 2561
    const-string p1, "\u041a\u0443\u043f\u0438\u0442\u044c"

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v0, 0x0

    .line 2568
    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private callClan(Ljava/lang/String;)V
    .locals 2

    .line 1155
    iget-object v0, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441\u043e \u0448\u0442\u0430\u0431\u043e\u043c \u0431\u0438\u0442\u0432 \u043a\u043b\u0430\u043d\u043e\u0432"

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 1156
    :cond_0
    const-string v1, "mine"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez v0, :cond_1

    .line 1157
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v0, "\u0412\u044b\u0437\u044b\u0432\u0430\u0442\u044c \u043c\u043e\u0436\u0435\u0442 \u043a\u043b\u0430\u043d \u2014 \u0432\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0432 \u043a\u043b\u0430\u043d \u0438\u043b\u0438 \u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u0432\u043e\u0439 \u0432\u043e \u0432\u043a\u043b\u0430\u0434\u043a\u0435 \u00ab\u041a\u043b\u0430\u043d\u044b\u00bb"

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 1158
    :cond_1
    const-string v1, "role"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1159
    const-string v1, "leader"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    const-string v1, "officer"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v0, "\u0412\u044b\u0437\u044b\u0432\u0430\u0442\u044c \u043d\u0430 \u0431\u0438\u0442\u0432\u0443 \u043c\u043e\u0433\u0443\u0442 \u043b\u0438\u0434\u0435\u0440 \u0438 \u043e\u0444\u0438\u0446\u0435\u0440\u044b \u043a\u043b\u0430\u043d\u0430"

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 1160
    :cond_2
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->pickClan(Ljava/lang/String;)V

    return-void
.end method

.method private callsTab(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 894
    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda25;

    invoke-direct {v2, v0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda25;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v3, "\u0412\u042b\u0417\u0412\u0410\u0422\u042c \u041a\u041b\u0410\u041d"

    const v4, -0xbb6c0

    const/4 v5, 0x1

    invoke-direct {v0, v3, v4, v5, v2}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v3, 0x6

    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 895
    const-string v2, "\u041b\u044e\u0431\u043e\u0439 \u0440\u0435\u0436\u0438\u043c: \u043e\u043d\u043b\u0430\u0439\u043d-\u0431\u043e\u0439 \u0438\u043b\u0438 \u0431\u0438\u0442\u0432\u0430 \u043a\u043b\u0430\u043d\u043e\u0432, \u0441\u043e \u0441\u0442\u0430\u0432\u043a\u043e\u0439 \u0438\u0437 \u043a\u0430\u0437\u043d\u044b \u0438\u043b\u0438 \u0431\u0435\u0437."

    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    .line 896
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 897
    iget-object v2, v0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const-string v4, "mine"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v3

    .line 898
    :goto_0
    iget-object v4, v0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    const/4 v6, 0x4

    const/4 v7, 0x0

    if-nez v4, :cond_1

    const-string v2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441\u043e \u0448\u0442\u0430\u0431\u043e\u043c \u0431\u0438\u0442\u0432 \u043a\u043b\u0430\u043d\u043e\u0432."

    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_6

    :cond_1
    if-nez v2, :cond_2

    .line 899
    const-string v2, "\u0412\u044b\u0437\u043e\u0432\u044b \u2014 \u0434\u043b\u044f \u043a\u043b\u0430\u043d\u043e\u0432: \u0432\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0432 \u043a\u043b\u0430\u043d \u0438\u043b\u0438 \u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u0432\u043e\u0439."

    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_6

    .line 901
    :cond_2
    const-string v4, "clan"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v8, "role"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 902
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    new-instance v10, Ljava/util/ArrayList;

    invoke-direct {v10}, Ljava/util/ArrayList;-><init>()V

    .line 903
    const-string v11, "battles"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move v11, v7

    :goto_1
    if-eqz v2, :cond_6

    .line 904
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v11, v12, :cond_6

    .line 905
    invoke-virtual {v2, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    const-string v13, "b"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    .line 906
    const-string v14, "status"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 907
    const-string v15, "pending"

    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v16

    if-eqz v16, :cond_3

    if-eqz v13, :cond_3

    const-string v5, "id"

    invoke-virtual {v13, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v9, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 908
    :cond_3
    invoke-virtual {v15, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "ready"

    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    const-string v5, "live"

    invoke-virtual {v5, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_5

    :cond_4
    invoke-interface {v10, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_2
    add-int/lit8 v11, v11, 0x1

    const/4 v5, 0x1

    goto :goto_1

    .line 910
    :cond_6
    invoke-interface {v9}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 911
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const v5, -0xaeb9

    const-string v11, "\u0412\u0445\u043e\u0434\u044f\u0449\u0438\u0435"

    invoke-direct {v0, v11, v2, v5}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 912
    invoke-interface {v9}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_3
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    invoke-direct {v0, v5, v4, v8}, Lru/stalker/cop/WarPage;->cbCard(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v1, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 914
    :cond_7
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v2, "\u043d\u0435\u0442"

    goto :goto_4

    :cond_8
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    :goto_4
    const v5, -0xb02974

    const-string v9, "\u041d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u043d\u044b\u0435"

    invoke-direct {v0, v9, v2, v5}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 915
    invoke-interface {v10}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    const-string v2, "\u041d\u0438 \u043e\u0434\u043d\u043e\u0439 \u0431\u0438\u0442\u0432\u044b \u043d\u0435 \u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u043e. \u0412\u044b\u0437\u043e\u0432\u0438\u0442\u0435 \u043a\u043b\u0430\u043d \u2014 \u043b\u0438\u0434\u0435\u0440 \u0438\u043b\u0438 \u043e\u0444\u0438\u0446\u0435\u0440."

    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 916
    :cond_9
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_a

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lorg/json/JSONObject;

    invoke-direct {v0, v5, v4, v8}, Lru/stalker/cop/WarPage;->cbCard(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v1, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_5

    .line 918
    :cond_a
    :goto_6
    iget-object v2, v0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    const-string v4, "events"

    if-eqz v2, :cond_b

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    goto :goto_7

    :cond_b
    move-object v2, v3

    :goto_7
    if-eqz v2, :cond_c

    .line 919
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-nez v5, :cond_e

    :cond_c
    move-object/from16 v2, p2

    .line 920
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_d

    .line 921
    const-string v4, "week"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    goto :goto_8

    :cond_d
    move-object v2, v3

    :cond_e
    :goto_8
    if-eqz v2, :cond_10

    .line 923
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-lez v4, :cond_10

    .line 924
    const-string v4, "\u0420\u0430\u0441\u043f\u0438\u0441\u0430\u043d\u0438\u0435 \u043d\u0435\u0434\u0435\u043b\u0438"

    const v5, -0xb9c4

    invoke-direct {v0, v4, v3, v5}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v3, v7

    .line 925
    :goto_9
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_10

    .line 926
    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    .line 927
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 928
    new-instance v8, Lru/stalker/cop/WarPage$Glass;

    invoke-direct {v8, v0, v7}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v8, 0x41200000    # 10.0f

    .line 929
    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    const/high16 v10, 0x40c00000    # 6.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    const/high16 v12, 0x40e00000    # 7.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-virtual {v5, v9, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 930
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 931
    const-string v10, "name"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const/high16 v11, 0x41480000    # 12.5f

    const v12, -0x8890

    const/4 v13, 0x1

    invoke-direct {v0, v10, v11, v12, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 932
    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 933
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v11, v7, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 934
    const-string v10, "date"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lru/stalker/cop/WarPage;->dayName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "from"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "to"

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\u2013"

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const v11, -0x121724

    invoke-direct {v0, v10, v8, v11, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 935
    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 936
    const-string v9, "about"

    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_f

    .line 937
    invoke-virtual {v4, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const v9, -0x716b65

    invoke-direct {v0, v4, v8, v9, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v8, 0x40000000    # 2.0f

    .line 938
    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-virtual {v4, v7, v8, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 939
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 941
    :cond_f
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v1, v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_9

    :cond_10
    return-void
.end method

.method private cbAction(Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 2

    .line 1127
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda49;

    invoke-direct {v1, p0, p2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda49;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    const-string p2, "clan-battles"

    invoke-interface {v0, p2, p1, v1}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method private cbCard(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    .line 992
    const-string v4, "variant"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 993
    invoke-static {v4}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v5

    .line 994
    const-string v6, "online"

    invoke-static {v4}, Lru/stalker/cop/WarPage;->online(Ljava/lang/String;)Z

    move-result v7

    invoke-virtual {v1, v6, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v6

    .line 995
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v7

    const/4 v8, 0x0

    .line 996
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 997
    new-instance v9, Lru/stalker/cop/WarPage$Glass;

    invoke-direct {v9, v0, v8}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v7, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v9, 0x41000000    # 8.0f

    .line 998
    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    const/high16 v11, 0x40e00000    # 7.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    invoke-virtual {v7, v10, v12, v13, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 999
    new-instance v10, Landroid/view/View;

    iget-object v11, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v10, v11}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1000
    invoke-virtual {v10, v5}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1001
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x40400000    # 3.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    const/4 v13, -0x1

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v7, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1002
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v10

    .line 1003
    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-virtual {v10, v9, v8, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1004
    const-string v9, "a"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    const-string v11, "b"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v11

    .line 1005
    const-string v12, "status"

    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 1006
    const-string v14, "done"

    invoke-virtual {v14, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v15

    .line 1007
    invoke-static {v9}, Lru/stalker/cop/WarPage;->clanTag(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v13

    if-eqz v15, :cond_0

    const-string v15, "scoreA"

    invoke-virtual {v1, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v15

    const-string v8, "scoreB"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    move-object/from16 v17, v4

    new-instance v4, Ljava/lang/StringBuilder;

    move/from16 v18, v6

    const-string v6, "  "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v15, " : "

    invoke-virtual {v4, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    move-object/from16 v17, v4

    move/from16 v18, v6

    const-string v4, "  \u043f\u0440\u043e\u0442\u0438\u0432  "

    :goto_0
    invoke-static {v11}, Lru/stalker/cop/WarPage;->clanTag(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x41480000    # 12.5f

    const v8, -0x121724

    const/4 v13, 0x1

    invoke-direct {v0, v4, v6, v8, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1008
    invoke-virtual {v4, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1009
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1010
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1011
    invoke-static/range {v17 .. v17}, Lru/stalker/cop/WarPage;->variantName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "map"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lru/stalker/cop/WarPage;->mapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v15, "level"

    invoke-virtual {v1, v15, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-eqz v18, :cond_1

    const-string v17, "\u043e\u043d\u043b\u0430\u0439\u043d-\u0431\u043e\u0439"

    goto :goto_1

    :cond_1
    const-string v17, "\u0431\u0438\u0442\u0432\u0430 \u043a\u043b\u0430\u043d\u043e\u0432"

    :goto_1
    move-object/from16 v13, v17

    move-object/from16 v17, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/high16 v8, 0x41200000    # 10.0f

    const/4 v13, 0x1

    invoke-direct {v0, v7, v8, v5, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 1012
    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1013
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v13, 0x40000000    # 2.0f

    .line 1014
    invoke-direct {v0, v13}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    const/4 v13, 0x0

    invoke-virtual {v7, v13, v8, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1015
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1016
    const-string v7, "id"

    if-eqz v2, :cond_2

    if-eqz v9, :cond_2

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    const/4 v8, 0x1

    goto :goto_2

    :cond_2
    const/4 v8, 0x0

    :goto_2
    if-eqz v2, :cond_3

    if-eqz v11, :cond_3

    invoke-virtual {v11, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_3

    const/4 v13, 0x1

    goto :goto_3

    :cond_3
    const/4 v13, 0x0

    .line 1018
    :goto_3
    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v12}, Ljava/lang/String;->hashCode()I

    move-result v20

    move/from16 v21, v8

    const-string v8, "declined"

    move-object/from16 v22, v11

    const-string v11, "ready"

    move/from16 v23, v13

    const-string v13, "live"

    move/from16 v24, v5

    const-string v5, "pending"

    sparse-switch v20, :sswitch_data_0

    :goto_4
    const/16 v16, -0x1

    goto :goto_6

    :sswitch_0
    invoke-virtual {v12, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_4

    goto :goto_4

    :cond_4
    const/4 v14, 0x6

    goto :goto_5

    :sswitch_1
    const-string v14, "cancelled"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_5

    goto :goto_4

    :cond_5
    const/4 v14, 0x5

    goto :goto_5

    :sswitch_2
    invoke-virtual {v12, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_6

    goto :goto_4

    :cond_6
    const/4 v14, 0x4

    goto :goto_5

    :sswitch_3
    invoke-virtual {v12, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_7

    goto :goto_4

    :cond_7
    const/4 v14, 0x3

    :goto_5
    move/from16 v16, v14

    goto :goto_6

    :sswitch_4
    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_8

    goto :goto_4

    :cond_8
    const/16 v16, 0x2

    goto :goto_6

    :sswitch_5
    invoke-virtual {v12, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_9

    goto :goto_4

    :cond_9
    const/16 v16, 0x1

    goto :goto_6

    :sswitch_6
    const-string v14, "expired"

    invoke-virtual {v12, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_a

    goto :goto_4

    :cond_a
    const/16 v16, 0x0

    .line 1046
    :goto_6
    const-string v14, "at"

    packed-switch v16, :pswitch_data_0

    move-object/from16 v16, v11

    move-object v4, v12

    goto :goto_a

    .line 1043
    :pswitch_0
    const-string v4, "\u043e\u0442\u043a\u0430\u0437"

    :goto_7
    move-object/from16 v16, v11

    goto :goto_a

    .line 1045
    :pswitch_1
    const-string v4, "\u043e\u0442\u043c\u0435\u043d\u0435\u043d\u0430"

    goto :goto_7

    .line 1026
    :pswitch_2
    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_b

    const-string v4, "\u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u0430 \u2014 \u043d\u0430\u0447\u0438\u043d\u0430\u0439\u0442\u0435"

    goto :goto_8

    :cond_b
    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v25

    invoke-static/range {v25 .. v26}, Lru/stalker/cop/WarPage;->dm(J)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v14, "\u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u0430 \u043d\u0430 "

    invoke-direct {v8, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1027
    :goto_8
    const-string v8, "showUntil"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_c

    const-string v8, ""

    move-object/from16 v16, v11

    goto :goto_9

    :cond_c
    const-string v8, "showUntil"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v25

    invoke-static/range {v25 .. v26}, Lru/stalker/cop/WarPage;->hm(J)Ljava/lang/String;

    move-result-object v8

    new-instance v14, Ljava/lang/StringBuilder;

    move-object/from16 v16, v11

    const-string v11, " \u00b7 \u044f\u0432\u0438\u0442\u044c\u0441\u044f \u0434\u043e "

    invoke-direct {v14, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_9
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_a

    :pswitch_3
    move-object/from16 v16, v11

    .line 1028
    const-string v4, "\u0418\u0414\u0401\u0422"

    :goto_a
    move-object/from16 v20, v15

    goto/16 :goto_14

    :pswitch_4
    move-object/from16 v16, v11

    .line 1030
    const-string v11, "winner"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_d

    const/4 v11, 0x0

    goto :goto_b

    :cond_d
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    .line 1031
    :goto_b
    const-string v14, "forfeit"

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_e

    const/4 v14, 0x0

    goto :goto_c

    :cond_e
    const-string v14, "forfeit"

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    :goto_c
    if-eqz v14, :cond_14

    .line 1033
    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f

    const-string v8, "\u043e\u0442\u043a\u0430\u0437"

    goto :goto_d

    :cond_f
    const-string v8, "silence"

    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_10

    const-string v8, "\u043c\u043e\u043b\u0447\u0430\u043d\u0438\u0435"

    goto :goto_d

    :cond_10
    const-string v8, "cancel"

    invoke-virtual {v8, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_11

    const-string v8, "\u043e\u0442\u043c\u0435\u043d\u0430"

    goto :goto_d

    :cond_11
    const-string v8, "\u043d\u0435\u044f\u0432\u043a\u0430"

    :goto_d
    if-nez v11, :cond_12

    .line 1034
    const-string v4, "\u043d\u0435 \u044f\u0432\u0438\u043b\u0438\u0441\u044c \u043e\u0431\u0430 \u00b7 \u0443 \u043e\u0431\u043e\u0438\u0445 \u043c\u0438\u043d\u0443\u0441 \u0432\u043b\u0438\u044f\u043d\u0438\u0435"

    goto :goto_a

    :cond_12
    if-eqz v9, :cond_13

    .line 1035
    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_13

    invoke-static {v9}, Lru/stalker/cop/WarPage;->clanTag(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v11

    goto :goto_e

    :cond_13
    invoke-static/range {v22 .. v22}, Lru/stalker/cop/WarPage;->clanTag(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v11

    :goto_e
    new-instance v14, Ljava/lang/StringBuilder;

    move-object/from16 v20, v15

    const-string v15, "\u0442\u0435\u0445. \u043f\u043e\u0431\u0435\u0434\u0430 "

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto/16 :goto_14

    :cond_14
    move-object/from16 v20, v15

    if-nez v11, :cond_15

    .line 1038
    const-string v4, "\u043d\u0438\u0447\u044c\u044f"

    goto :goto_10

    :cond_15
    if-eqz v9, :cond_16

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v11, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    invoke-static {v9}, Lru/stalker/cop/WarPage;->clanTag(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    goto :goto_f

    :cond_16
    invoke-static/range {v22 .. v22}, Lru/stalker/cop/WarPage;->clanTag(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    :goto_f
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "\u043f\u043e\u0431\u0435\u0434\u0430 "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1039
    :goto_10
    const-string v8, "rated"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_17

    const-string v8, " \u00b7 \u0432 \u0440\u0435\u0439\u0442\u0438\u043d\u0433"

    goto :goto_11

    :cond_17
    const-string v8, " \u00b7 \u0431\u0435\u0437 \u0440\u0435\u0439\u0442\u0438\u043d\u0433\u0430"

    :goto_11
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1040
    const-string v8, "mvp"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1a

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_1a

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 \u043b\u0443\u0447\u0448\u0438\u0439 "

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_14

    :pswitch_5
    move-object/from16 v16, v11

    move-object/from16 v20, v15

    if-eqz v2, :cond_18

    .line 1021
    const-string v4, "answerBy"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18

    .line 1022
    const-string v4, "answerUntil"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v25

    invoke-static/range {v25 .. v26}, Lru/stalker/cop/WarPage;->hm(J)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "\u043e\u0442\u0432\u0435\u0442\u044c\u0442\u0435 \u0434\u043e "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_12

    :cond_18
    const-string v4, "answerUntil"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v25

    invoke-static/range {v25 .. v26}, Lru/stalker/cop/WarPage;->hm(J)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v11, "\u0436\u0434\u0451\u043c \u043e\u0442\u0432\u0435\u0442\u0430 \u0434\u043e "

    invoke-direct {v8, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_12
    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1023
    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_19

    const-string v8, "\u0441\u0440\u0430\u0437\u0443"

    goto :goto_13

    :cond_19
    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v14

    invoke-static {v14, v15}, Lru/stalker/cop/WarPage;->dm(J)Ljava/lang/String;

    move-result-object v8

    :goto_13
    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 \u0432\u0440\u0435\u043c\u044f: "

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_14

    :pswitch_6
    move-object/from16 v16, v11

    move-object/from16 v20, v15

    .line 1044
    const-string v4, "\u043d\u0435 \u0441\u043e\u0441\u0442\u043e\u044f\u043b\u0430\u0441\u044c"

    .line 1048
    :cond_1a
    :goto_14
    const-string v8, "stake"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    if-lez v8, :cond_1b

    const-string v8, "stake"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 \u0441\u0442\u0430\u0432\u043a\u0430 "

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 1049
    :cond_1b
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_1c

    if-eqz v2, :cond_1c

    const-string v8, "answerBy"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1c

    const/4 v2, 0x1

    goto :goto_15

    :cond_1c
    const/4 v2, 0x0

    .line 1050
    :goto_15
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_1e

    if-eqz v2, :cond_1d

    goto :goto_16

    :cond_1d
    const v8, -0x716b65

    goto :goto_17

    :cond_1e
    :goto_16
    const v8, -0xb9c4

    :goto_17
    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    const/high16 v15, 0x41200000    # 10.0f

    invoke-direct {v0, v4, v15, v8, v14}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/4 v8, 0x2

    .line 1051
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setMaxLines(I)V

    const/high16 v8, 0x40000000    # 2.0f

    .line 1052
    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    const/4 v14, 0x0

    invoke-virtual {v4, v14, v8, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1053
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1054
    const-string v4, "leader"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_20

    const-string v4, "officer"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1f

    goto :goto_18

    :cond_1f
    const/4 v3, 0x0

    goto :goto_19

    :cond_20
    :goto_18
    const/4 v3, 0x1

    .line 1055
    :goto_19
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1056
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 1057
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cop/WarPage;->mapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v14, v20

    invoke-virtual {v1, v14, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v2, :cond_21

    if-eqz v3, :cond_21

    .line 1059
    new-instance v14, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda31;

    invoke-direct {v14, v0, v4, v1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda31;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string v15, "\u041f\u0420\u0418\u041d\u042f\u0422\u042c"

    const v11, -0xb02974

    move/from16 v19, v2

    const/4 v2, 0x1

    invoke-direct {v0, v15, v11, v2, v14}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1061
    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda32;

    invoke-direct {v2, v0, v4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda32;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    const-string v11, "\u0421\u0412\u041e\u0401 \u0412\u0420\u0415\u041c\u042f"

    const v14, -0xbb6c0

    const/4 v15, 0x0

    invoke-direct {v0, v11, v14, v15, v2}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1066
    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda33;

    invoke-direct {v2, v0, v6, v4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda33;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Ljava/lang/String;)V

    const-string v11, "\u041e\u0422\u041a\u0410\u0417"

    const v14, -0x716b65

    invoke-direct {v0, v11, v14, v15, v2}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-interface {v8, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_21
    move/from16 v19, v2

    :goto_1a
    move-object/from16 v2, v16

    .line 1069
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_22

    invoke-virtual {v13, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_24

    :cond_22
    if-nez v21, :cond_23

    if-eqz v23, :cond_24

    .line 1070
    :cond_23
    new-instance v11, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda34;

    invoke-direct {v11, v0, v1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda34;-><init>(Lru/stalker/cop/WarPage;Lorg/json/JSONObject;)V

    const-string v13, "\u0412 \u0411\u041e\u0419"

    move/from16 v14, v24

    const/4 v15, 0x1

    invoke-direct {v0, v13, v14, v15, v11}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v11

    invoke-interface {v8, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1072
    :cond_24
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_25

    if-eqz v21, :cond_25

    if-eqz v9, :cond_25

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v13, "proposedBy"

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1, v13, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v11, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_25

    if-eqz v3, :cond_25

    .line 1074
    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda35;

    invoke-direct {v1, v0, v4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda35;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    const-string v2, "\u0417\u0410\u0411\u0420\u0410\u0422\u042c"

    const/4 v13, 0x0

    const v14, -0x716b65

    invoke-direct {v0, v2, v14, v13, v1}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1b

    .line 1076
    :cond_25
    invoke-virtual {v5, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_26

    if-nez v19, :cond_26

    if-nez v21, :cond_27

    if-nez v23, :cond_27

    :cond_26
    invoke-virtual {v2, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_28

    if-nez v21, :cond_27

    if-eqz v23, :cond_28

    :cond_27
    if-eqz v3, :cond_28

    .line 1077
    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda36;

    invoke-direct {v1, v0, v6, v4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda36;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "\u041e\u0422\u041c\u0415\u041d\u0418\u0422\u042c"

    const/4 v13, 0x0

    const v14, -0x716b65

    invoke-direct {v0, v2, v14, v13, v1}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-interface {v8, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_28
    :goto_1b
    const/4 v13, 0x0

    .line 1079
    :goto_1c
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2b

    .line 1080
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v2, 0x40c00000    # 6.0f

    .line 1081
    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-virtual {v1, v13, v2, v13, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    move v2, v13

    .line 1082
    :goto_1d
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2a

    .line 1083
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v13, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v2, :cond_29

    const/high16 v4, 0x40a00000    # 5.0f

    .line 1084
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1085
    :cond_29
    invoke-interface {v8, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x41300000    # 11.0f

    const/4 v6, 0x2

    .line 1086
    invoke-virtual {v4, v6, v5}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1087
    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    const/4 v13, 0x0

    goto :goto_1d

    .line 1089
    :cond_2a
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1091
    :cond_2b
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    invoke-direct {v1, v13, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v2, v17

    invoke-virtual {v2, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2

    :sswitch_data_0
    .sparse-switch
        -0x4e0958db -> :sswitch_6
        -0x28af7669 -> :sswitch_5
        0x2f2382 -> :sswitch_4
        0x32b0ec -> :sswitch_3
        0x675d9a3 -> :sswitch_2
        0x1c682951 -> :sswitch_1
        0x21ddfc2e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private cbGo(Lorg/json/JSONObject;)V
    .locals 5

    .line 1140
    const-string v0, "variant"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1141
    const-string v1, "online"

    invoke-static {v0}, Lru/stalker/cop/WarPage;->online(Ljava/lang/String;)Z

    move-result v2

    invoke-virtual {p1, v1, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    const-string v2, "id"

    if-eqz v1, :cond_0

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, v0, p1}, Lru/stalker/cop/WarPage;->enter(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 1142
    :cond_0
    const-string v0, "room"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {p1, v0, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1143
    :goto_0
    const-string v1, "status"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v4, "live"

    invoke-virtual {v4, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v4, "action"

    if-eqz v1, :cond_2

    if-eqz v3, :cond_2

    .line 1144
    const-string p1, "join"

    filled-new-array {v4, p1, v0, v3}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    goto :goto_1

    .line 1145
    :cond_2
    const-string v0, "battle"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "create"

    filled-new-array {v4, v1, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1146
    :goto_1
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda75;

    invoke-direct {v1, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda75;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v2, "coop"

    invoke-interface {v0, v2, p1, v1}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method private cbTopRow(Ljava/lang/String;Lorg/json/JSONObject;I)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p3

    .line 1433
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1434
    new-instance v4, Lru/stalker/cop/WarPage$Glass;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 1435
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-virtual {v3, v6, v8, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1436
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const v6, -0x121724

    const v7, -0x716b65

    const/4 v8, 0x1

    if-ne v2, v8, :cond_0

    const v2, -0x9da6

    goto :goto_0

    :cond_0
    const/4 v9, 0x3

    if-gt v2, v9, :cond_1

    move v2, v6

    goto :goto_0

    :cond_1
    move v2, v7

    :goto_0
    const/high16 v9, 0x41800000    # 16.0f

    invoke-direct {v0, v4, v9, v2, v8}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v4, 0x41d00000    # 26.0f

    .line 1437
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 1438
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1439
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1441
    const-string v4, "cb_clans"

    move-object/from16 v10, p1

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v10, "wins"

    const/high16 v11, 0x41300000    # 11.0f

    const-string v12, ""

    const/high16 v13, 0x41600000    # 14.0f

    if-eqz v4, :cond_4

    .line 1442
    const-string v4, "clan"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_2

    .line 1443
    const-string v12, "tag"

    invoke-virtual {v4, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v14, "name"

    invoke-virtual {v4, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v9, "["

    invoke-direct {v15, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "] "

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :cond_2
    if-eqz v4, :cond_3

    const-string v6, "color"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Lru/stalker/cop/SocialArt;->clanColor(I)I

    move-result v6

    :cond_3
    invoke-direct {v0, v12, v13, v6, v8}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 1444
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1445
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1446
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1447
    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-string v9, "losses"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    const-string v10, "streak"

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, "\u2013"

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 \u0441\u0435\u0440\u0438\u044f "

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v6, v11, v7, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1448
    const-string v6, "rating"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    if-eqz v4, :cond_6

    .line 1449
    new-instance v6, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda53;

    invoke-direct {v6, v0, v4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda53;-><init>(Lru/stalker/cop/WarPage;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 1451
    :cond_4
    const-string v4, "nick"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v13, v6, v8}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1452
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1453
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1454
    const-string v4, "kills"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const-string v6, "mvp"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    if-lez v9, :cond_5

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v12, " \u00b7 \u043b\u0443\u0447\u0448\u0438\u0439 \u00d7"

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :cond_5
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v9, "\u0443\u0431\u0438\u0439\u0441\u0442\u0432 "

    invoke-direct {v6, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v11, v7, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1455
    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    .line 1457
    :cond_6
    :goto_1
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v2, -0xbb6c0

    const/high16 v4, 0x41800000    # 16.0f

    .line 1458
    invoke-direct {v0, v1, v4, v2, v8}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v3
.end method

.method private chipRow(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;ZLru/stalker/cop/WarPage$PickS;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move/from16 v2, p5

    .line 1268
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/high16 v4, 0x40400000    # 3.0f

    .line 1269
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1270
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    move-object/from16 v5, p1

    invoke-virtual {v5, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41200000    # 10.0f

    const v7, -0x716b65

    const/4 v8, 0x1

    invoke-direct {v0, v4, v5, v7, v8}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const v5, 0x3da3d70a    # 0.08f

    .line 1271
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1272
    invoke-virtual {v4, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1273
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42d00000    # 104.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    const/4 v10, -0x2

    invoke-direct {v5, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v4, v6

    :goto_0
    const/4 v5, 0x5

    if-ge v4, v5, :cond_4

    .line 1275
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41f00000    # 30.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v5, v6, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v4, :cond_0

    const/high16 v9, 0x40a00000    # 5.0f

    .line 1276
    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    iput v9, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1277
    :cond_0
    array-length v9, v1

    if-lt v4, v9, :cond_1

    new-instance v9, Landroid/view/View;

    iget-object v10, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v9, v10}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v10, p4

    move-object/from16 v12, p6

    goto :goto_3

    .line 1278
    :cond_1
    aget-object v9, v1, v4

    move-object/from16 v10, p4

    .line 1279
    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v2, :cond_2

    .line 1280
    invoke-static {v9}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v12

    goto :goto_1

    :cond_2
    const v12, -0xbb6c0

    .line 1281
    :goto_1
    aget-object v13, p3, v4

    if-eqz v11, :cond_3

    const v14, -0x121724

    goto :goto_2

    :cond_3
    move v14, v7

    :goto_2
    const/high16 v15, 0x41400000    # 12.0f

    invoke-direct {v0, v13, v15, v14, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    const/16 v14, 0x11

    .line 1282
    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setGravity(I)V

    .line 1283
    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1284
    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v14, 0x40800000    # 4.0f

    .line 1285
    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v15

    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v14

    invoke-virtual {v13, v15, v6, v14, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1286
    new-instance v14, Lru/stalker/cop/WarPage$5;

    invoke-direct {v14, v0, v11, v12, v2}, Lru/stalker/cop/WarPage$5;-><init>(Lru/stalker/cop/WarPage;ZIZ)V

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1307
    new-instance v11, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda56;

    move-object/from16 v12, p6

    invoke-direct {v11, v12, v9}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda56;-><init>(Lru/stalker/cop/WarPage$PickS;Ljava/lang/String;)V

    invoke-virtual {v13, v11}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1308
    invoke-virtual {v3, v13, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_3
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_4
    return-object v3
.end method

.method private clanBlock(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1992
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1993
    const-string v3, "lands"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 1994
    const-string v5, "clans"

    const-string v6, "mine"

    const-string v9, "tag"

    const v15, -0xb02974

    if-eqz v4, :cond_9

    .line 1997
    const-string v10, "weekLeft"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v13

    long-to-double v13, v13

    const-wide v16, 0x40f5180000000000L    # 86400.0

    div-double v13, v13, v16

    invoke-static {v13, v14}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v13

    double-to-int v10, v13

    .line 1998
    const-string v13, "held"

    invoke-virtual {v4, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    const-string v11, "total"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v7, "\u0434\u0435\u0440\u0436\u0430\u0442 "

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u0438\u0437 "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 \u0434\u043e \u0438\u0442\u043e\u0433\u043e\u0432 \u043d\u0435\u0434\u0435\u043b\u0438 "

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u0434."

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v8, "\u0417\u0435\u043c\u043b\u0438 \u0417\u043e\u043d\u044b"

    const v10, -0xaeb9

    invoke-direct {v0, v8, v7, v10}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1999
    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    .line 2000
    iget-object v8, v0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v8}, Lru/stalker/cop/WarPage$Bridge;->myClan()Lorg/json/JSONObject;

    move-result-object v8

    const-string v11, "\u0437\u0435\u043c\u043b\u0438"

    if-eqz v8, :cond_0

    if-eqz v7, :cond_0

    .line 2001
    invoke-virtual {v7, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    int-to-long v13, v13

    const-string v10, "\u0437\u0435\u043c\u043b\u044e"

    const-string v12, "\u0437\u0435\u043c\u0435\u043b\u044c"

    invoke-static {v13, v14, v10, v11, v12}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "\u0412\u0430\u0448 \u043a\u043b\u0430\u043d \u0434\u0435\u0440\u0436\u0438\u0442 "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/high16 v10, 0x41480000    # 12.5f

    const/4 v12, 0x1

    invoke-direct {v0, v8, v10, v15, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    const/high16 v10, 0x40000000    # 2.0f

    .line 2002
    invoke-direct {v0, v10}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    const/4 v13, 0x0

    invoke-virtual {v8, v10, v13, v13, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2003
    invoke-virtual {v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2004
    const-string v8, "week"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    const/4 v8, 0x0

    :goto_0
    if-eqz v7, :cond_0

    .line 2005
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v8, v10, :cond_0

    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    const/4 v12, 0x1

    invoke-direct {v0, v10, v12}, Lru/stalker/cop/WarPage;->landRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v10

    const/4 v12, 0x4

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v13

    invoke-virtual {v2, v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 2007
    :cond_0
    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    const/4 v8, 0x0

    :goto_1
    if-eqz v7, :cond_2

    .line 2008
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v8, v10, :cond_2

    .line 2009
    invoke-virtual {v7, v8}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    .line 2010
    const-string v12, "clan"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v12

    if-nez v12, :cond_1

    move-object/from16 v21, v6

    move-object/from16 v19, v7

    move/from16 v20, v8

    goto/16 :goto_2

    .line 2012
    :cond_1
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v13

    .line 2013
    new-instance v14, Lru/stalker/cop/WarPage$Glass;

    const/4 v15, 0x0

    invoke-direct {v14, v0, v15}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v13, v14}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 2014
    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v15

    move-object/from16 v19, v7

    move/from16 v20, v8

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    move-object/from16 v21, v6

    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v14

    invoke-virtual {v13, v15, v8, v6, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    add-int/lit8 v8, v20, 0x1

    .line 2015
    invoke-virtual {v12, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "name"

    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, ".  ["

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "] "

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "color"

    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Lru/stalker/cop/SocialArt;->clanColor(I)I

    move-result v7

    const/high16 v8, 0x41500000    # 13.0f

    const/4 v14, 0x1

    invoke-direct {v0, v6, v8, v7, v14}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    const/4 v15, 0x0

    invoke-direct {v7, v15, v14, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v13, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2017
    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    int-to-long v7, v7

    const-string v10, "\u0437\u0435\u043c\u043b\u044f"

    const-string v14, "\u0437\u0435\u043c\u0435\u043b\u044c"

    invoke-static {v7, v8, v10, v11, v14}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const v7, -0x121724

    const/high16 v10, 0x41480000    # 12.5f

    const/4 v15, 0x0

    invoke-direct {v0, v6, v10, v7, v15}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2018
    const-string v6, "id"

    invoke-virtual {v12, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 2019
    new-instance v7, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda10;

    invoke-direct {v7, v0, v6}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    invoke-virtual {v13, v7}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v12, 0x4

    .line 2020
    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v2, v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :goto_2
    add-int/lit8 v8, v20, 0x1

    move-object/from16 v7, v19

    move-object/from16 v6, v21

    const v15, -0xb02974

    goto/16 :goto_1

    :cond_2
    move-object/from16 v21, v6

    move-object/from16 v19, v7

    if-eqz v19, :cond_3

    .line 2022
    invoke-virtual/range {v19 .. v19}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_4

    :cond_3
    const-string v3, "\u041f\u043e\u043a\u0430 \u043d\u0438\u0447\u044c\u044f \u0437\u0435\u043c\u043b\u044f: \u043a\u043b\u0430\u043d, \u043d\u0430\u0431\u0440\u0430\u0432\u0448\u0438\u0439 \u0437\u0430 \u043d\u0435\u0434\u0435\u043b\u044e \u0431\u043e\u043b\u044c\u0448\u0435 \u0432\u0441\u0435\u0445 \u0432\u043b\u0438\u044f\u043d\u0438\u044f \u043d\u0430 \u043b\u043e\u043a\u0430\u0446\u0438\u0438, \u043f\u043e\u0441\u0442\u0430\u0432\u0438\u0442 \u0442\u0430\u043c \u0444\u043b\u0430\u0433."

    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2023
    :cond_4
    const-string v3, "contested"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_5

    .line 2024
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_5

    .line 2025
    const-string v6, "\u0445\u043e\u0437\u044f\u0438\u043d\u0430 \u043e\u0431\u0433\u043e\u043d\u044f\u044e\u0442 \u043d\u0430 \u044d\u0442\u043e\u0439 \u043d\u0435\u0434\u0435\u043b\u0435"

    const v7, -0xb9c4

    const-string v8, "\u0418\u0434\u0451\u0442 \u0431\u043e\u0440\u044c\u0431\u0430"

    invoke-direct {v0, v8, v6, v7}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v6, 0x0

    .line 2026
    :goto_3
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_5

    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    const/4 v15, 0x0

    invoke-direct {v0, v7, v15}, Lru/stalker/cop/WarPage;->landRow(Lorg/json/JSONObject;Z)Landroid/view/View;

    move-result-object v7

    const/4 v12, 0x4

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 2028
    :cond_5
    const-string v3, "wars"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 2029
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-lez v6, :cond_8

    .line 2030
    const-string v6, "\u0418\u0434\u0443\u0442 \u0432\u043e\u0439\u043d\u044b"

    const-string v7, "\u043d\u0435\u0434\u0435\u043b\u044f: \u0441\u0447\u0451\u0442 \u2014 \u043e\u043f\u044b\u0442 \u0431\u043e\u0439\u0446\u043e\u0432 \u0438 \u0431\u0438\u0442\u0432\u044b"

    const v8, -0xaeb9

    invoke-direct {v0, v6, v7, v8}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v6, 0x0

    .line 2031
    :goto_4
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge v6, v7, :cond_8

    .line 2032
    invoke-virtual {v3, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 2033
    const-string v8, "a"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    const-string v10, "b"

    invoke-virtual {v7, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v10

    if-eqz v8, :cond_7

    if-nez v10, :cond_6

    goto/16 :goto_5

    .line 2035
    :cond_6
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v11

    .line 2036
    new-instance v12, Lru/stalker/cop/WarPage$Glass;

    const/4 v15, 0x0

    invoke-direct {v12, v0, v15}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 2037
    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v15

    move-object/from16 v18, v3

    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {v0, v13}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v14

    invoke-virtual {v11, v12, v15, v3, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2038
    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v8, "scoreA"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v12

    const-string v8, "scoreB"

    invoke-virtual {v7, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v7

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "["

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]  "

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12, v13}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, " : "

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "  ["

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v14, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v7, -0x121724

    const/high16 v8, 0x41500000    # 13.0f

    const/4 v12, 0x1

    invoke-direct {v0, v3, v8, v7, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 2039
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2040
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2041
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    const/4 v15, 0x0

    invoke-direct {v7, v15, v14, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v12, 0x4

    .line 2042
    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    :cond_7
    :goto_5
    move-object/from16 v18, v3

    :goto_6
    add-int/lit8 v6, v6, 0x1

    move-object/from16 v3, v18

    goto/16 :goto_4

    .line 2045
    :cond_8
    const-string v3, "influence"

    invoke-virtual {v4, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_a

    .line 2046
    const-string v4, "battleWin"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const-string v6, "battleLose"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0411\u0438\u0442\u0432\u0430 \u043a\u043b\u0430\u043d\u043e\u0432 \u0434\u0430\u0451\u0442 \u0432\u043b\u0438\u044f\u043d\u0438\u0435 \u043d\u0430 \u0437\u0435\u043c\u043b\u044e \u043b\u043e\u043a\u0430\u0446\u0438\u0438 \u0431\u043e\u044f: \u043f\u043e\u0431\u0435\u0434\u0430 +"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", \u043f\u043e\u0440\u0430\u0436\u0435\u043d\u0438\u0435 +"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u2014 \u0438 \u043e\u043d\u043b\u0430\u0439\u043d, \u0438 \u043d\u0430 \u043b\u043e\u043a\u0430\u0446\u0438\u044f\u0445. \u0411\u043e\u0439\u0446\u044b \u043a\u043b\u0430\u043d\u0430 \u043a\u043e\u043f\u044f\u0442 \u0432\u043b\u0438\u044f\u043d\u0438\u0435 \u0438 \u0441\u0432\u043e\u0438\u043c\u0438 \u0434\u0435\u043b\u0430\u043c\u0438 \u0432 \u0438\u0433\u0440\u0435."

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_7

    :cond_9
    move-object/from16 v21, v6

    .line 2049
    :cond_a
    :goto_7
    const-string v3, "cup"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const/high16 v4, 0x41200000    # 10.0f

    if-eqz v3, :cond_f

    .line 2051
    const-string v6, "pool"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0444\u043e\u043d\u0434 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "\u041a\u0443\u0431\u043e\u043a \u043d\u0435\u0434\u0435\u043b\u0438"

    const v8, -0x9da6

    invoke-direct {v0, v7, v6, v8}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2052
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 2053
    new-instance v7, Lru/stalker/cop/WarPage$Glass;

    invoke-direct {v7, v0, v8}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 2054
    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-virtual {v6, v7, v10, v11, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2055
    const-string v7, "fee"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v10, "split"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    invoke-static {v10}, Lru/stalker/cop/WarPage;->split(Lorg/json/JSONArray;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u0412\u0437\u043d\u043e\u0441 \u043a\u043b\u0430\u043d\u0430 "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 \u043f\u0440\u0438\u0437\u044b "

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 \u043a\u043b\u0430\u043d\u043e\u0432 "

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v7, -0x121724

    const/high16 v10, 0x41480000    # 12.5f

    const/4 v15, 0x0

    invoke-direct {v0, v5, v10, v7, v15}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2056
    const-string v5, "top"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const/4 v10, 0x0

    .line 2057
    :goto_8
    const-string v11, "place"

    if-eqz v5, :cond_c

    const/4 v12, 0x3

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v13

    invoke-static {v12, v13}, Ljava/lang/Math;->min(II)I

    move-result v12

    if-ge v10, v12, :cond_c

    .line 2058
    invoke-virtual {v5, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 2059
    const-string v13, "clan"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v13

    if-nez v13, :cond_b

    goto :goto_9

    .line 2061
    :cond_b
    invoke-virtual {v12, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v13, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "name"

    invoke-virtual {v13, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v7, "points"

    invoke-virtual {v12, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, ". ["

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, "] "

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v11, " \u2014 "

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u043e\u0447\u043a\u043e\u0432"

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v11, "color"

    invoke-virtual {v13, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v11}, Lru/stalker/cop/SocialArt;->clanColor(I)I

    move-result v11

    const/high16 v12, 0x41500000    # 13.0f

    const/4 v14, 0x1

    invoke-direct {v0, v7, v12, v11, v14}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const/high16 v11, 0x40800000    # 4.0f

    .line 2062
    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    const/4 v15, 0x0

    invoke-virtual {v7, v15, v11, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2063
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_9
    add-int/lit8 v10, v10, 0x1

    const v7, -0x121724

    goto :goto_8

    :cond_c
    move-object/from16 v5, v21

    .line 2065
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_e

    .line 2066
    const-string v5, "joined"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_e

    .line 2067
    const-string v5, "points"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_d

    const-string v3, ""

    goto :goto_a

    :cond_d
    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, ", "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "-\u0435 \u043c\u0435\u0441\u0442\u043e"

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_a
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0412\u0430\u0448 \u043a\u043b\u0430\u043d \u0432 \u041a\u0443\u0431\u043a\u0435: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u043e\u0447\u043a\u043e\u0432"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const v5, -0xb02974

    const/high16 v10, 0x41480000    # 12.5f

    const/4 v12, 0x1

    invoke-direct {v0, v3, v10, v5, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v5, 0x40c00000    # 6.0f

    .line 2068
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/4 v15, 0x0

    invoke-virtual {v3, v15, v5, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2069
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_b

    :cond_e
    const/4 v15, 0x0

    .line 2071
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/high16 v7, 0x41000000    # 8.0f

    .line 2072
    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-virtual {v3, v15, v5, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2073
    new-instance v5, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda11;

    invoke-direct {v5, v0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda11;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v9, "\u0412\u041d\u0415\u0421\u0422\u0418 \u0418\u0417 \u041a\u0410\u0417\u041d\u042b"

    const/4 v12, 0x1

    invoke-direct {v0, v9, v8, v12, v5}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2074
    new-instance v5, Landroid/view/View;

    iget-object v9, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v9}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2075
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-direct {v9, v7, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2076
    new-instance v5, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda12;

    invoke-direct {v5, v0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v7, "\u0421\u041e \u0421\u0412\u041e\u0415\u0413\u041e \u0421\u0427\u0401\u0422\u0410"

    const/4 v15, 0x0

    invoke-direct {v0, v7, v8, v15, v5}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2077
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2079
    :goto_b
    invoke-direct {v0, v15}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2081
    :cond_f
    const-string v3, "contracts"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    if-eqz v1, :cond_14

    .line 2082
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-lez v3, :cond_14

    .line 2083
    const-string v3, "\u041a\u043e\u043d\u0442\u0440\u0430\u043a\u0442\u044b \u043a\u043b\u0430\u043d\u0430"

    const-string v5, "\u043d\u0430\u0433\u0440\u0430\u0434\u0430 \u2014 \u0432 \u043a\u0430\u0437\u043d\u0443"

    const v7, -0xb02974

    invoke-direct {v0, v3, v5, v7}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v13, 0x0

    .line 2084
    :goto_c
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v13, v3, :cond_14

    .line 2085
    invoke-virtual {v1, v13}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    .line 2086
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 2087
    new-instance v6, Lru/stalker/cop/WarPage$Glass;

    const/4 v15, 0x0

    invoke-direct {v6, v0, v15}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 2088
    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    const/high16 v8, 0x41100000    # 9.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    invoke-virtual {v5, v6, v8, v9, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2089
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 2090
    const-string v8, "title"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "done"

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_10

    move v10, v7

    goto :goto_d

    :cond_10
    const v10, -0x121724

    :goto_d
    const/high16 v12, 0x41500000    # 13.0f

    const/4 v14, 0x1

    invoke-direct {v0, v8, v12, v10, v14}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v11, 0x3f800000    # 1.0f

    const/4 v14, -0x2

    const/4 v15, 0x0

    invoke-direct {v10, v15, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2091
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_11

    const-string v8, "\u0432\u044b\u043f\u043e\u043b\u043d\u0435\u043d"

    goto :goto_e

    :cond_11
    const-string v8, "reward"

    invoke-virtual {v3, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v4, "+"

    invoke-direct {v10, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_e
    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12

    move v4, v7

    goto :goto_f

    :cond_12
    const v4, -0xbb6c0

    :goto_f
    const/4 v7, 0x1

    const/high16 v10, 0x41400000    # 12.0f

    invoke-direct {v0, v8, v10, v4, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2092
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2093
    const-string v4, "value"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    int-to-float v4, v4

    const-string v6, "goal"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v4, v6

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_13

    const v3, -0xb02974

    goto :goto_10

    :cond_13
    const v3, -0xbb6c0

    :goto_10
    const/4 v6, 0x4

    invoke-direct {v0, v4, v3, v6}, Lru/stalker/cop/WarPage;->bar(FII)Landroid/view/View;

    move-result-object v3

    .line 2094
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    check-cast v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2095
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2096
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v13, v13, 0x1

    const/high16 v4, 0x41200000    # 10.0f

    const v7, -0xb02974

    goto/16 :goto_c

    :cond_14
    return-object v2
.end method

.method private clanCell(Lorg/json/JSONObject;Ljava/lang/Runnable;)Landroid/view/View;
    .locals 8

    .line 1244
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1245
    new-instance v1, Lru/stalker/cop/WarPage$Glass;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 1246
    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-virtual {v0, v3, v5, v1, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1247
    new-instance v1, Lru/stalker/cop/SocialViews$Hex;

    iget-object v3, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    const-string v5, "emblem"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "color"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    invoke-direct {v1, v3, v5, v7}, Lru/stalker/cop/SocialViews$Hex;-><init>(Landroid/content/Context;II)V

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41d00000    # 26.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/high16 v7, 0x41f00000    # 30.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-direct {v3, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1248
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1249
    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-virtual {v1, v3, v2, v2, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1250
    const-string v3, "tag"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "["

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "]"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Lru/stalker/cop/SocialArt;->clanColor(I)I

    move-result v4

    const/high16 v5, 0x41280000    # 10.5f

    const/4 v6, 0x1

    invoke-direct {p0, v3, v5, v4, v6}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1251
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1252
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1253
    const-string v3, "name"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41480000    # 12.5f

    const v5, -0x121724

    invoke-direct {p0, v3, v4, v5, v6}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1254
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1255
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1256
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1257
    const-string v3, "online"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-lez p1, :cond_0

    .line 1258
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0432 \u0441\u0435\u0442\u0438 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    const-string v3, "\u043d\u0438\u043a\u043e\u0433\u043e \u0432 \u0441\u0435\u0442\u0438"

    :goto_0
    if-lez p1, :cond_1

    const p1, -0xb02974

    goto :goto_1

    :cond_1
    const p1, -0x948e88

    :goto_1
    const/high16 v4, 0x41180000    # 9.5f

    invoke-direct {p0, v3, v4, p1, v2}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1259
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p1, v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1260
    new-instance p1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda26;

    invoke-direct {p1, p2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda26;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private clanLine()Landroid/view/View;
    .locals 12

    .line 657
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v0}, Lru/stalker/cop/WarPage$Bridge;->myClan()Lorg/json/JSONObject;

    move-result-object v0

    .line 658
    iget-object v1, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const-string v3, "mine"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_0

    :cond_0
    move-object v1, v2

    .line 659
    :goto_0
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/high16 v4, 0x40e00000    # 7.0f

    .line 660
    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-virtual {v3, v5, v4, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const v4, -0x716b65

    if-nez v0, :cond_1

    if-nez v1, :cond_1

    .line 662
    const-string v0, "\u0411\u0435\u0437 \u043a\u043b\u0430\u043d\u0430 \u2014 \u0432\u044b\u0437\u043e\u0432\u044b \u0438 \u041a\u0443\u0431\u043e\u043a \u0434\u043b\u044f \u043a\u043b\u0430\u043d\u043e\u0432"

    const/high16 v1, 0x41280000    # 10.5f

    invoke-direct {p0, v0, v1, v4, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v3

    .line 665
    :cond_1
    const-string v6, "color"

    if-eqz v0, :cond_2

    new-instance v7, Lru/stalker/cop/SocialViews$Hex;

    iget-object v8, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    const-string v9, "emblem"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    invoke-direct {v7, v8, v9, v10}, Lru/stalker/cop/SocialViews$Hex;-><init>(Landroid/content/Context;II)V

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x41800000    # 16.0f

    invoke-direct {p0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    const/high16 v10, 0x41900000    # 18.0f

    invoke-direct {p0, v10}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 666
    :cond_2
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v7

    if-eqz v0, :cond_3

    const/high16 v8, 0x40c00000    # 6.0f

    goto :goto_1

    :cond_3
    const/4 v8, 0x0

    .line 667
    :goto_1
    invoke-direct {p0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-virtual {v7, v8, v5, v5, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v0, :cond_4

    .line 668
    const-string v8, "tag"

    invoke-virtual {v0, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "name"

    invoke-virtual {v0, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "["

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "] "

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_2

    :cond_4
    const-string v8, "\u0412\u0430\u0448 \u043a\u043b\u0430\u043d"

    :goto_2
    if-eqz v0, :cond_5

    .line 669
    invoke-virtual {v0, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Lru/stalker/cop/SocialArt;->clanColor(I)I

    move-result v6

    goto :goto_3

    :cond_5
    const v6, -0x121724

    :goto_3
    const/high16 v9, 0x41380000    # 11.5f

    const/4 v10, 0x1

    .line 668
    invoke-direct {p0, v8, v9, v6, v10}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    .line 670
    invoke-virtual {v6, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 671
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 672
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 673
    const-string v6, "rating"

    if-eqz v1, :cond_6

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    goto :goto_4

    :cond_6
    move-object v8, v2

    :goto_4
    if-eqz v8, :cond_8

    .line 675
    invoke-virtual {v8, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    const-string v8, "place"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_7

    const-string v8, " \u00b7 \u0431\u0435\u0437 \u0431\u043e\u0451\u0432"

    goto :goto_5

    :cond_7
    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, " \u00b7 "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "-\u0435 \u043c\u0435\u0441\u0442\u043e"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_5
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v11, "\u0431\u0438\u0442\u0432\u044b \u043a\u043b\u0430\u043d\u043e\u0432 "

    invoke-direct {v9, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v8, 0x41180000    # 9.5f

    invoke-direct {p0, v6, v8, v4, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 676
    invoke-virtual {v4, v10}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 677
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 678
    invoke-virtual {v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 680
    :cond_8
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v5, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v0, :cond_9

    .line 681
    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_6

    :cond_9
    if-eqz v1, :cond_a

    const-string v0, "clan"

    invoke-virtual {v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_a
    :goto_6
    if-eqz v2, :cond_b

    .line 682
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_b

    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda96;

    invoke-direct {v0, p0, v2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda96;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_b
    return-object v3
.end method

.method private clanTab(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 868
    iget-object v2, v0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const-string v4, "mine"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    goto :goto_0

    :cond_0
    move-object v2, v3

    .line 869
    :goto_0
    const-string v4, "rating"

    if-eqz v2, :cond_1

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    :cond_1
    if-nez v2, :cond_2

    .line 870
    const-string v2, "\u0412\u044b \u043d\u0435 \u0432 \u043a\u043b\u0430\u043d\u0435. \u0412\u0441\u0442\u0443\u043f\u0438\u0442\u0435 \u0432 \u043a\u043b\u0430\u043d \u0438\u043b\u0438 \u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u0432\u043e\u0439 \u0432\u043e \u0432\u043a\u043b\u0430\u0434\u043a\u0435 \u00ab\u041a\u043b\u0430\u043d\u044b\u00bb: \u0437\u0435\u043c\u043b\u0438, \u0432\u043e\u0439\u043d\u044b, \u0432\u044b\u0437\u043e\u0432\u044b, \u041a\u0443\u0431\u043e\u043a \u0438 \u043a\u043e\u043d\u0442\u0440\u0430\u043a\u0442\u044b \u2014 \u0434\u043b\u044f \u043a\u043b\u0430\u043d\u043e\u0432."

    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_2

    :cond_2
    if-eqz v3, :cond_4

    .line 872
    const-string v5, "place"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v5, "\u0435\u0449\u0451 \u0431\u0435\u0437 \u0431\u043e\u0451\u0432"

    goto :goto_1

    :cond_3
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "-\u0435 \u043c\u0435\u0441\u0442\u043e"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_1
    const-string v6, "\u0411\u0438\u0442\u0432\u044b \u043a\u043b\u0430\u043d\u043e\u0432"

    const v7, -0xbb6c0

    invoke-direct {v0, v6, v5, v7}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 873
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 874
    new-instance v6, Lru/stalker/cop/WarPage$Glass;

    const/4 v8, 0x0

    invoke-direct {v6, v0, v8}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x41200000    # 10.0f

    .line 875
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    const/high16 v11, 0x41100000    # 9.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    invoke-virtual {v5, v9, v10, v6, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 876
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 877
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u0420\u0435\u0439\u0442\u0438\u043d\u0433 "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v9, 0x41600000    # 14.0f

    const v10, -0x121724

    const/4 v11, 0x1

    invoke-direct {v0, v4, v9, v10, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v9, v8, v10, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v6, v4, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 878
    const-string v4, "streak"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u0441\u0435\u0440\u0438\u044f "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v9, 0x41380000    # 11.5f

    invoke-direct {v0, v4, v9, v7, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 879
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 880
    const-string v4, "wins"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    int-to-long v9, v4

    const-string v4, "\u043f\u043e\u0431\u0435\u0434\u044b"

    const-string v7, "\u043f\u043e\u0431\u0435\u0434"

    const-string v11, "\u043f\u043e\u0431\u0435\u0434\u0430"

    invoke-static {v9, v10, v11, v4, v7}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 881
    const-string v7, "losses"

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    int-to-long v10, v7

    const-string v7, "\u043f\u043e\u0440\u0430\u0436\u0435\u043d\u0438\u044f"

    const-string v12, "\u043f\u043e\u0440\u0430\u0436\u0435\u043d\u0438\u0439"

    const-string v13, "\u043f\u043e\u0440\u0430\u0436\u0435\u043d\u0438\u0435"

    invoke-static {v10, v11, v13, v7, v12}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 882
    const-string v10, "draws"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    int-to-long v12, v10

    const-string v10, "\u043d\u0438\u0447\u044c\u0438"

    const-string v14, "\u043d\u0438\u0447\u044c\u0438\u0445"

    const-string v15, "\u043d\u0438\u0447\u044c\u044f"

    invoke-static {v12, v13, v15, v10, v14}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v12, "bestStreak"

    invoke-virtual {v3, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 "

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 \u043b\u0443\u0447\u0448\u0430\u044f \u0441\u0435\u0440\u0438\u044f "

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41280000    # 10.5f

    const v6, -0x716b65

    .line 880
    invoke-direct {v0, v3, v4, v6, v8}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x40400000    # 3.0f

    .line 883
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v3, v8, v4, v8, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 884
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 885
    const-string v3, "clan"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 886
    new-instance v3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda101;

    invoke-direct {v3, v0, v2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda101;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 887
    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_4
    :goto_2
    move-object/from16 v2, p2

    .line 889
    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->clanBlock(Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method private static clanTag(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 982
    const-string p0, "?"

    return-object p0

    .line 983
    :cond_0
    const-string v0, "tag"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 984
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v0, "name"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-direct {p0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "]"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private col()Landroid/widget/LinearLayout;
    .locals 2

    .line 108
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 109
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    return-object v0
.end method

.method private compact(Landroid/widget/TextView;)Landroid/widget/TextView;
    .locals 4

    const/4 v0, 0x2

    const/high16 v1, 0x41400000    # 12.0f

    .line 2295
    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v0, 0x40c00000    # 6.0f

    .line 2296
    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method private static contains(Lorg/json/JSONArray;Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-eqz p0, :cond_1

    .line 2474
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method private cupJoin(Ljava/lang/String;)V
    .locals 3

    .line 2110
    const-string v0, "cup_join"

    const-string v1, "source"

    const-string v2, "action"

    filled-new-array {v2, v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 2111
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda17;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v2, "war"

    invoke-interface {v0, v2, p1, v1}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method private current(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 8

    .line 1611
    const-string v0, "mode"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1612
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1613
    new-instance v2, Lru/stalker/cop/WarPage$Glass;

    invoke-static {v0}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v3

    invoke-direct {v2, p0, v3}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 1614
    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-virtual {v1, v2, v4, v5, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1615
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1616
    invoke-static {v0}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v3

    const-string v4, "\u0412\u042b \u0412 \u0411\u041e\u042e"

    const/high16 v5, 0x41300000    # 11.0f

    const/4 v6, 0x1

    invoke-direct {p0, v4, v5, v3, v6}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1617
    invoke-static {v0}, Lru/stalker/cop/WarHud;->modeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "map"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cop/WarPage;->mapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "mapName"

    invoke-virtual {p1, v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41700000    # 15.0f

    const v5, -0x121724

    invoke-direct {p0, v3, v4, v5, v6}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1618
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v7, 0x0

    invoke-direct {v3, v7, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1619
    invoke-static {v0}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v2

    new-instance v3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda28;

    invoke-direct {v3, p0, v0, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda28;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Lorg/json/JSONObject;)V

    const-string p1, "\u0412\u0415\u0420\u041d\u0423\u0422\u042c\u0421\u042f"

    invoke-direct {p0, p1, v2, v6, v3}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method static darker(I)I
    .locals 3

    shr-int/lit8 v0, p0, 0x10

    and-int/lit16 v0, v0, 0xff

    shr-int/lit8 v1, p0, 0x8

    and-int/lit16 v1, v1, 0xff

    and-int/lit16 p0, p0, 0xff

    mul-int/lit8 v0, v0, 0x6

    .line 208
    div-int/lit8 v0, v0, 0xa

    shl-int/lit8 v0, v0, 0x10

    const/high16 v2, -0x1000000

    or-int/2addr v0, v2

    mul-int/lit8 v1, v1, 0x6

    div-int/lit8 v1, v1, 0xa

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    mul-int/lit8 p0, p0, 0x6

    div-int/lit8 p0, p0, 0xa

    or-int/2addr p0, v0

    return p0
.end method

.method private static dayName(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 948
    :try_start_0
    invoke-static {p0}, Ljava/time/LocalDate;->parse(Ljava/lang/CharSequence;)Ljava/time/LocalDate;

    move-result-object v0

    .line 949
    const-string v1, "\u043f\u043d"

    const-string v2, "\u0432\u0442"

    const-string v3, "\u0441\u0440"

    const-string v4, "\u0447\u0442"

    const-string v5, "\u043f\u0442"

    const-string v6, "\u0441\u0431"

    const-string v7, "\u0432\u0441"

    filled-new-array/range {v1 .. v7}, [Ljava/lang/String;

    move-result-object v1

    .line 950
    invoke-virtual {v0}, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/DayOfWeek;->getValue()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    invoke-virtual {v0}, Ljava/time/LocalDate;->getDayOfMonth()I

    move-result v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v4, "%02d"

    invoke-virtual {v0}, Ljava/time/LocalDate;->getMonthValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v3, v4, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method private dialog()Landroid/app/Dialog;
    .locals 2

    .line 1164
    new-instance v0, Landroid/app/Dialog;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1165
    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    return-object v0
.end method

.method static dm(J)Ljava/lang/String;
    .locals 3

    .line 1096
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "d.MM HH:mm"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static ended(Lorg/json/JSONObject;)J
    .locals 3

    .line 978
    const-string v0, "ended"

    const-wide/16 v1, 0x0

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    const-string v2, "endedAt"

    invoke-virtual {p0, v2, v0, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method private enter(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 1673
    iget-boolean v0, p0, Lru/stalker/cop/WarPage;->playable:Z

    if-nez v0, :cond_0

    .line 1674
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string p2, "\u041e\u043d\u043b\u0430\u0439\u043d-\u0431\u0438\u0442\u0432\u044b \u043a\u043b\u0430\u043d\u043e\u0432 \u0438\u0434\u0443\u0442 \u0432 \u00ab\u0417\u043e\u0432\u0435 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb \u2014 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0435\u0433\u043e \u0438 \u0432\u043e\u0439\u0434\u0438\u0442\u0435 \u0432 \u0431\u043e\u0439 \u0432 \u0440\u0430\u0437\u0434\u0435\u043b\u0435 \u00ab\u0412\u043e\u0439\u043d\u0430 \u043a\u043b\u0430\u043d\u043e\u0432\u00bb"

    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    :cond_0
    const/4 v0, 0x0

    .line 1677
    iput v0, p0, Lru/stalker/cop/WarPage;->waitTries:I

    .line 1678
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v1, "\u0421\u0435\u0440\u0432\u0435\u0440 \u0417\u043e\u043d\u044b \u0438\u0449\u0435\u0442 \u0432\u0430\u043c \u0431\u043e\u0439\u2026"

    invoke-interface {v0, v1}, Lru/stalker/cop/WarPage$Bridge;->loading(Ljava/lang/String;)V

    .line 1679
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->request(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private equip(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 2572
    const-string v0, "action"

    const-string v1, "equip"

    filled-new-array {v0, v1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    if-nez p2, :cond_0

    .line 2573
    :try_start_0
    sget-object p2, Lorg/json/JSONObject;->NULL:Ljava/lang/Object;

    :cond_0
    invoke-virtual {v0, p1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 2574
    :catch_0
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda90;

    invoke-direct {p2, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda90;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v1, "war"

    invoke-interface {p1, v1, v0, p2}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method private fighterCard(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 688
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 689
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->heroBg()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 690
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v3

    const/high16 v4, 0x41300000    # 11.0f

    .line 691
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41100000    # 9.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-virtual {v3, v5, v7, v4, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 692
    const-string v4, "season"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 693
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 694
    const-string v6, "\u0412\u041e\u0419\u041d\u0410 \u041a\u041b\u0410\u041d\u041e\u0412"

    const/high16 v7, 0x41280000    # 10.5f

    const v8, -0x8890

    const/4 v9, 0x1

    invoke-direct {v0, v6, v7, v8, v9}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    const v8, 0x3e23d70a    # 0.16f

    .line 695
    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 696
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 697
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, -0x716b65

    const/high16 v8, 0x41180000    # 9.5f

    .line 698
    const-string v10, " \u00b7 "

    const-string v11, "name"

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    const/4 v14, 0x0

    if-eqz v4, :cond_0

    .line 699
    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    const-string v7, "daysLeft"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u0434."

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v8, v6, v14}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 700
    invoke-virtual {v4, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 701
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const v7, 0x800005

    .line 702
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 703
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v7, v14, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 705
    :cond_0
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 706
    const-string v4, "me"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const v5, -0x121724

    const/4 v7, -0x1

    if-nez v4, :cond_2

    .line 708
    const-string v4, "server"

    invoke-virtual {v1, v4, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u0412\u043e\u0439\u0434\u0438\u0442\u0435 \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0421\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u0430, \u0447\u0442\u043e\u0431\u044b \u0432\u043e\u0435\u0432\u0430\u0442\u044c \u0438 \u043f\u043e\u043f\u0430\u0441\u0442\u044c \u0432 \u0442\u0430\u0431\u043b\u0438\u0446\u044b."

    goto :goto_0

    :cond_1
    const-string v1, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043e\u043d\u043b\u0430\u0439\u043d-\u0431\u043e\u0451\u0432 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435 \u043e\u0442\u0432\u0435\u0447\u0430\u0435\u0442 \u2014 \u0431\u0438\u0442\u0432\u044b \u043a\u043b\u0430\u043d\u043e\u0432 \u0441 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442."

    :goto_0
    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v1, v4, v5, v14}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 709
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v1, v14, v4, v14, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 710
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 711
    new-instance v1, Landroid/view/View;

    iget-object v4, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 712
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v4, v9, v14, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 713
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->clanLine()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 714
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2

    .line 717
    :cond_2
    const-string v1, "league"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_3

    .line 718
    const-string v7, "color"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    :goto_1
    const v15, -0x655852

    invoke-static {v7, v15}, Lru/stalker/cop/WarPage;->parseColor(Ljava/lang/String;I)I

    move-result v7

    .line 719
    const-string v15, "rating"

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v15

    const-string v6, "seasonRating"

    invoke-virtual {v4, v6, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    .line 720
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v15

    const/high16 v8, 0x41000000    # 8.0f

    .line 721
    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-virtual {v15, v14, v12, v14, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v1, :cond_4

    .line 722
    iget-object v12, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    const-string v13, "key"

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v9, "wb_league_"

    invoke-direct {v5, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v12, v5}, Lru/stalker/cop/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v5

    goto :goto_2

    :cond_4
    const/4 v5, 0x0

    :goto_2
    if-eqz v5, :cond_5

    .line 724
    new-instance v9, Landroid/widget/ImageView;

    iget-object v12, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v9, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 725
    invoke-virtual {v9, v5}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 726
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42200000    # 40.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-direct {v5, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v15, v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_3

    .line 727
    :cond_5
    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const/16 v9, 0x28

    invoke-direct {v0, v7, v5, v9}, Lru/stalker/cop/WarPage;->medal(ILjava/lang/String;I)Landroid/view/View;

    move-result-object v5

    invoke-virtual {v15, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 728
    :goto_3
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 729
    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-virtual {v5, v9, v14, v14, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v1, :cond_6

    .line 730
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_6
    const-string v1, "\u0411\u0435\u0437 \u043b\u0438\u0433\u0438"

    :goto_4
    const/high16 v9, 0x41700000    # 15.0f

    const/4 v12, 0x1

    invoke-direct {v0, v1, v9, v7, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 731
    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 732
    invoke-virtual {v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 734
    const-string v1, "calibration"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    const-string v12, "\u0431\u043e\u0451\u0432"

    if-lez v9, :cond_7

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    move-object/from16 v16, v15

    int-to-long v14, v13

    const-string v13, "\u0431\u043e\u0439"

    const-string v8, "\u0431\u043e\u044f"

    invoke-static {v14, v15, v13, v8, v12}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "\u043a\u0430\u043b\u0438\u0431\u0440\u043e\u0432\u043a\u0430 \u00b7 "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, " "

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_5
    const v9, -0x121724

    const/4 v13, 0x0

    const/high16 v14, 0x41280000    # 10.5f

    goto :goto_7

    :cond_7
    move-object/from16 v16, v15

    .line 735
    const-string v8, "place"

    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_8

    const-string v8, ""

    goto :goto_6

    :cond_8
    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, "-\u0435 \u043c\u0435\u0441\u0442\u043e"

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    :goto_6
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, " \u043e\u0447\u043a\u043e\u0432"

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_5

    .line 734
    :goto_7
    invoke-direct {v0, v8, v14, v9, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    const/4 v9, 0x1

    .line 736
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 737
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 738
    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 739
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v8, v13, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    move-object/from16 v9, v16

    invoke-virtual {v9, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 740
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 741
    const-string v5, "nextLeague"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    const/high16 v8, 0x40c00000    # 6.0f

    if-eqz v5, :cond_a

    int-to-float v9, v6

    .line 743
    const-string v13, "from"

    invoke-virtual {v5, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    const/4 v14, 0x1

    invoke-static {v14, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    int-to-float v13, v13

    div-float/2addr v9, v13

    const/4 v13, 0x3

    invoke-direct {v0, v9, v7, v13}, Lru/stalker/cop/WarPage;->bar(FII)Landroid/view/View;

    move-result-object v7

    .line 744
    invoke-virtual {v7}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    iput v13, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 745
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 746
    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_9

    const-string v1, ""

    goto :goto_8

    :cond_9
    const-string v1, "from"

    invoke-virtual {v5, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    sub-int/2addr v1, v6

    const/4 v13, 0x0

    invoke-static {v13, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, " \u0435\u0449\u0451 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_8
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0434\u043e \u00ab"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\u00bb"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v5, -0x716b65

    const/high16 v6, 0x41180000    # 9.5f

    const/4 v13, 0x0

    invoke-direct {v0, v1, v6, v5, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/4 v14, 0x1

    .line 747
    invoke-virtual {v1, v14}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v5, 0x40400000    # 3.0f

    .line 748
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-virtual {v1, v13, v5, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 749
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_9

    :cond_a
    const/4 v13, 0x0

    .line 751
    :goto_9
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v5, 0x40e00000    # 7.0f

    .line 752
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-virtual {v1, v13, v5, v13, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 753
    const-string v5, "battles"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const v9, -0x121724

    invoke-direct {v0, v5, v12, v9}, Lru/stalker/cop/WarPage;->stat(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v6, v13, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 754
    const-string v5, "wins"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u043f\u043e\u0431\u0435\u0434"

    const v11, -0xb02974

    invoke-direct {v0, v5, v6, v11}, Lru/stalker/cop/WarPage;->stat(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 755
    const-string v5, "kills"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const-string v6, "deaths"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-static {v5, v6}, Lru/stalker/cop/WarPage;->kd(II)Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u0423/\u0421"

    const v11, -0xbb6c0

    invoke-direct {v0, v5, v6, v11}, Lru/stalker/cop/WarPage;->stat(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v13, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 756
    const-string v5, "mvp"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u00d7"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u043b\u0443\u0447\u0448\u0438\u0439"

    const v7, -0x9da6

    invoke-direct {v0, v5, v6, v7}, Lru/stalker/cop/WarPage;->stat(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v6, v13, v11, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 757
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 758
    const-string v1, "pass"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 760
    const-string v5, "perLevel"

    const/16 v6, 0x12c

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v5

    const/4 v14, 0x1

    invoke-static {v14, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 761
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 762
    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    const/4 v13, 0x0

    invoke-virtual {v6, v13, v11, v13, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 763
    const-string v11, "level"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "\u041f\u0440\u043e\u043f\u0443\u0441\u043a \u00b7 \u0443\u0440. "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "premium"

    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_b

    move v9, v7

    :cond_b
    const/4 v12, 0x1

    const/high16 v14, 0x41280000    # 10.5f

    invoke-direct {v0, v11, v14, v9, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 764
    const-string v9, "points"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    rem-int/2addr v1, v5

    int-to-float v1, v1

    int-to-float v5, v5

    div-float/2addr v1, v5

    const/4 v5, 0x3

    invoke-direct {v0, v1, v7, v5}, Lru/stalker/cop/WarPage;->bar(FII)Landroid/view/View;

    move-result-object v1

    .line 765
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x40400000    # 3.0f

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v5, v13, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v7, 0x41000000    # 8.0f

    .line 766
    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    iput v7, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 767
    invoke-virtual {v6, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 768
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 770
    :cond_c
    const-string v1, "bountyOnMe"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_d

    .line 771
    const-string v1, "bountyOnMe"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0417\u0430 \u0432\u0430\u0448\u0443 \u0433\u043e\u043b\u043e\u0432\u0443 \u2014 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v5, -0xaeb9

    const/4 v12, 0x1

    const/high16 v14, 0x41280000    # 10.5f

    invoke-direct {v0, v1, v14, v5, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 772
    invoke-virtual {v1, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v5, 0x40a00000    # 5.0f

    .line 773
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/4 v13, 0x0

    invoke-virtual {v1, v13, v5, v13, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 774
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 776
    :cond_d
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->clanLine()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 777
    const-string v1, "battle"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 778
    new-instance v4, Landroid/view/View;

    iget-object v5, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 779
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, 0x1

    const/4 v13, 0x0

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v5, v12, v13, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v1, :cond_e

    .line 782
    const-string v4, "mode"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 783
    invoke-static {v4}, Lru/stalker/cop/WarHud;->modeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "map"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cop/WarPage;->mapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "mapName"

    invoke-virtual {v1, v7, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0412\u042b \u0412 \u0411\u041e\u042e \u00b7 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v6

    const/4 v12, 0x1

    const/high16 v14, 0x41280000    # 10.5f

    invoke-direct {v0, v5, v14, v6, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 784
    invoke-virtual {v5, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 785
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v6, 0x40800000    # 4.0f

    .line 786
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    const/4 v13, 0x0

    invoke-virtual {v5, v13, v13, v13, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 787
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 788
    const-string v5, "clanBattle"

    const/4 v6, 0x0

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 789
    invoke-static {v4}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v6

    new-instance v7, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda37;

    invoke-direct {v7, v0, v4, v1, v5}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda37;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;)V

    const-string v1, "\u0412\u0415\u0420\u041d\u0423\u0422\u042c\u0421\u042f \u0412 \u0411\u041e\u0419"

    const/4 v12, 0x1

    invoke-direct {v0, v1, v6, v12, v7}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v0, v13}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 790
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2

    :cond_e
    const/4 v13, 0x0

    .line 793
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 794
    new-instance v4, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda38;

    invoke-direct {v4, v0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda38;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v5, "\u041e\u0411\u041b\u0418\u041a"

    const v6, -0xbb6c0

    invoke-direct {v0, v5, v6, v13, v4}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v5, v13, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 795
    new-instance v4, Landroid/view/View;

    iget-object v5, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 796
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    const/4 v12, 0x1

    invoke-direct {v5, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 797
    new-instance v4, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda39;

    invoke-direct {v4, v0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda39;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v5, "\u041d\u0410\u0401\u041c\u041d\u0418\u041a\u0418"

    const v6, -0x95d4

    const/4 v13, 0x0

    invoke-direct {v0, v5, v6, v13, v4}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v5, v13, v7, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 798
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 799
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private fightsTab(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .locals 8

    .line 958
    const-string v0, "live"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v3

    :goto_0
    const/4 v2, 0x0

    if-nez v1, :cond_1

    move v4, v2

    goto :goto_1

    .line 959
    :cond_1
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    :goto_1
    if-nez v0, :cond_2

    move v5, v2

    goto :goto_2

    :cond_2
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v5

    :goto_2
    add-int/2addr v4, v5

    const/4 v5, 0x4

    if-lez v4, :cond_4

    .line 961
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const v6, -0xb02974

    const-string v7, "\u0418\u0434\u0443\u0442 \u0441\u0435\u0439\u0447\u0430\u0441"

    invoke-direct {p0, v7, v4, v6}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move v4, v2

    :goto_3
    if-eqz v1, :cond_3

    .line 962
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_3

    invoke-virtual {v1, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->recentRow(Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v6

    invoke-direct {p0, v5}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {p1, v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_3
    move v1, v2

    :goto_4
    if-eqz v0, :cond_4

    .line 963
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_4

    invoke-virtual {v0, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {p0, v4, v3, v3}, Lru/stalker/cop/WarPage;->cbCard(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v4

    invoke-direct {p0, v5}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {p1, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    .line 965
    :cond_4
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 966
    const-string v1, "recent"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    iget-object v4, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    if-eqz v4, :cond_5

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    goto :goto_5

    :cond_5
    move-object v1, v3

    :goto_5
    move v4, v2

    :goto_6
    if-eqz p2, :cond_6

    .line 967
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v4, v6, :cond_6

    invoke-virtual {p2, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_6

    :cond_6
    move p2, v2

    :goto_7
    if-eqz v1, :cond_7

    .line 968
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge p2, v4, :cond_7

    invoke-virtual {v1, p2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_7

    .line 969
    :cond_7
    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda99;

    invoke-direct {p2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda99;-><init>()V

    invoke-static {v0, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 970
    const-string p2, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0435 \u0431\u043e\u0438"

    const v1, -0x121724

    invoke-direct {p0, p2, v3, v1}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 971
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_8

    const-string p2, "\u0411\u043e\u0451\u0432 \u0435\u0449\u0451 \u043d\u0435 \u0431\u044b\u043b\u043e \u2014 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u043f\u0435\u0440\u0432\u044b\u043c."

    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_8
    :goto_8
    const/16 p2, 0x10

    .line 972
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {p2, v1}, Ljava/lang/Math;->min(II)I

    move-result p2

    if-ge v2, p2, :cond_a

    .line 973
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lorg/json/JSONObject;

    .line 974
    const-string v1, "mode"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_9

    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->recentRow(Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object p2

    goto :goto_9

    :cond_9
    invoke-direct {p0, p2, v3, v3}, Lru/stalker/cop/WarPage;->cbCard(Lorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object p2

    :goto_9
    invoke-direct {p0, v5}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p1, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_a
    return-void
.end method

.method private fillHire(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V
    .locals 9

    .line 2698
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2699
    const-string v0, "rules"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/16 v1, 0x63

    if-eqz v0, :cond_0

    .line 2700
    const-string v2, "hire"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    .line 2701
    :cond_0
    iget v2, p0, Lru/stalker/cop/WarPage;->mercTab:I

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-ne v2, v3, :cond_1

    move v2, v3

    goto :goto_0

    :cond_1
    move v2, v4

    :goto_0
    if-eqz v2, :cond_2

    .line 2702
    const-string v5, "clan"

    goto :goto_1

    :cond_2
    const-string v5, "mine"

    :goto_1
    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    const/16 v6, 0x10

    const/16 v7, 0x8

    if-eqz v0, :cond_5

    if-eqz v2, :cond_3

    .line 2703
    const-string v8, "maxClan"

    goto :goto_2

    :cond_3
    const-string v8, "maxMine"

    :goto_2
    if-eqz v2, :cond_4

    goto :goto_3

    :cond_4
    move v6, v7

    :goto_3
    invoke-virtual {v0, v8, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    goto :goto_4

    :cond_5
    if-eqz v2, :cond_6

    goto :goto_4

    :cond_6
    move v6, v7

    :goto_4
    if-eqz v2, :cond_7

    .line 2704
    const-string v0, "\u041e\u0442\u0440\u044f\u0434 \u043a\u043b\u0430\u043d\u0430"

    goto :goto_5

    :cond_7
    const-string v0, "\u041c\u043e\u0439 \u043e\u0442\u0440\u044f\u0434"

    :goto_5
    if-eqz v5, :cond_8

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v5

    goto :goto_6

    :cond_8
    move v5, v4

    :goto_6
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u0438\u0437 "

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/high16 v5, 0x41300000    # 11.0f

    const v6, -0x121724

    invoke-direct {p0, v0, v5, v6, v3}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    const/high16 v5, 0x40a00000    # 5.0f

    .line 2705
    invoke-direct {p0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-virtual {v0, v4, v4, v4, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2706
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v2, :cond_a

    .line 2707
    const-string v0, "canManageClan"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_9

    goto :goto_7

    :cond_9
    const/high16 p2, 0x41280000    # 10.5f

    const v0, -0x716b65

    .line 2709
    const-string v1, "\u0412 \u043e\u0442\u0440\u044f\u0434 \u043a\u043b\u0430\u043d\u0430 \u043d\u0430\u043d\u0438\u043c\u0430\u044e\u0442 \u043b\u0438\u0434\u0435\u0440 \u0438 \u043e\u0444\u0438\u0446\u0435\u0440\u044b."

    invoke-direct {p0, v1, p2, v0, v4}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 2708
    :cond_a
    :goto_7
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u041d\u0410\u041d\u042f\u0422\u042c \u0411\u041e\u0419\u0426\u0410 \u00b7 "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u0416"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0, v2, v1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda8;-><init>(Lru/stalker/cop/WarPage;ZI)V

    const v1, -0xb02974

    invoke-direct {p0, p2, v1, v3, v0}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private fillMercs(Landroid/widget/ScrollView;Lorg/json/JSONObject;)V
    .locals 5

    .line 2713
    invoke-virtual {p1}, Landroid/widget/ScrollView;->removeAllViews()V

    const/4 v0, 0x0

    .line 2714
    invoke-virtual {p1, v0, v0}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 2715
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v2, 0x41000000    # 8.0f

    .line 2716
    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-virtual {v1, v0, v0, v0, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2717
    iget v2, p0, Lru/stalker/cop/WarPage;->mercTab:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_0

    const-string v2, "clan"

    goto :goto_0

    :cond_0
    const-string v2, "mine"

    :goto_0
    invoke-virtual {p2, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p2

    .line 2718
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :goto_1
    if-eqz p2, :cond_1

    .line 2719
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v0, v4, :cond_1

    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->mercCard(Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 2720
    :cond_1
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_3

    iget p2, p0, Lru/stalker/cop/WarPage;->mercTab:I

    if-ne p2, v3, :cond_2

    const-string p2, "\u0412 \u043e\u0442\u0440\u044f\u0434\u0435 \u043a\u043b\u0430\u043d\u0430 \u043f\u043e\u043a\u0430 \u043d\u0438\u043a\u043e\u0433\u043e."

    goto :goto_2

    :cond_2
    const-string p2, "\u041e\u0442\u0440\u044f\u0434 \u043f\u0443\u0441\u0442 \u2014 \u043d\u0430\u0439\u043c\u0438\u0442\u0435 \u043f\u0435\u0440\u0432\u043e\u0433\u043e \u0431\u043e\u0439\u0446\u0430 \u043a\u043d\u043e\u043f\u043a\u043e\u0439 \u0441\u043b\u0435\u0432\u0430."

    :goto_2
    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_3
    const/4 p2, 0x3

    .line 2721
    invoke-direct {p0, v1, v2, p2}, Lru/stalker/cop/WarPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;I)V

    .line 2722
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-void
.end method

.method private fillShop(Landroid/widget/ScrollView;Lorg/json/JSONObject;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 2347
    invoke-virtual {v1}, Landroid/widget/ScrollView;->removeAllViews()V

    const/4 v3, 0x0

    .line 2348
    invoke-virtual {v1, v3, v3}, Landroid/widget/ScrollView;->scrollTo(II)V

    .line 2349
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v4

    const/high16 v5, 0x41000000    # 8.0f

    .line 2350
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-virtual {v4, v3, v3, v3, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2351
    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 2352
    iget-object v7, v0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    const-string v8, "pass"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    .line 2353
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 2354
    const-string v5, "premium"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 2355
    const-string v7, " (\u043e\u0442\u043a\u0440\u044b\u0442\u0430)"

    goto :goto_0

    :cond_0
    const-string v7, ""

    :goto_0
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "\u0421\u0432\u0435\u0440\u0445\u0443 \u2014 \u043d\u0430\u0433\u0440\u0430\u0434\u0430 \u0434\u043b\u044f \u0432\u0441\u0435\u0445, \u0441\u043d\u0438\u0437\u0443 \u2014 \u043f\u043b\u0430\u0442\u043d\u043e\u0439 \u0432\u0435\u0442\u043a\u0438"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ". \u0417\u043e\u043b\u043e\u0442\u044b\u0435 \u0443\u0440\u043e\u0432\u043d\u0438 \u043f\u0440\u043e\u0439\u0434\u0435\u043d\u044b."

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2356
    const-string v7, "track"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v7

    :goto_1
    if-eqz v7, :cond_1

    .line 2357
    invoke-virtual {v7}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v3, v8, :cond_1

    invoke-virtual {v7, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    const-string v9, "level"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    invoke-direct {v0, v8, v9, v5}, Lru/stalker/cop/WarPage;->passCell(Lorg/json/JSONObject;IZ)Landroid/view/View;

    move-result-object v8

    invoke-interface {v6, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x5

    .line 2358
    invoke-direct {v0, v4, v6, v2}, Lru/stalker/cop/WarPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;I)V

    goto/16 :goto_9

    .line 2359
    :cond_2
    iget-object v7, v0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    const-string v8, "bounty"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    const/4 v9, 0x1

    if-eqz v7, :cond_3

    .line 2360
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 2361
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v6

    .line 2362
    new-instance v7, Lru/stalker/cop/WarPage$Glass;

    const v8, -0xaeb9

    invoke-direct {v7, v0, v8}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 2363
    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    invoke-virtual {v6, v10, v11, v12, v13}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v10, 0x41700000    # 15.0f

    const v11, -0x121724

    .line 2364
    const-string v12, "\u041d\u0410\u0413\u0420\u0410\u0414\u0410 \u0417\u0410 \u0413\u041e\u041b\u041e\u0412\u0423"

    invoke-direct {v0, v12, v10, v11, v9}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2365
    const-string v10, "min"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    const-string v11, "max"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    const-string v12, "days"

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    .line 2366
    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    int-to-long v14, v14

    const-string v5, "\u0434\u043d\u044f"

    const-string v7, "\u0434\u043d\u0435\u0439"

    const-string v3, "\u0434\u0435\u043d\u044c"

    invoke-static {v14, v15, v3, v5, v7}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "\u043e\u0442 "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u0434\u043e "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432 \u00b7 \u0441\u0440\u043e\u043a "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/high16 v5, 0x41380000    # 11.5f

    .line 2365
    invoke-direct {v0, v3, v5, v8, v9}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v5, 0x40400000    # 3.0f

    .line 2367
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/4 v7, 0x0

    invoke-virtual {v3, v7, v5, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2368
    invoke-virtual {v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2370
    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    const-string v5, "fee"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "\u0423\u0434\u0435\u0440\u0436\u0438\u0442\u0435 \u043f\u0430\u043b\u0435\u0446 \u043d\u0430 \u0431\u043e\u0439\u0446\u0435 \u0432 \u0442\u0430\u0431\u043b\u0438\u0446\u0430\u0445 \u0441\u0435\u0437\u043e\u043d\u0430 \u2014 \u0438 \u043d\u0430\u0437\u043d\u0430\u0447\u044c\u0442\u0435 \u043d\u0430\u0433\u0440\u0430\u0434\u0443 \u0437\u0430 \u0435\u0433\u043e \u0433\u043e\u043b\u043e\u0432\u0443. \u041a\u0442\u043e \u0443\u0431\u044c\u0451\u0442 \u0435\u0433\u043e \u0432 \u043e\u043d\u043b\u0430\u0439\u043d-\u0431\u043e\u044e \u0437\u0430 "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u0434\u043d\u0435\u0439, \u043f\u043e\u043b\u0443\u0447\u0438\u0442 \u0436\u0435\u0442\u043e\u043d\u044b; \u043d\u0438\u043a\u0442\u043e \u2014 \u0436\u0435\u0442\u043e\u043d\u044b \u0432\u0435\u0440\u043d\u0443\u0442\u0441\u044f \u0432\u0430\u043c (\u0441\u0431\u043e\u0440 \u0417\u043e\u043d\u044b "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "% \u043d\u0435 \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0430\u0435\u0442\u0441\u044f)."

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, -0x2f3440

    const/high16 v5, 0x41400000    # 12.0f

    const/4 v7, 0x0

    .line 2369
    invoke-direct {v0, v2, v5, v3, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x41000000    # 8.0f

    .line 2371
    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-virtual {v2, v7, v3, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2372
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v2, 0x6

    .line 2373
    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v4, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_9

    :cond_3
    move v7, v3

    .line 2375
    const-string v3, "owned"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    const-string v5, "clanOwned"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    .line 2376
    const-string v8, "active"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    .line 2377
    const-string v10, "card"

    iget-object v11, v0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    const-string v11, "banner"

    if-eqz v10, :cond_4

    const-string v10, "\u041a\u0430\u0440\u0442\u043e\u0447\u043a\u0443 \u0432\u0438\u0434\u0438\u0442 \u0443\u0431\u0438\u0442\u044b\u0439 \u0432\u0430\u043c\u0438 \u0438 \u0432\u0441\u0435 \u043d\u0430 \u0442\u0430\u0431\u043b\u043e"

    goto :goto_2

    .line 2378
    :cond_4
    iget-object v10, v0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    invoke-virtual {v11, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    const-string v10, "\u0417\u043d\u0430\u043c\u044f \u2014 \u043d\u0430\u0434 \u0432\u0430\u0448\u0438\u043c \u043a\u043b\u0430\u043d\u043e\u043c \u0432 \u0431\u043e\u044e \u0438 \u043d\u0430 \u0442\u0430\u0431\u043b\u043e"

    goto :goto_2

    :cond_5
    const-string v10, "\u041a\u043b\u0438\u0447 \u2014 \u0437\u0430\u0441\u0442\u0430\u0432\u043a\u0430, \u043a\u043e\u0433\u0434\u0430 \u0432\u0430\u0448\u0430 \u0441\u0442\u043e\u0440\u043e\u043d\u0430 \u043f\u043e\u0431\u0435\u0436\u0434\u0430\u0435\u0442"

    .line 2377
    :goto_2
    invoke-direct {v0, v10}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2379
    const-string v10, "items"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move v10, v7

    :goto_3
    if-eqz v2, :cond_a

    .line 2380
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v12

    if-ge v10, v12, :cond_a

    .line 2381
    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v12

    .line 2382
    iget-object v13, v0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    const-string v14, "kind"

    invoke-virtual {v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_6

    goto :goto_7

    .line 2383
    :cond_6
    const-string v13, "id"

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v3, v14}, Lru/stalker/cop/WarPage;->contains(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v14

    if-nez v14, :cond_8

    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v5, v14}, Lru/stalker/cop/WarPage;->contains(Lorg/json/JSONArray;Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_7

    goto :goto_4

    :cond_7
    move v14, v7

    goto :goto_5

    :cond_8
    :goto_4
    move v14, v9

    :goto_5
    if-eqz v8, :cond_9

    .line 2384
    invoke-virtual {v12, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iget-object v15, v0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v13, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9

    move v13, v9

    goto :goto_6

    :cond_9
    move v13, v7

    .line 2385
    :goto_6
    invoke-direct {v0, v12, v14, v13}, Lru/stalker/cop/WarPage;->itemCard(Lorg/json/JSONObject;ZZ)Landroid/view/View;

    move-result-object v12

    invoke-interface {v6, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_7
    add-int/lit8 v10, v10, 0x1

    goto :goto_3

    .line 2387
    :cond_a
    invoke-interface {v6}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_b

    const-string v2, "\u041f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u043e \u2014 \u043d\u043e\u0432\u044b\u0435 \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f \u0441 \u0441\u0435\u0437\u043e\u043d\u043e\u043c."

    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2388
    :cond_b
    iget-object v2, v0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    invoke-virtual {v11, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    const/4 v2, 0x4

    goto :goto_8

    :cond_c
    const/4 v2, 0x3

    :goto_8
    invoke-direct {v0, v4, v6, v2}, Lru/stalker/cop/WarPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;I)V

    .line 2390
    :goto_9
    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-void
.end method

.method private fillSide(Landroid/widget/ScrollView;Lorg/json/JSONObject;)V
    .locals 3

    .line 856
    invoke-virtual {p1}, Landroid/widget/ScrollView;->removeAllViews()V

    .line 857
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x41000000    # 8.0f

    .line 858
    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 859
    iget v1, p0, Lru/stalker/cop/WarPage;->sideTab:I

    if-nez v1, :cond_0

    invoke-direct {p0, v0, p2}, Lru/stalker/cop/WarPage;->clanTab(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_0
    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    .line 860
    invoke-direct {p0, v0, p2}, Lru/stalker/cop/WarPage;->callsTab(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    goto :goto_0

    :cond_1
    const/4 v2, 0x2

    if-ne v1, v2, :cond_2

    .line 861
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->tops()Landroid/view/View;

    move-result-object p2

    const/4 v1, 0x4

    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_0

    .line 862
    :cond_2
    invoke-direct {p0, v0, p2}, Lru/stalker/cop/WarPage;->fightsTab(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    .line 863
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-void
.end method

.method private forfeitAsk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 2

    .line 1100
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041e\u0442\u043a\u0430\u0437 \u043e\u0442 \u0432\u044b\u0437\u043e\u0432\u0430 \u2014 \u043c\u044f\u0433\u043a\u043e\u0435 \u0442\u0435\u0445\u043d\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u043f\u043e\u0440\u0430\u0436\u0435\u043d\u0438\u0435 (02.12): \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0443 \u2014 \u043f\u043e\u0431\u0435\u0434\u0430 \u0438 \u043f\u043e\u043b\u043e\u0432\u0438\u043d\u0430 \u0440\u0435\u0439\u0442\u0438\u043d\u0433\u0430, \u0443 \u0432\u0430\u0448\u0435\u0433\u043e \u043a\u043b\u0430\u043d\u0430 \u043c\u0438\u043d\u0443\u0441 400 \u0432\u043b\u0438\u044f\u043d\u0438\u044f \u043d\u0430 \u0437\u0435\u043c\u043b\u044e \u00ab"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb, \u0441\u0442\u0430\u0432\u043a\u0430 \u0438\u0437 \u043a\u0430\u0437\u043d\u044b \u043d\u0435 \u0431\u0435\u0440\u0451\u0442\u0441\u044f. \u041e\u0442\u043c\u0435\u043d\u0430 \u0441\u043e\u0433\u043b\u0430\u0441\u043e\u0432\u0430\u043d\u043d\u043e\u0439 \u0431\u0438\u0442\u0432\u044b \u0438\u043b\u0438 \u043d\u0435\u044f\u0432\u043a\u0430 \u043a \u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u043d\u043e\u043c\u0443 \u0432\u0440\u0435\u043c\u0435\u043d\u0438 \u2014 \u0441\u0442\u0440\u043e\u0436\u0435: \u043c\u0438\u043d\u0443\u0441 2500 \u0432\u043b\u0438\u044f\u043d\u0438\u044f \u0438 \u0441\u0442\u0430\u0432\u043a\u0430."

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 1101
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda40;

    invoke-direct {p2, p3}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda40;-><init>(Ljava/lang/Runnable;)V

    .line 1104
    const-string p3, "\u0414\u0430, \u043e\u0442\u043a\u0430\u0437\u0430\u0442\u044c\u0441\u044f"

    invoke-virtual {p1, p3, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041d\u0435\u0442"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private full(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 121
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 122
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private gathering(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    .line 1733
    invoke-static {v1}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v3

    if-eqz v2, :cond_0

    .line 1734
    const-string v4, "status"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    goto :goto_0

    :cond_0
    const-string v4, ""

    :goto_0
    const-string v5, "starting"

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    .line 1735
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v5

    const/4 v6, 0x0

    .line 1736
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    const/high16 v7, 0x40000000    # 2.0f

    .line 1737
    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-virtual {v5, v6, v8, v6, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1740
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v8

    .line 1741
    invoke-direct {v0, v1, v3}, Lru/stalker/cop/WarPage;->modeArt(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v9, 0x41600000    # 14.0f

    .line 1742
    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v14

    invoke-virtual {v8, v10, v12, v13, v14}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v4, :cond_1

    .line 1743
    const-string v10, "\u0421\u0415\u0420\u0412\u0415\u0420 \u0417\u041e\u041d\u042b \u0417\u0410\u041f\u0423\u0421\u041a\u0410\u0415\u0422 \u0411\u041e\u0419"

    goto :goto_1

    :cond_1
    const-string v10, "\u0421\u0411\u041e\u0420 \u0411\u041e\u0419\u0426\u041e\u0412"

    :goto_1
    const/high16 v12, 0x41300000    # 11.0f

    const/4 v13, 0x1

    invoke-direct {v0, v10, v12, v3, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const v14, 0x3e4ccccd    # 0.2f

    .line 1744
    invoke-virtual {v10, v14}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1745
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1746
    invoke-static {v1}, Lru/stalker/cop/WarHud;->modeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v10, v15}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    const/high16 v15, 0x41b00000    # 22.0f

    const v7, -0x121724

    invoke-direct {v0, v10, v15, v7, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const/high16 v15, 0x40800000    # 4.0f

    .line 1747
    invoke-direct {v0, v15}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-virtual {v10, v6, v12, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1748
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v10, -0x2f3440

    if-eqz v2, :cond_2

    .line 1749
    const-string v12, "map"

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lru/stalker/cop/WarPage;->mapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-string v15, "mapName"

    invoke-virtual {v2, v15, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v0, v12, v9, v10, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1750
    :cond_2
    new-instance v9, Landroid/view/View;

    iget-object v12, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v9, v12}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1751
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v15, 0x3f800000    # 1.0f

    invoke-direct {v12, v13, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v8, v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const-wide/16 v14, 0x0

    if-eqz v2, :cond_3

    .line 1752
    const-string v9, "gatherUntil"

    invoke-virtual {v2, v9}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v16

    goto :goto_2

    :cond_3
    move-wide/from16 v16, v14

    :goto_2
    cmp-long v9, v16, v14

    if-lez v9, :cond_4

    .line 1753
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v18

    sub-long v16, v16, v18

    const-wide/16 v18, 0x3e8

    div-long v10, v16, v18

    invoke-static {v14, v15, v10, v11}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v10

    goto :goto_3

    :cond_4
    const-wide/16 v10, -0x1

    :goto_3
    cmp-long v14, v10, v14

    const/high16 v15, 0x41280000    # 10.5f

    const v9, -0x716b65

    if-ltz v14, :cond_5

    if-nez v4, :cond_5

    .line 1755
    const-string v4, "\u0441\u0431\u043e\u0440 \u043f\u043e\u0433\u0430\u0441\u043d\u0435\u0442 \u0447\u0435\u0440\u0435\u0437"

    invoke-direct {v0, v4, v15, v9, v6}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1756
    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-wide/16 v17, 0x3c

    div-long v20, v10, v17

    invoke-static/range {v20 .. v21}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    rem-long v10, v10, v17

    invoke-static {v10, v11}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v10

    filled-new-array {v14, v10}, [Ljava/lang/Object;

    move-result-object v10

    const-string v11, "%d:%02d"

    invoke-static {v4, v11, v10}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    const/high16 v10, 0x41d00000    # 26.0f

    invoke-direct {v0, v4, v10, v7, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_4

    :cond_5
    if-eqz v4, :cond_6

    .line 1757
    const-string v4, "\u0433\u043e\u0442\u043e\u0432\u0438\u043c \u0430\u0440\u0435\u043d\u0443\u2026"

    const/high16 v10, 0x41500000    # 13.0f

    invoke-direct {v0, v4, v10, v3, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1758
    :cond_6
    :goto_4
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const v10, 0x3e99999a    # 0.3f

    const/4 v11, -0x1

    invoke-direct {v4, v6, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1761
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1762
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    const/16 v8, 0x10

    .line 1763
    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v8, 0x0

    if-eqz v2, :cond_7

    .line 1764
    const-string v10, "humans"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    goto :goto_5

    :cond_7
    move-object v10, v8

    :goto_5
    if-eqz v2, :cond_8

    const-string v14, "bots"

    invoke-virtual {v2, v14}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v14

    goto :goto_6

    :cond_8
    move-object v14, v8

    :goto_6
    if-eqz v2, :cond_9

    .line 1765
    const-string v8, "teamNames"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    :cond_9
    if-eqz v2, :cond_a

    .line 1766
    const-string v12, "side"

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    goto :goto_7

    :cond_a
    move v12, v6

    :goto_7
    move v15, v6

    :goto_8
    const/4 v11, 0x2

    const/high16 v6, 0x41000000    # 8.0f

    if-ge v15, v11, :cond_18

    add-int/lit8 v11, v15, 0x1

    if-ne v11, v12, :cond_b

    move/from16 v22, v13

    goto :goto_9

    :cond_b
    const/16 v22, 0x0

    :goto_9
    if-eqz v22, :cond_c

    const v7, -0xb02974

    goto :goto_a

    :cond_c
    const v21, -0xaeb9

    move/from16 v7, v21

    .line 1770
    :goto_a
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 1771
    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1772
    new-instance v13, Lru/stalker/cop/WarPage$Glass;

    invoke-direct {v13, v0, v7}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1773
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    move/from16 v24, v11

    move/from16 v16, v12

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-virtual {v9, v13, v12, v6, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v22, :cond_d

    .line 1774
    const-string v1, "\u0412\u042b"

    goto :goto_b

    :cond_d
    const-string v1, "\u041f\u0420\u041e\u0422\u0418\u0412\u041d\u0418\u041a"

    :goto_b
    const/high16 v6, 0x41200000    # 10.0f

    const/4 v12, 0x1

    invoke-direct {v0, v1, v6, v7, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const v7, 0x3e4ccccd    # 0.2f

    .line 1775
    invoke-virtual {v1, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1776
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v8, :cond_e

    .line 1777
    invoke-virtual {v8, v15}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_c

    :cond_e
    if-nez v15, :cond_f

    const-string v1, "\u0421\u0438\u043d\u0438\u0435"

    goto :goto_c

    :cond_f
    const-string v1, "\u041a\u0440\u0430\u0441\u043d\u044b\u0435"

    :goto_c
    const/high16 v6, 0x41700000    # 15.0f

    const v12, -0x121724

    const/4 v13, 0x1

    invoke-direct {v0, v1, v6, v12, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1778
    invoke-virtual {v1, v13}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v6, 0x40800000    # 4.0f

    .line 1779
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    const/4 v6, 0x0

    invoke-virtual {v1, v6, v12, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1780
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v10, :cond_10

    .line 1781
    invoke-virtual {v10, v15}, Lorg/json/JSONArray;->optInt(I)I

    move-result v1

    goto :goto_d

    :cond_10
    const/4 v1, 0x0

    :goto_d
    if-eqz v14, :cond_11

    invoke-virtual {v14, v15}, Lorg/json/JSONArray;->optInt(I)I

    move-result v6

    goto :goto_e

    :cond_11
    const/4 v6, 0x0

    .line 1782
    :goto_e
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v12

    const/high16 v13, 0x42200000    # 40.0f

    const v7, -0x121724

    const/4 v11, 0x1

    invoke-direct {v0, v12, v13, v7, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    const/high16 v11, 0x40c00000    # 6.0f

    .line 1783
    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    const/4 v7, 0x0

    invoke-virtual {v12, v7, v13, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1784
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    int-to-long v12, v1

    .line 1785
    const-string v11, "\u0436\u0438\u0432\u044b\u0445"

    const-string v7, "\u0436\u0438\u0432\u044b\u0445"

    move/from16 v23, v1

    const-string v1, "\u0436\u0438\u0432\u043e\u0439"

    invoke-static {v12, v13, v1, v11, v7}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v7, 0x41300000    # 11.0f

    const v11, -0x716b65

    const/4 v12, 0x0

    invoke-direct {v0, v1, v7, v11, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-lez v6, :cond_12

    int-to-long v11, v6

    .line 1786
    const-string v1, "\u043d\u0430\u0451\u043c\u043d\u0438\u043a\u0430"

    const-string v7, "\u043d\u0430\u0451\u043c\u043d\u0438\u043a\u043e\u0432"

    const-string v13, "\u043d\u0430\u0451\u043c\u043d\u0438\u043a"

    invoke-static {v11, v12, v13, v1, v7}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v11, "+ "

    invoke-direct {v7, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_f

    :cond_12
    if-nez v23, :cond_13

    .line 1787
    const-string v1, "\u0437\u0430\u0439\u043c\u0443\u0442 \u0431\u043e\u0439\u0446\u044b \u0417\u043e\u043d\u044b"

    goto :goto_f

    :cond_13
    const-string v1, " "

    :goto_f
    if-lez v6, :cond_14

    const v6, -0xbb6c0

    goto :goto_10

    :cond_14
    const v6, -0x716b65

    :goto_10
    const/high16 v7, 0x41300000    # 11.0f

    const/4 v12, 0x0

    .line 1786
    invoke-direct {v0, v1, v7, v6, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/16 v6, 0x11

    .line 1788
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 v11, 0x40c00000    # 6.0f

    .line 1789
    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    invoke-virtual {v1, v12, v11, v12, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1790
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v1, 0x0

    .line 1791
    :goto_11
    invoke-virtual {v9}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v11

    if-ge v1, v11, :cond_16

    .line 1792
    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    instance-of v11, v11, Landroid/widget/TextView;

    if-eqz v11, :cond_15

    invoke-virtual {v9, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v11

    check-cast v11, Landroid/widget/TextView;

    invoke-virtual {v11, v6}, Landroid/widget/TextView;->setGravity(I)V

    :cond_15
    add-int/lit8 v1, v1, 0x1

    goto :goto_11

    .line 1793
    :cond_16
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x2

    const/high16 v12, 0x3f800000    # 1.0f

    const/4 v13, 0x0

    invoke-direct {v1, v13, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1794
    invoke-virtual {v4, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v15, :cond_17

    .line 1796
    const-string v1, "VS"

    const/high16 v9, 0x41900000    # 18.0f

    const/4 v13, 0x1

    invoke-direct {v0, v1, v9, v3, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1797
    invoke-virtual {v1, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1798
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x42300000    # 44.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    const/4 v11, -0x2

    invoke-direct {v6, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_17
    move-object/from16 v1, p1

    move/from16 v12, v16

    move/from16 v15, v24

    const/4 v6, 0x0

    const v7, -0x121724

    const v9, -0x716b65

    const/4 v13, 0x1

    goto/16 :goto_8

    .line 1801
    :cond_18
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v7, 0x3ed70a3d    # 0.42f

    const/4 v8, -0x1

    const/4 v13, 0x0

    invoke-direct {v1, v13, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1802
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1803
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    iput v7, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1804
    invoke-virtual {v5, v4, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1807
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 1808
    new-instance v4, Lru/stalker/cop/WarPage$Glass;

    invoke-direct {v4, v0, v3}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 1809
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    const/high16 v11, 0x41400000    # 12.0f

    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-virtual {v1, v7, v8, v4, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v2, :cond_20

    .line 1811
    const-string v4, "id"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 1812
    iget-object v7, v0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v7}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_19

    iget-object v7, v0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v7}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v7

    const-string v8, "createdBy"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_19

    goto :goto_12

    .line 1813
    :cond_19
    const-string v7, "clanBattle"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_1f

    .line 1814
    :goto_12
    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda61;

    move-object/from16 v7, p1

    move-object/from16 v8, p2

    invoke-direct {v2, v0, v7, v8, v4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda61;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v7, "\u041d\u0410\u0427\u0410\u0422\u042c"

    const/4 v13, 0x1

    invoke-direct {v0, v7, v3, v13, v2}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    const/4 v7, 0x0

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-nez v10, :cond_1a

    move v2, v7

    goto :goto_13

    .line 1815
    :cond_1a
    invoke-virtual {v10, v7}, Lorg/json/JSONArray;->optInt(I)I

    move-result v2

    :goto_13
    if-eqz v2, :cond_1d

    if-nez v10, :cond_1b

    const/4 v2, 0x0

    goto :goto_14

    :cond_1b
    invoke-virtual {v10, v13}, Lorg/json/JSONArray;->optInt(I)I

    move-result v2

    :goto_14
    if-nez v2, :cond_1c

    goto :goto_15

    :cond_1c
    const/4 v2, 0x0

    goto :goto_16

    :cond_1d
    :goto_15
    const/4 v2, 0x1

    :goto_16
    if-eqz v2, :cond_1e

    .line 1816
    const-string v2, "\u043e\u0434\u043d\u043e\u043c\u0443 \u2014 \u043f\u0440\u043e\u0442\u0438\u0432 \u0431\u043e\u0439\u0446\u043e\u0432 \u0417\u043e\u043d\u044b, \u0442\u0440\u0435\u043d\u0438\u0440\u043e\u0432\u043a\u0430 \u0431\u0435\u0437 \u0440\u0435\u0439\u0442\u0438\u043d\u0433\u0430"

    goto :goto_17

    :cond_1e
    const-string v2, "\u043d\u0435\u0434\u043e\u0441\u0442\u0430\u044e\u0449\u0438\u0445 \u0434\u043e\u0431\u0435\u0440\u0443\u0442 \u043d\u0430\u0451\u043c\u043d\u0438\u043a\u0438"

    :goto_17
    const/high16 v3, 0x41280000    # 10.5f

    const v11, -0x716b65

    const/4 v13, 0x0

    invoke-direct {v0, v2, v3, v11, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x40000000    # 2.0f

    .line 1817
    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-virtual {v2, v7, v3, v13, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1818
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_18

    :cond_1f
    const/4 v13, 0x0

    .line 1820
    :goto_18
    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda62;

    invoke-direct {v2, v0, v4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda62;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    const-string v3, "\u041d\u0410\u0401\u041c\u041d\u0418\u041a\u0418"

    const v4, -0xb02974

    invoke-direct {v0, v3, v4, v13, v2}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {v0, v13}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1821
    new-instance v2, Landroid/view/View;

    iget-object v3, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1822
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, 0x1

    const/high16 v12, 0x3f800000    # 1.0f

    invoke-direct {v3, v11, v13, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1823
    const-string v2, "\u0411\u043e\u0439 \u043d\u0430\u0447\u043d\u0451\u0442\u0441\u044f \u0441\u0430\u043c, \u043a\u043e\u0433\u0434\u0430 \u0441 \u043a\u0430\u0436\u0434\u043e\u0439 \u0441\u0442\u043e\u0440\u043e\u043d\u044b \u0431\u0443\u0434\u0435\u0442 \u0445\u043e\u0442\u044f \u0431\u044b \u0434\u0432\u043e\u0435 \u0436\u0438\u0432\u044b\u0445."

    const v3, -0x2f3440

    const/high16 v4, 0x41280000    # 10.5f

    invoke-direct {v0, v2, v4, v3, v13}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v3, 0x40000000    # 2.0f

    .line 1824
    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v2, v3, v13, v13, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1825
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1826
    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda63;

    invoke-direct {v2, v0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda63;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v3, "\u0412\u042b\u0419\u0422\u0418"

    const v11, -0x716b65

    invoke-direct {v0, v3, v11, v13, v2}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {v0, v13}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_19

    :cond_20
    const/4 v13, 0x0

    .line 1828
    :goto_19
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const v3, 0x3e8f5c29    # 0.28f

    const/4 v8, -0x1

    invoke-direct {v2, v13, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1829
    iput-object v5, v0, Lru/stalker/cop/WarPage;->gatherRoot:Landroid/view/View;

    .line 1830
    iget-object v1, v0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v1, v5}, Lru/stalker/cop/WarPage$Bridge;->show(Landroid/view/View;)V

    return-void
.end method

.method private grid(Landroid/widget/LinearLayout;Ljava/util/List;I)V
    .locals 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/LinearLayout;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;I)V"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 2279
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_4

    .line 2280
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 2281
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    const/16 v3, 0x30

    .line 2282
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    move v3, v0

    :goto_1
    if-ge v3, p3, :cond_2

    add-int v4, v1, v3

    .line 2284
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v5

    if-ge v4, v5, :cond_0

    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    goto :goto_2

    :cond_0
    new-instance v4, Landroid/view/View;

    iget-object v5, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2285
    :goto_2
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v0, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v3, :cond_1

    const/high16 v6, 0x40c00000    # 6.0f

    .line 2286
    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2287
    :cond_1
    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_2
    if-nez v1, :cond_3

    const/4 v3, 0x4

    goto :goto_3

    :cond_3
    const/4 v3, 0x6

    .line 2289
    :goto_3
    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/2addr v1, p3

    goto :goto_0

    :cond_4
    return-void
.end method

.method private head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 10

    .line 217
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 218
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 219
    invoke-virtual {v1, p3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 220
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    const/high16 v4, 0x41800000    # 16.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {p3, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 221
    sget-object p3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, p3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p1

    const/high16 p3, 0x41700000    # 15.0f

    const v1, -0x121724

    const/4 v3, 0x1

    invoke-direct {p0, p1, p3, v1, v3}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const p3, 0x3da3d70a    # 0.08f

    .line 222
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 p3, 0x41000000    # 8.0f

    .line 223
    invoke-direct {p0, p3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    const/4 v4, 0x0

    invoke-virtual {p1, v1, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 224
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 225
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    invoke-direct {v1, v5, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x41600000    # 14.0f

    .line 226
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-virtual {v0, v4, v1, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-nez p2, :cond_0

    return-object v0

    .line 229
    :cond_0
    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v7, 0x16

    const v8, -0x716b65

    const/high16 v9, 0x41380000    # 11.5f

    if-gt v1, v7, :cond_1

    .line 230
    invoke-direct {p0, p2, v9, v8, v4}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 231
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 232
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const p2, 0x800005

    .line 233
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 234
    invoke-direct {p0, p3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p2

    invoke-virtual {p1, p2, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 235
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 p3, 0x3f800000    # 1.0f

    invoke-direct {p2, v4, v5, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0

    .line 238
    :cond_1
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object p3

    .line 239
    invoke-virtual {v0, v4, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 240
    invoke-virtual {p3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 241
    invoke-direct {p0, p2, v9, v8, v4}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    const/high16 v0, 0x41300000    # 11.0f

    .line 242
    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-virtual {p2, v0, v1, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 243
    invoke-virtual {p3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 244
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p1

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p2

    invoke-virtual {p3, v4, p1, v4, p2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    return-object p3
.end method

.method private hero(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 1507
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1508
    iget-object v3, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    const-string v4, "wb_war_bg"

    invoke-static {v3, v4}, Lru/stalker/cop/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 1509
    new-instance v4, Lru/stalker/cop/WarPage$7;

    invoke-direct {v4, v0, v3}, Lru/stalker/cop/WarPage$7;-><init>(Lru/stalker/cop/WarPage;Landroid/graphics/Bitmap;)V

    invoke-virtual {v2, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1538
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v3

    const/high16 v4, 0x41600000    # 14.0f

    .line 1539
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41800000    # 16.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v3, v5, v6, v7, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1540
    const-string v4, "\u0412\u041e\u0419\u041d\u0410 \u041a\u041b\u0410\u041d\u041e\u0412 2.0"

    const/high16 v5, 0x41300000    # 11.0f

    const v6, -0x8890

    const/4 v7, 0x1

    invoke-direct {v0, v4, v5, v6, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v6, 0x3e800000    # 0.25f

    .line 1541
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1542
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1543
    const-string v4, "\u041e\u041d\u041b\u0410\u0419\u041d-\u0411\u041e\u0418"

    const/high16 v6, 0x41f00000    # 30.0f

    const v8, -0x121724

    invoke-direct {v0, v4, v6, v8, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const v6, 0x3d23d70a    # 0.04f

    .line 1544
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 v6, 0x40800000    # 4.0f

    .line 1545
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v0, v10}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v4, v11, v9, v11, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1546
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1547
    const-string v4, "season"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const v9, -0x716b65

    .line 1548
    const-string v10, "name"

    const/high16 v12, 0x41400000    # 12.0f

    const-string v13, " "

    if-eqz v4, :cond_0

    .line 1549
    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    const-string v15, "daysLeft"

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v4, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    int-to-long v5, v4

    const-string v4, "\u0434\u043d\u044f"

    const-string v15, "\u0434\u043d\u0435\u0439"

    const-string v7, "\u0434\u0435\u043d\u044c"

    invoke-static {v5, v6, v7, v4, v15}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 \u0434\u043e \u043a\u043e\u043d\u0446\u0430 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4, v12, v9, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1551
    :cond_0
    const-string v4, "me"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_c

    .line 1553
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 1554
    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-virtual {v4, v11, v5, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1555
    const-string v5, "league"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    const/4 v6, 0x0

    if-eqz v5, :cond_1

    .line 1556
    const-string v7, "color"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    :cond_1
    move-object v7, v6

    :goto_0
    const v8, -0x655852

    invoke-static {v7, v8}, Lru/stalker/cop/WarPage;->parseColor(Ljava/lang/String;I)I

    move-result v7

    if-eqz v5, :cond_2

    .line 1557
    iget-object v6, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    const-string v8, "key"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v14, Ljava/lang/StringBuilder;

    const-string v15, "wb_league_"

    invoke-direct {v14, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v14, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v6, v8}, Lru/stalker/cop/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 1558
    :cond_2
    const-string v8, "rating"

    const-string v14, "seasonRating"

    if-eqz v6, :cond_3

    .line 1559
    new-instance v15, Landroid/widget/ImageView;

    iget-object v12, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v15, v12}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1560
    invoke-virtual {v15, v6}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1561
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x42800000    # 64.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-direct {v6, v9, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v15, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    .line 1562
    :cond_3
    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v1, v14, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const/16 v9, 0x40

    invoke-direct {v0, v7, v6, v9}, Lru/stalker/cop/WarPage;->medal(ILjava/lang/String;I)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1563
    :goto_1
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v6

    const/high16 v9, 0x41200000    # 10.0f

    .line 1564
    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-virtual {v6, v12, v11, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v5, :cond_4

    .line 1565
    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_2

    :cond_4
    const-string v5, "\u0411\u0435\u0437 \u043b\u0438\u0433\u0438"

    :goto_2
    const-string v12, "place"

    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v15

    const-string v16, ""

    const-string v9, " \u00b7 "

    if-eqz v15, :cond_5

    move-object/from16 v12, v16

    goto :goto_3

    :cond_5
    invoke-virtual {v1, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, "-\u0435 \u043c\u0435\u0441\u0442\u043e"

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    :goto_3
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v12, 0x41880000    # 17.0f

    const/4 v15, 0x1

    invoke-direct {v0, v5, v12, v7, v15}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1566
    const-string v5, "nextLeague"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 1567
    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v1, v14, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v8

    if-eqz v5, :cond_6

    .line 1569
    invoke-virtual {v5, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v14, "from"

    invoke-virtual {v5, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v15

    sub-int/2addr v15, v8

    invoke-static {v11, v15}, Ljava/lang/Math;->max(II)I

    move-result v15

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u0434\u043e \u043b\u0438\u0433\u0438 \u00ab"

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\u00bb \u2014 "

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v10, " \u043e\u0447\u043a\u043e\u0432"

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const/high16 v11, 0x41380000    # 11.5f

    const v12, -0x716b65

    const/4 v15, 0x0

    invoke-direct {v0, v10, v11, v12, v15}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const/high16 v11, 0x40400000    # 3.0f

    .line 1570
    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    move-object/from16 v17, v2

    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-virtual {v10, v15, v11, v15, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1571
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    int-to-float v2, v8

    .line 1573
    invoke-virtual {v5, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const/4 v15, 0x1

    invoke-static {v15, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v2, v5

    const/4 v5, 0x5

    invoke-direct {v0, v2, v7, v5}, Lru/stalker/cop/WarPage;->bar(FII)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_4

    :cond_6
    move-object/from16 v17, v2

    .line 1575
    :goto_4
    const-string v2, "calibration"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    if-lez v5, :cond_7

    .line 1576
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    int-to-long v7, v2

    const-string v2, "\u0431\u043e\u044f"

    const-string v10, "\u0431\u043e\u0451\u0432"

    const-string v11, "\u0431\u043e\u0439"

    invoke-static {v7, v8, v11, v2, v10}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u041a\u0430\u043b\u0438\u0431\u0440\u043e\u0432\u043a\u0430: \u0435\u0449\u0451 "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    const v12, -0x716b65

    const/high16 v15, 0x41300000    # 11.0f

    invoke-direct {v0, v2, v15, v12, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1577
    :cond_7
    const-string v2, "battles"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const-string v5, "battles"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    int-to-long v7, v5

    const-string v5, "\u0431\u043e\u044f"

    const-string v10, "\u0431\u043e\u0451\u0432"

    const-string v11, "\u0431\u043e\u0439"

    invoke-static {v7, v8, v11, v5, v10}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v7, "wins"

    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "wins"

    .line 1578
    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    int-to-long v10, v8

    const-string v8, "\u043f\u043e\u0431\u0435\u0434\u044b"

    const-string v12, "\u043f\u043e\u0431\u0435\u0434"

    const-string v14, "\u043f\u043e\u0431\u0435\u0434\u0430"

    invoke-static {v10, v11, v14, v8, v12}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v10, "kills"

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    const-string v11, "deaths"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    invoke-static {v10, v11}, Lru/stalker/cop/WarPage;->kd(II)Ljava/lang/String;

    move-result-object v10

    const-string v11, "mvp"

    .line 1579
    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 \u0423/\u0421 "

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u00b7 \u043b\u0443\u0447\u0448\u0438\u0439 \u0431\u043e\u0435\u0446 \u00d7"

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0x121724

    const/high16 v11, 0x41380000    # 11.5f

    const/4 v15, 0x0

    .line 1577
    invoke-direct {v0, v2, v11, v5, v15}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v7, 0x40a00000    # 5.0f

    .line 1580
    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-virtual {v2, v15, v7, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1581
    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1582
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v2, v15, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1583
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1584
    const-string v2, "pass"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_a

    .line 1586
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v4

    const/high16 v6, 0x41200000    # 10.0f

    .line 1587
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-virtual {v4, v15, v6, v15, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1588
    const-string v6, "perLevel"

    const/16 v7, 0x12c

    invoke-virtual {v2, v6, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    const/4 v15, 0x1

    invoke-static {v15, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 1589
    const-string v7, "level"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v8, "premium"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    const-string v16, " \u00b7 \u043f\u043b\u0430\u0442\u043d\u0430\u044f \u0432\u0435\u0442\u043a\u0430 \u043e\u0442\u043a\u0440\u044b\u0442\u0430"

    :cond_8
    move-object/from16 v8, v16

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u0411\u043e\u0435\u0432\u043e\u0439 \u043f\u0440\u043e\u043f\u0443\u0441\u043a \u00b7 \u0443\u0440\u043e\u0432\u0435\u043d\u044c "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 1590
    const-string v8, "premium"

    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_9

    const v8, -0x9da6

    goto :goto_5

    :cond_9
    move v8, v5

    :goto_5
    const/high16 v5, 0x41400000    # 12.0f

    const/4 v15, 0x1

    .line 1589
    invoke-direct {v0, v7, v5, v8, v15}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1591
    const-string v5, "points"

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    rem-int/2addr v2, v6

    int-to-float v2, v2

    int-to-float v5, v6

    div-float/2addr v2, v5

    const v5, -0x9da6

    const/4 v6, 0x4

    invoke-direct {v0, v2, v5, v6}, Lru/stalker/cop/WarPage;->bar(FII)Landroid/view/View;

    move-result-object v2

    .line 1592
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    check-cast v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1593
    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1594
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1596
    :cond_a
    const-string v2, "bountyOnMe"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_b

    .line 1597
    const-string v2, "bountyOnMe"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0417\u0430 \u0432\u0430\u0448\u0443 \u0433\u043e\u043b\u043e\u0432\u0443 \u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u043e "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const v2, -0xaeb9

    const/high16 v5, 0x41400000    # 12.0f

    const/4 v15, 0x1

    invoke-direct {v0, v1, v5, v2, v15}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v2, 0x41000000    # 8.0f

    .line 1598
    invoke-direct {v0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    const/4 v15, 0x0

    invoke-virtual {v1, v15, v2, v15, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1599
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_b
    move-object/from16 v1, v17

    goto :goto_6

    :cond_c
    move-object v1, v2

    .line 1602
    :goto_6
    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    return-object v1
.end method

.method private heroBg()Landroid/graphics/drawable/Drawable;
    .locals 2

    .line 1464
    iget-object v0, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    const-string v1, "wb_war_bg"

    invoke-static {v0, v1}, Lru/stalker/cop/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1465
    new-instance v1, Lru/stalker/cop/WarPage$6;

    invoke-direct {v1, p0, v0}, Lru/stalker/cop/WarPage$6;-><init>(Lru/stalker/cop/WarPage;Landroid/graphics/Bitmap;)V

    return-object v1
.end method

.method private hint(Ljava/lang/String;)Landroid/widget/TextView;
    .locals 4

    const v0, -0x716b65

    const/4 v1, 0x0

    const/high16 v2, 0x41300000    # 11.0f

    .line 2301
    invoke-direct {p0, p1, v2, v0, v1}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 v0, 0x40000000    # 2.0f

    .line 2302
    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    invoke-virtual {p1, v1, v2, v3, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    return-object p1
.end method

.method static hm(J)Ljava/lang/String;
    .locals 3

    .line 1095
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "HH:mm"

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1, p0, p1}, Ljava/util/Date;-><init>(J)V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private incoming()I
    .locals 7

    .line 808
    iget-object v0, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    const-string v2, "mine"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-eqz v0, :cond_1

    .line 809
    const-string v1, "battles"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    :cond_1
    const/4 v2, 0x0

    move v3, v2

    :goto_1
    if-eqz v1, :cond_3

    .line 811
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_3

    .line 812
    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-string v5, "b"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 813
    const-string v6, "status"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "pending"

    invoke-virtual {v6, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-eqz v5, :cond_2

    const-string v4, "id"

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "clan"

    invoke-virtual {v0, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    add-int/lit8 v3, v3, 0x1

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_3
    return v3
.end method

.method private itemCard(Lorg/json/JSONObject;ZZ)Landroid/view/View;
    .locals 12

    .line 2510
    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "kind"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2511
    const-string v2, "banner"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    .line 2512
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2513
    new-instance v4, Lru/stalker/cop/WarPage$Glass;

    const v5, -0xbb6c0

    const v6, -0xb02974

    const/4 v7, 0x0

    if-eqz p3, :cond_0

    move v8, v6

    goto :goto_0

    :cond_0
    if-eqz p2, :cond_1

    move v8, v5

    goto :goto_0

    :cond_1
    move v8, v7

    :goto_0
    invoke-direct {v4, p0, v8}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x40c00000    # 6.0f

    .line 2514
    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    invoke-virtual {v3, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2515
    iget-object v8, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "wb_"

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lru/stalker/cop/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 2516
    new-instance v9, Lru/stalker/cop/WarPage$9;

    iget-object v10, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v9, p0, v10, v8, v2}, Lru/stalker/cop/WarPage$9;-><init>(Lru/stalker/cop/WarPage;Landroid/content/Context;Landroid/graphics/Bitmap;Z)V

    .line 2537
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v2, :cond_2

    const/high16 v2, 0x42b80000    # 92.0f

    goto :goto_1

    :cond_2
    const/high16 v2, 0x42600000    # 56.0f

    :goto_1
    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    const/4 v10, -0x1

    invoke-direct {v8, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v9, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2538
    const-string v2, "name"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/high16 v8, 0x41480000    # 12.5f

    const v9, -0x121724

    const/4 v11, 0x1

    invoke-direct {p0, v2, v8, v9, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/high16 v8, 0x40a00000    # 5.0f

    .line 2539
    invoke-direct {p0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-direct {p0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-virtual {v2, v7, v9, v7, v8}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2540
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2541
    invoke-virtual {v2, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2542
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2543
    new-instance v2, Landroid/view/View;

    iget-object v8, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2544
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v8, v11, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2545
    const-string v2, "source"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz p2, :cond_4

    if-eqz p3, :cond_3

    .line 2547
    const-string p1, "\u041d\u0410\u0414\u0415\u0422\u041e"

    goto :goto_2

    :cond_3
    const-string p1, "\u041d\u0410\u0414\u0415\u0422\u042c"

    :goto_2
    xor-int/lit8 p2, p3, 0x1

    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda64;

    invoke-direct {v2, p0, v1, p3, v0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda64;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;ZLjava/lang/String;)V

    invoke-direct {p0, p1, v6, p2, v2}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p1

    goto/16 :goto_4

    .line 2548
    :cond_4
    const-string p2, "shop"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_5

    const-string p2, "price"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u0416"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda65;

    invoke-direct {p3, p0, v0, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda65;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Lorg/json/JSONObject;)V

    invoke-direct {p0, p2, v5, v11, p3}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p1

    goto :goto_4

    .line 2550
    :cond_5
    const-string p2, "pass"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_6

    const-string p2, "level"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u043f\u0440\u043e\u043f\u0443\u0441\u043a, \u0443\u0440. "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_6
    const-string p1, "league"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_7

    const-string p1, "\u043d\u0430\u0433\u0440\u0430\u0434\u0430 \u043b\u0438\u0433\u0438"

    goto :goto_3

    :cond_7
    const-string p1, "cup"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8

    const-string p1, "\u041a\u0443\u0431\u043e\u043a \u043d\u0435\u0434\u0435\u043b\u0438"

    goto :goto_3

    :cond_8
    const-string p1, "front"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    const-string p1, "\u0437\u0435\u043c\u043b\u0438 \u0417\u043e\u043d\u044b"

    goto :goto_3

    :cond_9
    const-string p1, ""

    :goto_3
    const/high16 p2, 0x41300000    # 11.0f

    const p3, -0x716b65

    .line 2551
    invoke-direct {p0, p1, p2, p3, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 p2, 0x11

    .line 2552
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setGravity(I)V

    .line 2553
    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p2

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p3

    invoke-virtual {p1, v7, p2, v7, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2555
    :goto_4
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    invoke-direct {p2, v10, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v3
.end method

.method private static kd(II)Ljava/lang/String;
    .locals 2

    .line 1607
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    int-to-float p0, p0

    const/4 v1, 0x1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.2f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2e

    const/16 v0, 0x2c

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$challenge$43([Ljava/lang/String;[Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1345
    aput-object p2, p0, v0

    aget-object p0, p1, v0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$challenge$44([Ljava/lang/String;[Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 1346
    aput-object p2, p0, v0

    aget-object p0, p1, v0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$challenge$45([Ljava/lang/String;[Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 1357
    aput-object p2, p0, v0

    const/4 p0, 0x0

    aget-object p0, p1, p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$challenge$46([Ljava/lang/String;[Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x2

    .line 1363
    aput-object p2, p0, v0

    const/4 p0, 0x0

    aget-object p0, p1, p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$challenge$47([Ljava/lang/String;[Ljava/lang/Runnable;Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x3

    .line 1365
    aput-object p2, p0, v0

    const/4 p0, 0x0

    aget-object p0, p1, p0

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$challenge$48(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 1380
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$chipRow$41(Lru/stalker/cop/WarPage$PickS;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1307
    invoke-interface {p0, p1}, Lru/stalker/cop/WarPage$PickS;->on(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$clanCell$40(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1260
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$fightsTab$19(Lorg/json/JSONObject;Lorg/json/JSONObject;)I
    .locals 2

    .line 969
    invoke-static {p1}, Lru/stalker/cop/WarPage;->ended(Lorg/json/JSONObject;)J

    move-result-wide v0

    invoke-static {p0}, Lru/stalker/cop/WarPage;->ended(Lorg/json/JSONObject;)J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$forfeitAsk$30(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 1104
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$merc$98(Ljava/lang/Runnable;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2821
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$mercPick$70([ZILjava/lang/Runnable;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1966
    aget-boolean p4, p0, p1

    xor-int/lit8 p4, p4, 0x1

    aput-boolean p4, p0, p1

    .line 1967
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 1968
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$open$1([Lorg/json/JSONObject;[Ljava/lang/String;Ljava/lang/Runnable;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    const/4 v0, 0x0

    if-eqz p3, :cond_0

    .line 437
    invoke-virtual {p3}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object p1, p3, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    aput-object p1, p0, v0

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    .line 438
    invoke-static {p3}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p0

    aput-object p0, p1, v0

    .line 439
    :cond_1
    :goto_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$open$2([Lorg/json/JSONObject;Ljava/lang/Runnable;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 1

    if-eqz p2, :cond_0

    .line 442
    invoke-virtual {p2}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iget-object p2, p2, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    aput-object p2, p0, v0

    .line 443
    :cond_0
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$pickClan$37([Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    const/4 p1, 0x0

    .line 1225
    aget-object p0, p0, p1

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$pickClan$38([Ljava/lang/Runnable;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x0

    .line 1226
    aget-object p0, p0, p1

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    const/4 p0, 0x1

    return p0
.end method

.method static synthetic lambda$pickClan$39(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 1236
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$pickMercs$64([ZLandroid/widget/TextView;I)V
    .locals 4

    .line 1871
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v1, v0, :cond_1

    aget-boolean v3, p0, v1

    if-eqz v3, :cond_0

    add-int/lit8 v2, v2, 0x1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    if-nez v2, :cond_2

    .line 1872
    const-string p0, "\u041e\u0442\u043c\u0435\u0442\u044c\u0442\u0435 \u0431\u043e\u0439\u0446\u043e\u0432"

    goto :goto_1

    :cond_2
    mul-int/2addr p2, v2

    new-instance p0, Ljava/lang/StringBuilder;

    const-string v0, "\u0412\u044b\u0431\u0440\u0430\u043d\u043e "

    invoke-direct {p0, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u0437\u0430 \u0432\u044b\u0445\u043e\u0434 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u0416"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_1
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$pickMercs$65(Landroid/app/Dialog;Landroid/view/View;)V
    .locals 0

    .line 1885
    invoke-virtual {p0}, Landroid/app/Dialog;->dismiss()V

    return-void
.end method

.method static synthetic lambda$pickTime$31(Ljava/util/function/LongConsumer;Landroid/content/DialogInterface;I)V
    .locals 4

    .line 1112
    const-string p1, "Europe/Moscow"

    invoke-static {p1}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object p1

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 1113
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    const-wide/32 v0, 0x36ee80

    add-long/2addr p1, v0

    goto :goto_1

    :cond_0
    const/4 v1, 0x2

    if-lt p2, v1, :cond_3

    const/4 v1, 0x3

    if-lt p2, v1, :cond_1

    const/4 v1, 0x5

    .line 1115
    invoke-virtual {p1, v1, v0}, Ljava/util/Calendar;->add(II)V

    :cond_1
    const/4 v0, 0x4

    if-ne p2, v0, :cond_2

    const/16 p2, 0x15

    goto :goto_0

    :cond_2
    const/16 p2, 0x14

    :goto_0
    const/16 v0, 0xb

    .line 1116
    invoke-virtual {p1, v0, p2}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xc

    const/4 v0, 0x0

    .line 1117
    invoke-virtual {p1, p2, v0}, Ljava/util/Calendar;->set(II)V

    const/16 p2, 0xd

    .line 1118
    invoke-virtual {p1, p2, v0}, Ljava/util/Calendar;->set(II)V

    .line 1119
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0xea60

    add-long/2addr v0, v2

    invoke-virtual {p1}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    goto :goto_1

    :cond_3
    const-wide/16 p1, 0x0

    .line 1121
    :goto_1
    invoke-interface {p0, p1, p2}, Ljava/util/function/LongConsumer;->accept(J)V

    return-void
.end method

.method static synthetic lambda$tile$4(Landroid/widget/TextView;F)V
    .locals 1

    const/4 v0, 0x0

    .line 559
    invoke-virtual {p0, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    return-void
.end method

.method static synthetic lambda$tile$5(Landroid/widget/TextView;Landroid/view/View;IIIIIIII)V
    .locals 0

    sub-int/2addr p4, p2

    .line 555
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingLeft()I

    move-result p1

    sub-int/2addr p4, p1

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaddingRight()I

    move-result p1

    sub-int/2addr p4, p1

    if-gtz p4, :cond_0

    goto :goto_1

    .line 557
    :cond_0
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result p1

    const p2, 0x3f19999a    # 0.6f

    mul-float/2addr p2, p1

    :goto_0
    cmpl-float p3, p1, p2

    if-lez p3, :cond_1

    .line 558
    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p3

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p5

    invoke-interface {p5}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p3, p5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result p3

    int-to-float p5, p4

    cmpl-float p3, p3, p5

    if-lez p3, :cond_1

    const/high16 p3, 0x3f800000    # 1.0f

    sub-float/2addr p1, p3

    invoke-virtual {p0}, Landroid/widget/TextView;->getPaint()Landroid/text/TextPaint;

    move-result-object p3

    invoke-virtual {p3, p1}, Landroid/text/TextPaint;->setTextSize(F)V

    goto :goto_0

    .line 559
    :cond_1
    invoke-virtual {p0}, Landroid/widget/TextView;->getTextSize()F

    move-result p2

    cmpl-float p2, p1, p2

    if-eqz p2, :cond_2

    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda52;

    invoke-direct {p2, p0, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda52;-><init>(Landroid/widget/TextView;F)V

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

    :cond_2
    :goto_1
    return-void
.end method

.method private landRow(Lorg/json/JSONObject;Z)Landroid/view/View;
    .locals 10

    .line 1978
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1979
    new-instance v1, Lru/stalker/cop/WarPage$Glass;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41400000    # 12.0f

    .line 1980
    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v1, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1981
    const-string v1, "name"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/high16 v3, 0x41580000    # 13.5f

    const v4, -0x121724

    const/4 v5, 0x1

    invoke-direct {p0, v1, v3, v4, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v2, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1982
    const-string v1, "owner"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v3, "leader"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 1983
    const-string v4, ""

    const-string v6, "]"

    const-string v7, "tag"

    if-eqz p2, :cond_1

    const-string v1, "mine"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    if-eqz v3, :cond_0

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, " \u00b7 \u0432\u0435\u0434\u0451\u0442 ["

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "\u0432\u0430\u0448\u0438\u0445 "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_1
    if-eqz v1, :cond_2

    .line 1984
    invoke-virtual {v1, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "["

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_2
    const-string v1, "\u043d\u0438\u0447\u044c\u044f"

    :goto_0
    if-eqz v3, :cond_3

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "leaderPoints"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, " \u2190 ["

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "] "

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :cond_3
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_1
    if-eqz p2, :cond_4

    const p2, -0xb02974

    goto :goto_2

    :cond_4
    const p2, -0x716b65

    :goto_2
    const/high16 v1, 0x41380000    # 11.5f

    .line 1985
    invoke-direct {p0, p1, v1, p2, v2}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 1986
    invoke-virtual {p1, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1987
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private leave()V
    .locals 4

    .line 1843
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v1, "action"

    const-string v2, "leave"

    filled-new-array {v1, v2}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda6;

    invoke-direct {v2, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda6;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v3, "war"

    invoke-interface {v0, v3, v1, v2}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method private loadBoard(Ljava/lang/String;Landroid/widget/LinearLayout;)V
    .locals 5

    .line 2151
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 2152
    const-string v0, "cb_"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const v1, -0x716b65

    const/high16 v2, 0x41400000    # 12.0f

    const/4 v3, 0x0

    if-eqz v0, :cond_6

    .line 2154
    iget-object v0, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :cond_0
    const-string v4, "cb_clans"

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    const-string v4, "rating"

    goto :goto_0

    :cond_1
    const-string v4, "fighters"

    :goto_0
    invoke-virtual {v0, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    :goto_1
    if-eqz v0, :cond_4

    .line 2155
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-nez v4, :cond_2

    goto :goto_3

    :cond_2
    :goto_2
    const/16 v1, 0xa

    .line 2156
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v3, v1, :cond_3

    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    add-int/lit8 v3, v3, 0x1

    invoke-direct {p0, p1, v1, v3}, Lru/stalker/cop/WarPage;->cbTopRow(Ljava/lang/String;Lorg/json/JSONObject;I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x3

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p2, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_2

    :cond_3
    return-void

    .line 2155
    :cond_4
    :goto_3
    iget-object p1, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    if-nez p1, :cond_5

    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441\u043e \u0448\u0442\u0430\u0431\u043e\u043c \u0431\u0438\u0442\u0432"

    goto :goto_4

    :cond_5
    const-string p1, "\u041f\u0435\u0440\u0432\u0430\u044f \u0431\u0438\u0442\u0432\u0430 \u043e\u0442\u043a\u0440\u043e\u0435\u0442 \u0442\u0430\u0431\u043b\u0438\u0446\u0443."

    :goto_4
    invoke-direct {p0, p1, v2, v1, v3}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 2159
    :cond_6
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    invoke-direct {p0, v0, v2, v1, v3}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2160
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v0}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_7

    iget-object v1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v1}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "&me="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_5

    :cond_7
    const-string v1, ""

    :goto_5
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "war?v=top&board="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "&period=season"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0, p2, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda13;-><init>(Lru/stalker/cop/WarPage;Landroid/widget/LinearLayout;Ljava/lang/String;)V

    invoke-interface {v0, v1, v2}, Lru/stalker/cop/WarPage$Bridge;->get(Ljava/lang/String;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method static mapName(Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    .line 1624
    const-string v0, ""

    if-nez p0, :cond_0

    move-object v1, v0

    goto :goto_0

    :cond_0
    move-object v1, p0

    :goto_0
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, -0x1

    sparse-switch v2, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v2, "zaton"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x2

    goto :goto_1

    :sswitch_1
    const-string v2, "pripyat"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v3, 0x1

    goto :goto_1

    :sswitch_2
    const-string v2, "jupiter"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    const/4 v3, 0x0

    :goto_1
    packed-switch v3, :pswitch_data_0

    if-nez p0, :cond_4

    return-object v0

    :cond_4
    return-object p0

    .line 1625
    :pswitch_0
    const-string p0, "\u0417\u0430\u0442\u043e\u043d"

    return-object p0

    .line 1627
    :pswitch_1
    const-string p0, "\u041f\u0440\u0438\u043f\u044f\u0442\u044c"

    return-object p0

    .line 1626
    :pswitch_2
    const-string p0, "\u042e\u043f\u0438\u0442\u0435\u0440"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x4aa8b2e3 -> :sswitch_2
        -0x12c13cdd -> :sswitch_1
        0x6e50ccc -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private medal(ILjava/lang/String;I)Landroid/view/View;
    .locals 2

    .line 270
    new-instance v0, Lru/stalker/cop/WarPage$3;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, p0, v1, p1, p2}, Lru/stalker/cop/WarPage$3;-><init>(Lru/stalker/cop/WarPage;Landroid/content/Context;ILjava/lang/String;)V

    .line 303
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    int-to-float p2, p3

    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p3

    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p2

    invoke-direct {p1, p3, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private merc(Lorg/json/JSONObject;I)V
    .locals 3

    .line 2814
    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda97;

    invoke-direct {v0, p0, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda97;-><init>(Lru/stalker/cop/WarPage;Lorg/json/JSONObject;)V

    if-nez p2, :cond_0

    .line 2819
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void

    .line 2820
    :cond_0
    new-instance p1, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {p1, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438"

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    if-gez p2, :cond_1

    const-string p2, "\u0423\u0432\u043e\u043b\u0438\u0442\u044c \u043d\u0430\u0451\u043c\u043d\u0438\u043a\u0430? \u0412\u0435\u0440\u043d\u0443\u0442\u044c \u0435\u0433\u043e \u043d\u0435\u043b\u044c\u0437\u044f."

    goto :goto_0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0421\u043f\u0438\u0441\u0430\u0442\u044c "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432?"

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda98;

    invoke-direct {p2, v0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda98;-><init>(Ljava/lang/Runnable;)V

    .line 2821
    const-string v0, "\u0414\u0430"

    invoke-virtual {p1, v0, p2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private mercCard(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2727
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 2728
    const-string v3, "busy"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    .line 2729
    new-instance v4, Lru/stalker/cop/WarPage$Glass;

    const/4 v6, 0x0

    if-eqz v3, :cond_0

    const v7, -0xbb6c0

    goto :goto_0

    :cond_0
    move v7, v6

    :goto_0
    invoke-direct {v4, v0, v7}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41000000    # 8.0f

    .line 2730
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v2, v7, v8, v9, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2731
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 2732
    const-string v7, "level"

    const/4 v8, 0x1

    invoke-virtual {v1, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v9

    .line 2733
    invoke-static {v9}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    const/16 v11, 0x20

    const v12, -0x904828

    invoke-direct {v0, v12, v10, v11}, Lru/stalker/cop/WarPage;->medal(ILjava/lang/String;I)Landroid/view/View;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2734
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v10

    const/high16 v11, 0x40e00000    # 7.0f

    .line 2735
    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    invoke-virtual {v10, v13, v6, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2736
    const-string v13, "name"

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/high16 v14, 0x41580000    # 13.5f

    const v15, -0x121724

    invoke-direct {v0, v13, v14, v15, v8}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v13

    .line 2737
    invoke-virtual {v13, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2738
    sget-object v14, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v13, v14}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2739
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v3, :cond_1

    .line 2740
    const-string v9, "\u0432 \u0431\u043e\u044e"

    goto :goto_1

    :cond_1
    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "\u0443\u0440\u043e\u0432\u0435\u043d\u044c "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    :goto_1
    const v13, -0x716b65

    if-eqz v3, :cond_2

    const v14, -0xbb6c0

    goto :goto_2

    :cond_2
    move v14, v13

    :goto_2
    const/high16 v11, 0x41200000    # 10.0f

    invoke-direct {v0, v9, v11, v14, v3}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2741
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v14, 0x3f800000    # 1.0f

    invoke-direct {v3, v6, v9, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2742
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2743
    sget-object v3, Lru/stalker/cop/WarHud;->KIT_NAME:[Ljava/lang/String;

    const-string v4, "kit"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    const/4 v9, 0x4

    invoke-static {v9, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v6, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    aget-object v3, v3, v4

    const-string v4, "kitName"

    invoke-virtual {v1, v4, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "armor"

    .line 2744
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v4}, Lru/stalker/cop/WarPage;->armorName(I)Ljava/lang/String;

    move-result-object v4

    const-string v9, "armorName"

    invoke-virtual {v1, v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u0431\u0440\u043e\u043d\u044f "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v9, "battles"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    const-string v10, "kills"

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v5, "\u0431\u043e\u0451\u0432 "

    invoke-direct {v15, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " \u00b7 \u0443\u0431\u0438\u0439\u0441\u0442\u0432 "

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    filled-new-array {v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    move v4, v6

    :goto_3
    const/4 v5, 0x3

    if-ge v4, v5, :cond_7

    .line 2746
    aget-object v5, v3, v4

    if-nez v4, :cond_3

    const/high16 v9, 0x41380000    # 11.5f

    goto :goto_4

    :cond_3
    const/high16 v9, 0x41280000    # 10.5f

    :goto_4
    if-nez v4, :cond_4

    const v10, -0x121724

    goto :goto_5

    :cond_4
    move v10, v13

    :goto_5
    if-nez v4, :cond_5

    move v15, v8

    goto :goto_6

    :cond_5
    move v15, v6

    :goto_6
    invoke-direct {v0, v5, v9, v10, v15}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 2747
    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2748
    sget-object v9, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    if-nez v4, :cond_6

    const/high16 v9, 0x40e00000    # 7.0f

    goto :goto_7

    :cond_6
    const/high16 v9, 0x40000000    # 2.0f

    .line 2749
    :goto_7
    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-virtual {v5, v6, v9, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2750
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    .line 2752
    :cond_7
    const-string v3, "next"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_8

    .line 2754
    const-string v4, "xp"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {v8, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 2755
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v14, "\u043e\u043f\u044b\u0442 "

    invoke-direct {v15, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, "/"

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v14, " \u2192 \u0443\u0440. "

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-direct {v0, v10, v11, v13, v6}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    .line 2756
    invoke-virtual {v10, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v11, 0x40c00000    # 6.0f

    .line 2757
    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    const/high16 v13, 0x40400000    # 3.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    invoke-virtual {v10, v6, v11, v6, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2758
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    int-to-float v9, v9

    int-to-float v4, v4

    div-float/2addr v9, v4

    .line 2759
    invoke-direct {v0, v9, v12, v5}, Lru/stalker/cop/WarPage;->bar(FII)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2761
    :cond_8
    new-instance v4, Landroid/view/View;

    iget-object v5, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2762
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2763
    const-string v4, "id"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/16 v5, 0x8

    .line 2764
    const-string v9, "ready"

    if-eqz v3, :cond_9

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 2765
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    const-string v10, "price"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u0423\u0420\u041e\u0412\u0415\u041d\u042c "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u00b7 "

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " \u0416"

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda77;

    invoke-direct {v10, v0, v4, v3}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda77;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Lorg/json/JSONObject;)V

    const v4, -0xbb6c0

    invoke-direct {v0, v7, v4, v8, v10}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v4

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v4

    .line 2766
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    .line 2765
    invoke-virtual {v2, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2767
    :cond_9
    new-instance v4, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda78;

    invoke-direct {v4, v0, v1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda78;-><init>(Lru/stalker/cop/WarPage;Lorg/json/JSONObject;)V

    const-string v1, "\u0421\u041d\u0410\u0420\u042f\u0416\u0415\u041d\u0418\u0415"

    const v7, -0xc0192e

    invoke-direct {v0, v1, v7, v6, v4}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    if-eqz v3, :cond_a

    invoke-virtual {v3, v9}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a

    const/4 v5, 0x5

    :cond_a
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private mercGear(Lorg/json/JSONObject;)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2782
    const-string v2, "id"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 2783
    const-string v2, "shop"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 2784
    const-string v3, "kits"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    move-object v12, v3

    goto :goto_0

    :cond_0
    const/4 v12, 0x0

    :goto_0
    if-eqz v2, :cond_1

    .line 2785
    const-string v3, "armorNext"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 2786
    :goto_1
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 2787
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 2788
    new-instance v15, Ljava/util/ArrayList;

    invoke-direct {v15}, Ljava/util/ArrayList;-><init>()V

    const/4 v4, 0x0

    .line 2789
    :goto_2
    const-string v5, " \u0416"

    const-string v6, "name"

    const-string v7, "price"

    if-eqz v12, :cond_7

    invoke-virtual {v12}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v4, v9, :cond_7

    .line 2790
    invoke-virtual {v12, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    .line 2791
    const-string v10, "owned"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v16

    .line 2792
    const-string v10, "kit"

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    if-ne v3, v11, :cond_2

    const/4 v3, 0x1

    goto :goto_3

    :cond_2
    const/4 v3, 0x0

    .line 2793
    :goto_3
    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-eqz v3, :cond_3

    const-string v5, " \u00b7 \u043d\u0430\u0434\u0435\u0442"

    :goto_4
    move/from16 v17, v3

    move/from16 v18, v4

    goto :goto_5

    :cond_3
    if-eqz v16, :cond_4

    const-string v5, " \u00b7 \u043d\u0430\u0434\u0435\u0442\u044c"

    goto :goto_4

    :cond_4
    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    move/from16 v17, v3

    new-instance v3, Ljava/lang/StringBuilder;

    move/from16 v18, v4

    const-string v4, " \u00b7 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :goto_5
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0430\u0431\u043e\u0440 \u00ab"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\u00bb"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v13, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v17, :cond_5

    move-object v11, v9

    move-object/from16 v17, v12

    const/4 v3, 0x0

    move-object v12, v7

    goto :goto_6

    .line 2794
    :cond_5
    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v3, "action"

    const-string v4, "merc"

    const-string v5, "op"

    const-string v6, "kit"

    move-object v11, v7

    const-string v7, "merc"

    move-object/from16 v17, v9

    const-string v9, "kit"

    move-object/from16 v19, v12

    move-object v12, v11

    move-object/from16 v11, v17

    move-object/from16 v17, v19

    filled-new-array/range {v3 .. v10}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    :goto_6
    invoke-interface {v14, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-eqz v16, :cond_6

    const/4 v3, 0x0

    goto :goto_7

    .line 2795
    :cond_6
    invoke-virtual {v11, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    :goto_7
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v15, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v18, 0x1

    move-object/from16 v12, v17

    goto/16 :goto_2

    :cond_7
    move-object v12, v7

    if-eqz v2, :cond_8

    .line 2798
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "\u0411\u0440\u043e\u043d\u044f \u00ab"

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "\u00bb \u00b7 "

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v13, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2799
    const-string v3, "armor"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const-string v3, "action"

    const-string v4, "merc"

    const-string v5, "op"

    move-object v7, v6

    const-string v6, "armor"

    move-object v9, v7

    const-string v7, "merc"

    move-object v11, v9

    const-string v9, "armor"

    filled-new-array/range {v3 .. v10}, [Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-interface {v14, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2800
    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v15, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_8
    move-object v11, v6

    .line 2802
    :goto_8
    const-string v2, "\u0423\u0432\u043e\u043b\u0438\u0442\u044c"

    invoke-interface {v13, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2803
    const-string v6, "retire"

    const-string v7, "merc"

    const-string v3, "action"

    const-string v4, "merc"

    const-string v5, "op"

    filled-new-array/range {v3 .. v8}, [Ljava/lang/Object;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-interface {v14, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 v2, -0x1

    .line 2804
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v15, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2805
    new-instance v2, Landroid/app/AlertDialog$Builder;

    iget-object v3, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0421\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u0435: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/String;

    invoke-interface {v13, v2}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/CharSequence;

    new-instance v3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda76;

    invoke-direct {v3, v0, v14, v15}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda76;-><init>(Lru/stalker/cop/WarPage;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v3, 0x0

    .line 2809
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private mercPick(Lorg/json/JSONObject;[ZILjava/lang/Runnable;)Landroid/view/View;
    .locals 10

    .line 1914
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/high16 v0, 0x41000000    # 8.0f

    .line 1915
    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    invoke-virtual {v2, v1, v3, v4, v0}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1916
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1917
    const-string v1, "level"

    const/4 v3, 0x1

    invoke-virtual {p1, v1, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/16 v4, 0x1c

    const v5, -0x904828

    invoke-direct {p0, v5, v1, v4}, Lru/stalker/cop/WarPage;->medal(ILjava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1918
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    const/high16 v4, 0x40c00000    # 6.0f

    .line 1919
    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/high16 v6, 0x40800000    # 4.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    const/4 v7, 0x0

    invoke-virtual {v1, v5, v7, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1920
    const-string v5, "name"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41480000    # 12.5f

    const v8, -0x121724

    invoke-direct {p0, v5, v6, v8, v3}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 1921
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1922
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1923
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1924
    const-string v5, "busy"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    .line 1925
    const-string v6, "owner"

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "clan"

    invoke-virtual {v8, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const-string v6, "\u043a\u043b\u0430\u043d"

    goto :goto_0

    :cond_0
    const-string v6, "\u0441\u0432\u043e\u0439"

    :goto_0
    if-eqz v5, :cond_1

    const-string v8, " \u00b7 \u0437\u0430\u043d\u044f\u0442"

    goto :goto_1

    :cond_1
    const-string v8, ""

    :goto_1
    invoke-virtual {v6, v8}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const v8, -0x716b65

    if-eqz v5, :cond_2

    const v5, -0xbb6c0

    goto :goto_2

    :cond_2
    move v5, v8

    :goto_2
    const/high16 v9, 0x41200000    # 10.0f

    invoke-direct {p0, v6, v9, v5, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1926
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v7, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1927
    new-instance v5, Lru/stalker/cop/WarPage$8;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, p0, v1, p2, p3}, Lru/stalker/cop/WarPage$8;-><init>(Lru/stalker/cop/WarPage;Landroid/content/Context;[ZI)V

    .line 1953
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41900000    # 18.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-direct {v1, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1954
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1955
    sget-object v0, Lru/stalker/cop/WarHud;->KIT_NAME:[Ljava/lang/String;

    const-string v1, "kit"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    const/4 v6, 0x4

    invoke-static {v6, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v7, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    aget-object v0, v0, v1

    const-string v1, "kitName"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "armor"

    .line 1956
    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Lru/stalker/cop/WarPage;->armorName(I)Ljava/lang/String;

    move-result-object v1

    const-string v6, "armorName"

    invoke-virtual {p1, v6, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u0431\u0440\u043e\u043d\u044f "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/high16 v0, 0x41280000    # 10.5f

    .line 1955
    invoke-direct {p0, p1, v0, v8, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 1957
    invoke-virtual {p1, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1958
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1959
    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    invoke-virtual {p1, v7, v0, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1960
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1961
    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda83;

    move-object v1, p0

    move-object v3, p2

    move v4, p3

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda83;-><init>(Lru/stalker/cop/WarPage;Landroid/widget/LinearLayout;[ZILandroid/view/View;)V

    .line 1965
    new-instance p1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda84;

    invoke-direct {p1, v3, v4, v0, p4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda84;-><init>([ZILjava/lang/Runnable;Ljava/lang/Runnable;)V

    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1970
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-object v2
.end method

.method private modeArt(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;
    .locals 10

    .line 309
    iget-object v0, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "wb_mode_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 311
    sget-object v0, Lru/stalker/cop/WarPage;->PHONE:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v6

    const/4 v0, 0x0

    if-nez v4, :cond_0

    if-ltz v6, :cond_0

    .line 312
    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    const-string v2, "cb_hero"

    invoke-static {v1, v2}, Lru/stalker/cop/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1

    move-object v5, v1

    goto :goto_0

    :cond_0
    move-object v5, v0

    :goto_0
    if-eqz v5, :cond_1

    .line 313
    iget-object v0, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "cb_b_variant_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lru/stalker/cop/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    :cond_1
    move-object v8, v0

    .line 314
    new-instance v2, Lru/stalker/cop/WarPage$4;

    move-object v3, p0

    move-object v9, p1

    move v7, p2

    invoke-direct/range {v2 .. v9}, Lru/stalker/cop/WarPage$4;-><init>(Lru/stalker/cop/WarPage;Landroid/graphics/Bitmap;Landroid/graphics/Bitmap;IILandroid/graphics/Bitmap;Ljava/lang/String;)V

    return-object v2
.end method

.method private modeCard(Lorg/json/JSONObject;Lorg/json/JSONArray;)Landroid/view/View;
    .locals 11

    .line 1633
    const-string v0, "key"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 1634
    invoke-static {v0}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v1

    .line 1635
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 1636
    invoke-direct {p0, v0, v1}, Lru/stalker/cop/WarPage;->modeArt(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 1637
    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-virtual {v2, v4, v5, v3, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/high16 v3, 0x43160000    # 150.0f

    .line 1638
    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 1639
    const-string v3, "name"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const/high16 v4, 0x41a80000    # 21.0f

    const v5, -0x121724

    const/4 v7, 0x1

    invoke-direct {p0, v3, v4, v5, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const v4, 0x3d4ccccd    # 0.05f

    .line 1640
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1641
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1642
    const-string v3, "goal"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "timeLimitMin"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u0434\u043e "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " \u043c\u0438\u043d"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v3, v6, v1, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    const/high16 v4, 0x40400000    # 3.0f

    .line 1643
    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    const/high16 v5, 0x40c00000    # 6.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/4 v6, 0x0

    invoke-virtual {v3, v6, v4, v6, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1644
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1645
    const-string v3, "about"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/high16 v3, 0x41480000    # 12.5f

    const v4, -0x2f3440

    invoke-direct {p0, p1, v3, v4, v6}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 1646
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move p1, v6

    move v3, p1

    move v4, v3

    :goto_0
    if-eqz p2, :cond_2

    .line 1648
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge p1, v5, :cond_2

    .line 1649
    invoke-virtual {p2, p1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    .line 1650
    const-string v8, "status"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "live"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    .line 1652
    const-string v8, "humans"

    invoke-virtual {v5, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    if-eqz v5, :cond_1

    .line 1653
    invoke-virtual {v5, v6}, Lorg/json/JSONArray;->optInt(I)I

    move-result v8

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->optInt(I)I

    move-result v5

    add-int/2addr v8, v5

    add-int/2addr v4, v8

    :cond_1
    :goto_1
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_2
    if-lez v3, :cond_3

    int-to-long p1, v3

    .line 1656
    const-string v5, "\u0431\u043e\u044f"

    const-string v8, "\u0431\u043e\u0451\u0432"

    .line 1655
    const-string v9, "\u0431\u043e\u0439"

    invoke-static {p1, p2, v9, v5, v8}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    int-to-long v8, v4

    const-string p2, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"

    const-string v5, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432"

    .line 1656
    const-string v10, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440"

    invoke-static {v8, v9, v10, p2, v5}, Lru/stalker/cop/SocialViews;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v8, "\u0418\u0434\u0451\u0442 "

    invoke-direct {v5, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u00b7 \u0432 \u0431\u043e\u044e "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    const-string p1, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0442\u0438\u0445\u043e \u2014 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u043f\u0435\u0440\u0432\u044b\u043c"

    :goto_2
    if-lez v3, :cond_4

    const p2, -0xb02974

    goto :goto_3

    :cond_4
    const p2, -0x716b65

    :goto_3
    const/high16 v3, 0x41380000    # 11.5f

    .line 1655
    invoke-direct {p0, p1, v3, p2, v6}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/high16 p2, 0x41000000    # 8.0f

    .line 1657
    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {p1, v6, v3, v6, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1658
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1659
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object p1

    .line 1661
    iget-boolean v3, p0, Lru/stalker/cop/WarPage;->playable:Z

    if-eqz v3, :cond_5

    const-string v3, "\u0412 \u0411\u041e\u0419"

    goto :goto_4

    :cond_5
    const-string v3, "\u0412 \u00ab\u0417\u041e\u0412\u00bb"

    :goto_4
    new-instance v4, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, v0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    invoke-direct {p0, v3, v1, v7, v4}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1662
    new-instance v0, Landroid/view/View;

    iget-object v3, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1663
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p2

    invoke-direct {v3, p2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1664
    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda3;

    invoke-direct {p2, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v0, "\u041d\u0410\u0401\u041c\u041d\u0418\u041a\u0418"

    invoke-direct {p0, v0, v1, v6, p2}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1665
    invoke-virtual {v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v2
.end method

.method private static noServer()Lorg/json/JSONObject;
    .locals 8

    .line 449
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 451
    :try_start_0
    const-string v1, "server"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 452
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1}, Lorg/json/JSONArray;-><init>()V

    .line 453
    sget-object v3, Lru/stalker/cop/WarPage;->SERVER:[Ljava/lang/String;

    array-length v4, v3

    :goto_0
    if-ge v2, v4, :cond_0

    aget-object v5, v3, v2

    new-instance v6, Lorg/json/JSONObject;

    invoke-direct {v6}, Lorg/json/JSONObject;-><init>()V

    const-string v7, "key"

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "name"

    invoke-static {v5}, Lru/stalker/cop/WarPage;->variantName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v6, v7, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 454
    :cond_0
    const-string v2, "modes"

    invoke-virtual {v0, v2, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object v0
.end method

.method private static now()J
    .locals 2

    .line 2825
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method static online(Ljava/lang/String;)Z
    .locals 1

    .line 408
    const-string v0, "koltso"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "serdce"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "trofei"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method private static parseColor(Ljava/lang/String;I)I
    .locals 2

    if-eqz p0, :cond_1

    .line 212
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "#"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const/16 v0, 0x10

    invoke-static {p0, v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;I)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    const/high16 p1, -0x1000000

    or-int/2addr p0, p1

    return p0

    :catch_0
    :cond_1
    :goto_0
    return p1
.end method

.method private passCell(Lorg/json/JSONObject;IZ)Landroid/view/View;
    .locals 11

    .line 2480
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x1

    .line 2481
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40800000    # 4.0f

    .line 2482
    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2483
    const-string v2, "level"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    const/4 v3, 0x0

    if-gt v2, p2, :cond_0

    move v4, v1

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    add-int/2addr p2, v1

    if-ne v2, p2, :cond_1

    move p2, v1

    goto :goto_1

    :cond_1
    move p2, v3

    .line 2485
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0423\u0420. "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v5, -0x121724

    const/16 v6, -0x2ba6

    if-eqz v4, :cond_2

    move v7, v6

    goto :goto_2

    :cond_2
    if-eqz p2, :cond_3

    move v7, v5

    goto :goto_2

    :cond_3
    const v7, -0x716b65

    :goto_2
    const/high16 v8, 0x41400000    # 12.0f

    invoke-direct {p0, v2, v8, v7, v1}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const-string v7, "free"

    invoke-virtual {p1, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/cop/WarPage;->reward(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    const v8, -0x948e88

    if-eqz v4, :cond_4

    move v9, v5

    goto :goto_3

    :cond_4
    if-eqz p2, :cond_5

    const v9, -0x2f3440

    goto :goto_3

    :cond_5
    move v9, v8

    :goto_3
    const/high16 v10, 0x41280000    # 10.5f

    invoke-direct {p0, v7, v10, v9, v3}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const-string v9, "paid"

    .line 2486
    invoke-virtual {p1, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/WarPage;->reward(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object p1

    if-eqz p3, :cond_6

    if-eqz v4, :cond_6

    move v8, v6

    goto :goto_4

    :cond_6
    if-eqz p2, :cond_7

    const v8, -0x46888c

    :cond_7
    :goto_4
    invoke-direct {p0, p1, v10, v8, v1}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    filled-new-array {v2, v7, p1}, [Landroid/widget/TextView;

    move-result-object p1

    move p3, v3

    :goto_5
    const/4 v2, 0x3

    if-ge p3, v2, :cond_a

    .line 2488
    aget-object v2, p1, p3

    const/16 v7, 0x11

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setGravity(I)V

    .line 2489
    aget-object v2, p1, p3

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2490
    aget-object v2, p1, p3

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    if-lez p3, :cond_9

    .line 2491
    aget-object v2, p1, p3

    if-ne p3, v1, :cond_8

    const/high16 v7, 0x40a00000    # 5.0f

    goto :goto_6

    :cond_8
    const/high16 v7, 0x40400000    # 3.0f

    :goto_6
    invoke-direct {p0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-virtual {v2, v3, v7, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2492
    :cond_9
    aget-object v2, p1, p3

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 p3, p3, 0x1

    goto :goto_5

    .line 2494
    :cond_a
    new-instance p1, Lru/stalker/cop/WarPage$Glass;

    if-eqz v4, :cond_b

    move v3, v6

    goto :goto_7

    :cond_b
    if-eqz p2, :cond_c

    move v3, v5

    :cond_c
    :goto_7
    invoke-direct {p1, p0, v3}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private passPlate(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2395
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2396
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->heroBg()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2397
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v3

    const/high16 v4, 0x41400000    # 12.0f

    .line 2398
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-virtual {v3, v5, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v1, :cond_0

    .line 2399
    const-string v5, "season"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, " \u00b7 \u0421\u0415\u0417\u041e\u041d "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_0

    :cond_0
    const-string v5, ""

    :goto_0
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0411\u041e\u0415\u0412\u041e\u0419 \u041f\u0420\u041e\u041f\u0423\u0421\u041a"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const v7, -0x8890

    const/high16 v8, 0x41280000    # 10.5f

    const/4 v9, 0x1

    invoke-direct {v0, v5, v8, v7, v9}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    const v7, 0x3e3851ec    # 0.18f

    .line 2400
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2401
    invoke-virtual {v5, v9}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2402
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v5, -0x121724

    const/4 v7, -0x1

    const/4 v10, 0x0

    if-nez v1, :cond_1

    .line 2404
    const-string v1, "\u041f\u0440\u043e\u043f\u0443\u0441\u043a \u043e\u0442\u043a\u0440\u043e\u0435\u0442\u0441\u044f \u0432\u043c\u0435\u0441\u0442\u0435 \u0441 \u0441\u0435\u0437\u043e\u043d\u043e\u043c. \u041a\u0430\u0440\u0442\u043e\u0447\u043a\u0438, \u0437\u043d\u0430\u043c\u0451\u043d\u0430 \u0438 \u043a\u043b\u0438\u0447\u0438 \u2014 \u0432\u043e \u0432\u043a\u043b\u0430\u0434\u043a\u0430\u0445 \u0441\u043f\u0440\u0430\u0432\u0430."

    invoke-direct {v0, v1, v4, v5, v10}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 2405
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v1, v10, v4, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2406
    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2407
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2

    .line 2410
    :cond_1
    const-string v11, "level"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    const-string v13, "levels"

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    invoke-static {v9, v13}, Ljava/lang/Math;->max(II)I

    move-result v13

    .line 2411
    const-string v14, "premium"

    invoke-virtual {v1, v14}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v14

    .line 2412
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v15

    const/high16 v7, 0x41100000    # 9.0f

    .line 2413
    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v15, v10, v4, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2414
    invoke-static {v12}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0x2e

    const/16 v8, -0x2ba6

    invoke-direct {v0, v8, v4, v6}, Lru/stalker/cop/WarPage;->medal(ILjava/lang/String;I)Landroid/view/View;

    move-result-object v4

    invoke-virtual {v15, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2415
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 2416
    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-virtual {v4, v6, v10, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2417
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0423\u0440\u043e\u0432\u0435\u043d\u044c "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41880000    # 17.0f

    invoke-direct {v0, v6, v7, v8, v9}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v14, :cond_2

    .line 2418
    const-string v6, " \u00b7 \u043f\u043b\u0430\u0442\u043d\u0430\u044f \u0432\u0435\u0442\u043a\u0430"

    goto :goto_1

    :cond_2
    const-string v6, " \u00b7 \u0431\u0435\u0441\u043f\u043b\u0430\u0442\u043d\u0430\u044f \u0432\u0435\u0442\u043a\u0430"

    :goto_1
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v9, "\u0438\u0437 "

    invoke-direct {v7, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/high16 v7, 0x41300000    # 11.0f

    invoke-direct {v0, v6, v7, v5, v10}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2419
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v10, v9, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2420
    invoke-virtual {v3, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2421
    const-string v4, "perLevel"

    invoke-virtual {v1, v4, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v4

    if-lez v4, :cond_3

    .line 2424
    const-string v6, "points"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_3

    if-ge v12, v13, :cond_3

    .line 2425
    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    rem-int/2addr v6, v4

    int-to-float v9, v6

    int-to-float v13, v4

    div-float/2addr v9, v13

    add-int/lit8 v13, v12, 0x1

    sub-int/2addr v4, v6

    .line 2427
    new-instance v6, Ljava/lang/StringBuilder;

    const-string v15, "\u0434\u043e \u0443\u0440\u043e\u0432\u043d\u044f "

    invoke-direct {v6, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, " \u2014 \u0435\u0449\u0451 "

    invoke-virtual {v6, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u043e\u0447\u043a\u043e\u0432"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    goto :goto_2

    :cond_3
    int-to-float v4, v12

    int-to-float v6, v13

    div-float v9, v4, v6

    .line 2430
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "\u043f\u0440\u043e\u0439\u0434\u0435\u043d\u043e "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u0438\u0437 "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u0443\u0440\u043e\u0432\u043d\u0435\u0439"

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_2
    const/4 v6, 0x4

    .line 2432
    invoke-direct {v0, v9, v8, v6}, Lru/stalker/cop/WarPage;->bar(FII)Landroid/view/View;

    move-result-object v6

    .line 2433
    invoke-virtual {v6}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v9

    check-cast v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v13, 0x41000000    # 8.0f

    invoke-direct {v0, v13}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    iput v13, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2434
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v6, -0x716b65

    const/high16 v9, 0x41280000    # 10.5f

    .line 2435
    invoke-direct {v0, v4, v9, v6, v10}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v9, 0x40400000    # 3.0f

    .line 2436
    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-virtual {v4, v10, v9, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2437
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2439
    const-string v4, "track"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    move v9, v10

    :goto_3
    if-eqz v4, :cond_5

    .line 2440
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v9, v13, :cond_5

    .line 2441
    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v13

    invoke-virtual {v13, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    if-le v13, v12, :cond_4

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    goto :goto_4

    :cond_4
    add-int/lit8 v9, v9, 0x1

    goto :goto_3

    :cond_5
    const/4 v4, 0x0

    .line 2442
    :goto_4
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 2443
    new-instance v12, Lru/stalker/cop/WarPage$Glass;

    invoke-direct {v12, v0, v10}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v12, 0x41100000    # 9.0f

    .line 2444
    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    const/high16 v15, 0x40e00000    # 7.0f

    invoke-direct {v0, v15}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-direct {v0, v15}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v15

    invoke-virtual {v9, v13, v7, v12, v15}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    if-eqz v4, :cond_7

    .line 2446
    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u0421\u041b\u0415\u0414\u0423\u042e\u0429\u0410\u042f \u041d\u0410\u0413\u0420\u0410\u0414\u0410 \u00b7 \u0423\u0420. "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x1

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v0, v7, v12, v6, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const v11, 0x3dcccccd    # 0.1f

    .line 2447
    invoke-virtual {v7, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2448
    invoke-virtual {v9, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2449
    const-string v7, "free"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/cop/WarPage;->reward(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v7

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "\u0434\u043b\u044f \u0432\u0441\u0435\u0445: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v11, 0x1

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v0, v7, v12, v5, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 2450
    invoke-virtual {v5, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2451
    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v7, 0x40800000    # 4.0f

    .line 2452
    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-virtual {v5, v10, v7, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2453
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2454
    const-string v5, "paid"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    invoke-static {v4}, Lru/stalker/cop/WarPage;->reward(Lorg/json/JSONObject;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v7, "\u043f\u043b\u0430\u0442\u043d\u0430\u044f: "

    invoke-direct {v5, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v14, :cond_6

    move v5, v8

    goto :goto_5

    :cond_6
    const v5, -0x46888c

    :goto_5
    const/4 v11, 0x1

    const/high16 v12, 0x41400000    # 12.0f

    invoke-direct {v0, v4, v12, v5, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 2455
    invoke-virtual {v4, v11}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2456
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v5, 0x40000000    # 2.0f

    .line 2457
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-virtual {v4, v10, v5, v10, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2458
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_6

    :cond_7
    const/4 v11, 0x1

    const/high16 v12, 0x41400000    # 12.0f

    .line 2459
    const-string v4, "\u0412\u0441\u0435 \u0443\u0440\u043e\u0432\u043d\u0438 \u043f\u0440\u043e\u0439\u0434\u0435\u043d\u044b"

    invoke-direct {v0, v4, v12, v8, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :goto_6
    const/16 v4, 0x9

    .line 2460
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2461
    new-instance v4, Landroid/view/View;

    iget-object v5, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2462
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v11, v10, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2463
    const-string v4, "tokensBack"

    if-nez v14, :cond_8

    .line 2464
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432 \u0432\u0435\u0440\u043d\u0451\u0442\u0441\u044f \u043d\u0430 \u043f\u043b\u0430\u0442\u043d\u043e\u0439 \u0432\u0435\u0442\u043a\u0435"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v9, 0x41280000    # 10.5f

    invoke-direct {v0, v4, v9, v6, v10}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v5, 0x40a00000    # 5.0f

    .line 2465
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-virtual {v4, v10, v10, v10, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2466
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2467
    const-string v4, "price"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u041f\u041b\u0410\u0422\u041d\u0410\u042f \u0412\u0415\u0422\u041a\u0410 \u00b7 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u0416"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda94;

    invoke-direct {v5, v0, v1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda94;-><init>(Lru/stalker/cop/WarPage;Lorg/json/JSONObject;)V

    const/4 v11, 0x1

    invoke-direct {v0, v4, v8, v11, v5}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v0, v10}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_7

    .line 2468
    :cond_8
    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u041f\u043b\u0430\u0442\u043d\u0430\u044f \u0432\u0435\u0442\u043a\u0430 \u043e\u0442\u043a\u0440\u044b\u0442\u0430 \u2014 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432 \u0432\u0435\u0440\u043d\u0451\u0442\u0441\u044f \u043f\u043e \u0443\u0440\u043e\u0432\u043d\u044f\u043c"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/high16 v4, 0x41300000    # 11.0f

    const/4 v11, 0x1

    invoke-direct {v0, v1, v4, v8, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2469
    :goto_7
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private phoneTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;
    .locals 10

    if-eqz p3, :cond_0

    :goto_0
    move-object v3, p3

    goto :goto_1

    .line 618
    :cond_0
    const-string p3, "peredel"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1

    const-string p3, "\u0442\u0440\u0438 \u0442\u043e\u0447\u043a\u0438 \u2014 \u0434\u0435\u0440\u0436\u0438 \u0431\u043e\u043b\u044c\u0448\u0435"

    goto :goto_0

    :cond_1
    const-string p3, "shturm"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_2

    const-string p3, "\u0448\u0442\u0443\u0440\u043c \u0442\u043e\u0447\u0435\u043a \u043f\u043e \u043e\u0447\u0435\u0440\u0435\u0434\u0438"

    goto :goto_0

    .line 619
    :cond_2
    const-string p3, "lihoradka"

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_3

    const-string p3, "\u00ab\u0433\u043e\u0440\u044f\u0447\u0430\u044f\u00bb \u0442\u043e\u0447\u043a\u0430 \u2014 \u0442\u0440\u043e\u0439\u043d\u044b\u0435 \u043e\u0447\u043a\u0438"

    goto :goto_0

    :cond_3
    const-string p3, "\u0432\u044b\u0431\u0440\u043e\u0441 \u043a\u0430\u0436\u0434\u044b\u0435 3 \u043c\u0438\u043d \u2014 \u043d\u0430 \u0442\u043e\u0447\u043a\u0438"

    goto :goto_0

    .line 620
    :goto_1
    iget-object p3, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    if-nez p3, :cond_4

    new-instance v8, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda45;

    invoke-direct {v8, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda45;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v4, "\u25cb \u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441\u043e \u0448\u0442\u0430\u0431\u043e\u043c \u0431\u0438\u0442\u0432"

    const v5, -0x716b65

    const-string v6, "\u041e\u0411\u041d\u041e\u0412\u0418\u0422\u042c"

    const/4 v7, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/WarPage;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    return-object p1

    :cond_4
    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    if-nez p4, :cond_5

    .line 621
    new-instance v8, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda46;

    invoke-direct {v8, p0, v1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda46;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    const-string v4, "\u25cb \u0441\u0435\u0440\u0432\u0435\u0440 \u0431\u043e\u0451\u0432 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    const v5, -0x716b65

    const-string v6, "\u0412\u042b\u0417\u0412\u0410\u0422\u042c"

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/WarPage;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 624
    :cond_5
    const-string p1, "mine"

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_6

    .line 625
    const-string p3, "battles"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    goto :goto_2

    :cond_6
    move-object p1, p2

    :goto_2
    const/4 p3, 0x0

    move p4, p3

    .line 626
    :goto_3
    const-string v4, "variant"

    const-string v5, "status"

    const-string v6, "live"

    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-ge p4, v7, :cond_9

    .line 627
    invoke-virtual {p1, p4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v7

    .line 628
    invoke-virtual {v7, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 629
    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_8

    const-string v9, "ready"

    invoke-virtual {v9, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    invoke-virtual {v6, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    :cond_7
    move-object p2, v7

    goto :goto_4

    :cond_8
    add-int/lit8 p4, p4, 0x1

    goto :goto_3

    :cond_9
    :goto_4
    if-eqz p2, :cond_b

    .line 633
    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_a

    const-string p1, "\u25cf \u0432\u0430\u0448\u0430 \u0431\u0438\u0442\u0432\u0430 \u0438\u0434\u0451\u0442"

    goto :goto_5

    :cond_a
    const-string p1, "\u25cf \u0432\u0430\u0448\u0430 \u0431\u0438\u0442\u0432\u0430 \u0433\u043e\u0442\u043e\u0432\u0430"

    :goto_5
    move-object v4, p1

    new-instance v8, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda47;

    invoke-direct {v8, p0, p2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda47;-><init>(Lru/stalker/cop/WarPage;Lorg/json/JSONObject;)V

    const v5, -0xb02974

    const-string v6, "\u0412 \u0411\u041e\u0419"

    const/4 v7, 0x1

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/WarPage;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    return-object p1

    .line 636
    :cond_b
    iget-object p1, v0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    invoke-virtual {p1, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    move p2, p3

    :goto_6
    if-eqz p1, :cond_d

    .line 637
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p4

    if-ge p3, p4, :cond_d

    invoke-virtual {p1, p3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p4

    invoke-virtual {p4, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    invoke-virtual {v1, p4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_c

    add-int/lit8 p2, p2, 0x1

    :cond_c
    add-int/lit8 p3, p3, 0x1

    goto :goto_6

    :cond_d
    if-lez p2, :cond_e

    .line 638
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p3, "\u25cf \u0438\u0434\u0451\u0442 "

    invoke-direct {p1, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_7

    :cond_e
    const-string p1, "\u25cb \u0432\u044b\u0437\u043e\u0432\u0438\u0442\u0435 \u043a\u043b\u0430\u043d"

    :goto_7
    move-object v4, p1

    if-lez p2, :cond_f

    const p1, -0xb02974

    goto :goto_8

    :cond_f
    const p1, -0x716b65

    :goto_8
    move v5, p1

    new-instance v8, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda48;

    invoke-direct {v8, p0, v1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda48;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    const-string v6, "\u0412\u042b\u0417\u0412\u0410\u0422\u042c"

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v8}, Lru/stalker/cop/WarPage;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private pickClan(Ljava/lang/String;)V
    .locals 15

    .line 1182
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->dialog()Landroid/app/Dialog;

    move-result-object v5

    .line 1183
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 1184
    new-instance v0, Lru/stalker/cop/WarPage$Glass;

    const v8, -0xbb6c0

    const/4 v9, 0x1

    invoke-direct {v0, p0, v8, v9}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;IZ)V

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x41400000    # 12.0f

    .line 1185
    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    const/high16 v2, 0x41200000    # 10.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    const/4 v10, 0x0

    invoke-virtual {v7, v1, v10, v0, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1186
    const-string v0, "\u041a\u043e\u0433\u043e \u0432\u044b\u0437\u0432\u0430\u0442\u044c \u043d\u0430 \u0431\u0438\u0442\u0432\u0443"

    const-string v1, "\u043b\u044e\u0431\u043e\u0439 \u043a\u043b\u0430\u043d \u0417\u043e\u043d\u044b"

    invoke-direct {p0, v0, v1, v8}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1187
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v11

    .line 1188
    new-instance v0, Landroid/widget/EditText;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    .line 1189
    const-string v1, "\u043d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0438\u043b\u0438 \u0442\u0435\u0433 \u043a\u043b\u0430\u043d\u0430"

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    .line 1190
    invoke-virtual {v0, v9}, Landroid/widget/EditText;->setSingleLine(Z)V

    const v1, -0x121724

    .line 1191
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTextColor(I)V

    const v1, -0x948e88

    .line 1192
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setHintTextColor(I)V

    const/4 v1, 0x2

    const/high16 v3, 0x41500000    # 13.0f

    .line 1193
    invoke-virtual {v0, v1, v3}, Landroid/widget/EditText;->setTextSize(IF)V

    .line 1194
    sget-object v1, Lru/stalker/cop/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1195
    new-instance v1, Lru/stalker/cop/WarPage$Glass;

    invoke-direct {v1, p0, v10}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1196
    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/widget/EditText;->setPadding(IIII)V

    const v1, 0x10000003

    .line 1197
    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setImeOptions(I)V

    .line 1198
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    const/high16 v13, 0x3f800000    # 1.0f

    invoke-direct {v1, v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1199
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 1200
    iget-object v1, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    if-eqz v1, :cond_0

    const-string v2, "mine"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "clan"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    move-object v4, v1

    .line 1201
    new-array v14, v9, [Ljava/lang/Runnable;

    move-object v2, v0

    .line 1202
    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda57;

    move-object v1, p0

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda57;-><init>(Lru/stalker/cop/WarPage;Landroid/widget/EditText;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/app/Dialog;Ljava/lang/String;)V

    aput-object v0, v14, v10

    .line 1223
    new-instance v0, Landroid/view/View;

    iget-object v4, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v4}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1224
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-direct {v4, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1225
    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda58;

    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda58;-><init>([Ljava/lang/Runnable;)V

    const-string v4, "\u041d\u0410\u0419\u0422\u0418"

    invoke-direct {p0, v4, v8, v10, v0}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42c00000    # 96.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-direct {v4, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1226
    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda59;

    invoke-direct {v0, v14}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda59;-><init>([Ljava/lang/Runnable;)V

    invoke-virtual {v2, v0}, Landroid/widget/EditText;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 1227
    invoke-direct {p0, v10}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v0

    invoke-virtual {v7, v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1228
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v2, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v2}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1229
    invoke-virtual {v0, v10}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1230
    invoke-virtual {v0, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1231
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v10, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1232
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v2, 0x41000000    # 8.0f

    .line 1233
    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-virtual {v0, v10, v2, v10, v10}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1234
    const-string v2, "\u041a\u0430\u0441\u0430\u043d\u0438\u0435 \u043a\u043b\u0430\u043d\u0430 \u2014 \u0432\u044b\u0431\u0440\u0430\u0442\u044c \u0440\u0435\u0436\u0438\u043c, \u043a\u0430\u0440\u0442\u0443, \u0432\u0440\u0435\u043c\u044f \u0438 \u0441\u0442\u0430\u0432\u043a\u0443."

    const/high16 v3, 0x41280000    # 10.5f

    const v4, -0x716b65

    invoke-direct {p0, v2, v3, v4, v10}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1235
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1236
    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda60;

    invoke-direct {v2, v5}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda60;-><init>(Landroid/app/Dialog;)V

    const-string v3, "\u0417\u0410\u041a\u0420\u042b\u0422\u042c"

    invoke-direct {p0, v3, v4, v10, v2}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v2

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v2

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42dc0000    # 110.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {v3, v4, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1237
    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1238
    invoke-direct {p0, v5, v7, v9}, Lru/stalker/cop/WarPage;->showDialog(Landroid/app/Dialog;Landroid/view/View;Z)V

    .line 1239
    aget-object v0, v14, v10

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private pickMercs(Ljava/lang/String;)V
    .locals 4

    .line 1851
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v0}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v1}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "&me="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "war?v=mercs"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda81;

    invoke-direct {v2, p0, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda81;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    invoke-interface {v0, v1, v2}, Lru/stalker/cop/WarPage$Bridge;->get(Ljava/lang/String;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method private pickTime(Ljava/util/function/LongConsumer;)V
    .locals 5

    .line 1109
    const-string v0, "\u0417\u0430\u0432\u0442\u0440\u0430 \u0432 20:00"

    const-string v1, "\u0417\u0430\u0432\u0442\u0440\u0430 \u0432 21:00"

    const-string v2, "\u0421\u0440\u0430\u0437\u0443 \u043f\u043e \u0441\u043e\u0433\u043b\u0430\u0441\u0438\u044e"

    const-string v3, "\u0427\u0435\u0440\u0435\u0437 \u0447\u0430\u0441"

    const-string v4, "\u0421\u0435\u0433\u043e\u0434\u043d\u044f \u0432 20:00"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 1110
    new-instance v1, Landroid/app/AlertDialog$Builder;

    iget-object v2, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "\u0421\u0432\u043e\u0451 \u0432\u0440\u0435\u043c\u044f \u0431\u0438\u0442\u0432\u044b"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda24;

    invoke-direct {v2, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda24;-><init>(Ljava/util/function/LongConsumer;)V

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "\u041e\u0442\u043c\u0435\u043d\u0430"

    const/4 v1, 0x0

    .line 1122
    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private px(F)I
    .locals 1

    .line 95
    iget-object v0, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-static {v0, p1}, Lru/stalker/cop/SocialArt;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private recentRow(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2584
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 2585
    new-instance v3, Lru/stalker/cop/WarPage$Glass;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41200000    # 10.0f

    .line 2586
    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-virtual {v2, v5, v7, v8, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2587
    const-string v5, "mode"

    invoke-virtual {v1, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 2588
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 2589
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-virtual {v2, v7, v9, v10, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2590
    new-instance v7, Landroid/view/View;

    iget-object v8, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2591
    invoke-static {v5}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2592
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x40400000    # 3.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    const/4 v10, -0x1

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2593
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 2594
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-virtual {v7, v6, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2595
    const-string v6, "score"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    const-string v8, "teamNames"

    invoke-virtual {v1, v8}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v8

    .line 2596
    const-string v9, "status"

    invoke-virtual {v1, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v10, "live"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    .line 2597
    const-string v10, " : "

    const-string v11, " \u00b7 "

    const/4 v12, 0x1

    if-eqz v8, :cond_1

    invoke-virtual {v8}, Lorg/json/JSONArray;->length()I

    move-result v13

    const/4 v14, 0x2

    if-ne v13, v14, :cond_1

    invoke-virtual {v8, v4}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v13

    if-eqz v6, :cond_0

    if-nez v9, :cond_0

    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->optInt(I)I

    move-result v14

    invoke-virtual {v6, v12}, Lorg/json/JSONArray;->optInt(I)I

    move-result v6

    new-instance v15, Ljava/lang/StringBuilder;

    const-string v3, "  "

    invoke-direct {v15, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_0
    const-string v3, "  \u043f\u0440\u043e\u0442\u0438\u0432  "

    :goto_0
    invoke-virtual {v8, v12}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    .line 2598
    :cond_1
    invoke-static {v5}, Lru/stalker/cop/WarHud;->modeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v6, :cond_2

    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->optInt(I)I

    move-result v8

    invoke-virtual {v6, v12}, Lorg/json/JSONArray;->optInt(I)I

    move-result v6

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_1

    :cond_2
    const-string v6, ""

    :goto_1
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_2
    const/high16 v6, 0x41480000    # 12.5f

    const v8, -0x121724

    .line 2599
    invoke-direct {v0, v3, v6, v8, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 2600
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2601
    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2602
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2603
    invoke-static {v5}, Lru/stalker/cop/WarHud;->modeName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v6, "map"

    invoke-virtual {v1, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/cop/WarPage;->mapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v8, "mapName"

    invoke-virtual {v1, v8, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u0441\u0435\u0440\u0432\u0435\u0440 \u0417\u043e\u043d\u044b"

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v5}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {v0, v3, v6, v5, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 2604
    invoke-virtual {v3, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2605
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v5, 0x40000000    # 2.0f

    .line 2606
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-virtual {v3, v4, v6, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2607
    invoke-virtual {v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2608
    const-string v3, "mvp"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 2609
    const-string v1, "nick"

    invoke-virtual {v3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_3
    const-string v3, "mvpName"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_3
    if-eqz v9, :cond_4

    .line 2610
    const-string v1, "\u0418\u0414\u0401\u0422"

    goto :goto_4

    :cond_4
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_5

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "\u043b\u0443\u0447\u0448\u0438\u0439 \u2014 "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_5
    const/4 v1, 0x0

    :goto_4
    if-eqz v1, :cond_7

    if-eqz v9, :cond_6

    const v3, -0xb9c4

    goto :goto_5

    :cond_6
    const v3, -0x716b65

    :goto_5
    const/high16 v6, 0x41200000    # 10.0f

    .line 2612
    invoke-direct {v0, v1, v6, v3, v9}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 2613
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-virtual {v1, v4, v3, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2614
    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2616
    :cond_7
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v1, v4, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v7, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v2
.end method

.method private reloadBattles()V
    .locals 4

    .line 461
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v0}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v0

    .line 462
    iget-object v1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    if-eqz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "?me="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "clan-battles"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda93;

    invoke-direct {v2, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda93;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {v1, v0, v2}, Lru/stalker/cop/WarPage$Bridge;->get(Ljava/lang/String;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method private render(Lorg/json/JSONObject;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 477
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x70

    .line 478
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v3, 0x0

    .line 479
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    const/high16 v4, 0x40000000    # 2.0f

    .line 480
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v2, v3, v5, v3, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 482
    invoke-direct/range {p0 .. p1}, Lru/stalker/cop/WarPage;->fighterCard(Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3e75c28f    # 0.24f

    const/4 v7, -0x1

    invoke-direct {v5, v3, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v4

    .line 485
    const-string v5, "server"

    const/4 v6, 0x1

    invoke-virtual {v1, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    if-nez v5, :cond_0

    .line 486
    const-string v8, "\u0441\u0435\u0440\u0432\u0435\u0440 \u0431\u043e\u0451\u0432 \u0441\u0435\u0439\u0447\u0430\u0441 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    goto :goto_0

    :cond_0
    const-string v8, "\u043d\u043e\u0432\u044b\u0435 \u0440\u0435\u0436\u0438\u043c\u044b \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 \u0417\u043e\u043d\u044b \u00b7 \u043a\u043b\u0430\u043d \u043d\u0430 \u043a\u043b\u0430\u043d, \u043f\u043e \u0432\u044b\u0437\u043e\u0432\u0443"

    :goto_0
    if-eqz v5, :cond_1

    const v10, -0x716b65

    goto :goto_1

    :cond_1
    const/16 v10, -0x6596

    :goto_1
    const v11, -0x95d4

    const-string v12, "\u0411\u0418\u0422\u0412\u0410 \u041a\u041b\u0410\u041d\u041e\u0412 \u00b7 \u041e\u041d\u041b\u0410\u0419\u041d"

    invoke-direct {v0, v12, v8, v10, v11}, Lru/stalker/cop/WarPage;->rowLabel(Ljava/lang/String;Ljava/lang/String;II)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 488
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v8

    .line 489
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    .line 490
    const-string v10, "modes"

    invoke-virtual {v1, v10}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v10

    .line 491
    const-string v11, "quick"

    invoke-virtual {v1, v11}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v11

    move v12, v3

    :goto_2
    const/high16 v15, 0x3f800000    # 1.0f

    if-eqz v10, :cond_6

    .line 492
    invoke-virtual {v10}, Lorg/json/JSONArray;->length()I

    move-result v9

    if-ge v12, v9, :cond_6

    .line 493
    invoke-virtual {v10, v12}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    move v6, v3

    .line 495
    :goto_3
    const-string v14, "key"

    if-eqz v11, :cond_3

    invoke-virtual {v11}, Lorg/json/JSONArray;->length()I

    move-result v13

    if-ge v6, v13, :cond_3

    .line 496
    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v11, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v14

    const-string v3, "mode"

    invoke-virtual {v14, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-virtual {v11, v6}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    const-string v13, "battles"

    invoke-virtual {v3, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    :cond_2
    add-int/lit8 v6, v6, 0x1

    const/4 v3, 0x0

    goto :goto_3

    .line 497
    :cond_3
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    invoke-direct {v3, v6, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-lez v12, :cond_4

    const/high16 v6, 0x40c00000    # 6.0f

    .line 498
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    iput v6, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 500
    :cond_4
    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    .line 501
    const-string v13, "timeLimitMin"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v14

    if-lez v14, :cond_5

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v13, " \u043c\u0438\u043d"

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_4

    :cond_5
    const/4 v14, 0x0

    :goto_4
    const-string v13, "goal"

    invoke-virtual {v9, v13}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v0, v6, v14, v9, v5}, Lru/stalker/cop/WarPage;->phoneTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v6

    invoke-virtual {v8, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v12, v12, 0x1

    const/4 v3, 0x0

    const/4 v6, 0x1

    goto :goto_2

    .line 503
    :cond_6
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    invoke-direct {v3, v7, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v8, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 504
    iget-object v3, v0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    if-eqz v3, :cond_7

    const-string v5, "event"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    goto :goto_5

    :cond_7
    const/4 v3, 0x0

    :goto_5
    if-eqz v3, :cond_8

    .line 505
    const-string v5, "name"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v8, "\u0441\u0435\u0439\u0447\u0430\u0441: "

    invoke-direct {v6, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_6

    :cond_8
    const-string v5, "\u043a\u043b\u0430\u043d \u043d\u0430 \u043a\u043b\u0430\u043d, \u0434\u043e 16 \u043d\u0430 16, \u043f\u043e \u0432\u044b\u0437\u043e\u0432\u0443"

    :goto_6
    if-eqz v3, :cond_9

    const v9, -0xb9c4

    goto :goto_7

    :cond_9
    const v9, -0x716b65

    :goto_7
    const v3, -0xbb6c0

    const-string v6, "\u0411\u0418\u0422\u0412\u0410 \u041a\u041b\u0410\u041d\u041e\u0412 \u00b7 \u041d\u0410 \u041b\u041e\u041a\u0410\u0426\u0418\u042f\u0425"

    invoke-direct {v0, v6, v5, v9, v3}, Lru/stalker/cop/WarPage;->rowLabel(Ljava/lang/String;Ljava/lang/String;II)Landroid/view/View;

    move-result-object v3

    const/4 v5, 0x6

    .line 506
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v5

    .line 505
    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 507
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    const/4 v6, 0x0

    .line 508
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    move v5, v6

    .line 509
    :goto_8
    sget-object v8, Lru/stalker/cop/WarPage;->PHONE:[Ljava/lang/String;

    array-length v9, v8

    if-ge v5, v9, :cond_b

    .line 510
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v6, v7, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v6, 0x40c00000    # 6.0f

    if-lez v5, :cond_a

    .line 511
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    iput v10, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 512
    :cond_a
    aget-object v8, v8, v5

    const/4 v10, 0x0

    const/4 v11, 0x1

    invoke-direct {v0, v8, v10, v10, v11}, Lru/stalker/cop/WarPage;->phoneTile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Landroid/view/View;

    move-result-object v8

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v5, v5, 0x1

    const/4 v6, 0x0

    goto :goto_8

    .line 514
    :cond_b
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    invoke-direct {v5, v7, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 515
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f000000    # 0.5f

    invoke-direct {v3, v6, v7, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 516
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    iput v8, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 517
    invoke-direct {v0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    iput v5, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 518
    invoke-virtual {v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 520
    invoke-direct/range {p0 .. p1}, Lru/stalker/cop/WarPage;->sidePanel(Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3e851eb8    # 0.26f

    invoke-direct {v3, v6, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    iget-object v1, v0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v1, v2}, Lru/stalker/cop/WarPage$Bridge;->show(Landroid/view/View;)V

    return-void
.end method

.method private renderMercs(Lorg/json/JSONObject;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 2638
    const-string v2, "rules"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 2639
    const-string v3, "clan"

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-nez v4, :cond_1

    const-string v4, "canManageClan"

    invoke-virtual {v1, v4}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_0

    :cond_0
    move v4, v6

    goto :goto_1

    :cond_1
    :goto_0
    move v4, v5

    :goto_1
    if-nez v4, :cond_2

    .line 2640
    iput v6, v0, Lru/stalker/cop/WarPage;->mercTab:I

    .line 2641
    :cond_2
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v7

    const/16 v8, 0x70

    .line 2642
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2643
    invoke-virtual {v7, v6}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    const/high16 v8, 0x40000000    # 2.0f

    .line 2644
    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-direct {v0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-virtual {v7, v6, v9, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2646
    new-instance v8, Landroid/widget/FrameLayout;

    iget-object v9, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 2647
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->heroBg()Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2648
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v9

    const/high16 v10, 0x41400000    # 12.0f

    .line 2649
    invoke-direct {v0, v10}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    const/high16 v12, 0x41200000    # 10.0f

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    invoke-direct {v0, v10}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    invoke-direct {v0, v12}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-virtual {v9, v11, v13, v10, v12}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2650
    const-string v10, "\u041e\u041d\u041b\u0410\u0419\u041d-\u0411\u041e\u0418 \u00b7 \u041d\u0410\u0401\u041c\u041d\u0418\u041a\u0418"

    const v11, -0x8890

    const/high16 v12, 0x41280000    # 10.5f

    invoke-direct {v0, v10, v12, v11, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const v11, 0x3e3851ec    # 0.18f

    .line 2651
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2652
    invoke-virtual {v10, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2653
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2654
    const-string v10, "\u0412 \u043e\u043d\u043b\u0430\u0439\u043d-\u0431\u043e\u044f\u0445 \u0441\u0440\u0430\u0436\u0430\u044e\u0442\u0441\u044f \u0436\u0438\u0432\u044b\u0435. \u041d\u0435 \u043d\u0430\u0431\u0440\u0430\u043b\u0438\u0441\u044c \u0441\u0432\u043e\u0438 \u2014 \u0442\u043e\u0442, \u043a\u0442\u043e \u0441\u043e\u0431\u0440\u0430\u043b \u0431\u043e\u0439 (\u0432 \u0431\u043e\u044e \u043a\u043b\u0430\u043d\u043e\u0432 \u2014 \u043b\u0438\u0434\u0435\u0440 \u0438\u043b\u0438 \u043e\u0444\u0438\u0446\u0435\u0440), \u0432\u044b\u0432\u043e\u0434\u0438\u0442 \u043d\u0430 \u0441\u0432\u043e\u044e \u0441\u0442\u043e\u0440\u043e\u043d\u0443 \u043d\u0430\u0451\u043c\u043d\u0438\u043a\u043e\u0432: \u043d\u0430\u043d\u044f\u0442\u044b\u0445 \u0431\u043e\u0439\u0446\u043e\u0432 \u0441 \u0443\u0440\u043e\u0432\u043d\u0435\u043c \u0438 \u0441\u043d\u0430\u0440\u044f\u0436\u0435\u043d\u0438\u0435\u043c. \u041e\u043d\u0438 \u0440\u0430\u0441\u0442\u0443\u0442 \u0441 \u043e\u043f\u044b\u0442\u043e\u043c \u0431\u043e\u0451\u0432, \u0440\u0435\u0439\u0442\u0438\u043d\u0433\u0430 \u043d\u0435 \u0434\u0430\u044e\u0442."

    const v11, -0x2f3440

    invoke-direct {v0, v10, v12, v11, v6}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v10

    const/high16 v11, 0x40c00000    # 6.0f

    .line 2656
    invoke-direct {v0, v11}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-virtual {v10, v6, v12, v6, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    const/16 v12, 0x8

    .line 2657
    invoke-virtual {v10, v12}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 2658
    sget-object v13, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v10, v13}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 2659
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2660
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    const/high16 v13, 0x41100000    # 9.0f

    .line 2661
    invoke-direct {v0, v13}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v13

    invoke-virtual {v10, v6, v13, v6, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2662
    const-string v13, "mine"

    invoke-virtual {v1, v13}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v13

    invoke-virtual {v1, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v2, :cond_3

    .line 2663
    const-string v14, "maxMine"

    invoke-virtual {v2, v14, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v12

    :cond_3
    const/16 v14, 0x10

    if-eqz v2, :cond_4

    const-string v15, "maxClan"

    invoke-virtual {v2, v15, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v14

    :cond_4
    const/4 v15, -0x2

    const/high16 v11, 0x3f800000    # 1.0f

    if-eqz v2, :cond_5

    .line 2664
    const-string v5, "deploy"

    const/4 v6, 0x5

    invoke-virtual {v2, v5, v6}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u0416"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "\u0432\u044b\u0445\u043e\u0434 \u0432 \u0431\u043e\u0439"

    const v6, -0xbb6c0

    invoke-direct {v0, v2, v5, v6}, Lru/stalker/cop/WarPage;->stat(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v2

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_5
    if-eqz v13, :cond_6

    .line 2665
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v2

    goto :goto_2

    :cond_6
    const/4 v2, 0x0

    :goto_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u043c\u043e\u0439 \u043e\u0442\u0440\u044f\u0434"

    const v12, -0x121724

    invoke-direct {v0, v5, v6, v12}, Lru/stalker/cop/WarPage;->stat(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v5

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, 0x0

    invoke-direct {v6, v12, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz v4, :cond_8

    if-eqz v3, :cond_7

    .line 2666
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v5

    goto :goto_3

    :cond_7
    const/4 v5, 0x0

    :goto_3
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v5, "\u043a\u043b\u0430\u043d\u0430"

    const v6, -0xb02974

    invoke-direct {v0, v2, v5, v6}, Lru/stalker/cop/WarPage;->stat(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v2

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v15, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_4

    :cond_8
    const/4 v6, 0x0

    .line 2667
    :goto_4
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2668
    new-instance v2, Landroid/view/View;

    iget-object v5, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2669
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x1

    invoke-direct {v5, v10, v6, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2670
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 2671
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2672
    invoke-direct {v0, v2, v1}, Lru/stalker/cop/WarPage;->fillHire(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    .line 2673
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v10, -0x1

    invoke-direct {v5, v10, v10}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2674
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v9, 0x3e947ae1    # 0.29f

    invoke-direct {v5, v6, v10, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2676
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v5

    .line 2677
    new-instance v6, Lru/stalker/cop/WarPage$Glass;

    const v8, -0x121724

    invoke-direct {v6, v0, v8}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v6, 0x41000000    # 8.0f

    .line 2678
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v12

    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v14

    invoke-direct {v0, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-virtual {v5, v8, v12, v14, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2679
    new-instance v8, Landroid/widget/ScrollView;

    iget-object v9, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v8, v9}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v12, 0x0

    .line 2680
    invoke-virtual {v8, v12}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2681
    const-string v9, "\u041c\u041e\u0419 \u041e\u0422\u0420\u042f\u0414 \u00b7 "

    if-eqz v4, :cond_b

    if-eqz v13, :cond_9

    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v4

    goto :goto_5

    :cond_9
    const/4 v4, 0x0

    :goto_5
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v3, :cond_a

    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v3

    goto :goto_6

    :cond_a
    const/4 v3, 0x0

    :goto_6
    new-instance v9, Ljava/lang/StringBuilder;

    const-string v12, "\u041e\u0422\u0420\u042f\u0414 \u041a\u041b\u0410\u041d\u0410 \u00b7 "

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    goto :goto_8

    :cond_b
    if-eqz v13, :cond_c

    .line 2682
    invoke-virtual {v13}, Lorg/json/JSONArray;->length()I

    move-result v3

    goto :goto_7

    :cond_c
    const/4 v3, 0x0

    :goto_7
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    .line 2683
    :goto_8
    iget v4, v0, Lru/stalker/cop/WarPage;->mercTab:I

    new-instance v9, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda4;

    invoke-direct {v9, v0, v8, v1, v2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda4;-><init>(Lru/stalker/cop/WarPage;Landroid/widget/ScrollView;Lorg/json/JSONObject;Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v3, v4, v9}, Lru/stalker/cop/WarPage;->tabsRow([Ljava/lang/String;ILru/stalker/cop/WarPage$Pick;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2688
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, 0x0

    invoke-direct {v2, v10, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v5, v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2689
    invoke-direct {v0, v8, v1}, Lru/stalker/cop/WarPage;->fillMercs(Landroid/widget/ScrollView;Lorg/json/JSONObject;)V

    .line 2690
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3f35c28f    # 0.71f

    invoke-direct {v1, v12, v10, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2691
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2692
    invoke-virtual {v7, v5, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2693
    iget-object v1, v0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v1, v7}, Lru/stalker/cop/WarPage$Bridge;->show(Landroid/view/View;)V

    return-void
.end method

.method private renderShop(Lorg/json/JSONObject;)V
    .locals 11

    .line 2314
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/16 v1, 0x70

    .line 2315
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/4 v1, 0x0

    .line 2316
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBaselineAligned(Z)V

    const/high16 v2, 0x40000000    # 2.0f

    .line 2317
    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-virtual {v0, v1, v3, v1, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2318
    const-string v2, "pass"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    .line 2319
    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->passPlate(Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v4

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const v6, 0x3e947ae1    # 0.29f

    const/4 v7, -0x1

    invoke-direct {v5, v1, v7, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2321
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    if-eqz v3, :cond_0

    .line 2322
    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "\u041f\u0420\u041e\u041f\u0423\u0421\u041a"

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2323
    :cond_0
    const-string v2, "card"

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "\u041a\u0410\u0420\u0422\u041e\u0427\u041a\u0418"

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2324
    const-string v2, "banner"

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "\u0417\u041d\u0410\u041c\u0401\u041d\u0410"

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2325
    const-string v2, "cry"

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "\u041a\u041b\u0418\u0427\u0418"

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2326
    const-string v2, "bounty"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-interface {v4, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const-string v2, "\u0417\u0410 \u0413\u041e\u041b\u041e\u0412\u0423"

    invoke-interface {v5, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 2327
    :cond_1
    iget-object v2, p0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    if-eqz v2, :cond_2

    invoke-interface {v4, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    :cond_2
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iput-object v2, p0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    .line 2329
    :cond_3
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 2330
    new-instance v3, Lru/stalker/cop/WarPage$Glass;

    const v6, -0x121724

    invoke-direct {v3, p0, v6}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 2331
    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    const/high16 v8, 0x40c00000    # 6.0f

    invoke-direct {p0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    invoke-direct {p0, v8}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-virtual {v2, v6, v9, v10, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2332
    new-instance v6, Landroid/widget/ScrollView;

    iget-object v8, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v8}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 2333
    invoke-virtual {v6, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 2334
    new-array v8, v1, [Ljava/lang/String;

    invoke-interface {v5, v8}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/String;

    iget-object v8, p0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    invoke-interface {v4, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v8

    new-instance v9, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda92;

    invoke-direct {v9, p0, v4, v6, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda92;-><init>(Lru/stalker/cop/WarPage;Ljava/util/List;Landroid/widget/ScrollView;Lorg/json/JSONObject;)V

    invoke-direct {p0, v5, v8, v9}, Lru/stalker/cop/WarPage;->tabsRow([Ljava/lang/String;ILru/stalker/cop/WarPage$Pick;)Landroid/widget/LinearLayout;

    move-result-object v4

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2338
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v4, v7, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2339
    invoke-direct {p0, v6, p1}, Lru/stalker/cop/WarPage;->fillShop(Landroid/widget/ScrollView;Lorg/json/JSONObject;)V

    .line 2340
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const v4, 0x3f35c28f    # 0.71f

    invoke-direct {p1, v1, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 2341
    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2342
    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2343
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->show(Landroid/view/View;)V

    return-void
.end method

.method private request(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    if-eqz p2, :cond_0

    .line 1683
    const-string v0, "battle_start"

    goto :goto_0

    :cond_0
    const-string v0, "quick"

    :goto_0
    const-string v1, "mode"

    const-string v2, "action"

    filled-new-array {v2, v0, v1, p1}, [Ljava/lang/Object;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz p2, :cond_1

    .line 1684
    :try_start_0
    const-string v1, "battle"

    invoke-virtual {v0, v1, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1685
    :catch_0
    :cond_1
    iget-object v1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda55;

    invoke-direct {v2, p0, p1, p2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda55;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "war"

    invoke-interface {v1, p1, v0, v2}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method private static reward(Lorg/json/JSONObject;)Ljava/lang/String;
    .locals 3

    if-nez p0, :cond_0

    .line 2499
    const-string p0, "\u2014"

    return-object p0

    .line 2500
    :cond_0
    const-string v0, "kind"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2501
    const-string v1, "tokens"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p0, " \u0436."

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 2502
    :cond_1
    const-string v1, "card"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p0, "\u043a\u0430\u0440\u0442\u043e\u0447\u043a\u0430"

    return-object p0

    .line 2503
    :cond_2
    const-string v1, "banner"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string p0, "\u0437\u043d\u0430\u043c\u044f"

    return-object p0

    .line 2504
    :cond_3
    const-string v1, "cry"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string p0, "\u043a\u043b\u0438\u0447"

    return-object p0

    .line 2505
    :cond_4
    const-string v1, "name"

    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private row()Landroid/widget/LinearLayout;
    .locals 2

    .line 114
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 115
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 116
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    return-object v0
.end method

.method private rowLabel(Ljava/lang/String;Ljava/lang/String;II)Landroid/view/View;
    .locals 5

    .line 526
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    .line 527
    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    const/4 v4, 0x0

    invoke-virtual {v0, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 528
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 529
    invoke-virtual {v1, p4}, Landroid/view/View;->setBackgroundColor(I)V

    .line 530
    new-instance p4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x40400000    # 3.0f

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    const/high16 v3, 0x41300000    # 11.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {p4, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, p4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p4, 0x41280000    # 10.5f

    const v1, -0x121724

    const/4 v2, 0x1

    .line 531
    invoke-direct {p0, p1, p4, v1, v2}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const p4, 0x3e0f5c29    # 0.14f

    .line 532
    invoke-virtual {p1, p4}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 533
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 p4, 0x40c00000    # 6.0f

    .line 534
    invoke-direct {p0, p4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p4

    invoke-virtual {p1, p4, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 535
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41200000    # 10.0f

    .line 536
    invoke-direct {p0, p2, p1, p3, v4}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 537
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 538
    sget-object p2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 p2, 0x41000000    # 8.0f

    .line 539
    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p2

    invoke-virtual {p1, p2, v4, v4, v4}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 540
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 p3, -0x2

    const/high16 p4, 0x3f800000    # 1.0f

    invoke-direct {p2, v4, p3, p4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private rules(Ljava/lang/String;)Ljava/lang/String;
    .locals 8

    .line 590
    const-string v0, "variants"

    const-string v1, "onlineVariants"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const-string v3, "."

    const/4 v4, 0x2

    if-ge v2, v4, :cond_3

    aget-object v4, v0, v2

    .line 591
    iget-object v5, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    if-eqz v5, :cond_0

    invoke-virtual {v5, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    goto :goto_1

    :cond_0
    const/4 v4, 0x0

    :goto_1
    move v5, v1

    :goto_2
    if-eqz v4, :cond_2

    .line 592
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v5, v6, :cond_2

    .line 593
    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "key"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v4, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "about"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 595
    :cond_3
    invoke-static {p1}, Lru/stalker/cop/WarPage;->variantName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private serverTile(Lorg/json/JSONObject;Lorg/json/JSONArray;Z)Landroid/view/View;
    .locals 10

    .line 600
    const-string v0, "key"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 601
    const-string v0, "goal"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 602
    const-string v0, "timeLimitMin"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " \u043c\u0438\u043d"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    move-object v3, p1

    const/4 p1, 0x0

    move v0, p1

    move v1, v0

    move v5, v1

    :goto_1
    if-eqz p2, :cond_3

    .line 604
    invoke-virtual {p2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-ge v0, v6, :cond_3

    .line 605
    invoke-virtual {p2, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    .line 606
    const-string v7, "status"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "live"

    invoke-virtual {v8, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v1, v1, 0x1

    .line 608
    const-string v7, "humans"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 609
    invoke-virtual {v6, p1}, Lorg/json/JSONArray;->optInt(I)I

    move-result v7

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Lorg/json/JSONArray;->optInt(I)I

    move-result v6

    add-int/2addr v7, v6

    add-int/2addr v5, v7

    :cond_2
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    if-nez p3, :cond_4

    .line 611
    const-string p1, "\u25cb \u0441\u0435\u0440\u0432\u0435\u0440 \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d"

    :goto_3
    move-object v5, p1

    goto :goto_4

    :cond_4
    if-lez v1, :cond_5

    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "\u25cf \u0438\u0434\u0451\u0442 "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u00b7 \u0432 \u0431\u043e\u044e "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_5
    const-string p1, "\u25cb \u0442\u0438\u0445\u043e \u2014 \u043d\u0430\u0447\u043d\u0438\u0442\u0435 \u043f\u0435\u0440\u0432\u044b\u043c"

    goto :goto_3

    :goto_4
    if-lez v1, :cond_6

    const p1, -0xb02974

    goto :goto_5

    :cond_6
    const p1, -0x716b65

    :goto_5
    move v6, p1

    .line 612
    iget-boolean p1, p0, Lru/stalker/cop/WarPage;->playable:Z

    if-eqz p1, :cond_7

    const-string p1, "\u0412 \u0411\u041e\u0419"

    goto :goto_6

    :cond_7
    const-string p1, "\u0412 \u00ab\u0417\u041e\u0412\u00bb"

    :goto_6
    move-object v7, p1

    new-instance v9, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda95;

    invoke-direct {v9, p0, v2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda95;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    const/4 v8, 0x1

    move-object v1, p0

    invoke-direct/range {v1 .. v9}, Lru/stalker/cop/WarPage;->tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private shopEntry(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 7

    .line 2227
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object p1

    .line 2228
    new-instance v0, Lru/stalker/cop/WarPage$Glass;

    const v1, -0xbb6c0

    invoke-direct {v0, p0, v1}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v0, 0x41400000    # 12.0f

    .line 2229
    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-virtual {p1, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2230
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    .line 2231
    const-string v3, "\u041a\u0430\u0440\u0442\u043e\u0447\u043a\u0438 \u0431\u043e\u0439\u0446\u0430, \u0437\u043d\u0430\u043c\u0451\u043d\u0430 \u043a\u043b\u0430\u043d\u0430, \u043f\u043e\u0431\u0435\u0434\u043d\u044b\u0435 \u043a\u043b\u0438\u0447\u0438"

    const/high16 v4, 0x41600000    # 14.0f

    const v5, -0x121724

    const/4 v6, 0x1

    invoke-direct {p0, v3, v4, v5, v6}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2232
    const-string v3, "\u0411\u043e\u0435\u0432\u043e\u0439 \u043f\u0440\u043e\u043f\u0443\u0441\u043a \u0441\u0435\u0437\u043e\u043d\u0430: \u043d\u0430\u0433\u0440\u0430\u0434\u044b \u043d\u0430 \u043a\u0430\u0436\u0434\u043e\u043c \u0443\u0440\u043e\u0432\u043d\u0435 \u0438 \u0436\u0435\u0442\u043e\u043d\u044b \u043d\u0430\u0437\u0430\u0434"

    const v4, -0x716b65

    const/4 v5, 0x0

    invoke-direct {p0, v3, v0, v4, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2233
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2234
    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda80;

    invoke-direct {v0, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda80;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v2, "\u041e\u0422\u041a\u0420\u042b\u0422\u042c"

    invoke-direct {p0, v2, v1, v6, v0}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p1
.end method

.method private showDialog(Landroid/app/Dialog;Landroid/view/View;Z)V
    .locals 2

    .line 1170
    invoke-virtual {p1, p2}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1171
    invoke-virtual {p1}, Landroid/app/Dialog;->show()V

    .line 1172
    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1174
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    const/4 v0, 0x0

    invoke-direct {p2, v0}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1175
    iget-object p2, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    .line 1176
    iget v0, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const v1, 0x3f6147ae    # 0.88f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    const/high16 v1, 0x44340000    # 720.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    if-eqz p3, :cond_0

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p2, p2

    const p3, 0x3f666666    # 0.9f

    mul-float/2addr p2, p3

    float-to-int p2, p2

    goto :goto_0

    :cond_0
    const/4 p2, -0x2

    :goto_0
    invoke-virtual {p1, v0, p2}, Landroid/view/Window;->setLayout(II)V

    :cond_1
    return-void
.end method

.method private sidePanel(Lorg/json/JSONObject;)Landroid/view/View;
    .locals 16

    move-object/from16 v1, p0

    .line 820
    invoke-direct {v1}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v7

    .line 821
    new-instance v0, Lru/stalker/cop/WarPage$Glass;

    const v8, -0x121724

    invoke-direct {v0, v1, v8}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v7, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v9, 0x40e00000    # 7.0f

    .line 822
    invoke-direct {v1, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    const/high16 v2, 0x40c00000    # 6.0f

    invoke-direct {v1, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {v1, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {v1, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-virtual {v7, v0, v3, v4, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 823
    invoke-direct {v1}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    .line 824
    invoke-direct {v1}, Lru/stalker/cop/WarPage;->incoming()I

    move-result v4

    .line 825
    iget v0, v1, Lru/stalker/cop/WarPage;->sideTab:I

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-gez v0, :cond_1

    if-lez v4, :cond_0

    move v0, v12

    goto :goto_0

    :cond_0
    move v0, v11

    :goto_0
    iput v0, v1, Lru/stalker/cop/WarPage;->sideTab:I

    :cond_1
    if-lez v4, :cond_2

    .line 826
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "\u0412\u042b\u0417\u041e\u0412\u042b "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    :cond_2
    const-string v0, "\u0412\u042b\u0417\u041e\u0412\u042b"

    :goto_1
    const-string v2, "\u0422\u041e\u041f"

    const-string v3, "\u0411\u041e\u0418"

    const-string v5, "\u041a\u041b\u0410\u041d"

    filled-new-array {v5, v0, v2, v3}, [Ljava/lang/String;

    move-result-object v13

    const/4 v14, 0x4

    .line 827
    new-array v3, v14, [Landroid/widget/TextView;

    .line 828
    new-instance v5, Landroid/widget/ScrollView;

    iget-object v0, v1, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v5, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 829
    invoke-virtual {v5, v11}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    move v2, v11

    :goto_2
    if-ge v2, v14, :cond_7

    .line 832
    aget-object v0, v13, v2

    iget v6, v1, Lru/stalker/cop/WarPage;->sideTab:I

    if-ne v2, v6, :cond_3

    move v6, v8

    goto :goto_3

    :cond_3
    if-ne v2, v12, :cond_4

    if-lez v4, :cond_4

    const v6, -0xaeb9

    goto :goto_3

    :cond_4
    const v6, -0x716b65

    :goto_3
    const/high16 v8, 0x41300000    # 11.0f

    invoke-direct {v1, v0, v8, v6, v12}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    const/16 v0, 0x11

    .line 833
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setGravity(I)V

    const v0, 0x3d4ccccd    # 0.05f

    .line 834
    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 835
    invoke-virtual {v8, v12}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v0, 0x40000000    # 2.0f

    .line 836
    invoke-direct {v1, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-direct {v1, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v14

    invoke-direct {v1, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    invoke-direct {v1, v9}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v15

    invoke-virtual {v8, v6, v14, v0, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 837
    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda66;

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda66;-><init>(Lru/stalker/cop/WarPage;I[Landroid/widget/TextView;ILandroid/widget/ScrollView;Lorg/json/JSONObject;)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 845
    iget v0, v1, Lru/stalker/cop/WarPage;->sideTab:I

    if-ne v2, v0, :cond_5

    new-instance v0, Lru/stalker/cop/WarPage$Glass;

    const v6, -0xbb6c0

    invoke-direct {v0, v1, v6}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v8, v0}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 846
    :cond_5
    aput-object v8, v3, v2

    .line 847
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    if-ne v2, v12, :cond_6

    const v15, 0x3faccccd    # 1.35f

    goto :goto_4

    :cond_6
    const/high16 v15, 0x3f800000    # 1.0f

    :goto_4
    const/4 v6, -0x2

    invoke-direct {v0, v11, v6, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v8, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    const v8, -0x121724

    const/4 v14, 0x4

    goto :goto_2

    .line 849
    :cond_7
    invoke-virtual {v7, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 850
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v2, v11, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v5, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move-object/from16 v6, p1

    .line 851
    invoke-direct {v1, v5, v6}, Lru/stalker/cop/WarPage;->fillSide(Landroid/widget/ScrollView;Lorg/json/JSONObject;)V

    return-object v7
.end method

.method private static split(Lorg/json/JSONArray;)Ljava/lang/String;
    .locals 4

    .line 2103
    const-string v0, ""

    if-nez p0, :cond_0

    return-object v0

    .line 2104
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 2105
    :goto_0
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    if-lez v2, :cond_1

    const-string v3, "/"

    goto :goto_1

    :cond_1
    move-object v3, v0

    :goto_1
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->optInt(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v3, 0x25

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 2106
    :cond_2
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private stat(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;
    .locals 3

    .line 643
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    const/4 v1, 0x1

    .line 644
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41800000    # 16.0f

    .line 645
    invoke-direct {p0, p1, v2, p3, v1}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 p3, 0x11

    .line 646
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 647
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41180000    # 9.5f

    const v1, -0x716b65

    const/4 v2, 0x0

    .line 648
    invoke-direct {p0, p2, p1, v1, v2}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    .line 649
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setGravity(I)V

    const/high16 p2, 0x40000000    # 2.0f

    .line 650
    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p2

    invoke-virtual {p1, v2, p2, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 651
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method private tabsRow([Ljava/lang/String;ILru/stalker/cop/WarPage$Pick;)Landroid/widget/LinearLayout;
    .locals 9

    .line 2253
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2254
    array-length v1, p1

    new-array v1, v1, [Landroid/widget/TextView;

    const/4 v2, 0x0

    move v3, v2

    .line 2255
    :goto_0
    array-length v4, p1

    if-ge v3, v4, :cond_2

    .line 2257
    aget-object v4, p1, v3

    if-ne v3, p2, :cond_0

    const v5, -0x121724

    goto :goto_1

    :cond_0
    const v5, -0x716b65

    :goto_1
    const/high16 v6, 0x41400000    # 12.0f

    const/4 v7, 0x1

    invoke-direct {p0, v4, v6, v5, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/16 v5, 0x11

    .line 2258
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setGravity(I)V

    const v5, 0x3dcccccd    # 0.1f

    .line 2259
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 2260
    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 2261
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 v5, 0x40800000    # 4.0f

    .line 2262
    invoke-direct {p0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    const/high16 v7, 0x40e00000    # 7.0f

    invoke-direct {p0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-direct {p0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-direct {p0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-virtual {v4, v6, v8, v5, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    if-ne v3, p2, :cond_1

    .line 2263
    new-instance v5, Lru/stalker/cop/WarPage$Glass;

    const v6, -0xbb6c0

    invoke-direct {v5, p0, v6}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 2264
    :cond_1
    new-instance v5, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda67;

    invoke-direct {v5, p0, v1, v3, p3}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda67;-><init>(Lru/stalker/cop/WarPage;[Landroid/widget/TextView;ILru/stalker/cop/WarPage$Pick;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2271
    aput-object v4, v1, v3

    .line 2272
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v5, v2, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private text(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 2

    .line 98
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 99
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x2

    .line 100
    invoke-virtual {v0, p1, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 101
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 102
    sget-object p1, Lru/stalker/cop/SocialArt;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p1, Lru/stalker/cop/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p1, 0x0

    .line 103
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method private tile(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;ZLandroid/view/View$OnClickListener;)Landroid/view/View;
    .locals 9

    .line 546
    invoke-static {p1}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v0

    .line 547
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v1

    .line 548
    invoke-direct {p0, p1, v0}, Lru/stalker/cop/WarPage;->modeArt(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 549
    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    const/high16 v4, 0x40e00000    # 7.0f

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {v1, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 550
    invoke-static {p1}, Lru/stalker/cop/WarPage;->variantName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41600000    # 14.0f

    const v4, -0x121724

    const/4 v5, 0x1

    invoke-direct {p0, v2, v3, v4, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const v3, 0x3cf5c28f    # 0.03f

    .line 551
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 553
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 554
    new-instance v3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda18;

    invoke-direct {v3, v2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda18;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 561
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 562
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41980000    # 19.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    const/4 v7, 0x0

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v4, v7, v6, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x41180000    # 9.5f

    if-eqz p2, :cond_0

    const v4, -0x716b65

    .line 564
    invoke-direct {p0, p2, v2, v4, v7}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 565
    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v4, 0x40800000    # 4.0f

    .line 566
    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-virtual {p2, v4, v7, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 567
    invoke-virtual {v3, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 569
    :cond_0
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 570
    invoke-direct {p0, p3, v2, v0, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    const/4 p3, 0x2

    .line 571
    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 572
    sget-object p3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 p3, 0x40000000    # 2.0f

    .line 573
    invoke-direct {p0, p3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p3

    invoke-virtual {p2, v7, p3, v7, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 574
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 575
    new-instance p2, Landroid/view/View;

    iget-object p3, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 576
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, v5, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 577
    invoke-direct {p0, p4, v2, p5, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 578
    invoke-virtual {p2, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 579
    sget-object p3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    const/high16 p3, 0x40a00000    # 5.0f

    .line 580
    invoke-direct {p0, p3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p3

    invoke-virtual {p2, v7, v7, v7, p3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 581
    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move/from16 p3, p7

    move-object/from16 p4, p8

    .line 582
    invoke-direct {p0, p6, v0, p3, p4}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p2

    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object p2

    invoke-direct {p0, v7}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p3

    invoke-virtual {v1, p2, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 584
    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda19;

    invoke-direct {p2, p0, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda19;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v1
.end method

.method private topRow(Ljava/lang/String;Lorg/json/JSONObject;)Landroid/view/View;
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    .line 2176
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2177
    new-instance v4, Lru/stalker/cop/WarPage$Glass;

    const/4 v5, 0x0

    invoke-direct {v4, v0, v5}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v4, 0x41200000    # 10.0f

    .line 2178
    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    const/high16 v7, 0x41000000    # 8.0f

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v8

    invoke-direct {v0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {v0, v7}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v7

    invoke-virtual {v3, v6, v8, v4, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 2179
    const-string v4, "place"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    .line 2180
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    const v7, -0x716b65

    const/4 v9, 0x1

    if-ne v4, v9, :cond_0

    const v4, -0x9da6

    goto :goto_0

    :cond_0
    const/4 v10, 0x3

    if-gt v4, v10, :cond_1

    const v4, -0x121724

    goto :goto_0

    :cond_1
    move v4, v7

    :goto_0
    const/high16 v10, 0x41800000    # 16.0f

    invoke-direct {v0, v6, v10, v4, v9}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/high16 v6, 0x41d00000    # 26.0f

    .line 2181
    invoke-direct {v0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setMinWidth(I)V

    .line 2182
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2185
    const-string v4, "profile"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    .line 2186
    const-string v6, "clans"

    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    const-string v12, "] "

    const-string v13, "["

    const-string v14, "name"

    const-string v15, "tag"

    const-string v8, "clan"

    const-string v16, ""

    if-eqz v11, :cond_4

    .line 2187
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    if-eqz v8, :cond_2

    .line 2188
    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v16

    :cond_2
    if-eqz v8, :cond_3

    .line 2189
    const-string v11, "color"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-static {v8}, Lru/stalker/cop/SocialArt;->clanColor(I)I

    move-result v8

    goto :goto_1

    :cond_3
    const v8, -0x121724

    .line 2190
    :goto_1
    const-string v11, "wins"

    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    const-string v12, "losses"

    invoke-virtual {v2, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v12

    const-string v13, "streak"

    invoke-virtual {v2, v13}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, "\u2013"

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v11, " \u00b7 \u0441\u0435\u0440\u0438\u044f "

    invoke-virtual {v14, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    move-object/from16 v10, v16

    goto :goto_5

    :cond_4
    if-eqz v4, :cond_5

    .line 2192
    const-string v11, "nick"

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    goto :goto_2

    :cond_5
    move-object/from16 v11, v16

    :goto_2
    const/16 v17, 0x0

    if-eqz v4, :cond_6

    .line 2193
    invoke-virtual {v4, v8}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v8

    goto :goto_3

    :cond_6
    move-object/from16 v8, v17

    :goto_3
    if-eqz v4, :cond_7

    .line 2194
    const-string v10, "league"

    invoke-virtual {v4, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v17

    :cond_7
    move-object/from16 v10, v17

    if-eqz v8, :cond_8

    .line 2195
    invoke-virtual {v8, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    goto :goto_4

    :cond_8
    move-object/from16 v8, v16

    :goto_4
    if-eqz v10, :cond_9

    invoke-virtual {v10, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    :cond_9
    move-object/from16 v10, v16

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    move-object v10, v11

    move-object v11, v8

    const v8, -0x121724

    .line 2197
    :goto_5
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v12

    const/high16 v13, 0x41600000    # 14.0f

    .line 2198
    invoke-direct {v0, v10, v13, v8, v9}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v8

    invoke-virtual {v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v11, :cond_a

    .line 2199
    invoke-virtual {v11}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_a

    const/high16 v8, 0x41300000    # 11.0f

    invoke-direct {v0, v11, v8, v7, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2200
    :cond_a
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v7, v5, v8, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v12, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2201
    invoke-virtual {v6, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    const-string v1, "rating"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_6

    :cond_b
    const-string v1, "v"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_6
    const v2, -0xbb6c0

    const/high16 v5, 0x41800000    # 16.0f

    .line 2202
    invoke-direct {v0, v1, v5, v2, v9}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v4, :cond_c

    .line 2203
    const-string v1, "id"

    invoke-virtual {v4, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, v0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v2}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    .line 2204
    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda85;

    invoke-direct {v1, v0, v4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda85;-><init>(Lru/stalker/cop/WarPage;Lorg/json/JSONObject;)V

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    :cond_c
    return-object v3
.end method

.method private tops()Landroid/view/View;
    .locals 12

    .line 2124
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 2125
    new-instance v1, Landroid/widget/HorizontalScrollView;

    iget-object v2, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x0

    .line 2126
    invoke-virtual {v1, v2}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 2127
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v3

    .line 2128
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v9

    .line 2129
    sget-object v4, Lru/stalker/cop/WarPage;->BOARDS:[[Ljava/lang/String;

    array-length v4, v4

    new-array v6, v4, [Landroid/widget/TextView;

    move v8, v2

    .line 2130
    :goto_0
    sget-object v4, Lru/stalker/cop/WarPage;->BOARDS:[[Ljava/lang/String;

    array-length v5, v4

    if-ge v8, v5, :cond_0

    .line 2132
    aget-object v4, v4, v8

    const/4 v5, 0x1

    aget-object v4, v4, v5

    const/high16 v7, 0x41500000    # 13.0f

    const v10, -0x716b65

    invoke-direct {p0, v4, v7, v10, v5}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    const/high16 v4, 0x41400000    # 12.0f

    .line 2133
    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/high16 v10, 0x41000000    # 8.0f

    invoke-direct {p0, v10}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v11

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {p0, v10}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v10

    invoke-virtual {v7, v5, v11, v4, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2134
    new-instance v4, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda0;

    move-object v5, p0

    invoke-direct/range {v4 .. v9}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/WarPage;[Landroid/widget/TextView;Landroid/widget/TextView;ILandroid/widget/LinearLayout;)V

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2139
    aput-object v7, v6, v8

    .line 2140
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_0
    move-object v5, p0

    .line 2142
    invoke-virtual {v1, v3}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 2143
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v1, 0x4

    .line 2144
    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2145
    aget-object v1, v6, v2

    const v3, -0x121724

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2146
    aget-object v1, v4, v2

    aget-object v1, v1, v2

    invoke-direct {p0, v1, v9}, Lru/stalker/cop/WarPage;->loadBoard(Ljava/lang/String;Landroid/widget/LinearLayout;)V

    return-object v0
.end method

.method static variantName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 411
    const-string p0, ""

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "lihoradka"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_1
    const-string v0, "vybros"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_2
    const-string v0, "trofei"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_3
    const-string v0, "shturm"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_4
    const-string v0, "serdce"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_5
    const-string v0, "koltso"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 418
    const-string p0, "\u041f\u0435\u0440\u0435\u0434\u0435\u043b"

    return-object p0

    .line 416
    :pswitch_0
    const-string p0, "\u041b\u0438\u0445\u043e\u0440\u0430\u0434\u043a\u0430"

    return-object p0

    .line 417
    :pswitch_1
    const-string p0, "\u041f\u043e\u0441\u043b\u0435\u0434\u043d\u0438\u0439 \u0432\u044b\u0431\u0440\u043e\u0441"

    return-object p0

    .line 414
    :pswitch_2
    const-string p0, "\u0422\u0440\u043e\u0444\u0435\u0438"

    return-object p0

    .line 415
    :pswitch_3
    const-string p0, "\u0428\u0442\u0443\u0440\u043c"

    return-object p0

    .line 413
    :pswitch_4
    const-string p0, "\u0421\u0435\u0440\u0434\u0446\u0435 \u0417\u043e\u043d\u044b"

    return-object p0

    .line 412
    :pswitch_5
    const-string p0, "\u041a\u043e\u043b\u044c\u0446\u043e"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x431a6ab8 -> :sswitch_5
        -0x35fe149a -> :sswitch_4
        -0x35d2a3af -> :sswitch_3
        -0x33935fc7 -> :sswitch_2
        -0x2fccc489 -> :sswitch_1
        0x69a04f67 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method challenge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 11

    .line 1320
    iget-object v0, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    if-nez v0, :cond_1

    .line 1321
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v0}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v0

    .line 1322
    iget-object v6, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    if-eqz v0, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "?me="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    const-string v0, ""

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "clan-battles"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda15;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move v5, p4

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda15;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    invoke-interface {v6, v7, v0}, Lru/stalker/cop/WarPage$Bridge;->get(Ljava/lang/String;Lru/stalker/cop/WarPage$Callback;)V

    return-void

    .line 1329
    :cond_1
    const-string v2, "arenas"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    if-eqz p3, :cond_2

    move-object v0, p3

    goto :goto_1

    .line 1330
    :cond_2
    iget-boolean v0, p0, Lru/stalker/cop/WarPage;->playable:Z

    if-eqz v0, :cond_3

    const-string v0, "koltso"

    goto :goto_1

    :cond_3
    const-string v0, "peredel"

    :goto_1
    const/4 v2, 0x0

    const-string v3, "0"

    filled-new-array {v0, v2, v3, v3}, [Ljava/lang/String;

    move-result-object v3

    .line 1331
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->dialog()Landroid/app/Dialog;

    move-result-object v7

    .line 1332
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/high16 v0, 0x41600000    # 14.0f

    .line 1333
    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v4

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {p0, v5}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v5

    const/4 v10, 0x0

    invoke-virtual {v2, v4, v10, v0, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    const/4 v0, 0x1

    .line 1334
    new-array v5, v0, [Ljava/lang/Runnable;

    .line 1335
    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda16;

    move-object v1, p0

    move-object v8, p1

    move-object v4, p2

    move v9, p4

    invoke-direct/range {v0 .. v9}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cop/WarPage;Landroid/widget/LinearLayout;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Runnable;Lorg/json/JSONObject;Landroid/app/Dialog;Ljava/lang/String;Z)V

    aput-object v0, v5, v10

    .line 1427
    aget-object v0, v5, v10

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 1428
    invoke-direct {p0, v7, v2, v10}, Lru/stalker/cop/WarPage;->showDialog(Landroid/app/Dialog;Landroid/view/View;Z)V

    return-void
.end method

.method synthetic lambda$begin$62$ru-stalker-cop-WarPage(Ljava/lang/String;Ljava/lang/String;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 1

    .line 0
    if-nez p3, :cond_0

    .line 1835
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 1836
    :cond_0
    invoke-virtual {p3}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-static {p3}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    :cond_1
    const/4 p3, 0x0

    .line 1837
    iput p3, p0, Lru/stalker/cop/WarPage;->waitTries:I

    .line 1838
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->request(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$bounty$78$ru-stalker-cop-WarPage(Lorg/json/JSONObject;[IILru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-nez p4, :cond_0

    .line 2218
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 2219
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-virtual {p4}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p4, "nick"

    invoke-virtual {p1, p4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    aget p2, p2, p3

    new-instance p3, Ljava/lang/StringBuilder;

    const-string p4, "\u041d\u0430\u0433\u0440\u0430\u0434\u0430 \u043e\u0431\u044a\u044f\u0432\u043b\u0435\u043d\u0430: \u043a\u0442\u043e \u0443\u0431\u044c\u0451\u0442 "

    invoke-direct {p3, p4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0432 \u043e\u043d\u043b\u0430\u0439\u043d-\u0431\u043e\u044e, \u043f\u043e\u043b\u0443\u0447\u0438\u0442 "

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-static {p4}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-interface {v0, p1}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$bounty$79$ru-stalker-cop-WarPage(Lorg/json/JSONObject;[ILandroid/content/DialogInterface;I)V
    .locals 6

    .line 2216
    const-string p3, "id"

    invoke-virtual {p1, p3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    aget p3, p2, p4

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v0, "action"

    const-string v1, "bounty"

    const-string v2, "target"

    const-string v4, "amount"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p3

    invoke-static {p3}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p3

    .line 2217
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda5;

    invoke-direct {v1, p0, p1, p2, p4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda5;-><init>(Lru/stalker/cop/WarPage;Lorg/json/JSONObject;[II)V

    const-string p1, "war"

    invoke-interface {v0, p1, p3, v1}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method synthetic lambda$buy$87$ru-stalker-cop-WarPage(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-nez p1, :cond_0

    .line 2564
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 2565
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u041a\u0443\u043f\u043b\u0435\u043d\u043e"

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-interface {v0, v1}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    .line 2566
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lru/stalker/cop/WarPage;->shop()V

    :cond_2
    return-void
.end method

.method synthetic lambda$buy$88$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 2562
    const-string p2, "buy"

    const-string p3, "item"

    const-string v0, "action"

    filled-new-array {v0, p2, p3, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 2563
    iget-object p2, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance p3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda82;

    invoke-direct {p3, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda82;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v0, "war"

    invoke-interface {p2, v0, p1, p3}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method synthetic lambda$callsTab$18$ru-stalker-cop-WarPage(Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p1, 0x0

    .line 894
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->callClan(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$cbAction$32$ru-stalker-cop-WarPage(Ljava/lang/String;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 1

    .line 0
    if-eqz p2, :cond_4

    .line 1128
    invoke-virtual {p2}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    if-eqz p1, :cond_1

    .line 1129
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v0, p1}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    .line 1130
    :cond_1
    iget-object p1, p2, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "home"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_3

    .line 1131
    iput-object p1, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    iget-object p1, p0, Lru/stalker/cop/WarPage;->home:Lorg/json/JSONObject;

    if-eqz p1, :cond_2

    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->render(Lorg/json/JSONObject;)V

    :cond_2
    return-void

    :cond_3
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->reloadBattles()V

    return-void

    .line 1128
    :cond_4
    :goto_0
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    if-nez p2, :cond_5

    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_1

    :cond_5
    invoke-static {p2}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$cbCard$20$ru-stalker-cop-WarPage(Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 2

    .line 1059
    const-string p3, "accept"

    const-string v0, "battle"

    const-string v1, "action"

    filled-new-array {v1, p3, v0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    .line 1060
    const-string p3, "stake"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    if-lez p2, :cond_0

    const-string p2, "\u0411\u0438\u0442\u0432\u0430 \u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u0430, \u0441\u0442\u0430\u0432\u043a\u0430 \u0438\u0437 \u043a\u0430\u0437\u043d\u044b \u0443\u0434\u0435\u0440\u0436\u0430\u043d\u0430"

    goto :goto_0

    :cond_0
    const-string p2, "\u0411\u0438\u0442\u0432\u0430 \u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u0430"

    .line 1059
    :goto_0
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->cbAction(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$cbCard$21$ru-stalker-cop-WarPage(Ljava/lang/String;J)V
    .locals 3

    .line 1062
    const-string v0, "propose"

    const-string v1, "battle"

    const-string v2, "action"

    filled-new-array {v2, v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_0

    .line 1063
    :try_start_0
    const-string v0, "at"

    invoke-virtual {p1, v0, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1064
    :catch_0
    :cond_0
    const-string p2, "\u0412\u0440\u0435\u043c\u044f \u043f\u0440\u0435\u0434\u043b\u043e\u0436\u0435\u043d\u043e \u2014 \u0436\u0434\u0451\u043c \u043e\u0442\u0432\u0435\u0442\u0430 \u0441\u043e\u043f\u0435\u0440\u043d\u0438\u043a\u0430"

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->cbAction(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$cbCard$22$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1061
    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda7;

    invoke-direct {p2, p0, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda7;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->pickTime(Ljava/util/function/LongConsumer;)V

    return-void
.end method

.method synthetic lambda$cbCard$23$ru-stalker-cop-WarPage(Ljava/lang/String;)V
    .locals 3

    .line 1067
    const-string v0, "decline"

    const-string v1, "battle"

    const-string v2, "action"

    filled-new-array {v2, v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lru/stalker/cop/WarPage;->cbAction(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$cbCard$24$ru-stalker-cop-WarPage(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1066
    new-instance p3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda54;

    invoke-direct {p3, p0, p2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda54;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    const-string p2, "\u041e\u0442\u043a\u0430\u0437\u0430\u0442\u044c\u0441\u044f \u043e\u0442 \u0431\u0438\u0442\u0432\u044b?"

    invoke-direct {p0, p2, p1, p3}, Lru/stalker/cop/WarPage;->forfeitAsk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$cbCard$25$ru-stalker-cop-WarPage(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 1070
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->cbGo(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$cbCard$26$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 1

    .line 1075
    const-string p2, "cancel"

    const-string p3, "battle"

    const-string v0, "action"

    filled-new-array {v0, p2, p3, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->cbAction(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$cbCard$27$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 1074
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v0, "\u0417\u0430\u0431\u0440\u0430\u0442\u044c \u0432\u044b\u0437\u043e\u0432? \u0421\u043e\u043f\u0435\u0440\u043d\u0438\u043a \u0435\u0449\u0451 \u043d\u0435 \u043e\u0442\u0432\u0435\u0442\u0438\u043b \u2014 \u0431\u0435\u0437 \u0448\u0442\u0440\u0430\u0444\u0430."

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda91;

    invoke-direct {v0, p0, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda91;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    .line 1075
    const-string p1, "\u0417\u0430\u0431\u0440\u0430\u0442\u044c"

    invoke-virtual {p2, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041d\u0435\u0442"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$cbCard$28$ru-stalker-cop-WarPage(Ljava/lang/String;)V
    .locals 3

    .line 1078
    const-string v0, "cancel"

    const-string v1, "battle"

    const-string v2, "action"

    filled-new-array {v2, v0, v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lru/stalker/cop/WarPage;->cbAction(Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$cbCard$29$ru-stalker-cop-WarPage(Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1077
    new-instance p3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda14;

    invoke-direct {p3, p0, p2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;)V

    const-string p2, "\u041e\u0442\u043c\u0435\u043d\u0438\u0442\u044c \u0431\u0438\u0442\u0432\u0443?"

    invoke-direct {p0, p2, p1, p3}, Lru/stalker/cop/WarPage;->forfeitAsk(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$cbGo$33$ru-stalker-cop-WarPage(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 1

    .line 0
    if-eqz p1, :cond_2

    .line 1147
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1148
    :cond_0
    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "room"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1149
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v0, p1}, Lru/stalker/cop/WarPage$Bridge;->startRoom(Lorg/json/JSONObject;)V

    :cond_1
    return-void

    .line 1147
    :cond_2
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    if-nez p1, :cond_3

    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_1

    :cond_3
    invoke-static {p1}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    invoke-interface {v0, p1}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$cbTopRow$52$ru-stalker-cop-WarPage(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 1

    .line 1449
    iget-object p2, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v0, "id"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Lru/stalker/cop/WarPage$Bridge;->openClan(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$challenge$42$ru-stalker-cop-WarPage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLru/stalker/cop/ShopApi$Reply;)V
    .locals 1

    .line 0
    if-eqz p5, :cond_1

    .line 1323
    invoke-virtual {p5}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 1324
    :cond_0
    iget-object p5, p5, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iput-object p5, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    .line 1325
    invoke-virtual {p0, p1, p2, p3, p4}, Lru/stalker/cop/WarPage;->challenge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void

    .line 1323
    :cond_1
    :goto_0
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    if-nez p5, :cond_2

    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_1

    :cond_2
    invoke-static {p5}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$challenge$49$ru-stalker-cop-WarPage(Landroid/widget/TextView;Landroid/app/Dialog;ZLru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    .line 0
    const/4 v0, 0x1

    if-eqz p4, :cond_4

    .line 1408
    invoke-virtual {p4}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 1415
    :cond_0
    invoke-virtual {p2}, Landroid/app/Dialog;->dismiss()V

    .line 1416
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string p2, "\u0412\u044b\u0437\u043e\u0432 \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u0435\u043d \u2014 \u0436\u0434\u0451\u043c \u043e\u0442\u0432\u0435\u0442\u0430 \u043a\u043b\u0430\u043d\u0430"

    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    .line 1417
    iget-object p1, p4, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p2, "home"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 1418
    iput-object p1, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    :cond_1
    if-eqz p3, :cond_3

    .line 1419
    iget-object p2, p0, Lru/stalker/cop/WarPage;->home:Lorg/json/JSONObject;

    if-eqz p2, :cond_3

    .line 1420
    iput v0, p0, Lru/stalker/cop/WarPage;->sideTab:I

    if-eqz p1, :cond_2

    .line 1421
    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->render(Lorg/json/JSONObject;)V

    return-void

    :cond_2
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->reloadBattles()V

    :cond_3
    return-void

    .line 1409
    :cond_4
    :goto_0
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 1410
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1411
    const-string p2, "\u0412\u042b\u0417\u0412\u0410\u0422\u042c"

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1412
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    if-nez p4, :cond_5

    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_1

    :cond_5
    invoke-static {p4}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    :goto_1
    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$challenge$50$ru-stalker-cop-WarPage([Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Landroid/app/Dialog;ZLandroid/view/View;)V
    .locals 18

    .line 0
    move-object/from16 v0, p0

    const/4 v1, 0x1

    .line 1384
    aget-object v2, p1, v1

    if-nez v2, :cond_0

    iget-object v1, v0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v2, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043a\u0430\u0440\u0442\u0443"

    invoke-interface {v1, v2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 1386
    :cond_0
    const-string v2, "Europe/Moscow"

    invoke-static {v2}, Ljava/util/TimeZone;->getTimeZone(Ljava/lang/String;)Ljava/util/TimeZone;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Calendar;->getInstance(Ljava/util/TimeZone;)Ljava/util/Calendar;

    move-result-object v2

    .line 1387
    const-string v3, "60"

    const/4 v4, 0x2

    aget-object v5, p1, v4

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    if-eqz v3, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const-wide/32 v8, 0x36ee80

    add-long/2addr v2, v8

    goto :goto_0

    .line 1388
    :cond_1
    aget-object v3, p1, v4

    const-string v8, "20"

    invoke-virtual {v3, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 1389
    aget-object v3, p1, v4

    const-string v4, "t"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    const/4 v3, 0x5

    invoke-virtual {v2, v3, v1}, Ljava/util/Calendar;->add(II)V

    :cond_2
    const/16 v3, 0xb

    const/16 v4, 0x14

    .line 1390
    invoke-virtual {v2, v3, v4}, Ljava/util/Calendar;->set(II)V

    const/16 v3, 0xc

    .line 1391
    invoke-virtual {v2, v3, v7}, Ljava/util/Calendar;->set(II)V

    const/16 v3, 0xd

    .line 1392
    invoke-virtual {v2, v3, v7}, Ljava/util/Calendar;->set(II)V

    .line 1393
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-wide/32 v8, 0xea60

    add-long/2addr v3, v8

    invoke-virtual {v2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v8

    invoke-static {v3, v4, v8, v9}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    goto :goto_0

    :cond_3
    move-wide v2, v5

    .line 1395
    :goto_0
    aget-object v15, p1, v1

    const-string v16, "variant"

    const-string v8, "action"

    const-string v9, "challenge"

    const-string v10, "clan"

    const-string v12, "game"

    const-string v13, "cop"

    const-string v14, "map"

    move-object/from16 v11, p2

    move-object/from16 v17, p4

    filled-new-array/range {v8 .. v17}, [Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v1

    cmp-long v4, v2, v5

    if-lez v4, :cond_4

    .line 1397
    :try_start_0
    const-string v4, "at"

    invoke-virtual {v1, v4, v2, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    :cond_4
    const/4 v2, 0x3

    .line 1398
    aget-object v2, p1, v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_5

    .line 1399
    const-string v3, "stake"

    invoke-virtual {v1, v3, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1402
    :catch_0
    :cond_5
    move-object/from16 v2, p7

    check-cast v2, Landroid/widget/TextView;

    .line 1403
    invoke-virtual {v2}, Landroid/widget/TextView;->isEnabled()Z

    move-result v3

    if-nez v3, :cond_6

    return-void

    .line 1404
    :cond_6
    invoke-virtual {v2, v7}, Landroid/widget/TextView;->setEnabled(Z)V

    const/high16 v3, 0x3f000000    # 0.5f

    .line 1405
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1406
    const-string v3, "\u041e\u0422\u041f\u0420\u0410\u0412\u041a\u0410\u2026"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1407
    iget-object v3, v0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v4, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda100;

    move-object/from16 v5, p5

    move/from16 v6, p6

    invoke-direct {v4, v0, v2, v5, v6}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda100;-><init>(Lru/stalker/cop/WarPage;Landroid/widget/TextView;Landroid/app/Dialog;Z)V

    const-string v2, "clan-battles"

    invoke-interface {v3, v2, v1, v4}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method synthetic lambda$challenge$51$ru-stalker-cop-WarPage(Landroid/widget/LinearLayout;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Runnable;Lorg/json/JSONObject;Landroid/app/Dialog;Ljava/lang/String;Z)V
    .locals 18

    .line 0
    move-object/from16 v0, p0

    move-object/from16 v8, p1

    move-object/from16 v7, p2

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    .line 1336
    invoke-virtual {v8}, Landroid/widget/LinearLayout;->removeAllViews()V

    const/4 v11, 0x0

    .line 1337
    aget-object v4, v7, v11

    .line 1338
    invoke-static {v4}, Lru/stalker/cop/WarPage;->online(Ljava/lang/String;)Z

    move-result v12

    .line 1339
    invoke-static {v4}, Lru/stalker/cop/WarPage;->accent(Ljava/lang/String;)I

    move-result v13

    .line 1340
    new-instance v1, Lru/stalker/cop/WarPage$Glass;

    const/4 v14, 0x1

    invoke-direct {v1, v0, v13, v14}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;IZ)V

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1341
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0412\u044b\u0437\u043e\u0432: \u00ab"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    move-object/from16 v2, p3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz v12, :cond_0

    const-string v2, "\u043e\u043d\u043b\u0430\u0439\u043d-\u0431\u043e\u0439"

    goto :goto_0

    :cond_0
    const-string v2, "\u0431\u0438\u0442\u0432\u0430 \u043a\u043b\u0430\u043d\u043e\u0432"

    :goto_0
    invoke-direct {v0, v1, v2, v13}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1342
    sget-object v1, Lru/stalker/cop/WarPage;->SERVER:[Ljava/lang/String;

    array-length v1, v1

    new-array v3, v1, [Ljava/lang/String;

    sget-object v1, Lru/stalker/cop/WarPage;->PHONE:[Ljava/lang/String;

    array-length v1, v1

    new-array v15, v1, [Ljava/lang/String;

    move v1, v11

    .line 1343
    :goto_1
    sget-object v2, Lru/stalker/cop/WarPage;->SERVER:[Ljava/lang/String;

    array-length v5, v2

    if-ge v1, v5, :cond_1

    aget-object v2, v2, v1

    invoke-static {v2}, Lru/stalker/cop/WarPage;->variantName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    :cond_1
    move v1, v11

    .line 1344
    :goto_2
    sget-object v2, Lru/stalker/cop/WarPage;->PHONE:[Ljava/lang/String;

    array-length v5, v2

    if-ge v1, v5, :cond_2

    aget-object v2, v2, v1

    invoke-static {v2}, Lru/stalker/cop/WarPage;->variantName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v15, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_2
    move-object v1, v2

    .line 1345
    sget-object v2, Lru/stalker/cop/WarPage;->SERVER:[Ljava/lang/String;

    new-instance v6, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda68;

    invoke-direct {v6, v7, v9}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda68;-><init>([Ljava/lang/String;[Ljava/lang/Runnable;)V

    move-object v5, v1

    const-string v1, "\u041e\u043d\u043b\u0430\u0439\u043d-\u0431\u043e\u0438"

    move-object/from16 v16, v5

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/WarPage;->chipRow(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;ZLru/stalker/cop/WarPage$PickS;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1346
    new-instance v6, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda69;

    invoke-direct {v6, v7, v9}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda69;-><init>([Ljava/lang/String;[Ljava/lang/Runnable;)V

    const-string v1, "\u0411\u0438\u0442\u0432\u0430 \u043a\u043b\u0430\u043d\u043e\u0432"

    move-object/from16 v0, p0

    move-object v3, v15

    move-object/from16 v2, v16

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/WarPage;->chipRow(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;ZLru/stalker/cop/WarPage$PickS;)Landroid/view/View;

    move-result-object v1

    move-object v15, v4

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    if-eqz v10, :cond_3

    .line 1347
    const-string v1, "cop"

    invoke-virtual {v10, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    goto :goto_3

    :cond_3
    const/4 v1, 0x0

    :goto_3
    if-nez v1, :cond_4

    move v2, v11

    goto :goto_4

    :cond_4
    const/4 v2, 0x5

    .line 1348
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1349
    :goto_4
    new-array v3, v2, [Ljava/lang/String;

    move-object v4, v3

    new-array v3, v2, [Ljava/lang/String;

    move v5, v11

    move v6, v5

    :goto_5
    if-ge v5, v2, :cond_6

    .line 1352
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    const-string v0, "map"

    invoke-virtual {v10, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v4, v5

    .line 1353
    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v0

    aget-object v10, v4, v5

    invoke-static {v10}, Lru/stalker/cop/WarPage;->mapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    move/from16 v16, v14

    const-string v14, "name"

    invoke-virtual {v0, v14, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    aput-object v0, v3, v5

    .line 1354
    aget-object v0, v4, v5

    aget-object v10, v7, v16

    invoke-virtual {v0, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    move/from16 v6, v16

    :cond_5
    add-int/lit8 v5, v5, 0x1

    move/from16 v14, v16

    goto :goto_5

    :cond_6
    move/from16 v16, v14

    if-nez v6, :cond_8

    if-lez v2, :cond_7

    .line 1356
    aget-object v0, v4, v11

    goto :goto_6

    :cond_7
    const/4 v0, 0x0

    :goto_6
    aput-object v0, v7, v16

    :cond_8
    if-lez v2, :cond_9

    move-object v2, v4

    .line 1357
    aget-object v4, v7, v16

    new-instance v6, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda70;

    invoke-direct {v6, v7, v9}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda70;-><init>([Ljava/lang/String;[Ljava/lang/Runnable;)V

    const-string v1, "\u041a\u0430\u0440\u0442\u0430"

    const/4 v5, 0x0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/WarPage;->chipRow(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;ZLru/stalker/cop/WarPage$PickS;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_7

    :cond_9
    move-object/from16 v0, p0

    .line 1359
    const-string v1, "\u0412 \u044d\u0442\u043e\u0439 \u0438\u0433\u0440\u0435 \u0430\u0440\u0435\u043d\u044b \u0434\u043b\u044f \u0431\u0438\u0442\u0432 \u0435\u0449\u0451 \u0433\u043e\u0442\u043e\u0432\u044f\u0442\u0441\u044f \u2014 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0440\u0435\u0436\u0438\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0417\u043e\u043d\u044b."

    invoke-direct {v0, v1}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    .line 1360
    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1362
    :goto_7
    const-string v1, "e20"

    const-string v2, "t20"

    const-string v10, "0"

    const-string v3, "60"

    filled-new-array {v10, v3, v1, v2}, [Ljava/lang/String;

    move-result-object v2

    const-string v1, "\u0421\u0435\u0433\u043e\u0434\u043d\u044f 20:00"

    const-string v3, "\u0417\u0430\u0432\u0442\u0440\u0430 20:00"

    const-string v4, "\u0421\u0440\u0430\u0437\u0443"

    const-string v5, "\u0427\u0435\u0440\u0435\u0437 \u0447\u0430\u0441"

    filled-new-array {v4, v5, v1, v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v1, 0x2

    aget-object v4, v7, v1

    new-instance v6, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda71;

    invoke-direct {v6, v7, v9}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda71;-><init>([Ljava/lang/String;[Ljava/lang/Runnable;)V

    const-string v1, "\u041a\u043e\u0433\u0434\u0430"

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/WarPage;->chipRow(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;ZLru/stalker/cop/WarPage$PickS;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1364
    const-string v0, "2000"

    const-string v1, "5000"

    const-string v2, "500"

    const-string v3, "1000"

    filled-new-array {v10, v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "2 000"

    const-string v3, "5 000"

    const-string v4, "\u0411\u0435\u0437 \u0441\u0442\u0430\u0432\u043a\u0438"

    const-string v5, "1 000"

    filled-new-array {v4, v2, v5, v1, v3}, [Ljava/lang/String;

    move-result-object v3

    const/4 v14, 0x3

    aget-object v4, v7, v14

    new-instance v6, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda72;

    invoke-direct {v6, v7, v9}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda72;-><init>([Ljava/lang/String;[Ljava/lang/Runnable;)V

    const-string v1, "\u0421\u0442\u0430\u0432\u043a\u0430 \u043a\u0430\u0437\u043d\u044b"

    const/4 v5, 0x0

    move-object v2, v0

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v6}, Lru/stalker/cop/WarPage;->chipRow(Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;ZLru/stalker/cop/WarPage$PickS;)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1368
    const-string v1, "\u0421\u0442\u0430\u0432\u043a\u0430 \u0441\u0440\u0430\u0437\u0443 \u043e\u0442\u043a\u043b\u0430\u0434\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u0438\u0437 \u043a\u0430\u0437\u043d\u044b \u0438 \u0432\u0435\u0440\u043d\u0451\u0442\u0441\u044f \u0441 \u043f\u043e\u0431\u0435\u0434\u043e\u0439. \u041e\u0442\u043a\u0430\u0436\u0443\u0442\u0441\u044f \u0438\u043b\u0438 \u043f\u0440\u043e\u043c\u043e\u043b\u0447\u0430\u0442 24 \u0447\u0430\u0441\u0430 \u2014 \u0432\u0430\u043c \u0442\u0435\u0445\u043d\u0438\u0447\u0435\u0441\u043a\u0430\u044f \u043f\u043e\u0431\u0435\u0434\u0430: +1 500 \u0432 \u043a\u0430\u0437\u043d\u0443, +2 500 \u0432\u043b\u0438\u044f\u043d\u0438\u044f \u043d\u0430 \u044d\u0442\u0443 \u0437\u0435\u043c\u043b\u044e, \u0438\u043c \u2212400 \u0432\u043b\u0438\u044f\u043d\u0438\u044f. \u041d\u0435 \u043e\u0442\u043a\u0440\u043e\u0435\u0442 \u0431\u043e\u0439 \u043d\u0438\u043a\u0442\u043e \u0437\u0430 30 \u043c\u0438\u043d\u0443\u0442 \u043e\u0442 \u043d\u0430\u0437\u043d\u0430\u0447\u0435\u043d\u043d\u043e\u0433\u043e \u2014 \u043c\u0438\u043d\u0443\u0441 \u0432\u043b\u0438\u044f\u043d\u0438\u0435 \u043e\u0431\u043e\u0438\u043c."

    invoke-direct {v0, v1}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v8, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1371
    invoke-direct {v0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v9

    const/high16 v1, 0x41000000    # 8.0f

    .line 1372
    invoke-direct {v0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-virtual {v9, v11, v2, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1373
    invoke-direct {v0, v15}, Lru/stalker/cop/WarPage;->rules(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v12, :cond_a

    const-string v3, "\u0411\u043e\u0439 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435 \u0417\u043e\u043d\u044b \u0432 \u00ab\u0417\u043e\u0432\u0435 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb: \u043e\u0431\u0430 \u043a\u043b\u0430\u043d\u0430 \u0432\u0445\u043e\u0434\u044f\u0442 \u0433\u043e\u0441\u0442\u044f\u043c\u0438."

    goto :goto_8

    .line 1374
    :cond_a
    const-string v3, "\u0411\u043e\u0439 \u0432\u0435\u0434\u0451\u0442 \u0442\u0435\u043b\u0435\u0444\u043e\u043d \u043e\u0434\u043d\u043e\u0433\u043e \u0438\u0437 \u0431\u043e\u0439\u0446\u043e\u0432: \u043a\u0442\u043e \u043f\u0435\u0440\u0432\u044b\u043c \u043d\u0430\u0436\u043c\u0451\u0442 \u00ab\u0412 \u0431\u043e\u0439\u00bb, \u0442\u043e\u0442 \u0438 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u0430\u0440\u0435\u043d\u0443; \u043f\u0443\u0441\u0442\u044b\u0435 \u043c\u0435\u0441\u0442\u0430 \u0437\u0430\u0439\u043c\u0443\u0442 \u0431\u043e\u0442\u044b."

    .line 1375
    :goto_8
    aget-object v4, v7, v14

    invoke-virtual {v10, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b

    const-string v4, ""

    goto :goto_9

    :cond_b
    const-string v4, " \u0421\u0442\u0430\u0432\u043a\u0430 \u2014 \u0438\u0437 \u043a\u0430\u0437\u043d\u044b \u043a\u043b\u0430\u043d\u0430, \u043f\u043e\u0431\u0435\u0434\u0438\u0442\u0435\u043b\u044c \u0437\u0430\u0431\u0438\u0440\u0430\u0435\u0442 \u043e\u0431\u0435."

    :goto_9
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x41280000    # 10.5f

    const v4, -0x716b65

    .line 1373
    invoke-direct {v0, v2, v3, v4, v11}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1376
    invoke-virtual {v2, v14}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 1377
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v10, -0x2

    invoke-direct {v3, v11, v10, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1378
    new-instance v2, Landroid/view/View;

    iget-object v3, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v2, v3}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1379
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    move/from16 v5, v16

    invoke-direct {v3, v1, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1380
    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda73;

    move-object/from16 v6, p6

    invoke-direct {v1, v6}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda73;-><init>(Landroid/app/Dialog;)V

    const-string v2, "\u041e\u0422\u041c\u0415\u041d\u0410"

    invoke-direct {v0, v2, v4, v11, v1}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {v2, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1381
    new-instance v1, Landroid/view/View;

    iget-object v2, v0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1382
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x40c00000    # 6.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    const/4 v11, 0x1

    invoke-direct {v2, v3, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1383
    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda74;

    move-object/from16 v1, p0

    move-object/from16 v3, p7

    move-object v2, v7

    move v4, v12

    move-object v5, v15

    move/from16 v7, p8

    invoke-direct/range {v0 .. v7}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda74;-><init>(Lru/stalker/cop/WarPage;[Ljava/lang/String;Ljava/lang/String;ZLjava/lang/String;Landroid/app/Dialog;Z)V

    move-object/from16 v17, v1

    move-object v1, v0

    move-object/from16 v0, v17

    const-string v2, "\u0412\u042b\u0417\u0412\u0410\u0422\u042c"

    invoke-direct {v0, v2, v13, v11, v1}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/cop/WarPage;->compact(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42f00000    # 120.0f

    .line 1424
    invoke-direct {v0, v3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v3

    invoke-direct {v2, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1383
    invoke-virtual {v9, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1425
    invoke-virtual {v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$clanBlock$71$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 2019
    iget-object p2, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {p2, p1}, Lru/stalker/cop/WarPage$Bridge;->openClan(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$clanBlock$72$ru-stalker-cop-WarPage(Landroid/view/View;)V
    .locals 0

    .line 2073
    const-string p1, "clan"

    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->cupJoin(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$clanBlock$73$ru-stalker-cop-WarPage(Landroid/view/View;)V
    .locals 0

    .line 2076
    const-string p1, "wallet"

    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->cupJoin(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$clanLine$12$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 682
    iget-object p2, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {p2, p1}, Lru/stalker/cop/WarPage$Bridge;->openClan(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$clanTab$17$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 886
    iget-object p2, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {p2, p1}, Lru/stalker/cop/WarPage$Bridge;->openClan(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$cupJoin$74$ru-stalker-cop-WarPage(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-nez p1, :cond_0

    .line 2112
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 2113
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u041a\u043b\u0430\u043d \u0432 \u041a\u0443\u0431\u043a\u0435 \u043d\u0435\u0434\u0435\u043b\u0438"

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-interface {v0, v1}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    .line 2114
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lru/stalker/cop/WarPage;->open()V

    :cond_2
    return-void
.end method

.method synthetic lambda$current$53$ru-stalker-cop-WarPage(Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 2

    .line 1619
    const-string p3, "clanBattle"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p2, p3, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-direct {p0, p1, v1}, Lru/stalker/cop/WarPage;->enter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$equip$89$ru-stalker-cop-WarPage(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 1

    .line 0
    if-nez p1, :cond_0

    .line 2575
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 2576
    :cond_0
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, p1}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 2577
    :cond_1
    invoke-virtual {p0}, Lru/stalker/cop/WarPage;->shop()V

    return-void
.end method

.method synthetic lambda$fighterCard$13$ru-stalker-cop-WarPage(Ljava/lang/String;Lorg/json/JSONObject;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 789
    const-string p4, "clanBattle"

    invoke-virtual {p2, p4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p3, 0x0

    :cond_0
    invoke-direct {p0, p1, p3}, Lru/stalker/cop/WarPage;->enter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$fighterCard$14$ru-stalker-cop-WarPage(Landroid/view/View;)V
    .locals 1

    .line 794
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda9;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->go(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fighterCard$15$ru-stalker-cop-WarPage(Landroid/view/View;)V
    .locals 1

    .line 797
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->go(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$fillHire$92$ru-stalker-cop-WarPage(ZILandroid/view/View;)V
    .locals 6

    .line 0
    if-eqz p1, :cond_0

    .line 2708
    const-string p1, "clan"

    goto :goto_0

    :cond_0
    const-string p1, "me"

    :goto_0
    move-object v5, p1

    const-string v0, "action"

    const-string v1, "merc"

    const-string v2, "op"

    const-string v3, "hire"

    const-string v4, "owner"

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->merc(Lorg/json/JSONObject;I)V

    return-void
.end method

.method synthetic lambda$gathering$59$ru-stalker-cop-WarPage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1814
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/cop/WarPage;->begin(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$gathering$60$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 1820
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->pickMercs(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$gathering$61$ru-stalker-cop-WarPage(Landroid/view/View;)V
    .locals 0

    .line 1826
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->leave()V

    return-void
.end method

.method synthetic lambda$itemCard$85$ru-stalker-cop-WarPage(Ljava/lang/String;ZLjava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 0
    if-eqz p2, :cond_0

    const/4 p3, 0x0

    .line 2547
    :cond_0
    invoke-direct {p0, p1, p3}, Lru/stalker/cop/WarPage;->equip(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$itemCard$86$ru-stalker-cop-WarPage(Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 2548
    const-string p3, "price"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->buy(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$leave$63$ru-stalker-cop-WarPage(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 0

    .line 1843
    invoke-virtual {p0}, Lru/stalker/cop/WarPage;->open()V

    return-void
.end method

.method synthetic lambda$loadBoard$76$ru-stalker-cop-WarPage(Landroid/widget/LinearLayout;Ljava/lang/String;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 5

    .line 2161
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    const v0, -0x716b65

    const/high16 v1, 0x41400000    # 12.0f

    const/4 v2, 0x0

    if-eqz p3, :cond_5

    .line 2162
    invoke-virtual {p3}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v3

    if-nez v3, :cond_0

    goto/16 :goto_2

    .line 2163
    :cond_0
    iget-object v3, p3, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "list"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 2164
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    move v0, v2

    .line 2165
    :goto_0
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/16 v4, 0xa

    invoke-static {v4, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    if-ge v0, v1, :cond_2

    invoke-virtual {v3, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    invoke-direct {p0, p2, v1}, Lru/stalker/cop/WarPage;->topRow(Ljava/lang/String;Lorg/json/JSONObject;)Landroid/view/View;

    move-result-object v1

    const/4 v4, 0x3

    invoke-direct {p0, v4}, Lru/stalker/cop/WarPage;->full(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {p1, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2166
    :cond_2
    iget-object p2, p3, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string p3, "mine"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_3

    .line 2167
    const-string p3, "place"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_3

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    if-le v0, v4, :cond_3

    .line 2168
    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p3

    const-string v0, "v"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0412\u044b: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p3, "-\u0435 \u043c\u0435\u0441\u0442\u043e \u00b7 "

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/high16 p3, 0x41480000    # 12.5f

    const v0, -0xb02974

    const/4 v1, 0x1

    invoke-direct {p0, p2, p3, v0, v1}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    const/high16 p3, 0x40c00000    # 6.0f

    .line 2169
    invoke-direct {p0, p3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v0

    invoke-direct {p0, p3}, Lru/stalker/cop/WarPage;->px(F)I

    move-result p3

    invoke-virtual {p2, v0, p3, v2, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2170
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    :cond_3
    return-void

    .line 2164
    :cond_4
    :goto_1
    const-string p2, "\u041f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u043e \u2014 \u0441\u0435\u0437\u043e\u043d \u0442\u043e\u043b\u044c\u043a\u043e \u043d\u0430\u0447\u0430\u043b\u0441\u044f."

    invoke-direct {p0, p2, v1, v0, v2}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    .line 2162
    :cond_5
    :goto_2
    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-direct {p0, p2, v1, v0, v2}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$merc$96$ru-stalker-cop-WarPage(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-nez p1, :cond_0

    .line 2815
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 2816
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, "\u0413\u043e\u0442\u043e\u0432\u043e"

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    invoke-interface {v0, v1}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    .line 2817
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result p1

    if-eqz p1, :cond_2

    invoke-virtual {p0}, Lru/stalker/cop/WarPage;->mercs()V

    :cond_2
    return-void
.end method

.method synthetic lambda$merc$97$ru-stalker-cop-WarPage(Lorg/json/JSONObject;)V
    .locals 3

    .line 2814
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda86;

    invoke-direct {v1, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda86;-><init>(Lru/stalker/cop/WarPage;)V

    const-string v2, "war"

    invoke-interface {v0, v2, p1, v1}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method synthetic lambda$mercCard$93$ru-stalker-cop-WarPage(Ljava/lang/String;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 6

    .line 2766
    const-string v3, "level"

    const-string v4, "merc"

    const-string v0, "action"

    const-string v1, "merc"

    const-string v2, "op"

    move-object v5, p1

    filled-new-array/range {v0 .. v5}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    const-string p3, "price"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p2

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->merc(Lorg/json/JSONObject;I)V

    return-void
.end method

.method synthetic lambda$mercCard$94$ru-stalker-cop-WarPage(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 2767
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->mercGear(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$mercGear$95$ru-stalker-cop-WarPage(Ljava/util/List;Ljava/util/List;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 2806
    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lorg/json/JSONObject;

    if-nez p1, :cond_0

    return-void

    .line 2808
    :cond_0
    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->merc(Lorg/json/JSONObject;I)V

    return-void
.end method

.method synthetic lambda$mercPick$69$ru-stalker-cop-WarPage(Landroid/widget/LinearLayout;[ZILandroid/view/View;)V
    .locals 1

    .line 1962
    new-instance v0, Lru/stalker/cop/WarPage$Glass;

    aget-boolean p2, p2, p3

    if-eqz p2, :cond_0

    const p2, -0xb02974

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-direct {v0, p0, p2}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1963
    invoke-virtual {p4}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method synthetic lambda$mercs$90$ru-stalker-cop-WarPage(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_1

    .line 2626
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2627
    :cond_0
    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->renderMercs(Lorg/json/JSONObject;)V

    return-void

    .line 2626
    :cond_1
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    if-nez p1, :cond_2

    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_1

    :cond_2
    invoke-static {p1}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {v0, p1, v1}, Lru/stalker/cop/WarPage$Bridge;->error(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$modeCard$54$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 1661
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->enter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$modeCard$55$ru-stalker-cop-WarPage(Landroid/view/View;)V
    .locals 1

    .line 1664
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda20;

    invoke-direct {v0, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->go(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$open$0$ru-stalker-cop-WarPage([I[Lorg/json/JSONObject;[Ljava/lang/String;)V
    .locals 3

    .line 0
    const/4 v0, 0x0

    .line 429
    aget v1, p1, v0

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aput v1, p1, v0

    if-lez v1, :cond_0

    return-void

    .line 430
    :cond_0
    aget-object p1, p2, v0

    if-nez p1, :cond_2

    aget-object v1, p2, v2

    if-nez v1, :cond_2

    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    aget-object p2, p3, v0

    if-eqz p2, :cond_1

    goto :goto_0

    :cond_1
    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    :goto_0
    new-instance p3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda42;

    invoke-direct {p3, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda42;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {p1, p2, p3}, Lru/stalker/cop/WarPage$Bridge;->error(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    :cond_2
    if-eqz p1, :cond_3

    goto :goto_1

    .line 431
    :cond_3
    invoke-static {}, Lru/stalker/cop/WarPage;->noServer()Lorg/json/JSONObject;

    move-result-object p1

    :goto_1
    iput-object p1, p0, Lru/stalker/cop/WarPage;->home:Lorg/json/JSONObject;

    .line 432
    aget-object p2, p2, v2

    iput-object p2, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    .line 433
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->render(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$passPlate$84$ru-stalker-cop-WarPage(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 2467
    const-string p2, "price"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    const-string p2, "pass"

    invoke-direct {p0, p2, p1}, Lru/stalker/cop/WarPage;->buy(Ljava/lang/String;I)V

    return-void
.end method

.method synthetic lambda$phoneTile$10$ru-stalker-cop-WarPage(Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 0

    .line 633
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->cbGo(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$phoneTile$11$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 638
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->callClan(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$phoneTile$8$ru-stalker-cop-WarPage(Landroid/view/View;)V
    .locals 0

    .line 620
    invoke-virtual {p0}, Lru/stalker/cop/WarPage;->open()V

    return-void
.end method

.method synthetic lambda$phoneTile$9$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 621
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->callClan(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$pickClan$34$ru-stalker-cop-WarPage(Landroid/app/Dialog;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 1

    .line 1215
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1216
    const-string p1, "id"

    invoke-virtual {p2, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "name"

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x1

    invoke-virtual {p0, p1, p2, p3, v0}, Lru/stalker/cop/WarPage;->challenge(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    return-void
.end method

.method synthetic lambda$pickClan$35$ru-stalker-cop-WarPage(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/app/Dialog;Ljava/lang/String;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 4

    .line 1207
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    if-eqz p5, :cond_5

    .line 1208
    invoke-virtual {p5}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 1209
    :cond_0
    iget-object p5, p5, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "list"

    invoke-virtual {p5, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p5

    .line 1210
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    :goto_0
    if-eqz p5, :cond_3

    .line 1211
    invoke-virtual {p5}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_3

    .line 1212
    invoke-virtual {p5, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 1213
    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_1

    .line 1214
    :cond_1
    new-instance v3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda30;

    invoke-direct {v3, p0, p3, v2, p4}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda30;-><init>(Lru/stalker/cop/WarPage;Landroid/app/Dialog;Lorg/json/JSONObject;Ljava/lang/String;)V

    invoke-direct {p0, v2, v3}, Lru/stalker/cop/WarPage;->clanCell(Lorg/json/JSONObject;Ljava/lang/Runnable;)Landroid/view/View;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1219
    :cond_3
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_4

    const-string p2, "\u041a\u043b\u0430\u043d\u044b \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u044b."

    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_4
    const/4 p2, 0x3

    .line 1220
    invoke-direct {p0, p1, v0, p2}, Lru/stalker/cop/WarPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;I)V

    return-void

    :cond_5
    :goto_2
    if-nez p5, :cond_6

    .line 1208
    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_3

    :cond_6
    invoke-static {p5}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    :goto_3
    invoke-direct {p0, p2}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method synthetic lambda$pickClan$36$ru-stalker-cop-WarPage(Landroid/widget/EditText;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 7

    .line 1203
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    .line 1204
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 1205
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430\u2026"

    invoke-direct {p0, v0}, Lru/stalker/cop/WarPage;->hint(Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1206
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x2

    if-lt v1, v2, :cond_0

    invoke-static {p1}, Lru/stalker/cop/SocialApi;->q(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "clans?q="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const-string p1, "clans"

    :goto_0
    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda51;

    move-object v2, p0

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move-object v6, p5

    invoke-direct/range {v1 .. v6}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda51;-><init>(Lru/stalker/cop/WarPage;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/app/Dialog;Ljava/lang/String;)V

    invoke-interface {v0, p1, v1}, Lru/stalker/cop/WarPage$Bridge;->get(Ljava/lang/String;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method synthetic lambda$pickMercs$66$ru-stalker-cop-WarPage(Lorg/json/JSONArray;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-nez p2, :cond_0

    .line 1895
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void

    .line 1896
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-virtual {p2}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v1, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438 \u043d\u0430 \u0432\u0430\u0448\u0435\u0439 \u0441\u0442\u043e\u0440\u043e\u043d\u0435: "

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    invoke-static {p2}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    invoke-interface {v0, p1}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$pickMercs$67$ru-stalker-cop-WarPage(Landroid/app/Dialog;Ljava/util/List;[ZLjava/lang/String;Landroid/view/View;)V
    .locals 2

    .line 1889
    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    .line 1890
    new-instance p1, Lorg/json/JSONArray;

    invoke-direct {p1}, Lorg/json/JSONArray;-><init>()V

    const/4 p5, 0x0

    .line 1891
    :goto_0
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v0

    if-ge p5, v0, :cond_1

    aget-boolean v0, p3, p5

    if-eqz v0, :cond_0

    invoke-interface {p2, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lorg/json/JSONObject;

    const-string v1, "id"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    :cond_0
    add-int/lit8 p5, p5, 0x1

    goto :goto_0

    .line 1892
    :cond_1
    const-string p2, "bots"

    const-string p3, "battle"

    const-string p5, "action"

    filled-new-array {p5, p2, p3, p4}, [Ljava/lang/Object;

    move-result-object p2

    invoke-static {p2}, Lru/stalker/cop/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    .line 1893
    :try_start_0
    const-string p3, "mercs"

    invoke-virtual {p2, p3, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1894
    :catch_0
    iget-object p3, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance p4, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda1;

    invoke-direct {p4, p0, p1}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/WarPage;Lorg/json/JSONArray;)V

    const-string p1, "war"

    invoke-interface {p3, p1, p2, p4}, Lru/stalker/cop/WarPage$Bridge;->post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method synthetic lambda$pickMercs$68$ru-stalker-cop-WarPage(Ljava/lang/String;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 13

    .line 0
    if-eqz p2, :cond_7

    .line 1852
    invoke-virtual {p2}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_3

    .line 1853
    :cond_0
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 1854
    const-string v0, "mine"

    const-string v1, "clan"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    const/4 v7, 0x0

    move v1, v7

    :goto_0
    const/4 v2, 0x2

    if-ge v1, v2, :cond_2

    aget-object v2, v0, v1

    .line 1855
    iget-object v3, p2, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    move v3, v7

    :goto_1
    if-eqz v2, :cond_1

    .line 1856
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v5

    if-ge v3, v5, :cond_1

    invoke-virtual {v2, v3}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1859
    :cond_2
    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string p2, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u043e\u0432 \u043d\u0435\u0442 \u2014 \u043d\u0430\u0439\u043c\u0438\u0442\u0435 \u0431\u043e\u0439\u0446\u0430, \u0437\u0430\u0442\u0435\u043c \u0432\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u0432 \u0431\u043e\u0439"

    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda20;

    invoke-direct {p2, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->go(Ljava/lang/Runnable;)V

    return-void

    .line 1860
    :cond_3
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    new-array v5, v0, [Z

    .line 1861
    iget-object v0, p2, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "rules"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    const/4 v2, 0x5

    if-eqz v0, :cond_4

    iget-object p2, p2, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "deploy"

    invoke-virtual {p2, v0, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    .line 1862
    :cond_4
    new-instance v3, Landroid/app/Dialog;

    iget-object p2, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v3, p2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    const/4 p2, 0x1

    .line 1863
    invoke-virtual {v3, p2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 1864
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 1865
    new-instance v1, Lru/stalker/cop/WarPage$Glass;

    const v8, -0xb02974

    invoke-direct {v1, p0, v8}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1866
    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v9

    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-virtual {v0, v6, v7, v9, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1867
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u0416 \u0437\u0430 \u0432\u044b\u0445\u043e\u0434 \u043a\u0430\u0436\u0434\u043e\u0433\u043e"

    invoke-virtual {v1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v6, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438 \u043d\u0430 \u0432\u0430\u0448\u0443 \u0441\u0442\u043e\u0440\u043e\u043d\u0443"

    invoke-direct {p0, v6, v1, v8}, Lru/stalker/cop/WarPage;->head(Ljava/lang/String;Ljava/lang/String;I)Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v1, 0x41400000    # 12.0f

    const v6, -0x121724

    .line 1868
    const-string v9, ""

    invoke-direct {p0, v9, v1, v6, p2}, Lru/stalker/cop/WarPage;->text(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    .line 1869
    new-instance v9, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda21;

    invoke-direct {v9, v5, v1, v2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda21;-><init>([ZLandroid/widget/TextView;I)V

    .line 1874
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    move v6, v7

    .line 1875
    :goto_2
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v10

    if-ge v6, v10, :cond_5

    invoke-interface {v4, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/json/JSONObject;

    invoke-direct {p0, v10, v5, v6, v9}, Lru/stalker/cop/WarPage;->mercPick(Lorg/json/JSONObject;[ZILjava/lang/Runnable;)Landroid/view/View;

    move-result-object v10

    invoke-interface {v2, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_2

    .line 1876
    :cond_5
    new-instance v6, Landroid/widget/ScrollView;

    iget-object v10, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v6, v10}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1877
    invoke-virtual {v6, v7}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1878
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->col()Landroid/widget/LinearLayout;

    move-result-object v10

    const/4 v11, 0x4

    .line 1879
    invoke-direct {p0, v10, v2, v11}, Lru/stalker/cop/WarPage;->grid(Landroid/widget/LinearLayout;Ljava/util/List;I)V

    .line 1880
    invoke-virtual {v6, v10}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 1881
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x1

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v2, v10, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1882
    invoke-direct {p0}, Lru/stalker/cop/WarPage;->row()Landroid/widget/LinearLayout;

    move-result-object v10

    const/high16 v2, 0x41000000    # 8.0f

    .line 1883
    invoke-direct {p0, v2}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v2

    invoke-virtual {v10, v7, v2, v7, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1884
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v2, v7, v12, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1885
    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda22;

    invoke-direct {v1, v3}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda22;-><init>(Landroid/app/Dialog;)V

    const-string v2, "\u041e\u0422\u041c\u0415\u041d\u0410"

    const v6, -0x716b65

    invoke-direct {p0, v2, v6, v7, v1}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42dc0000    # 110.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-direct {v2, v6, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1886
    new-instance v1, Landroid/view/View;

    iget-object v2, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1887
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x40c00000    # 6.0f

    invoke-direct {p0, v6}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v6

    invoke-direct {v2, v6, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1888
    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda23;

    move-object v2, p0

    move-object v6, p1

    invoke-direct/range {v1 .. v6}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda23;-><init>(Lru/stalker/cop/WarPage;Landroid/app/Dialog;Ljava/util/List;[ZLjava/lang/String;)V

    const-string p1, "\u0412\u042b\u0412\u0415\u0421\u0422\u0418"

    invoke-direct {p0, p1, v8, p2, v1}, Lru/stalker/cop/WarPage;->button(Ljava/lang/String;IZLandroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x43020000    # 130.0f

    .line 1898
    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-direct {p2, v1, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1888
    invoke-virtual {v10, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1899
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1900
    invoke-interface {v9}, Ljava/lang/Runnable;->run()V

    .line 1901
    invoke-virtual {v3, v0}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    .line 1902
    invoke-virtual {v3}, Landroid/app/Dialog;->show()V

    .line 1903
    invoke-virtual {v3}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_6

    .line 1905
    new-instance p2, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {p2, v7}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, p2}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1906
    iget-object p2, v2, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    .line 1907
    iget v0, p2, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v0, v0

    const v1, 0x3f6147ae    # 0.88f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    const/high16 v1, 0x44340000    # 720.0f

    invoke-direct {p0, v1}, Lru/stalker/cop/WarPage;->px(F)I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget p2, p2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float p2, p2

    const v1, 0x3f666666    # 0.9f

    mul-float/2addr p2, v1

    float-to-int p2, p2

    invoke-virtual {p1, v0, p2}, Landroid/view/Window;->setLayout(II)V

    :cond_6
    return-void

    :cond_7
    :goto_3
    move-object v2, p0

    .line 1852
    iget-object p1, v2, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    if-nez p2, :cond_8

    const-string p2, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_4

    :cond_8
    invoke-static {p2}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    :goto_4
    invoke-interface {p1, p2}, Lru/stalker/cop/WarPage$Bridge;->toast(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$reloadBattles$3$ru-stalker-cop-WarPage(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 1

    .line 0
    if-eqz p1, :cond_0

    .line 463
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    iput-object p1, p0, Lru/stalker/cop/WarPage;->cb:Lorg/json/JSONObject;

    .line 464
    :cond_0
    iget-object p1, p0, Lru/stalker/cop/WarPage;->home:Lorg/json/JSONObject;

    if-eqz p1, :cond_1

    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->render(Lorg/json/JSONObject;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$renderMercs$91$ru-stalker-cop-WarPage(Landroid/widget/ScrollView;Lorg/json/JSONObject;Landroid/widget/LinearLayout;I)V
    .locals 0

    .line 2684
    iput p4, p0, Lru/stalker/cop/WarPage;->mercTab:I

    .line 2685
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->fillMercs(Landroid/widget/ScrollView;Lorg/json/JSONObject;)V

    .line 2686
    invoke-direct {p0, p3, p2}, Lru/stalker/cop/WarPage;->fillHire(Landroid/widget/LinearLayout;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$renderShop$83$ru-stalker-cop-WarPage(Ljava/util/List;Landroid/widget/ScrollView;Lorg/json/JSONObject;I)V
    .locals 0

    .line 2335
    invoke-interface {p1, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Lru/stalker/cop/WarPage;->shopTab:Ljava/lang/String;

    .line 2336
    invoke-direct {p0, p2, p3}, Lru/stalker/cop/WarPage;->fillShop(Landroid/widget/ScrollView;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$request$56$ru-stalker-cop-WarPage(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 1686
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->enter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$request$57$ru-stalker-cop-WarPage(Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    .line 1697
    invoke-virtual {p1}, Landroid/view/View;->isShown()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0, p2, p3}, Lru/stalker/cop/WarPage;->request(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$request$58$ru-stalker-cop-WarPage(Ljava/lang/String;Ljava/lang/String;Lru/stalker/cop/ShopApi$Reply;)V
    .locals 9

    .line 1686
    const-string v0, "color"

    const-string v1, "side"

    const-string v2, "emblem"

    if-nez p3, :cond_0

    iget-object p3, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda41;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda41;-><init>(Lru/stalker/cop/WarPage;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-interface {p3, p1, v0}, Lru/stalker/cop/WarPage$Bridge;->error(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 1687
    :cond_0
    invoke-virtual {p3}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v3

    if-nez v3, :cond_1

    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-static {p3}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda42;

    invoke-direct {p3, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda42;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {p1, p2, p3}, Lru/stalker/cop/WarPage$Bridge;->error(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 1688
    :cond_1
    iget-object v3, p3, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "room"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    iget-object p3, p3, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v4, "battle"

    invoke-virtual {p3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p3

    if-nez v3, :cond_2

    .line 1689
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda42;

    invoke-direct {p2, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda42;-><init>(Lru/stalker/cop/WarPage;)V

    const-string p3, "\u0421\u0435\u0440\u0432\u0435\u0440 \u043d\u0435 \u0432\u044b\u0434\u0430\u043b \u043a\u043e\u043c\u043d\u0430\u0442\u0443 \u0431\u043e\u044f"

    invoke-interface {p1, p3, p2}, Lru/stalker/cop/WarPage$Bridge;->error(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 1690
    :cond_2
    const-string v5, "ready"

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v6}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result v5

    const-string v7, ""

    if-nez v5, :cond_5

    if-eqz p3, :cond_3

    .line 1692
    const-string v0, "status"

    invoke-virtual {p3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 1693
    :cond_3
    const-string v0, "starting"

    invoke-virtual {v0, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    iget v0, p0, Lru/stalker/cop/WarPage;->waitTries:I

    add-int/2addr v0, v6

    iput v0, p0, Lru/stalker/cop/WarPage;->waitTries:I

    const/16 v1, 0x3c

    if-le v0, v1, :cond_4

    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance p2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda42;

    invoke-direct {p2, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda42;-><init>(Lru/stalker/cop/WarPage;)V

    const-string p3, "\u0421\u0435\u0440\u0432\u0435\u0440 \u0431\u043e\u0451\u0432 \u043d\u0435 \u0443\u0441\u043f\u0435\u043b \u043f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u0438\u0442\u044c \u0431\u043e\u0439 \u2014 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-interface {p1, p3, p2}, Lru/stalker/cop/WarPage$Bridge;->error(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void

    .line 1694
    :cond_4
    invoke-direct {p0, p1, p2, p3}, Lru/stalker/cop/WarPage;->gathering(Ljava/lang/String;Ljava/lang/String;Lorg/json/JSONObject;)V

    .line 1696
    iget-object p3, p0, Lru/stalker/cop/WarPage;->gatherRoot:Landroid/view/View;

    .line 1697
    iget-object v0, p0, Lru/stalker/cop/WarPage;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda43;

    invoke-direct {v1, p0, p3, p1, p2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda43;-><init>(Lru/stalker/cop/WarPage;Landroid/view/View;Ljava/lang/String;Ljava/lang/String;)V

    const-wide/16 p1, 0xbb8

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 1702
    :cond_5
    :try_start_0
    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-nez p2, :cond_b

    if-eqz p3, :cond_b

    .line 1703
    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    .line 1704
    const-string v5, "variant"

    const-string v6, "mode"

    invoke-virtual {p3, v6, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v5, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 1705
    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p2, v1, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1706
    const-string p1, "teamNames"

    invoke-virtual {p3, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 1707
    const-string v1, "clans"

    invoke-virtual {p3, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p3

    const/4 v1, 0x0

    :goto_0
    const/4 v5, 0x2

    if-ge v1, v5, :cond_a

    .line 1709
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    .line 1710
    const-string v6, "name"

    if-eqz p1, :cond_6

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v8

    goto :goto_1

    :cond_6
    move-object v8, v7

    :goto_1
    invoke-virtual {v5, v6, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz p3, :cond_7

    .line 1711
    invoke-virtual {p3, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    goto :goto_2

    :cond_7
    const/4 v6, 0x0

    :goto_2
    if-eqz v6, :cond_8

    .line 1712
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_8

    .line 1713
    invoke-virtual {v6, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v5, v2, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    .line 1714
    invoke-virtual {v6, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v5, v0, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    :cond_8
    if-nez v1, :cond_9

    .line 1716
    const-string v6, "a"

    goto :goto_3

    :cond_9
    const-string v6, "b"

    :goto_3
    invoke-virtual {p2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 1718
    :cond_a
    invoke-virtual {v3, v4, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1721
    :catch_0
    :cond_b
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {p1, v3}, Lru/stalker/cop/WarPage$Bridge;->startRoom(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$serverTile$7$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 0
    const/4 p2, 0x0

    .line 612
    invoke-direct {p0, p1, p2}, Lru/stalker/cop/WarPage;->enter(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$shop$81$ru-stalker-cop-WarPage(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 2

    .line 0
    if-eqz p1, :cond_1

    .line 2241
    invoke-virtual {p1}, Lru/stalker/cop/ShopApi$Reply;->ok()Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 2242
    :cond_0
    iget-object p1, p1, Lru/stalker/cop/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->renderShop(Lorg/json/JSONObject;)V

    return-void

    .line 2241
    :cond_1
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    if-nez p1, :cond_2

    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_1

    :cond_2
    invoke-static {p1}, Lru/stalker/cop/SocialApi;->error(Lru/stalker/cop/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p1

    :goto_1
    new-instance v1, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda9;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {v0, p1, v1}, Lru/stalker/cop/WarPage$Bridge;->error(Ljava/lang/String;Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$shopEntry$80$ru-stalker-cop-WarPage(Landroid/view/View;)V
    .locals 1

    .line 2234
    iget-object p1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    new-instance v0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda9;

    invoke-direct {v0, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda9;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {p1, v0}, Lru/stalker/cop/WarPage$Bridge;->go(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$sidePanel$16$ru-stalker-cop-WarPage(I[Landroid/widget/TextView;ILandroid/widget/ScrollView;Lorg/json/JSONObject;Landroid/view/View;)V
    .locals 3

    .line 838
    iput p1, p0, Lru/stalker/cop/WarPage;->sideTab:I

    const/4 p6, 0x0

    .line 839
    :goto_0
    array-length v0, p2

    if-ge p6, v0, :cond_3

    .line 840
    aget-object v0, p2, p6

    if-ne p6, p1, :cond_0

    const v1, -0x121724

    goto :goto_1

    :cond_0
    const/4 v1, 0x1

    if-ne p6, v1, :cond_1

    if-lez p3, :cond_1

    const v1, -0xaeb9

    goto :goto_1

    :cond_1
    const v1, -0x716b65

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 841
    aget-object v0, p2, p6

    if-ne p6, p1, :cond_2

    new-instance v1, Lru/stalker/cop/WarPage$Glass;

    const v2, -0xbb6c0

    invoke-direct {v1, p0, v2}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 p6, p6, 0x1

    goto :goto_0

    .line 843
    :cond_3
    invoke-direct {p0, p4, p5}, Lru/stalker/cop/WarPage;->fillSide(Landroid/widget/ScrollView;Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$tabsRow$82$ru-stalker-cop-WarPage([Landroid/widget/TextView;ILru/stalker/cop/WarPage$Pick;Landroid/view/View;)V
    .locals 3

    .line 0
    const/4 p4, 0x0

    .line 2265
    :goto_0
    array-length v0, p1

    if-ge p4, v0, :cond_2

    .line 2266
    aget-object v0, p1, p4

    if-ne p4, p2, :cond_0

    const v1, -0x121724

    goto :goto_1

    :cond_0
    const v1, -0x716b65

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2267
    aget-object v0, p1, p4

    if-ne p4, p2, :cond_1

    new-instance v1, Lru/stalker/cop/WarPage$Glass;

    const v2, -0xbb6c0

    invoke-direct {v1, p0, v2}, Lru/stalker/cop/WarPage$Glass;-><init>(Lru/stalker/cop/WarPage;I)V

    goto :goto_2

    :cond_1
    const/4 v1, 0x0

    :goto_2
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_0

    .line 2269
    :cond_2
    invoke-interface {p3, p2}, Lru/stalker/cop/WarPage$Pick;->on(I)V

    return-void
.end method

.method synthetic lambda$tile$6$ru-stalker-cop-WarPage(Ljava/lang/String;Landroid/view/View;)V
    .locals 1

    .line 584
    new-instance p2, Landroid/app/AlertDialog$Builder;

    iget-object v0, p0, Lru/stalker/cop/WarPage;->ctx:Landroid/content/Context;

    invoke-direct {p2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Lru/stalker/cop/WarPage;->variantName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p2

    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->rules(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "\u041f\u043e\u043d\u044f\u0442\u043d\u043e"

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$topRow$77$ru-stalker-cop-WarPage(Lorg/json/JSONObject;Landroid/view/View;)Z
    .locals 0

    .line 2204
    invoke-direct {p0, p1}, Lru/stalker/cop/WarPage;->bounty(Lorg/json/JSONObject;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$tops$75$ru-stalker-cop-WarPage([Landroid/widget/TextView;Landroid/widget/TextView;ILandroid/widget/LinearLayout;Landroid/view/View;)V
    .locals 4

    .line 2135
    array-length p5, p1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p5, :cond_0

    aget-object v2, p1, v1

    const v3, -0x716b65

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    const p1, -0x121724

    .line 2136
    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 2137
    sget-object p1, Lru/stalker/cop/WarPage;->BOARDS:[[Ljava/lang/String;

    aget-object p1, p1, p3

    aget-object p1, p1, v0

    invoke-direct {p0, p1, p4}, Lru/stalker/cop/WarPage;->loadBoard(Ljava/lang/String;Landroid/widget/LinearLayout;)V

    return-void
.end method

.method mercs()V
    .locals 4

    .line 2624
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v1, "\u0421\u043e\u0431\u0438\u0440\u0430\u044e \u043e\u0442\u0440\u044f\u0434 \u043d\u0430\u0451\u043c\u043d\u0438\u043a\u043e\u0432\u2026"

    invoke-interface {v0, v1}, Lru/stalker/cop/WarPage$Bridge;->loading(Ljava/lang/String;)V

    .line 2625
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v0}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v1}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "&me="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "war?v=mercs"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda29;

    invoke-direct {v2, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda29;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {v0, v1, v2}, Lru/stalker/cop/WarPage$Bridge;->get(Ljava/lang/String;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method open()V
    .locals 9

    .line 423
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v1, "\u0421\u0432\u044f\u0437\u044b\u0432\u0430\u044e\u0441\u044c \u0441\u043e \u0448\u0442\u0430\u0431\u043e\u043c \u0432\u043e\u0439\u043d\u044b\u2026"

    invoke-interface {v0, v1}, Lru/stalker/cop/WarPage$Bridge;->loading(Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 425
    new-array v1, v0, [Lorg/json/JSONObject;

    const/4 v2, 0x1

    .line 426
    new-array v2, v2, [Ljava/lang/String;

    .line 427
    filled-new-array {v0}, [I

    move-result-object v0

    .line 428
    new-instance v3, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda87;

    invoke-direct {v3, p0, v0, v1, v2}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda87;-><init>(Lru/stalker/cop/WarPage;[I[Lorg/json/JSONObject;[Ljava/lang/String;)V

    .line 435
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v0}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v0

    .line 436
    iget-object v4, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v5, ""

    if-eqz v0, :cond_0

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "&me="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    goto :goto_0

    :cond_0
    move-object v6, v5

    :goto_0
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "war?v=home"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda88;

    invoke-direct {v7, v1, v2, v3}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda88;-><init>([Lorg/json/JSONObject;[Ljava/lang/String;Ljava/lang/Runnable;)V

    invoke-interface {v4, v6, v7}, Lru/stalker/cop/WarPage$Bridge;->get(Ljava/lang/String;Lru/stalker/cop/WarPage$Callback;)V

    .line 441
    iget-object v2, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    if-eqz v0, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "?me="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v4, "clan-battles"

    invoke-direct {v0, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda89;

    invoke-direct {v4, v1, v3}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda89;-><init>([Lorg/json/JSONObject;Ljava/lang/Runnable;)V

    invoke-interface {v2, v0, v4}, Lru/stalker/cop/WarPage$Bridge;->get(Ljava/lang/String;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method

.method shop()V
    .locals 4

    .line 2239
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u044e \u043b\u0430\u0432\u043a\u0443 \u043e\u0431\u043b\u0438\u043a\u0430\u2026"

    invoke-interface {v0, v1}, Lru/stalker/cop/WarPage$Bridge;->loading(Ljava/lang/String;)V

    .line 2240
    iget-object v0, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v0}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lru/stalker/cop/WarPage;->b:Lru/stalker/cop/WarPage$Bridge;

    invoke-interface {v1}, Lru/stalker/cop/WarPage$Bridge;->me()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "&me="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    :cond_0
    const-string v1, ""

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "war?v=shop"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda50;

    invoke-direct {v2, p0}, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda50;-><init>(Lru/stalker/cop/WarPage;)V

    invoke-interface {v0, v1, v2}, Lru/stalker/cop/WarPage$Bridge;->get(Ljava/lang/String;Lru/stalker/cop/WarPage$Callback;)V

    return-void
.end method
