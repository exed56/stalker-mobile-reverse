.class public Lru/stalker/hub/HubActivity;
.super Landroid/app/Activity;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/hub/HubActivity$Game;,
        Lru/stalker/hub/HubActivity$Tile;,
        Lru/stalker/hub/HubActivity$Pill;,
        Lru/stalker/hub/HubActivity$Shade;,
        Lru/stalker/hub/HubActivity$PlayButton;,
        Lru/stalker/hub/HubActivity$Radar;,
        Lru/stalker/hub/HubActivity$SignalBars;,
        Lru/stalker/hub/HubActivity$Icon;,
        Lru/stalker/hub/HubActivity$Brand;
    }
.end annotation


# static fields
.field private static final COND:Landroid/graphics/Typeface;

.field private static final COND_REG:Landroid/graphics/Typeface;

.field private static final DAY_API:Ljava/lang/String; = "https://stalker-mobile.ru/api/presence"

.field static final GAMES:[Lru/stalker/hub/HubActivity$Game;

.field private static final MENU_PLACES:[Ljava/lang/String;

.field private static final ONLINE_PERIOD_MS:J = 0xea60L

.field private static final PREF_GAME:Ljava/lang/String; = "hub_game"

.field private static final PREF_PROMO:Ljava/lang/String; = "hub_promo"

.field private static final PRIZES_API:Ljava/lang/String; = "https://stalker-mobile.ru/api/social/prizes"

.field private static final PROMO_API:Ljava/lang/String; = "https://stalker-mobile.ru/api/promo"

.field private static final ZONE_API:Ljava/lang/String; = "https://stalker-mobile.ru/api/social/zone?lv=2"


# instance fields
.field private final afterImport:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/content/Intent;",
            ">;"
        }
    .end annotation
.end field

.field private builtH:I

.field private builtW:I

.field private community:Landroid/view/View;

.field private content:Landroid/view/View;

.field private cutL:I

.field private cutR:I

.field private density:F

.field private desc:Landroid/widget/TextView;

.field private gammaEnglish:Lorg/json/JSONObject;

.field private google:Lru/stalker/hub/HubActivity$Pill;

.field private googleState:I

.field private helpAt:J

.field private helpNow:Lorg/json/JSONObject;

.field private final helpSkipped:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final helpTick:Ljava/lang/Runnable;

.field private hero:Landroid/widget/ImageView;

.field private importing:Z

.field private k:F

.field private legendDay:Lorg/json/JSONObject;

.field private legendNow:Lorg/json/JSONObject;

.field private links:Landroid/view/View;

.field private logLink:Landroid/view/View;

.field private final menu:[Landroid/view/View;

.field private final menuSlots:[Lru/stalker/hub/PromoSlot;

.field private netIcon:Lru/stalker/hub/HubActivity$SignalBars;

.field private netState:Landroid/widget/TextView;

.field private newsAt:J

.field private newsBanner:Lru/stalker/hub/HubNews$Item;

.field private newsDialog:Landroid/app/Dialog;

.field private final newsRotate:Ljava/lang/Runnable;

.field private newsTurn:Z

.field private online:I

.field private onlineCap:Landroid/widget/TextView;

.field private onlineDay:Landroid/widget/TextView;

.field private onlineNum:Landroid/widget/TextView;

.field private final onlineTick:Ljava/lang/Runnable;

.field private play:Lru/stalker/hub/HubActivity$PlayButton;

.field private final playing:[I

.field private prizeFund:I

.field private promoBadge:Lru/stalker/hub/PromoBadge;

.field private promoEnds:J

.field private promoGames:Lorg/json/JSONObject;

.field private promoLine:Landroid/view/View;

.field private promoPlace:Ljava/lang/String;

.field private promoSoon:Z

.field private promoText:Landroid/widget/TextView;

.field private final promoTick:Ljava/lang/Runnable;

.field private promoTimer:Landroid/widget/TextView;

.field private radar:Lru/stalker/hub/HubActivity$Radar;

.field private reservePanel:Landroid/view/View;

.field private root:Landroid/widget/FrameLayout;

.field private sel:I

.field private shade:Lru/stalker/hub/HubActivity$Shade;

.field private socialBadge:Lru/stalker/hub/PromoBadge;

.field private status:Landroid/widget/TextView;

.field private tagline:Landroid/widget/TextView;

.field private textTitle:Landroid/widget/TextView;

.field private final tiles:[Lru/stalker/hub/HubActivity$Tile;

.field private title:Landroid/widget/ImageView;

.field private today:I

.field private final ui:Landroid/os/Handler;

.field private updatePill:Landroid/widget/TextView;


# direct methods
.method public static synthetic $r8$lambda$2rv4rvY1_psiTUEeVOrGGt5Z6ac(Lru/stalker/hub/HubActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyUpdate()V

    return-void
.end method

.method public static synthetic $r8$lambda$8JAf1hHvcWbsv7A6mFlWcp73lLA(Lru/stalker/hub/HubActivity;Ljava/util/List;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->onNews(Ljava/util/List;)V

    return-void
.end method

.method public static synthetic $r8$lambda$Nv8rHxDnHJligmiQloqetmF687I(Lru/stalker/hub/HubActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->showUpdateDialog()V

    return-void
.end method

.method public static synthetic $r8$lambda$hhPLWwMB8WnqsxVqtatz8OJjFn4(Lru/stalker/hub/HubActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->showReserve()V

    return-void
.end method

.method public static synthetic $r8$lambda$kgktypapnZZrQOyzdmndmEja1XE(Lru/stalker/hub/HubActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->rebuild()V

    return-void
.end method

.method static bridge synthetic -$$Nest$fgetdensity(Lru/stalker/hub/HubActivity;)F
    .locals 0

    iget p0, p0, Lru/stalker/hub/HubActivity;->density:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgethelpNow(Lru/stalker/hub/HubActivity;)Lorg/json/JSONObject;
    .locals 0

    iget-object p0, p0, Lru/stalker/hub/HubActivity;->helpNow:Lorg/json/JSONObject;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethelpSkipped(Lru/stalker/hub/HubActivity;)Ljava/util/Set;
    .locals 0

    iget-object p0, p0, Lru/stalker/hub/HubActivity;->helpSkipped:Ljava/util/Set;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetk(Lru/stalker/hub/HubActivity;)F
    .locals 0

    iget p0, p0, Lru/stalker/hub/HubActivity;->k:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetnewsTurn(Lru/stalker/hub/HubActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/hub/HubActivity;->newsTurn:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpromoEnds(Lru/stalker/hub/HubActivity;)J
    .locals 2

    iget-wide v0, p0, Lru/stalker/hub/HubActivity;->promoEnds:J

    return-wide v0
.end method

.method static bridge synthetic -$$Nest$fgetpromoSoon(Lru/stalker/hub/HubActivity;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/hub/HubActivity;->promoSoon:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpromoTimer(Lru/stalker/hub/HubActivity;)Landroid/widget/TextView;
    .locals 0

    iget-object p0, p0, Lru/stalker/hub/HubActivity;->promoTimer:Landroid/widget/TextView;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/hub/HubActivity;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputhelpAt(Lru/stalker/hub/HubActivity;J)V
    .locals 0

    iput-wide p1, p0, Lru/stalker/hub/HubActivity;->helpAt:J

    return-void
.end method

.method static bridge synthetic -$$Nest$fputhelpNow(Lru/stalker/hub/HubActivity;Lorg/json/JSONObject;)V
    .locals 0

    iput-object p1, p0, Lru/stalker/hub/HubActivity;->helpNow:Lorg/json/JSONObject;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputnewsTurn(Lru/stalker/hub/HubActivity;Z)V
    .locals 0

    iput-boolean p1, p0, Lru/stalker/hub/HubActivity;->newsTurn:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mapplyPromo(Lru/stalker/hub/HubActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyPromo()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mfetchOnline(Lru/stalker/hub/HubActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->fetchOnline()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mgammaText(Lru/stalker/hub/HubActivity;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->gammaText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnewsApp(Lru/stalker/hub/HubActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->newsApp(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mopenUrl(Lru/stalker/hub/HubActivity;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mrebuild(Lru/stalker/hub/HubActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->rebuild()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mtext(Lru/stalker/hub/HubActivity;FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    .locals 0

    invoke-direct {p0, p1, p2, p3}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mu(Lru/stalker/hub/HubActivity;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$sfgetCOND()Landroid/graphics/Typeface;
    .locals 1

    sget-object v0, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smblend(IIF)I
    .locals 0

    invoke-static {p0, p1, p2}, Lru/stalker/hub/HubActivity;->blend(IIF)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smgroup(I)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/hub/HubActivity;->group(I)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smmatch()Landroid/widget/FrameLayout$LayoutParams;
    .locals 1

    invoke-static {}, Lru/stalker/hub/HubActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v0

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smshowBadge(Lru/stalker/hub/PromoBadge;Lorg/json/JSONObject;I)V
    .locals 0

    invoke-static {p0, p1, p2}, Lru/stalker/hub/HubActivity;->showBadge(Lru/stalker/hub/PromoBadge;Lorg/json/JSONObject;I)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 20

    const/4 v0, 0x6

    .line 68
    new-array v0, v0, [Lru/stalker/hub/HubActivity$Game;

    new-instance v1, Lru/stalker/hub/HubActivity$Game;

    const-string v2, "soc"

    .line 69
    invoke-static {v2}, Lru/stalker/hub/Skin;->accent(Ljava/lang/String;)I

    move-result v4

    const/4 v12, 0x1

    const/4 v13, 0x1

    const-string v2, "soc"

    const-string v3, "\u0422\u0415\u041d\u042c \u0427\u0415\u0420\u041d\u041e\u0411\u042b\u041b\u042f"

    const-string v5, "\u0417\u0414\u0415\u0421\u042c \u041d\u0410\u0427\u0418\u041d\u0410\u0415\u0422\u0421\u042f \u0412\u0421\u0401"

    const-string v6, "\u0417\u043e\u043d\u0430 \u043d\u0435 \u043f\u0440\u043e\u0449\u0430\u0435\u0442 \u043e\u0448\u0438\u0431\u043e\u043a.\n\u041d\u043e \u0432\u0441\u0435\u0433\u0434\u0430 \u0434\u0430\u0451\u0442 \u0432\u0442\u043e\u0440\u043e\u0439 \u0448\u0430\u043d\u0441."

    const v7, 0x7f010b50

    const v8, 0x7f010b57

    const v9, 0x7f010b5d

    const-string v10, "launcher"

    const/4 v11, 0x1

    invoke-direct/range {v1 .. v13}, Lru/stalker/hub/HubActivity$Game;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;ZZZ)V

    const/4 v2, 0x0

    aput-object v1, v0, v2

    new-instance v3, Lru/stalker/hub/HubActivity$Game;

    const-string v1, "cop"

    .line 71
    invoke-static {v1}, Lru/stalker/hub/Skin;->accent(Ljava/lang/String;)I

    move-result v6

    const/4 v14, 0x1

    const/4 v15, 0x1

    const-string v4, "cop"

    const-string v5, "\u0417\u041e\u0412 \u041f\u0420\u0418\u041f\u042f\u0422\u0418"

    const-string v7, "\u0412\u042b\u0411\u0420\u041e\u0421 \u0411\u041b\u0418\u0417\u041a\u041e"

    const-string v8, "\u0417\u0430\u0442\u043e\u043d, \u042e\u043f\u0438\u0442\u0435\u0440, \u041f\u0440\u0438\u043f\u044f\u0442\u044c.\n\u041d\u0430\u0439\u0442\u0438, \u0447\u0442\u043e \u0441\u043b\u0443\u0447\u0438\u043b\u043e\u0441\u044c \u0441 \u0432\u0435\u0440\u0442\u043e\u043b\u0451\u0442\u0430\u043c\u0438."

    const v9, 0x7f010b4d

    const v10, 0x7f010b54

    const v11, 0x7f010b5a

    const-string v12, "launcher_cop"

    invoke-direct/range {v3 .. v15}, Lru/stalker/hub/HubActivity$Game;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;ZZZ)V

    const/4 v1, 0x1

    aput-object v3, v0, v1

    new-instance v4, Lru/stalker/hub/HubActivity$Game;

    const-string v3, "cs"

    .line 73
    invoke-static {v3}, Lru/stalker/hub/Skin;->accent(Ljava/lang/String;)I

    move-result v7

    const/16 v16, 0x1

    const-string v5, "cs"

    const-string v6, "\u0427\u0418\u0421\u0422\u041e\u0415 \u041d\u0415\u0411\u041e"

    const-string v8, "\u0412\u0421\u0401 \u041d\u0410\u0427\u0410\u041b\u041e\u0421\u042c \u0417\u0414\u0415\u0421\u042c"

    const-string v9, "\u0411\u043e\u043b\u043e\u0442\u0430, \u00ab\u0427\u0438\u0441\u0442\u043e\u0435 \u043d\u0435\u0431\u043e\u00bb\n\u0438 \u043f\u043e\u0433\u043e\u043d\u044f \u0437\u0430 \u0442\u0435\u043c, \u043a\u0442\u043e \u0434\u043e\u0448\u0451\u043b \u0434\u043e \u0446\u0435\u043d\u0442\u0440\u0430."

    const v10, 0x7f010b4e

    const v11, 0x7f010b55

    const v12, 0x7f010b5b

    const-string v13, "launcher_cs"

    const/4 v14, 0x0

    invoke-direct/range {v4 .. v16}, Lru/stalker/hub/HubActivity$Game;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;ZZZ)V

    const/4 v3, 0x2

    aput-object v4, v0, v3

    new-instance v5, Lru/stalker/hub/HubActivity$Game;

    const-string v3, "anomaly"

    .line 76
    invoke-static {v3}, Lru/stalker/hub/Skin;->accent(Ljava/lang/String;)I

    move-result v8

    const/16 v16, 0x0

    const/16 v17, 0x0

    const-string v6, "anomaly"

    const-string v7, "ANOMALY"

    const-string v9, "\u0412\u0421\u042f \u0417\u041e\u041d\u0410 \u0412 \u041e\u0414\u041d\u041e\u0419 \u0418\u0413\u0420\u0415"

    const-string v10, "\u0421\u0432\u043e\u0431\u043e\u0434\u043d\u0430\u044f \u0438\u0433\u0440\u0430 \u043f\u043e \u0432\u0441\u0435\u0439 \u0417\u043e\u043d\u0435.\n\u0412\u044b\u0436\u0438\u0432\u0430\u043d\u0438\u0435 \u0431\u0435\u0437 \u043f\u043e\u0431\u043b\u0430\u0436\u0435\u043a."

    const v11, 0x7f010b4c

    const v12, 0x7f010b53

    const v13, 0x7f010b59

    const-string v14, "launcher_anomaly"

    invoke-direct/range {v5 .. v17}, Lru/stalker/hub/HubActivity$Game;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;ZZZ)V

    const/4 v3, 0x3

    aput-object v5, v0, v3

    new-instance v6, Lru/stalker/hub/HubActivity$Game;

    const-string v3, "ns"

    .line 80
    invoke-static {v3}, Lru/stalker/hub/Skin;->accent(Ljava/lang/String;)I

    move-result v9

    const/16 v17, 0x1

    const/16 v18, 0x0

    const-string v7, "ns"

    const-string v8, "\u041d\u0410\u0420\u041e\u0414\u041d\u0410\u042f \u0421\u041e\u041b\u042f\u041d\u041a\u0410"

    const-string v10, "\u0417\u041e\u041d\u0410 \u0411\u0415\u0417 \u041a\u0420\u0410\u0401\u0412"

    const-string v11, "\u0422\u0440\u0438\u0434\u0446\u0430\u0442\u044c \u0432\u043e\u0441\u0435\u043c\u044c \u043b\u043e\u043a\u0430\u0446\u0438\u0439 \u0438 \u0441\u043e\u0442\u043d\u0438 \u0437\u0430\u0434\u0430\u043d\u0438\u0439.\n\u041b\u0435\u0433\u0435\u043d\u0434\u0430\u0440\u043d\u044b\u0439 \u043c\u043e\u0434 \u043d\u0430 \u00ab\u0422\u0435\u043d\u044c \u0427\u0435\u0440\u043d\u043e\u0431\u044b\u043b\u044f\u00bb."

    const v12, 0x7f010b4f

    const v13, 0x7f010b56

    const v14, 0x7f010b5c

    const-string v15, "launcher_ns"

    invoke-direct/range {v6 .. v18}, Lru/stalker/hub/HubActivity$Game;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;ZZZ)V

    const/4 v3, 0x4

    aput-object v6, v0, v3

    new-instance v7, Lru/stalker/hub/HubActivity$Game;

    const-string v3, "ts"

    .line 84
    invoke-static {v3}, Lru/stalker/hub/Skin;->accent(Ljava/lang/String;)I

    move-result v10

    const/16 v18, 0x1

    const/16 v19, 0x0

    const-string v8, "ts"

    const-string v9, "TRUE STALKER"

    const-string v11, "\u0417\u0410 \u041a\u041e\u0420\u0414\u041e\u041d"

    const-string v12, "\u041d\u043e\u0432\u044b\u0439 \u0441\u044e\u0436\u0435\u0442 \u043f\u043e\u0441\u043b\u0435 \u00ab\u0417\u043e\u0432\u0430 \u041f\u0440\u0438\u043f\u044f\u0442\u0438\u00bb.\n\u0422\u0440\u0438\u043d\u0430\u0434\u0446\u0430\u0442\u044c \u043b\u043e\u043a\u0430\u0446\u0438\u0439, \u043e\u0437\u0432\u0443\u0447\u043a\u0430 \u0438 \u043a\u0430\u0442\u0441\u0446\u0435\u043d\u044b."

    const v13, 0x7f010b51

    const v14, 0x7f010b58

    const v15, 0x7f010b5e

    const-string v16, "launcher_ts"

    const/16 v17, 0x0

    invoke-direct/range {v7 .. v19}, Lru/stalker/hub/HubActivity$Game;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;ZZZ)V

    const/4 v3, 0x5

    aput-object v7, v0, v3

    sput-object v0, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    .line 97
    const-string v13, "settings"

    const-string v14, "donate"

    const-string v8, "mp"

    const-string v9, "shop"

    const-string v10, "mods"

    const-string v11, "saves"

    const/4 v12, 0x0

    filled-new-array/range {v8 .. v14}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/HubActivity;->MENU_PLACES:[Ljava/lang/String;

    .line 99
    const-string v0, "sans-serif-condensed"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v1

    sput-object v1, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    .line 100
    invoke-static {v0, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v0

    sput-object v0, Lru/stalker/hub/HubActivity;->COND_REG:Landroid/graphics/Typeface;

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 52
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 103
    iput v0, p0, Lru/stalker/hub/HubActivity;->k:F

    const/4 v0, 0x0

    .line 118
    iput v0, p0, Lru/stalker/hub/HubActivity;->googleState:I

    .line 120
    sget-object v0, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    array-length v1, v0

    new-array v1, v1, [Lru/stalker/hub/HubActivity$Tile;

    iput-object v1, p0, Lru/stalker/hub/HubActivity;->tiles:[Lru/stalker/hub/HubActivity$Tile;

    const/4 v1, 0x7

    .line 121
    new-array v2, v1, [Landroid/view/View;

    iput-object v2, p0, Lru/stalker/hub/HubActivity;->menu:[Landroid/view/View;

    .line 122
    new-array v1, v1, [Lru/stalker/hub/PromoSlot;

    iput-object v1, p0, Lru/stalker/hub/HubActivity;->menuSlots:[Lru/stalker/hub/PromoSlot;

    .line 131
    new-instance v1, Lru/stalker/hub/HubActivity$1;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$1;-><init>(Lru/stalker/hub/HubActivity;)V

    iput-object v1, p0, Lru/stalker/hub/HubActivity;->promoTick:Ljava/lang/Runnable;

    const/4 v1, -0x1

    .line 146
    iput v1, p0, Lru/stalker/hub/HubActivity;->online:I

    iput v1, p0, Lru/stalker/hub/HubActivity;->today:I

    iput v1, p0, Lru/stalker/hub/HubActivity;->prizeFund:I

    .line 152
    array-length v0, v0

    invoke-static {v0, v1}, Lru/stalker/hub/HubActivity;->filled(II)[I

    move-result-object v0

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->playing:[I

    .line 155
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    .line 164
    new-instance v0, Lru/stalker/hub/HubActivity$2;

    invoke-direct {v0, p0}, Lru/stalker/hub/HubActivity$2;-><init>(Lru/stalker/hub/HubActivity;)V

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->newsRotate:Ljava/lang/Runnable;

    .line 171
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->afterImport:Ljava/util/List;

    .line 175
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->helpSkipped:Ljava/util/Set;

    .line 176
    new-instance v0, Lru/stalker/hub/HubActivity$3;

    invoke-direct {v0, p0}, Lru/stalker/hub/HubActivity$3;-><init>(Lru/stalker/hub/HubActivity;)V

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->helpTick:Ljava/lang/Runnable;

    .line 197
    new-instance v0, Lru/stalker/hub/HubActivity$4;

    invoke-direct {v0, p0}, Lru/stalker/hub/HubActivity$4;-><init>(Lru/stalker/hub/HubActivity;)V

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->onlineTick:Ljava/lang/Runnable;

    return-void
.end method

.method private applyGoogle()V
    .locals 3

    .line 380
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->google:Lru/stalker/hub/HubActivity$Pill;

    if-nez v0, :cond_0

    return-void

    .line 381
    :cond_0
    iget v1, p0, Lru/stalker/hub/HubActivity;->googleState:I

    if-nez v1, :cond_1

    const/16 v1, 0x8

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Lru/stalker/hub/HubActivity$Pill;->setVisibility(I)V

    .line 382
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->google:Lru/stalker/hub/HubActivity$Pill;

    iget v1, p0, Lru/stalker/hub/HubActivity;->googleState:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_2

    const-string v1, "\u0413\u0423\u0413\u041b"

    goto :goto_1

    :cond_2
    const-string v1, "\u0412\u041e\u0419\u0422\u0418"

    :goto_1
    invoke-virtual {v0, v1}, Lru/stalker/hub/HubActivity$Pill;->setText(Ljava/lang/String;)V

    return-void
.end method

.method private applyOnline()V
    .locals 8

    .line 552
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->content:Landroid/view/View;

    if-nez v0, :cond_0

    goto/16 :goto_7

    .line 555
    :cond_0
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->playing:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v3, v1, :cond_2

    aget v6, v0, v3

    if-ltz v6, :cond_1

    add-int/2addr v4, v6

    const/4 v5, 0x1

    :cond_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 556
    :cond_2
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->onlineNum:Landroid/widget/TextView;

    iget v1, p0, Lru/stalker/hub/HubActivity;->online:I

    if-ltz v1, :cond_3

    invoke-static {v1}, Lru/stalker/hub/HubActivity;->group(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1

    :cond_3
    const-string v1, "\u2014"

    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 557
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->onlineCap:Landroid/widget/TextView;

    iget v1, p0, Lru/stalker/hub/HubActivity;->online:I

    if-ltz v1, :cond_5

    .line 558
    const-string v3, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410 \u0412 \u0421\u0415\u0422\u0418"

    const-string v6, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u041e\u0412 \u0412 \u0421\u0415\u0422\u0418"

    .line 557
    const-string v7, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420 \u0412 \u0421\u0415\u0422\u0418"

    invoke-static {v1, v7, v3, v6}, Lru/stalker/hub/HubActivity;->plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v5, :cond_4

    .line 558
    invoke-static {v4}, Lru/stalker/hub/HubActivity;->group(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\n"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u0412 \u0418\u0413\u0420\u0415"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_2

    :cond_4
    const-string v3, ""

    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_5
    const-string v1, "\u0412 \u0417\u041e\u041d\u0415"

    .line 557
    :goto_3
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 559
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->onlineDay:Landroid/widget/TextView;

    iget v1, p0, Lru/stalker/hub/HubActivity;->today:I

    if-lez v1, :cond_6

    invoke-static {v1}, Lru/stalker/hub/HubActivity;->group(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0417\u0410 \u0421\u0423\u0422\u041a\u0418  \u203a"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_4

    :cond_6
    const-string v1, "\u0421\u041e\u041e\u0411\u0429\u0415\u0421\u0422\u0412\u041e  \u203a"

    :goto_4
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 561
    :goto_5
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->tiles:[Lru/stalker/hub/HubActivity$Tile;

    array-length v1, v0

    if-ge v2, v1, :cond_8

    aget-object v0, v0, v2

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->playing:[I

    array-length v3, v1

    if-ge v2, v3, :cond_7

    aget v1, v1, v2

    goto :goto_6

    :cond_7
    const/4 v1, -0x1

    :goto_6
    invoke-virtual {v0, v1}, Lru/stalker/hub/HubActivity$Tile;->setPlaying(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_5

    :cond_8
    :goto_7
    return-void
.end method

.method private applyPromo()V
    .locals 33

    move-object/from16 v0, p0

    .line 598
    const-string v1, "victims"

    iget-object v2, v0, Lru/stalker/hub/HubActivity;->content:Landroid/view/View;

    if-nez v2, :cond_0

    return-void

    .line 599
    :cond_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    .line 600
    sget-object v4, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    iget v5, v0, Lru/stalker/hub/HubActivity;->sel:I

    aget-object v4, v4, v5

    const/4 v6, 0x0

    .line 601
    :goto_0
    iget-object v7, v0, Lru/stalker/hub/HubActivity;->menuSlots:[Lru/stalker/hub/PromoSlot;

    array-length v7, v7

    const-string v9, "text"

    if-ge v6, v7, :cond_4

    .line 602
    iget-object v7, v4, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    sget-object v10, Lru/stalker/hub/HubActivity;->MENU_PLACES:[Ljava/lang/String;

    aget-object v10, v10, v6

    invoke-direct {v0, v7, v10, v2, v3}, Lru/stalker/hub/HubActivity;->promoFor(Ljava/lang/String;Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v7

    .line 603
    iget-object v10, v0, Lru/stalker/hub/HubActivity;->menuSlots:[Lru/stalker/hub/PromoSlot;

    aget-object v10, v10, v6

    if-eqz v10, :cond_3

    if-nez v7, :cond_1

    const/4 v8, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {v7, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_1
    if-nez v7, :cond_2

    iget v7, v4, Lru/stalker/hub/HubActivity$Game;->accent:I

    goto :goto_2

    :cond_2
    iget v9, v4, Lru/stalker/hub/HubActivity$Game;->accent:I

    invoke-static {v7, v9}, Lru/stalker/hub/HubActivity;->promoColor(Lorg/json/JSONObject;I)I

    move-result v7

    :goto_2
    invoke-virtual {v10, v8, v7}, Lru/stalker/hub/PromoSlot;->setPromo(Ljava/lang/String;I)V

    :cond_3
    add-int/lit8 v6, v6, 0x1

    goto :goto_0

    :cond_4
    const/4 v6, 0x0

    .line 605
    :goto_3
    iget-object v7, v0, Lru/stalker/hub/HubActivity;->tiles:[Lru/stalker/hub/HubActivity$Tile;

    array-length v7, v7

    if-ge v6, v7, :cond_6

    .line 606
    sget-object v7, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    aget-object v10, v7, v6

    iget-object v10, v10, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    const-string v11, "tile"

    invoke-direct {v0, v10, v11, v2, v3}, Lru/stalker/hub/HubActivity;->promoFor(Ljava/lang/String;Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v10

    .line 607
    iget-object v11, v0, Lru/stalker/hub/HubActivity;->tiles:[Lru/stalker/hub/HubActivity$Tile;

    aget-object v11, v11, v6

    if-eqz v10, :cond_5

    goto :goto_4

    :cond_5
    aget-object v10, v7, v6

    iget-object v10, v10, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    const-string v12, "shop"

    invoke-direct {v0, v10, v12, v2, v3}, Lru/stalker/hub/HubActivity;->promoFor(Ljava/lang/String;Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v10

    :goto_4
    aget-object v7, v7, v6

    iget v7, v7, Lru/stalker/hub/HubActivity$Game;->accent:I

    invoke-virtual {v11, v10, v7}, Lru/stalker/hub/HubActivity$Tile;->setBadge(Lorg/json/JSONObject;I)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    .line 609
    :cond_6
    invoke-virtual {v4}, Lru/stalker/hub/HubActivity$Game;->localOnly()Z

    move-result v6

    const/16 v7, 0x8

    if-eqz v6, :cond_7

    .line 610
    iget-object v1, v0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v2, v0, Lru/stalker/hub/HubActivity;->promoTick:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 611
    iget-object v1, v0, Lru/stalker/hub/HubActivity;->promoLine:Landroid/view/View;

    invoke-virtual {v1, v7}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 614
    :cond_7
    iget-object v6, v4, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    const-string v10, "social"

    invoke-direct {v0, v6, v10, v2, v3}, Lru/stalker/hub/HubActivity;->promoFor(Ljava/lang/String;Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v6

    .line 617
    iget-object v11, v0, Lru/stalker/hub/HubActivity;->legendNow:Lorg/json/JSONObject;

    const-string v12, "legend_on"

    const-string v13, "until"

    const-string v14, "state"

    const/4 v15, 0x1

    if-eqz v11, :cond_8

    const-string v8, "hunting"

    .line 616
    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    iget-object v8, v0, Lru/stalker/hub/HubActivity;->legendNow:Lorg/json/JSONObject;

    invoke-virtual {v8, v13}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v16

    cmp-long v8, v16, v2

    if-lez v8, :cond_8

    .line 617
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v8

    invoke-interface {v8, v12, v15}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v8

    if-eqz v8, :cond_8

    iget-object v8, v0, Lru/stalker/hub/HubActivity;->legendNow:Lorg/json/JSONObject;

    goto :goto_5

    :cond_8
    const/4 v8, 0x0

    .line 621
    :goto_5
    iget-object v11, v0, Lru/stalker/hub/HubActivity;->legendDay:Lorg/json/JSONObject;

    if-nez v11, :cond_9

    const/4 v5, 0x0

    const/16 v16, 0x0

    goto :goto_6

    :cond_9
    const/16 v16, 0x0

    const-string v5, "slots"

    invoke-virtual {v11, v5}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v5

    :goto_6
    move/from16 v11, v16

    const/4 v7, 0x0

    .line 622
    :goto_7
    const-string v15, "planned"

    move-object/from16 v18, v6

    const-string v6, "at"

    move-wide/from16 v19, v2

    if-eqz v5, :cond_d

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v11, v2, :cond_d

    .line 623
    invoke-virtual {v5, v11}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_c

    .line 624
    invoke-virtual {v2, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v15, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_c

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v21

    cmp-long v3, v21, v19

    if-gtz v3, :cond_a

    goto :goto_8

    :cond_a
    if-eqz v7, :cond_b

    .line 625
    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v21

    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v23

    cmp-long v3, v21, v23

    if-gez v3, :cond_c

    :cond_b
    move-object v7, v2

    :cond_c
    :goto_8
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v6, v18

    move-wide/from16 v2, v19

    goto :goto_7

    :cond_d
    if-eqz v5, :cond_e

    .line 627
    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-lez v2, :cond_e

    const/4 v2, 0x1

    goto :goto_9

    :cond_e
    move/from16 v2, v16

    :goto_9
    const-wide/16 v21, 0x0

    if-eqz v2, :cond_10

    if-nez v7, :cond_f

    goto :goto_a

    .line 628
    :cond_f
    invoke-virtual {v7, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    goto :goto_b

    :cond_10
    iget-object v3, v0, Lru/stalker/hub/HubActivity;->legendDay:Lorg/json/JSONObject;

    if-nez v3, :cond_11

    :goto_a
    move-wide/from16 v5, v21

    goto :goto_b

    :cond_11
    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    :goto_b
    if-nez v8, :cond_13

    cmp-long v3, v5, v19

    if-lez v3, :cond_13

    sub-long v23, v5, v19

    .line 629
    iget-object v3, v0, Lru/stalker/hub/HubActivity;->legendDay:Lorg/json/JSONObject;

    const-string v11, "announceMin"

    const/16 v14, 0x3c

    invoke-virtual {v3, v11, v14}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    move v11, v2

    int-to-long v2, v3

    const-wide/32 v25, 0xea60

    mul-long v2, v2, v25

    cmp-long v2, v23, v2

    if-gtz v2, :cond_14

    if-nez v11, :cond_12

    iget-object v2, v0, Lru/stalker/hub/HubActivity;->legendDay:Lorg/json/JSONObject;

    const-string v3, "today"

    .line 630
    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v15, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_14

    :cond_12
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v2, v12, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_14

    const/4 v2, 0x1

    goto :goto_c

    :cond_13
    move v11, v2

    :cond_14
    move/from16 v2, v16

    :goto_c
    if-eqz v11, :cond_15

    if-eqz v7, :cond_15

    .line 631
    const-string v3, "kind"

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/hub/HubActivity;->legendName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_d

    :cond_15
    const-string v3, "\u043a\u0440\u043e\u0432\u043e\u0441\u043e\u0441"

    .line 632
    :goto_d
    const-string v7, "pulse"

    const-string v11, "#E5322B"

    const-string v12, "anim"

    const-string v14, "color"

    if-nez v8, :cond_17

    if-eqz v2, :cond_16

    goto :goto_e

    :catch_0
    :cond_16
    move/from16 v23, v2

    :catch_1
    move-wide/from16 v24, v5

    goto :goto_10

    .line 634
    :cond_17
    :goto_e
    :try_start_0
    new-instance v15, Lorg/json/JSONObject;

    invoke-direct {v15}, Lorg/json/JSONObject;-><init>()V

    if-eqz v8, :cond_18

    const-string v23, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u041d\u0410 \u041e\u0425\u041e\u0422\u0415"
    :try_end_0
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_0} :catch_0

    move-object/from16 v24, v23

    move/from16 v23, v2

    move-object/from16 v2, v24

    move-wide/from16 v24, v5

    goto :goto_f

    :cond_18
    move/from16 v23, v2

    :try_start_1
    invoke-static {v5, v6}, Lru/stalker/hub/HubActivity;->hm(J)Ljava/lang/String;

    move-result-object v2
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_1

    move-wide/from16 v24, v5

    :try_start_2
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u0412 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_f
    invoke-virtual {v15, v9, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v14, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    invoke-virtual {v2, v12, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v6
    :try_end_2
    .catch Lorg/json/JSONException; {:try_start_2 .. :try_end_2} :catch_2

    goto :goto_11

    :catch_2
    :goto_10
    move-object/from16 v6, v18

    :goto_11
    if-nez v6, :cond_19

    .line 638
    iget v2, v0, Lru/stalker/hub/HubActivity;->prizeFund:I

    if-lez v2, :cond_19

    iget-object v5, v0, Lru/stalker/hub/HubActivity;->socialBadge:Lru/stalker/hub/PromoBadge;

    if-eqz v5, :cond_19

    invoke-static {v2}, Lru/stalker/hub/HubActivity;->group(I)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v15, "\u041f\u0420\u0418\u0417\u042b "

    invoke-direct {v6, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget v6, v4, Lru/stalker/hub/HubActivity$Game;->accent:I

    const/4 v15, 0x1

    invoke-virtual {v5, v2, v6, v15}, Lru/stalker/hub/PromoBadge;->set(Ljava/lang/String;II)V

    goto :goto_12

    .line 639
    :cond_19
    iget-object v2, v0, Lru/stalker/hub/HubActivity;->socialBadge:Lru/stalker/hub/PromoBadge;

    iget v5, v4, Lru/stalker/hub/HubActivity$Game;->accent:I

    invoke-static {v2, v6, v5}, Lru/stalker/hub/HubActivity;->showBadge(Lru/stalker/hub/PromoBadge;Lorg/json/JSONObject;I)V

    .line 642
    :goto_12
    iget-object v2, v0, Lru/stalker/hub/HubActivity;->helpNow:Lorg/json/JSONObject;

    if-nez v2, :cond_1a

    goto :goto_13

    :cond_1a
    iget-wide v5, v0, Lru/stalker/hub/HubActivity;->helpAt:J

    const-string v15, "left"

    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    move-wide/from16 v21, v5

    int-to-long v5, v2

    const-wide/16 v26, 0x3e8

    mul-long v5, v5, v26

    add-long v21, v21, v5

    :goto_13
    move-wide/from16 v5, v21

    .line 643
    iget-object v2, v0, Lru/stalker/hub/HubActivity;->helpNow:Lorg/json/JSONObject;

    const-string v15, "ends"

    move-object/from16 v18, v4

    const-string v4, "subtitle"

    move-object/from16 v21, v3

    const-string v3, ""

    move-object/from16 v22, v13

    const-string v13, "title"

    move-object/from16 v26, v1

    const-string v1, "place"

    if-eqz v2, :cond_1e

    cmp-long v27, v5, v19

    if-lez v27, :cond_1e

    move-object/from16 v27, v10

    .line 645
    :try_start_3
    const-string v10, "host"

    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 646
    iget-object v10, v0, Lru/stalker/hub/HubActivity;->helpNow:Lorg/json/JSONObject;
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_6

    move-object/from16 v28, v8

    :try_start_4
    const-string v8, "levelName"

    invoke-virtual {v10, v8, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 647
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_1b

    const-string v10, "null"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_1c

    :cond_1b
    const-string v8, "\u0417\u043e\u043d\u0430"

    .line 648
    :cond_1c
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10}, Lorg/json/JSONObject;-><init>()V
    :try_end_4
    .catch Lorg/json/JSONException; {:try_start_4 .. :try_end_4} :catch_4

    move-object/from16 v29, v3

    :try_start_5
    const-string v3, "\u041f\u041e\u0414\u041c\u041e\u0413\u0410"

    invoke-virtual {v10, v9, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v14, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    invoke-virtual {v3, v12, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    iget-object v10, v0, Lru/stalker/hub/HubActivity;->helpNow:Lorg/json/JSONObject;
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_5

    move-object/from16 v30, v7

    :try_start_6
    const-string v7, "game"

    .line 649
    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v10, v0, Lru/stalker/hub/HubActivity;->helpNow:Lorg/json/JSONObject;
    :try_end_6
    .catch Lorg/json/JSONException; {:try_start_6 .. :try_end_6} :catch_7

    move-object/from16 v31, v12

    :try_start_7
    const-string v12, "id"

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_7
    .catch Lorg/json/JSONException; {:try_start_7 .. :try_end_7} :catch_3

    move-object/from16 v32, v11

    :try_start_8
    const-string v11, "help:"

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ":"

    invoke-virtual {v12, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v3, v1, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v2, :cond_1d

    .line 650
    const-string v2, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440"

    goto :goto_14

    :cond_1d
    const-string v7, "nick"

    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_14
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " \u0437\u043e\u0432\u0451\u0442 \u043d\u0430 \u043f\u043e\u043c\u043e\u0449\u044c"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v13, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/hub/HubActivity;->helpNow:Lorg/json/JSONObject;

    const-string v7, "gameTitle"

    .line 651
    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u00b7 "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u00b7 \u0436\u043c\u0438, \u0447\u0442\u043e\u0431\u044b \u043f\u0440\u0438\u0439\u0442\u0438 \u0432 \u043e\u0442\u0440\u044f\u0434"

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2

    .line 652
    invoke-virtual {v2, v15, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_8
    .catch Lorg/json/JSONException; {:try_start_8 .. :try_end_8} :catch_8

    goto :goto_17

    :catch_3
    move-object/from16 v32, v11

    goto :goto_16

    :catch_4
    move-object/from16 v29, v3

    :catch_5
    move-object/from16 v30, v7

    goto :goto_15

    :catch_6
    move-object/from16 v29, v3

    move-object/from16 v30, v7

    move-object/from16 v28, v8

    goto :goto_15

    :cond_1e
    move-object/from16 v29, v3

    move-object/from16 v30, v7

    move-object/from16 v28, v8

    move-object/from16 v27, v10

    :catch_7
    :goto_15
    move-object/from16 v32, v11

    move-object/from16 v31, v12

    :catch_8
    :goto_16
    const/4 v2, 0x0

    :goto_17
    if-nez v2, :cond_21

    if-eqz v28, :cond_21

    move-object/from16 v8, v28

    .line 656
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 658
    :try_start_9
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    const-string v6, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u0414\u041d\u042f"

    invoke-virtual {v5, v9, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_9
    .catch Lorg/json/JSONException; {:try_start_9 .. :try_end_9} :catch_e

    move-object/from16 v6, v32

    :try_start_a
    invoke-virtual {v5, v14, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_a
    .catch Lorg/json/JSONException; {:try_start_a .. :try_end_a} :catch_d

    move-object/from16 v7, v30

    move-object/from16 v10, v31

    :try_start_b
    invoke-virtual {v5, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5
    :try_end_b
    .catch Lorg/json/JSONException; {:try_start_b .. :try_end_b} :catch_c

    move-object/from16 v11, v27

    :try_start_c
    invoke-virtual {v5, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v5

    const-string v12, "kind"

    .line 659
    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lru/stalker/hub/HubActivity;->legendName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12
    :try_end_c
    .catch Lorg/json/JSONException; {:try_start_c .. :try_end_c} :catch_a

    move-object/from16 v27, v2

    :try_start_d
    const-string v2, "nick"

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_d
    .catch Lorg/json/JSONException; {:try_start_d .. :try_end_d} :catch_9

    move-object/from16 v28, v1

    :try_start_e
    const-string v1, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430\u0440\u043d\u044b\u0439 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u043e\u0445\u043e\u0442\u0438\u0442\u0441\u044f \u043d\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v13, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v1, v26

    .line 660
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_20

    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    const-string v5, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440"

    const-string v12, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430"
    :try_end_e
    .catch Lorg/json/JSONException; {:try_start_e .. :try_end_e} :catch_b

    move-object/from16 v26, v13

    :try_start_f
    const-string v13, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432"

    invoke-static {v1, v5, v12, v13}, Lru/stalker/hub/HubActivity;->plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 661
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1f

    move-object/from16 v3, v29

    goto :goto_18

    :cond_1f
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, " \u00b7 "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_18
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u043d\u0430 \u0441\u0447\u0435\u0442\u0443 "

    invoke-virtual {v5, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_19

    :cond_20
    move-object/from16 v26, v13

    .line 660
    :goto_19
    invoke-virtual {v0, v4, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    move-object/from16 v1, v22

    .line 662
    invoke-virtual {v8, v1}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-virtual {v0, v15, v1, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_f
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_f} :catch_f

    goto :goto_1d

    :catch_9
    move-object/from16 v28, v1

    goto :goto_1a

    :catch_a
    move-object/from16 v28, v1

    move-object/from16 v27, v2

    :catch_b
    :goto_1a
    move-object/from16 v26, v13

    goto :goto_1c

    :catch_c
    move-object/from16 v28, v1

    move-object/from16 v26, v13

    move-object/from16 v11, v27

    goto :goto_1b

    :catch_d
    move-object/from16 v28, v1

    move-object/from16 v26, v13

    move-object/from16 v11, v27

    move-object/from16 v7, v30

    move-object/from16 v10, v31

    goto :goto_1b

    :catch_e
    :cond_21
    move-object/from16 v28, v1

    move-object/from16 v26, v13

    move-object/from16 v11, v27

    move-object/from16 v7, v30

    move-object/from16 v10, v31

    move-object/from16 v6, v32

    :goto_1b
    move-object/from16 v27, v2

    :catch_f
    :goto_1c
    move-object/from16 v2, v27

    :goto_1d
    if-nez v2, :cond_22

    if-eqz v23, :cond_22

    .line 667
    :try_start_10
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    const-string v1, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u0414\u041d\u042f"

    invoke-virtual {v0, v9, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v14, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    invoke-virtual {v0, v10, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_10
    .catch Lorg/json/JSONException; {:try_start_10 .. :try_end_10} :catch_12

    move-object/from16 v1, v28

    :try_start_11
    invoke-virtual {v0, v1, v11}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    .line 668
    invoke-static/range {v24 .. v25}, Lru/stalker/hub/HubActivity;->hm(J)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u041b\u0435\u0433\u0435\u043d\u0434\u0430\u0440\u043d\u044b\u0439 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-object/from16 v6, v21

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u0432\u044b\u0439\u0434\u0435\u0442 \u043d\u0430 \u043e\u0445\u043e\u0442\u0443 \u0432 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_11
    .catch Lorg/json/JSONException; {:try_start_11 .. :try_end_11} :catch_11

    move-object/from16 v5, v26

    :try_start_12
    invoke-virtual {v0, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0
    :try_end_12
    .catch Lorg/json/JSONException; {:try_start_12 .. :try_end_12} :catch_10

    move-object/from16 v3, p0

    :try_start_13
    iget-object v6, v3, Lru/stalker/hub/HubActivity;->legendDay:Lorg/json/JSONObject;

    const-string v7, "reward"

    const/16 v8, 0x3e8

    .line 669
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v6

    invoke-static {v6}, Lru/stalker/hub/HubActivity;->group(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0431\u0443\u0434\u044c \u0432 \u0438\u0433\u0440\u0435 \u2014 \u043e\u043d \u0432\u044b\u0431\u0435\u0440\u0435\u0442 \u043e\u0434\u043d\u043e\u0433\u043e \u0438\u0437 \u0432\u0430\u0441 \u00b7 +"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u0436\u0435\u0442\u043e\u043d\u043e\u0432"

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v4, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v0

    move-wide/from16 v6, v24

    .line 670
    invoke-virtual {v0, v15, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    move-result-object v0

    const-string v6, "soon"

    const/4 v7, 0x1

    invoke-virtual {v0, v6, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_13
    .catch Lorg/json/JSONException; {:try_start_13 .. :try_end_13} :catch_13

    goto :goto_1e

    :catch_10
    move-object/from16 v3, p0

    goto :goto_1e

    :catch_11
    move-object/from16 v3, p0

    move-object/from16 v5, v26

    goto :goto_1e

    :catch_12
    :cond_22
    move-object/from16 v3, p0

    move-object/from16 v5, v26

    move-object/from16 v1, v28

    .line 673
    :catch_13
    :goto_1e
    iget-object v0, v3, Lru/stalker/hub/HubActivity;->promoGames:Lorg/json/JSONObject;

    move-object/from16 v6, v18

    if-nez v0, :cond_23

    const/4 v0, 0x0

    goto :goto_1f

    :cond_23
    iget-object v7, v6, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    :goto_1f
    if-eqz v0, :cond_25

    move/from16 v7, v16

    .line 675
    :goto_20
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-ge v7, v8, :cond_25

    if-nez v2, :cond_25

    .line 676
    invoke-virtual {v0, v7}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    move-wide/from16 v11, v19

    .line 677
    invoke-static {v8, v11, v12}, Lru/stalker/hub/HubActivity;->livePromo(Lorg/json/JSONObject;J)Z

    move-result v13

    if-eqz v13, :cond_24

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v13}, Ljava/lang/String;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_24

    move-object v2, v8

    :cond_24
    add-int/lit8 v7, v7, 0x1

    move-wide/from16 v19, v11

    goto :goto_20

    .line 679
    :cond_25
    iget-object v0, v3, Lru/stalker/hub/HubActivity;->newsBanner:Lru/stalker/hub/HubNews$Item;

    if-eqz v0, :cond_28

    if-eqz v2, :cond_26

    iget-boolean v7, v3, Lru/stalker/hub/HubActivity;->newsTurn:Z

    if-eqz v7, :cond_28

    .line 681
    :cond_26
    :try_start_14
    iget-object v0, v0, Lru/stalker/hub/HubNews$Item;->title:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_27

    iget-object v0, v3, Lru/stalker/hub/HubActivity;->newsBanner:Lru/stalker/hub/HubNews$Item;

    iget-object v0, v0, Lru/stalker/hub/HubNews$Item;->body:Ljava/lang/String;

    const-string v7, "\n"

    const/4 v8, 0x2

    invoke-virtual {v0, v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v16

    goto :goto_21

    :cond_27
    iget-object v0, v3, Lru/stalker/hub/HubActivity;->newsBanner:Lru/stalker/hub/HubNews$Item;

    iget-object v0, v0, Lru/stalker/hub/HubNews$Item;->title:Ljava/lang/String;

    .line 682
    :goto_21
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "\u041d\u041e\u0412\u041e\u0421\u0422\u042c"

    invoke-virtual {v7, v9, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "#F2C14E"

    invoke-virtual {v7, v14, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "shine"

    invoke-virtual {v7, v10, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    const-string v8, "news"

    invoke-virtual {v7, v1, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    invoke-virtual {v7, v5, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v2
    :try_end_14
    .catch Lorg/json/JSONException; {:try_start_14 .. :try_end_14} :catch_14

    :catch_14
    :cond_28
    if-nez v2, :cond_29

    .line 686
    iget-object v0, v3, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, v3, Lru/stalker/hub/HubActivity;->promoTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 687
    iget-object v0, v3, Lru/stalker/hub/HubActivity;->promoLine:Landroid/view/View;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_29
    move-object/from16 v0, v29

    .line 690
    invoke-virtual {v2, v4, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 691
    iget-object v7, v3, Lru/stalker/hub/HubActivity;->promoText:Landroid/widget/TextView;

    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-eqz v8, :cond_2a

    move-object v4, v0

    goto :goto_22

    :cond_2a
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "  \u00b7  "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_22
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v7, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 692
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Lru/stalker/hub/HubActivity;->promoPlace:Ljava/lang/String;

    .line 693
    invoke-virtual {v2, v15}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v4

    iput-wide v4, v3, Lru/stalker/hub/HubActivity;->promoEnds:J

    .line 694
    const-string v1, "soon"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    iput-boolean v1, v3, Lru/stalker/hub/HubActivity;->promoSoon:Z

    .line 695
    iget-object v1, v3, Lru/stalker/hub/HubActivity;->promoTimer:Landroid/widget/TextView;

    iget v4, v6, Lru/stalker/hub/HubActivity$Game;->accent:I

    invoke-static {v2, v4}, Lru/stalker/hub/HubActivity;->promoColor(Lorg/json/JSONObject;I)I

    move-result v4

    const/4 v5, -0x1

    const/high16 v7, 0x3e800000    # 0.25f

    invoke-static {v4, v5, v7}, Lru/stalker/hub/Skin;->blend(IIF)I

    move-result v4

    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setTextColor(I)V

    .line 696
    iget-object v1, v3, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v4, v3, Lru/stalker/hub/HubActivity;->promoTick:Ljava/lang/Runnable;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 697
    iget-object v1, v3, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v4, v3, Lru/stalker/hub/HubActivity;->promoTick:Ljava/lang/Runnable;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 698
    invoke-virtual {v2, v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 699
    iget-object v1, v3, Lru/stalker/hub/HubActivity;->promoBadge:Lru/stalker/hub/PromoBadge;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    const/4 v8, 0x0

    goto :goto_23

    :cond_2b
    move-object v8, v2

    :goto_23
    iget v0, v6, Lru/stalker/hub/HubActivity$Game;->accent:I

    invoke-static {v1, v8, v0}, Lru/stalker/hub/HubActivity;->showBadge(Lru/stalker/hub/PromoBadge;Lorg/json/JSONObject;I)V

    .line 700
    iget-object v0, v3, Lru/stalker/hub/HubActivity;->promoLine:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/GradientDrawable;

    const/high16 v1, 0x3f800000    # 1.0f

    .line 701
    invoke-direct {v3, v1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v1

    const/4 v15, 0x1

    invoke-static {v15, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v4, v6, Lru/stalker/hub/HubActivity$Game;->accent:I

    invoke-static {v2, v4}, Lru/stalker/hub/HubActivity;->promoColor(Lorg/json/JSONObject;I)I

    move-result v2

    const v4, 0xffffff

    and-int/2addr v2, v4

    const/high16 v4, -0x67000000

    or-int/2addr v2, v4

    invoke-virtual {v0, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 702
    iget-object v0, v3, Lru/stalker/hub/HubActivity;->promoLine:Landroid/view/View;

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method private applyReserve()V
    .locals 4

    .line 1150
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->netState:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_3

    .line 1151
    :cond_0
    invoke-static {}, Lru/stalker/hub/Channel;->on()Z

    move-result v0

    .line 1152
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->netState:Landroid/widget/TextView;

    if-eqz v0, :cond_1

    const-string v2, "\u0427\u0415\u0420\u0415\u0417 \u042f\u041d\u0414\u0415\u041a\u0421"

    goto :goto_0

    :cond_1
    const-string v2, "\u041d\u0410\u041f\u0420\u042f\u041c\u0423\u042e"

    :goto_0
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1153
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->netState:Landroid/widget/TextView;

    const v2, -0x641f86

    if-eqz v0, :cond_2

    move v3, v2

    goto :goto_1

    :cond_2
    const v3, -0xf1320

    :goto_1
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1154
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->netIcon:Lru/stalker/hub/HubActivity$SignalBars;

    if-eqz v1, :cond_4

    if-eqz v0, :cond_3

    goto :goto_2

    :cond_3
    const v2, -0x171b28

    :goto_2
    invoke-virtual {v1, v2}, Lru/stalker/hub/HubActivity$SignalBars;->setColor(I)V

    :cond_4
    :goto_3
    return-void
.end method

.method private applyUpdate()V
    .locals 4

    .line 927
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->updatePill:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto :goto_1

    .line 928
    :cond_0
    invoke-static {p0}, Lru/stalker/soc/HubLinks;->update(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    .line 929
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->updatePill:Landroid/widget/TextView;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const/16 v3, 0x8

    goto :goto_0

    :cond_1
    move v3, v2

    :goto_0
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz v0, :cond_2

    .line 930
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->updatePill:Landroid/widget/TextView;

    aget-object v0, v0, v2

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041e\u0411\u041d\u041e\u0412\u041b\u0415\u041d\u0418\u0415  "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private askNotifications()V
    .locals 4

    .line 860
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_2

    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    const-string v2, "notif_asked"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 861
    :cond_0
    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-virtual {p0, v0}, Lru/stalker/hub/HubActivity;->checkSelfPermission(Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    .line 862
    :cond_1
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 863
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda40;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda40;-><init>(Lru/stalker/hub/HubActivity;)V

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    :goto_0
    return-void
.end method

.method private static blend(IIF)I
    .locals 5

    .line 1845
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v2, p2

    mul-float/2addr v1, v2

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, p2

    add-float/2addr v1, v3

    float-to-int v1, v1

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, p2

    add-float/2addr v3, v4

    float-to-int v3, v3

    .line 1846
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, v2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, p2

    add-float/2addr p0, p1

    float-to-int p0, p0

    .line 1845
    invoke-static {v0, v1, v3, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method private buildContent()Landroid/view/View;
    .locals 23

    move-object/from16 v0, p0

    .line 952
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v2, 0x1

    .line 953
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 954
    iget v3, v0, Lru/stalker/hub/HubActivity;->cutL:I

    const/high16 v4, 0x41b00000    # 22.0f

    invoke-direct {v0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    add-int/2addr v3, v5

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v6

    iget v7, v0, Lru/stalker/hub/HubActivity;->cutR:I

    invoke-direct {v0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    add-int/2addr v7, v4

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {v0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v8

    invoke-virtual {v1, v3, v6, v7, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 957
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v6, 0x0

    .line 958
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v7, 0x10

    .line 959
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 960
    new-instance v8, Landroid/widget/ImageView;

    invoke-direct {v8, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    const v9, 0x7f010b52

    .line 961
    invoke-virtual {v8, v9}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 962
    invoke-virtual {v8, v2}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 963
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x42080000    # 34.0f

    invoke-direct {v0, v10}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v10

    const/4 v11, -0x2

    invoke-direct {v9, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v8, -0xefeff0

    .line 964
    sget-object v9, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    const/high16 v10, 0x41280000    # 10.5f

    invoke-direct {v0, v10, v8, v9}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lru/stalker/hub/HubActivity;->updatePill:Landroid/widget/TextView;

    const v9, 0x3d75c28f    # 0.06f

    .line 965
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 966
    iget-object v8, v0, Lru/stalker/hub/HubActivity;->updatePill:Landroid/widget/TextView;

    invoke-direct {v0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v9

    const/high16 v10, 0x40a00000    # 5.0f

    invoke-direct {v0, v10}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v12

    invoke-direct {v0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v13

    invoke-direct {v0, v10}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v10

    invoke-virtual {v8, v9, v12, v13, v10}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 967
    new-instance v8, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v8}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 968
    invoke-direct {v0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v9

    int-to-float v9, v9

    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const v9, -0xd3eb2

    .line 969
    invoke-virtual {v8, v9}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 970
    iget-object v9, v0, Lru/stalker/hub/HubActivity;->updatePill:Landroid/widget/TextView;

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 971
    iget-object v8, v0, Lru/stalker/hub/HubActivity;->updatePill:Landroid/widget/TextView;

    const/16 v9, 0x8

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setVisibility(I)V

    .line 972
    iget-object v8, v0, Lru/stalker/hub/HubActivity;->updatePill:Landroid/widget/TextView;

    new-instance v9, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda4;

    invoke-direct {v9, v0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 973
    iget-object v8, v0, Lru/stalker/hub/HubActivity;->updatePill:Landroid/widget/TextView;

    invoke-direct {v0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v9

    invoke-static {v6, v9}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v3, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 976
    new-instance v8, Landroid/widget/HorizontalScrollView;

    invoke-direct {v8, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 977
    invoke-virtual {v8, v6}, Landroid/widget/HorizontalScrollView;->setHorizontalScrollBarEnabled(Z)V

    .line 978
    invoke-virtual {v8, v2}, Landroid/widget/HorizontalScrollView;->setFillViewport(Z)V

    .line 979
    invoke-virtual {v8, v2}, Landroid/widget/HorizontalScrollView;->setClipChildren(Z)V

    .line 980
    sget-object v9, Landroid/view/ViewOutlineProvider;->BOUNDS:Landroid/view/ViewOutlineProvider;

    invoke-virtual {v8, v9}, Landroid/widget/HorizontalScrollView;->setOutlineProvider(Landroid/view/ViewOutlineProvider;)V

    .line 981
    invoke-virtual {v8, v2}, Landroid/widget/HorizontalScrollView;->setClipToOutline(Z)V

    .line 982
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 983
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v10, 0x800015

    .line 984
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 985
    invoke-virtual {v9, v6}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 986
    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v13, 0x42200000    # 40.0f

    invoke-direct {v0, v13}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v14

    const/4 v15, -0x1

    invoke-direct {v12, v15, v14}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v8, v9, v12}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 987
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v14

    const/high16 v10, 0x3f800000    # 1.0f

    invoke-direct {v12, v6, v14, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v8, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 988
    const-string v21, "\u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418"

    const-string v22, "\u041f\u041e\u0416\u0415\u0420\u0422\u0412\u041e\u0412\u0410\u0422\u042c"

    const-string v16, "\u0421\u0415\u0422\u0415\u0412\u0410\u042f \u0418\u0413\u0420\u0410"

    const-string v17, "\u041c\u0410\u0413\u0410\u0417\u0418\u041d"

    const-string v18, "\u041c\u041e\u0414\u042b"

    const-string v19, "\u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u042f"

    const-string v20, "\u0423\u041f\u0420\u0410\u0412\u041b\u0415\u041d\u0418\u0415"

    filled-new-array/range {v16 .. v22}, [Ljava/lang/String;

    move-result-object v8

    .line 989
    const-string v21, "settings"

    const-string v22, "donate"

    const-string v16, "mp"

    const-string v17, "shop"

    const-string v18, "mods"

    const-string v19, "saves"

    const/16 v20, 0x0

    filled-new-array/range {v16 .. v22}, [Ljava/lang/String;

    move-result-object v12

    move v14, v6

    :goto_0
    const/4 v5, 0x7

    if-ge v14, v5, :cond_0

    .line 991
    aget-object v5, v12, v14

    .line 992
    aget-object v10, v8, v14

    invoke-direct {v0, v14, v10}, Lru/stalker/hub/HubActivity;->menuItem(ILjava/lang/String;)Landroid/widget/LinearLayout;

    move-result-object v10

    .line 994
    new-instance v4, Lru/stalker/hub/PromoSlot;

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v19

    move-object/from16 v7, v19

    check-cast v7, Landroid/widget/TextView;

    iget v2, v0, Lru/stalker/hub/HubActivity;->density:F

    iget v15, v0, Lru/stalker/hub/HubActivity;->k:F

    mul-float/2addr v2, v15

    invoke-direct {v4, v0, v10, v7, v2}, Lru/stalker/hub/PromoSlot;-><init>(Landroid/content/Context;Landroid/widget/LinearLayout;Landroid/widget/TextView;F)V

    .line 995
    iget-object v2, v0, Lru/stalker/hub/HubActivity;->menuSlots:[Lru/stalker/hub/PromoSlot;

    aput-object v4, v2, v14

    .line 996
    new-instance v2, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, v0, v5}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/hub/HubActivity;Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Lru/stalker/hub/PromoSlot;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 997
    iget-object v2, v0, Lru/stalker/hub/HubActivity;->menu:[Landroid/view/View;

    aput-object v4, v2, v14

    .line 998
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    invoke-direct {v2, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v14, v14, 0x1

    const/4 v2, 0x1

    const/high16 v4, 0x41400000    # 12.0f

    const/16 v7, 0x10

    const/high16 v10, 0x3f800000    # 1.0f

    const/4 v15, -0x1

    goto :goto_0

    .line 1000
    :cond_0
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1001
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v13}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v2, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1004
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1005
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 1006
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1007
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1008
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v5, 0x41e00000    # 28.0f

    invoke-direct {v0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    invoke-direct {v4, v11, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x40c00000    # 6.0f

    .line 1009
    invoke-direct {v0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1010
    invoke-direct {v0}, Lru/stalker/hub/HubActivity;->promoLineView()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v3, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1011
    new-instance v4, Landroid/widget/ImageView;

    invoke-direct {v4, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lru/stalker/hub/HubActivity;->title:Landroid/widget/ImageView;

    const/4 v7, 0x1

    .line 1012
    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setAdjustViewBounds(Z)V

    .line 1013
    iget-object v4, v0, Lru/stalker/hub/HubActivity;->title:Landroid/widget/ImageView;

    sget-object v7, Landroid/widget/ImageView$ScaleType;->FIT_START:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v4, v7}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1014
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1015
    iget-object v7, v0, Lru/stalker/hub/HubActivity;->title:Landroid/widget/ImageView;

    invoke-static {}, Lru/stalker/hub/HubActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v8

    invoke-virtual {v4, v7, v8}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1016
    sget-object v7, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    const/high16 v8, 0x42480000    # 50.0f

    const v9, -0xd111e

    invoke-direct {v0, v8, v9, v7}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lru/stalker/hub/HubActivity;->textTitle:Landroid/widget/TextView;

    const/16 v9, 0x10

    .line 1017
    invoke-virtual {v8, v9}, Landroid/widget/TextView;->setGravity(I)V

    .line 1018
    iget-object v8, v0, Lru/stalker/hub/HubActivity;->textTitle:Landroid/widget/TextView;

    const/high16 v9, 0x40800000    # 4.0f

    invoke-direct {v0, v9}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v10

    int-to-float v10, v10

    const/high16 v12, -0x1000000

    const/4 v13, 0x0

    invoke-virtual {v8, v10, v13, v13, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 1019
    iget-object v8, v0, Lru/stalker/hub/HubActivity;->textTitle:Landroid/widget/TextView;

    invoke-static {}, Lru/stalker/hub/HubActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v4, v8, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1020
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v10, 0x43a50000    # 330.0f

    invoke-direct {v0, v10}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v10

    const/high16 v12, 0x42600000    # 56.0f

    invoke-direct {v0, v12}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v14

    invoke-direct {v8, v10, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v4, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1021
    sget-object v4, Lru/stalker/hub/HubActivity;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v8, 0x41500000    # 13.0f

    const v10, -0x272b38

    invoke-direct {v0, v8, v10, v4}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lru/stalker/hub/HubActivity;->tagline:Landroid/widget/TextView;

    const v10, 0x3ea3d70a    # 0.32f

    .line 1022
    invoke-virtual {v8, v10}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1023
    iget-object v8, v0, Lru/stalker/hub/HubActivity;->tagline:Landroid/widget/TextView;

    const/high16 v10, 0x40e00000    # 7.0f

    invoke-direct {v0, v10}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v14

    invoke-static {v14, v6}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v3, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v8, 0x41600000    # 14.0f

    const v14, -0x171b28

    .line 1024
    invoke-direct {v0, v8, v14, v4}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v8

    iput-object v8, v0, Lru/stalker/hub/HubActivity;->desc:Landroid/widget/TextView;

    const v14, 0x3f8ccccd    # 1.1f

    .line 1025
    invoke-virtual {v8, v13, v14}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1026
    iget-object v8, v0, Lru/stalker/hub/HubActivity;->desc:Landroid/widget/TextView;

    const/high16 v13, 0x41100000    # 9.0f

    invoke-direct {v0, v13}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v14

    invoke-static {v14, v6}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v14

    invoke-virtual {v3, v8, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1027
    new-instance v8, Lru/stalker/hub/HubActivity$PlayButton;

    invoke-direct {v8, v0, v0}, Lru/stalker/hub/HubActivity$PlayButton;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;)V

    iput-object v8, v0, Lru/stalker/hub/HubActivity;->play:Lru/stalker/hub/HubActivity$PlayButton;

    .line 1028
    new-instance v14, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda6;

    invoke-direct {v14, v0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda6;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v8, v14}, Lru/stalker/hub/HubActivity$PlayButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1029
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v14, 0x435c0000    # 220.0f

    invoke-direct {v0, v14}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v14

    invoke-direct {v0, v12}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v12

    invoke-direct {v8, v14, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v12, 0x41400000    # 12.0f

    .line 1030
    invoke-direct {v0, v12}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1031
    invoke-direct {v0, v10}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v12

    neg-int v12, v12

    iput v12, v8, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1032
    iget-object v12, v0, Lru/stalker/hub/HubActivity;->play:Lru/stalker/hub/HubActivity$PlayButton;

    invoke-virtual {v3, v12, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1033
    new-instance v8, Landroid/widget/LinearLayout;

    invoke-direct {v8, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1034
    invoke-virtual {v8, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v12, 0x10

    .line 1035
    invoke-virtual {v8, v12}, Landroid/widget/LinearLayout;->setGravity(I)V

    const v12, -0x636774

    const/high16 v14, 0x41300000    # 11.0f

    .line 1036
    invoke-direct {v0, v14, v12, v4}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/hub/HubActivity;->status:Landroid/widget/TextView;

    .line 1037
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v4, -0x373b48

    .line 1038
    invoke-direct {v0, v14, v4, v7}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v4

    .line 1039
    const-string v7, "   \u00b7   \u0416\u0423\u0420\u041d\u0410\u041b \u203a"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1040
    invoke-direct {v0, v9}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    invoke-direct {v0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v12

    invoke-direct {v0, v9}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v14

    invoke-virtual {v4, v6, v7, v12, v14}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1041
    new-instance v7, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda7;

    invoke-direct {v7, v0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda7;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1042
    invoke-virtual {v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1043
    iput-object v4, v0, Lru/stalker/hub/HubActivity;->logLink:Landroid/view/View;

    const/high16 v4, 0x3f800000    # 1.0f

    .line 1044
    invoke-direct {v0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    invoke-static {v7, v4}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v3, v8, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1045
    invoke-direct {v0}, Lru/stalker/hub/HubActivity;->linksRow()Landroid/view/View;

    move-result-object v4

    iput-object v4, v0, Lru/stalker/hub/HubActivity;->links:Landroid/view/View;

    .line 1046
    invoke-direct {v0, v13}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    invoke-static {v7, v6}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1047
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const v7, 0x800013

    invoke-direct {v4, v11, v11, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1049
    invoke-direct {v0, v9}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    iput v7, v4, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1050
    invoke-virtual {v2, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1051
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1052
    invoke-virtual {v3, v6}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1053
    invoke-direct {v0}, Lru/stalker/hub/HubActivity;->communityCard()Landroid/view/View;

    move-result-object v4

    invoke-static {}, Lru/stalker/hub/HubActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {v3, v4, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1054
    new-instance v4, Lru/stalker/hub/PromoBadge;

    iget v7, v0, Lru/stalker/hub/HubActivity;->density:F

    iget v8, v0, Lru/stalker/hub/HubActivity;->k:F

    mul-float/2addr v7, v8

    invoke-direct {v4, v0, v7}, Lru/stalker/hub/PromoBadge;-><init>(Landroid/content/Context;F)V

    iput-object v4, v0, Lru/stalker/hub/HubActivity;->socialBadge:Lru/stalker/hub/PromoBadge;

    .line 1055
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const v7, 0x800035

    invoke-direct {v4, v11, v11, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v7, 0x41200000    # 10.0f

    .line 1056
    invoke-direct {v0, v7}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    neg-int v7, v7

    iput v7, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1057
    invoke-direct {v0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    neg-int v5, v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1058
    iget-object v5, v0, Lru/stalker/hub/HubActivity;->socialBadge:Lru/stalker/hub/PromoBadge;

    invoke-virtual {v3, v5, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1059
    invoke-virtual {v2, v6}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 1061
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-direct {v4, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v7, 0x1

    .line 1062
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1063
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1064
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v5, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1065
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v7, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v5, 0x41000000    # 8.0f

    .line 1066
    invoke-direct {v0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1067
    invoke-direct {v0}, Lru/stalker/hub/HubActivity;->netButton()Landroid/view/View;

    move-result-object v7

    invoke-virtual {v4, v7, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1068
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/high16 v7, 0x431c0000    # 156.0f

    invoke-direct {v0, v7}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    const v8, 0x800015

    invoke-direct {v3, v7, v11, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v2, v4, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1069
    iput-object v4, v0, Lru/stalker/hub/HubActivity;->community:Landroid/view/View;

    .line 1070
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    invoke-direct {v3, v7, v6, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1073
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1074
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1075
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    move v3, v6

    .line 1076
    :goto_1
    sget-object v4, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    array-length v7, v4

    if-ge v3, v7, :cond_3

    .line 1078
    new-instance v7, Lru/stalker/hub/HubActivity$Tile;

    aget-object v8, v4, v3

    invoke-direct {v7, v0, v0, v8}, Lru/stalker/hub/HubActivity$Tile;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;Lru/stalker/hub/HubActivity$Game;)V

    .line 1079
    new-instance v8, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda8;

    invoke-direct {v8, v0, v3}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda8;-><init>(Lru/stalker/hub/HubActivity;I)V

    invoke-virtual {v7, v8}, Lru/stalker/hub/HubActivity$Tile;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1080
    iget-object v8, v0, Lru/stalker/hub/HubActivity;->tiles:[Lru/stalker/hub/HubActivity$Tile;

    aput-object v7, v8, v3

    .line 1081
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x1

    const/high16 v11, 0x3f800000    # 1.0f

    invoke-direct {v8, v6, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    if-nez v3, :cond_1

    move v9, v6

    goto :goto_2

    .line 1082
    :cond_1
    invoke-direct {v0, v10}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v9

    :goto_2
    array-length v4, v4

    const/16 v19, 0x1

    add-int/lit8 v4, v4, -0x1

    if-ne v3, v4, :cond_2

    move v4, v6

    goto :goto_3

    :cond_2
    invoke-direct {v0, v10}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    :goto_3
    invoke-virtual {v8, v9, v6, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    .line 1083
    invoke-virtual {v2, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 1085
    :cond_3
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42a80000    # 84.0f

    invoke-direct {v0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    const/4 v7, -0x1

    invoke-direct {v3, v7, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1086
    invoke-direct {v0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1087
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1088
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setClipChildren(Z)V

    .line 1089
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->setClipToPadding(Z)V

    return-object v1
.end method

.method private buildRoot()Landroid/view/View;
    .locals 3

    .line 870
    new-instance v0, Lru/stalker/hub/HubActivity$6;

    invoke-direct {v0, p0, p0}, Lru/stalker/hub/HubActivity$6;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    const/high16 v1, -0x1000000

    .line 877
    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 878
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->hero:Landroid/widget/ImageView;

    .line 879
    sget-object v1, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 880
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->hero:Landroid/widget/ImageView;

    invoke-static {}, Lru/stalker/hub/HubActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 881
    new-instance v0, Lru/stalker/hub/HubActivity$Shade;

    invoke-direct {v0, p0}, Lru/stalker/hub/HubActivity$Shade;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->shade:Lru/stalker/hub/HubActivity$Shade;

    .line 882
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/hub/HubActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 883
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda37;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda37;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 898
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->hero:Landroid/widget/ImageView;

    sget-object v1, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    iget v2, p0, Lru/stalker/hub/HubActivity;->sel:I

    aget-object v1, v1, v2

    iget v1, v1, Lru/stalker/hub/HubActivity$Game;->hero:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 899
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method private closeReserve()V
    .locals 2

    .line 1280
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->reservePanel:Landroid/view/View;

    if-nez v0, :cond_0

    return-void

    .line 1281
    :cond_0
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    const/4 v0, 0x0

    .line 1282
    iput-object v0, p0, Lru/stalker/hub/HubActivity;->reservePanel:Landroid/view/View;

    .line 1283
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyReserve()V

    return-void
.end method

.method private communityCard()Landroid/view/View;
    .locals 7

    .line 1413
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1414
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1415
    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v3

    const/high16 v4, 0x41300000    # 11.0f

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v2

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1416
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v3, -0x29f3f0f4

    .line 1417
    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v3, 0x41400000    # 12.0f

    .line 1418
    invoke-direct {p0, v3}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v3, 0x3f800000    # 1.0f

    .line 1419
    invoke-direct {p0, v3}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v3

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    const v4, 0x33ffffff

    invoke-virtual {v2, v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1420
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1421
    sget-object v2, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    const/high16 v3, 0x41800000    # 16.0f

    const v4, -0xf1320

    invoke-direct {p0, v3, v4, v2}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    .line 1422
    const-string v4, "\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u042b"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1423
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v3, 0x41f00000    # 30.0f

    const v4, -0x7300c6

    .line 1424
    invoke-direct {p0, v3, v4, v2}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lru/stalker/hub/HubActivity;->onlineNum:Landroid/widget/TextView;

    .line 1425
    const-string v4, "\u2014"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1426
    iget-object v3, p0, Lru/stalker/hub/HubActivity;->onlineNum:Landroid/widget/TextView;

    const/high16 v4, 0x40800000    # 4.0f

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    const/4 v5, 0x0

    invoke-static {v4, v5}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v3, -0x473750

    .line 1427
    sget-object v4, Lru/stalker/hub/HubActivity;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v6, 0x41280000    # 10.5f

    invoke-direct {p0, v6, v3, v4}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, p0, Lru/stalker/hub/HubActivity;->onlineCap:Landroid/widget/TextView;

    .line 1428
    const-string v4, "\u0412 \u0417\u041e\u041d\u0415"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1429
    iget-object v3, p0, Lru/stalker/hub/HubActivity;->onlineCap:Landroid/widget/TextView;

    const/4 v4, 0x0

    const v6, 0x3f8ccccd    # 1.1f

    invoke-virtual {v3, v4, v6}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1430
    iget-object v3, p0, Lru/stalker/hub/HubActivity;->onlineCap:Landroid/widget/TextView;

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    invoke-static {v4, v5}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1431
    new-instance v3, Lru/stalker/hub/HubActivity$Radar;

    invoke-direct {v3, p0, p0}, Lru/stalker/hub/HubActivity$Radar;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;)V

    iput-object v3, p0, Lru/stalker/hub/HubActivity;->radar:Lru/stalker/hub/HubActivity$Radar;

    .line 1432
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v4, 0x42a80000    # 84.0f

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1433
    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/high16 v1, 0x41000000    # 8.0f

    .line 1434
    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1435
    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v1

    iput v1, v3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1436
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->radar:Lru/stalker/hub/HubActivity$Radar;

    invoke-virtual {v0, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x41200000    # 10.0f

    const v3, -0x575b68

    .line 1437
    invoke-direct {p0, v1, v3, v2}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/hub/HubActivity;->onlineDay:Landroid/widget/TextView;

    .line 1438
    const-string v2, "\u0421\u041e\u041e\u0411\u0429\u0415\u0421\u0422\u0412\u041e  \u203a"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1439
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->onlineDay:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1440
    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda22;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda22;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object v0
.end method

.method private controlsMenu(Landroid/view/View;)V
    .locals 6

    .line 363
    new-instance v0, Landroid/widget/PopupMenu;

    invoke-direct {v0, p0, p1}, Landroid/widget/PopupMenu;-><init>(Landroid/content/Context;Landroid/view/View;)V

    .line 364
    const-string p1, "\u041f\u043e\u043c\u043e\u0449\u044c \u0432 \u043d\u0430\u0432\u0435\u0434\u0435\u043d\u0438\u0438"

    const-string v1, "\u0413\u0435\u0439\u043c\u043f\u0430\u0434"

    const-string v2, "\u0421\u0445\u0435\u043c\u044b \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u044f"

    const-string v3, "\u0420\u0435\u0434\u0430\u043a\u0442\u043e\u0440 \u043a\u043d\u043e\u043f\u043e\u043a"

    filled-new-array {v2, v3, p1, v1}, [Ljava/lang/String;

    move-result-object p1

    .line 365
    const-string v1, "aim"

    const-string v2, "gamepad"

    const-string v3, "controls"

    const-string v4, "buttons"

    filled-new-array {v3, v4, v1, v2}, [Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    const/4 v4, 0x4

    if-ge v3, v4, :cond_0

    .line 366
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->getMenu()Landroid/view/Menu;

    move-result-object v4

    aget-object v5, p1, v3

    invoke-interface {v4, v2, v3, v3, v5}, Landroid/view/Menu;->add(IIILjava/lang/CharSequence;)Landroid/view/MenuItem;

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 367
    :cond_0
    new-instance p1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda21;

    invoke-direct {p1, p0, v1}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda21;-><init>(Lru/stalker/hub/HubActivity;[Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Landroid/widget/PopupMenu;->setOnMenuItemClickListener(Landroid/widget/PopupMenu$OnMenuItemClickListener;)V

    .line 368
    invoke-virtual {v0}, Landroid/widget/PopupMenu;->show()V

    return-void
.end method

.method private fetchGoogle()V
    .locals 3

    .line 372
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/hub/HubActivity;)V

    const-string v2, "hub-google"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 376
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private fetchNews()V
    .locals 2

    .line 754
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/hub/HubActivity;->newsAt:J

    .line 755
    sget-object v0, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    iget v1, p0, Lru/stalker/hub/HubActivity;->sel:I

    aget-object v0, v0, v1

    iget-object v0, v0, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-static {p0, v0}, Lru/stalker/hub/HubNews;->playerGames(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda23;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda23;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-static {p0, v0, v1}, Lru/stalker/hub/HubNews;->fetchAsync(Landroid/content/Context;Ljava/util/List;Ljava/util/function/Consumer;)V

    return-void
.end method

.method private fetchOnline()V
    .locals 3

    .line 509
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/hub/HubActivity;)V

    const-string v2, "hub-online"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 528
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static filled(II)[I
    .locals 0

    .line 154
    new-array p0, p0, [I

    invoke-static {p0, p1}, Ljava/util/Arrays;->fill([II)V

    return-object p0
.end method

.method private gameDir(Lru/stalker/hub/HubActivity$Game;)Ljava/io/File;
    .locals 2

    .line 398
    iget-object p1, p1, Lru/stalker/hub/HubActivity$Game;->prefs:Ljava/lang/String;

    const/4 v0, 0x4

    invoke-virtual {p0, p1, v0}, Lru/stalker/hub/HubActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    const-string v0, "game_dir"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 399
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    :goto_0
    if-eqz v0, :cond_1

    .line 400
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_1

    return-object v0

    :cond_1
    return-object v1
.end method

.method private gameIntent(Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    .line 282
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "ru.stalker."

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".LauncherActivity"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClassName(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "hub"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    return-object p1
.end method

.method static gameOf(Ljava/lang/String;)Lru/stalker/hub/HubActivity$Game;
    .locals 6

    .line 393
    sget-object v0, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    iget-object v5, v4, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-virtual {v5, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    return-object v4

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 394
    :cond_1
    sget-object p0, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    aget-object p0, p0, v2

    return-object p0
.end method

.method private gammaText(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    .line 441
    const-string v0, "gamma"

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->gameOf(Ljava/lang/String;)Lru/stalker/hub/HubActivity$Game;

    move-result-object v0

    iget-object v0, v0, Lru/stalker/hub/HubActivity$Game;->prefs:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Lru/stalker/hub/HubActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "game_lang"

    const-string v2, "rus"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "eng"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    return-object p1

    .line 442
    :cond_0
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->gammaEnglish:Lorg/json/JSONObject;

    if-nez v0, :cond_3

    .line 443
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "gamma/i18n/hub_en.json"

    invoke-virtual {v0, v1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 444
    :try_start_1
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1}, Ljava/io/ByteArrayOutputStream;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v2, 0x400

    .line 445
    :try_start_2
    new-array v2, v2, [B

    .line 446
    :goto_0
    invoke-virtual {v0, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 447
    :cond_1
    new-instance v2, Lorg/json/JSONObject;

    const-string v3, "UTF-8"

    invoke-virtual {v1, v3}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Lru/stalker/hub/HubActivity;->gammaEnglish:Lorg/json/JSONObject;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 448
    :try_start_3
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    if-eqz v0, :cond_3

    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    goto :goto_3

    :catchall_0
    move-exception v2

    .line 443
    :try_start_5
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw v2
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v1

    if-eqz v0, :cond_2

    :try_start_7
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    goto :goto_2

    :catchall_3
    move-exception v0

    :try_start_8
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_2
    :goto_2
    throw v1
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_0

    .line 449
    :catch_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->gammaEnglish:Lorg/json/JSONObject;

    .line 452
    :cond_3
    :goto_3
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->gammaEnglish:Lorg/json/JSONObject;

    invoke-virtual {v0, p1, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static gb(J)Ljava/lang/String;
    .locals 3

    .line 437
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide v1, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2e

    const/16 v0, 0x2c

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static getJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 7

    const/4 v0, 0x0

    .line 534
    :try_start_0
    invoke-static {p0}, Lru/stalker/hub/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/16 v1, 0x1f40

    .line 535
    :try_start_1
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x2710

    .line 536
    invoke-virtual {p0, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 537
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    const/16 v2, 0xc8

    if-eq v1, v2, :cond_1

    if-eqz p0, :cond_0

    .line 547
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-object v0

    .line 538
    :cond_1
    :try_start_2
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 539
    :try_start_3
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v2}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v3, 0x4000

    .line 540
    new-array v3, v3, [B

    .line 541
    :goto_0
    invoke-virtual {v1, v3}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_2

    const/4 v5, 0x0

    invoke-virtual {v2, v3, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 542
    :cond_2
    new-instance v3, Lorg/json/JSONObject;

    const-string v4, "UTF-8"

    invoke-virtual {v2, v4}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v3, v2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-eqz v1, :cond_3

    .line 543
    :try_start_4
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_3
    if-eqz p0, :cond_4

    .line 547
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_4
    return-object v3

    :catchall_0
    move-exception v2

    if-eqz v1, :cond_5

    .line 538
    :try_start_5
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception v1

    :try_start_6
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_5
    :goto_1
    throw v2
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_1
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catchall_2
    move-exception v0

    goto :goto_2

    :catchall_3
    move-exception p0

    move-object v6, v0

    move-object v0, p0

    move-object p0, v6

    :goto_2
    if-eqz p0, :cond_6

    .line 547
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 548
    :cond_6
    throw v0

    :catch_0
    move-object p0, v0

    :catch_1
    if-eqz p0, :cond_7

    .line 547
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    return-object v0
.end method

.method private static group(I)Ljava/lang/String;
    .locals 4

    .line 1833
    invoke-static {p0}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2710

    .line 1834
    const-string v2, " "

    const/4 v3, 0x0

    if-lt p0, v1, :cond_0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result p0

    add-int/lit8 p0, p0, -0x3

    invoke-virtual {v0, v3, p0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x3

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/16 v1, 0x3e8

    if-lt p0, v1, :cond_1

    invoke-virtual {v0, v3}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method private helpClick(Ljava/lang/String;)V
    .locals 4

    .line 304
    const-string v0, ":"

    invoke-virtual {p1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 305
    array-length v0, p1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    const/4 v0, 0x1

    aget-object v1, p1, v0

    const-string v2, "soc|cop|cs"

    invoke-virtual {v1, v2}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    .line 308
    :try_start_0
    aget-object v1, p1, v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 312
    aget-object v2, p1, v0

    invoke-static {v2}, Lru/stalker/hub/HubActivity;->gameOf(Ljava/lang/String;)Lru/stalker/hub/HubActivity$Game;

    move-result-object v2

    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->gameDir(Lru/stalker/hub/HubActivity$Game;)Ljava/io/File;

    move-result-object v2

    if-nez v2, :cond_1

    .line 313
    const-string p1, "\u0421\u043d\u0430\u0447\u0430\u043b\u0430 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u044d\u0442\u0443 \u0438\u0433\u0440\u0443 \u2014 \u0441\u0438\u0433\u043d\u0430\u043b \u0438\u0437 \u043d\u0435\u0451"

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    .line 316
    :cond_1
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->helpSkipped:Ljava/util/Set;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v2, 0x0

    .line 317
    iput-object v2, p0, Lru/stalker/hub/HubActivity;->helpNow:Lorg/json/JSONObject;

    .line 318
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyPromo()V

    .line 319
    aget-object p1, p1, v0

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->gameIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "help_id"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->launch(Landroid/content/Intent;)V

    :catch_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static hm(J)Ljava/lang/String;
    .locals 3

    .line 706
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

.method private immersive()V
    .locals 5

    .line 1860
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    .line 1861
    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 1862
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    const/16 v3, 0x1e

    if-lt v1, v2, :cond_1

    .line 1863
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v3, :cond_0

    const/4 v1, 0x3

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 1865
    :goto_0
    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 1866
    iget v4, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    if-eq v4, v1, :cond_1

    .line 1867
    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->layoutInDisplayCutoutMode:I

    .line 1868
    invoke-virtual {v0, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1869
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->requestApplyInsets()V

    .line 1872
    :cond_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v1, v3, :cond_3

    const/4 v1, 0x0

    .line 1873
    invoke-virtual {v0, v1}, Landroid/view/Window;->setDecorFitsSystemWindows(Z)V

    .line 1874
    invoke-virtual {v0}, Landroid/view/Window;->getInsetsController()Landroid/view/WindowInsetsController;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 1876
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result v1

    invoke-static {}, Landroid/view/WindowInsets$Type;->navigationBars()I

    move-result v2

    or-int/2addr v1, v2

    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->hide(I)V

    const/4 v1, 0x2

    .line 1877
    invoke-interface {v0, v1}, Landroid/view/WindowInsetsController;->setSystemBarsBehavior(I)V

    :cond_2
    return-void

    .line 1880
    :cond_3
    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x1706

    invoke-virtual {v0, v1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void
.end method

.method private indexOf(Ljava/lang/String;)I
    .locals 4

    const/4 v0, 0x0

    move v1, v0

    .line 1811
    :goto_0
    sget-object v2, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    array-length v3, v2

    if-ge v1, v3, :cond_1

    aget-object v2, v2, v1

    iget-object v2, v2, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return v0
.end method

.method static synthetic lambda$showReserve$31(Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1255
    invoke-static {}, Lru/stalker/hub/Channel;->on()Z

    move-result p2

    if-eqz p2, :cond_0

    const/4 p2, 0x0

    invoke-static {p2}, Lru/stalker/hub/Channel;->set(Z)V

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$showReserve$32(Ljava/lang/Runnable;Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1256
    invoke-static {}, Lru/stalker/hub/Channel;->on()Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x1

    invoke-static {p2}, Lru/stalker/hub/Channel;->set(Z)V

    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$showReserve$33(Ljava/lang/Runnable;Landroid/view/View;)V
    .locals 0

    .line 1257
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method private launch(Landroid/content/Intent;)V
    .locals 1

    .line 344
    iget-boolean v0, p0, Lru/stalker/hub/HubActivity;->importing:Z

    if-nez v0, :cond_0

    .line 345
    invoke-virtual {p0, p1}, Lru/stalker/hub/HubActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 348
    :cond_0
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->afterImport:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 349
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->afterImport:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 350
    const-string p1, "\u041f\u0435\u0440\u0435\u043d\u043e\u0441\u0438\u043c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0438\u0437 \u043f\u0440\u0435\u0436\u043d\u0438\u0445 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u043e\u0432\u2026"

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private static legendName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 500
    const-string p0, ""

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "pseudogiant"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_1
    const-string v0, "controller"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_2
    const-string v0, "burer"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 504
    const-string p0, "\u043a\u0440\u043e\u0432\u043e\u0441\u043e\u0441"

    return-object p0

    .line 503
    :pswitch_0
    const-string p0, "\u043f\u0441\u0435\u0432\u0434\u043e\u0433\u0438\u0433\u0430\u043d\u0442"

    return-object p0

    .line 502
    :pswitch_1
    const-string p0, "\u043a\u043e\u043d\u0442\u0440\u043e\u043b\u0451\u0440"

    return-object p0

    .line 501
    :pswitch_2
    const-string p0, "\u0431\u044e\u0440\u0435\u0440"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x59be76c -> :sswitch_2
        0x25fe639c -> :sswitch_1
        0x472b0ec7 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private linksRow()Landroid/view/View;
    .locals 5

    .line 1095
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1096
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1097
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1098
    new-instance v2, Lru/stalker/hub/HubActivity$Pill;

    const-string v3, "\u0412\u041a\u041e\u041d\u0422\u0410\u041a\u0422\u0415"

    invoke-direct {v2, p0, p0, v1, v3}, Lru/stalker/hub/HubActivity$Pill;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;ILjava/lang/String;)V

    .line 1099
    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda11;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda11;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v2, v1}, Lru/stalker/hub/HubActivity$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1100
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42000000    # 32.0f

    invoke-direct {p0, v3}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v3

    const/4 v4, -0x2

    invoke-direct {v1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1101
    new-instance v1, Lru/stalker/hub/HubActivity$Pill;

    const/4 v2, 0x1

    const-string v3, "\u0422\u0415\u041b\u0415\u0413\u0420\u0410\u041c"

    invoke-direct {v1, p0, p0, v2, v3}, Lru/stalker/hub/HubActivity$Pill;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;ILjava/lang/String;)V

    .line 1102
    new-instance v2, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda12;

    invoke-direct {v2, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/hub/HubActivity$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1103
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->pillLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1104
    new-instance v1, Lru/stalker/hub/HubActivity$Pill;

    const/4 v2, 0x2

    const-string v3, "\u0412\u041e\u0419\u0422\u0418"

    invoke-direct {v1, p0, p0, v2, v3}, Lru/stalker/hub/HubActivity$Pill;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;ILjava/lang/String;)V

    iput-object v1, p0, Lru/stalker/hub/HubActivity;->google:Lru/stalker/hub/HubActivity$Pill;

    .line 1105
    new-instance v2, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda13;

    invoke-direct {v2, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda13;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/hub/HubActivity$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1106
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->google:Lru/stalker/hub/HubActivity$Pill;

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->pillLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1107
    new-instance v1, Lru/stalker/hub/HubActivity$Pill;

    const/4 v2, 0x3

    invoke-static {}, Lru/stalker/soc/HubLinks;->siteName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, p0, p0, v2, v3}, Lru/stalker/hub/HubActivity$Pill;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;ILjava/lang/String;)V

    .line 1108
    new-instance v2, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda14;

    invoke-direct {v2, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda14;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/hub/HubActivity$Pill;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1109
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->pillLp()Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1110
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyGoogle()V

    return-object v0
.end method

.method private static livePromo(Lorg/json/JSONObject;J)Z
    .locals 3

    if-eqz p0, :cond_0

    .line 567
    const-string v0, "ends"

    const-wide v1, 0x7fffffffffffffffL

    invoke-virtual {p0, v0, v1, v2}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v0

    cmp-long p0, v0, p1

    if-lez p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method private markOption(Landroid/view/View;Z)V
    .locals 6

    .line 1317
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v1, 0x41200000    # 10.0f

    .line 1318
    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_0

    const v1, 0x26f2c14e

    goto :goto_0

    :cond_0
    const v1, 0x14ffffff

    .line 1319
    :goto_0
    invoke-virtual {v0, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v1, 0x40000000    # 2.0f

    if-eqz p2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    .line 1320
    :goto_1
    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v2

    const/4 v3, 0x1

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    const v4, -0xd3eb2

    if-eqz p2, :cond_2

    move v5, v4

    goto :goto_2

    :cond_2
    const v5, 0x33ffffff

    :goto_2
    invoke-virtual {v0, v2, v5}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1321
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1322
    const-string v0, "dot"

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object p1

    .line 1323
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1324
    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz p2, :cond_3

    move v2, v4

    goto :goto_3

    :cond_3
    const/4 v2, 0x0

    .line 1325
    :goto_3
    invoke-virtual {v0, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1326
    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v1

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-eqz p2, :cond_4

    goto :goto_4

    :cond_4
    const v4, -0x7f000001

    :goto_4
    invoke-virtual {v0, v1, v4}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1327
    invoke-virtual {p1, v0}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method private static match()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 1850
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private menuItem(ILjava/lang/String;)Landroid/widget/LinearLayout;
    .locals 5

    .line 1394
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1395
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1396
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 1397
    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v3

    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v2

    invoke-virtual {v0, v3, v1, v2, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1398
    new-instance v2, Lru/stalker/hub/HubActivity$Icon;

    invoke-direct {v2, p0, p0, p1}, Lru/stalker/hub/HubActivity$Icon;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;I)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x41880000    # 17.0f

    invoke-direct {p0, v3}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    invoke-direct {p0, v3}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v3

    invoke-direct {p1, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const p1, -0x171b28

    .line 1399
    sget-object v2, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    const/high16 v3, 0x41380000    # 11.5f

    invoke-direct {p0, v3, p1, v2}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1400
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x3d23d70a    # 0.04f

    .line 1401
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/4 p2, 0x1

    .line 1402
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 p2, 0x40400000    # 3.0f

    .line 1403
    invoke-direct {p0, p2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result p2

    int-to-float p2, p2

    const/4 v2, 0x0

    const/high16 v3, -0x34000000    # -3.3554432E7f

    invoke-virtual {p1, p2, v2, v2, v3}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/high16 p2, 0x40c00000    # 6.0f

    .line 1404
    invoke-direct {p0, p2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v2

    invoke-static {v1, v2}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1405
    new-instance p1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {p1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1406
    invoke-direct {p0, p2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1407
    invoke-virtual {p1, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1408
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private netButton()Landroid/view/View;
    .locals 9

    .line 1118
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1119
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1120
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 1121
    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v3

    const/high16 v4, 0x41000000    # 8.0f

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    const/high16 v6, 0x41200000    # 10.0f

    invoke-direct {p0, v6}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v6

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    invoke-virtual {v0, v3, v5, v6, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1122
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v4, -0x29f3f0f4

    .line 1123
    invoke-virtual {v3, v4}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1124
    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v3, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v2, 0x3f800000    # 1.0f

    .line 1125
    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    const v6, 0x33ffffff

    invoke-virtual {v3, v4, v6}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1126
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1127
    new-instance v3, Lru/stalker/hub/HubActivity$SignalBars;

    invoke-direct {v3, p0, p0}, Lru/stalker/hub/HubActivity$SignalBars;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;)V

    iput-object v3, p0, Lru/stalker/hub/HubActivity;->netIcon:Lru/stalker/hub/HubActivity$SignalBars;

    .line 1128
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x41b00000    # 22.0f

    invoke-direct {p0, v6}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v6

    const/high16 v7, 0x41a00000    # 20.0f

    invoke-direct {p0, v7}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1129
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1130
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1131
    sget-object v4, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    const/high16 v6, 0x41180000    # 9.5f

    const v7, -0x575b68

    invoke-direct {p0, v6, v7, v4}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    .line 1132
    const-string v8, "\u0421\u0412\u042f\u0417\u042c \u0421 \u0421\u0415\u0420\u0412\u0415\u0420\u041e\u041c"

    invoke-virtual {v6, v8}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1133
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1134
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v6, 0x41480000    # 12.5f

    const v8, -0xf1320

    .line 1135
    invoke-direct {p0, v6, v8, v4}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    iput-object v6, p0, Lru/stalker/hub/HubActivity;->netState:Landroid/widget/TextView;

    .line 1136
    invoke-virtual {v6, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1137
    iget-object v5, p0, Lru/stalker/hub/HubActivity;->netState:Landroid/widget/TextView;

    const/high16 v6, 0x40000000    # 2.0f

    invoke-direct {p0, v6}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v6

    invoke-static {v6, v1}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v6

    invoke-virtual {v3, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1138
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {v5, v1, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v1, 0x41100000    # 9.0f

    .line 1139
    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v1

    iput v1, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1140
    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v1, 0x41500000    # 13.0f

    .line 1141
    invoke-direct {p0, v1, v7, v4}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v1

    .line 1142
    const-string v2, "\u203a"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1143
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1144
    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda16;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda16;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1145
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyReserve()V

    return-object v0
.end method

.method private netOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;
    .locals 9

    .line 1288
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 1289
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v2, 0x41600000    # 14.0f

    .line 1290
    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v6

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    invoke-virtual {v0, v3, v5, v6, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1291
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1292
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 1293
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v5, 0x10

    .line 1294
    invoke-virtual {v1, v5}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1295
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1296
    const-string v6, "dot"

    invoke-virtual {v5, v6}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 1297
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x41800000    # 16.0f

    invoke-direct {p0, v7}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v8

    invoke-direct {p0, v7}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1298
    sget-object v5, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    const v6, -0xf1320

    invoke-direct {p0, v2, v6, v5}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    .line 1299
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x3d75c28f    # 0.06f

    .line 1300
    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1301
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    invoke-direct {p1, v6, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v6, 0x41100000    # 9.0f

    .line 1302
    invoke-direct {p0, v6}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v6

    iput v6, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1303
    invoke-virtual {v1, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1304
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 p1, 0x41300000    # 11.0f

    const v1, -0xd3eb2

    .line 1305
    invoke-direct {p0, p1, v1, v5}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    .line 1306
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p2, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p2, 0x3d4ccccd    # 0.05f

    .line 1307
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/high16 p2, 0x40c00000    # 6.0f

    .line 1308
    invoke-direct {p0, p2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result p2

    invoke-static {p2, v3}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const p1, -0x272b38

    .line 1309
    sget-object p2, Lru/stalker/hub/HubActivity;->COND_REG:Landroid/graphics/Typeface;

    invoke-direct {p0, v4, p1, p2}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object p1

    const/4 p2, 0x0

    const v1, 0x3f8f5c29    # 1.12f

    .line 1310
    invoke-virtual {p1, p2, v1}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1311
    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 p2, 0x40a00000    # 5.0f

    .line 1312
    invoke-direct {p0, p2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result p2

    invoke-static {p2, v3}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object v0
.end method

.method private newsApp(Ljava/lang/String;)V
    .locals 7

    .line 818
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x40

    .line 819
    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-lez v0, :cond_1

    add-int/lit8 v3, v0, 0x1

    .line 821
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->indexOf(Ljava/lang/String;)I

    move-result v4

    .line 822
    sget-object v5, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    aget-object v5, v5, v4

    iget-object v5, v5, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    iget v3, p0, Lru/stalker/hub/HubActivity;->sel:I

    if-eq v4, v3, :cond_0

    invoke-direct {p0, v4, v2}, Lru/stalker/hub/HubActivity;->select(IZ)V

    .line 823
    :cond_0
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    .line 825
    :cond_1
    const-string v0, "game:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    const/4 v3, 0x5

    if-eqz v0, :cond_2

    .line 826
    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 827
    iget v1, p0, Lru/stalker/hub/HubActivity;->sel:I

    if-eq v0, v1, :cond_b

    sget-object v1, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    aget-object v1, v1, v0

    iget-object v1, v1, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-direct {p0, v0, v2}, Lru/stalker/hub/HubActivity;->select(IZ)V

    return-void

    :cond_2
    const/16 v0, 0x3a

    .line 830
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    if-gez v0, :cond_3

    move-object v4, p1

    goto :goto_0

    .line 831
    :cond_3
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    :goto_0
    if-gez v0, :cond_4

    const/4 p1, 0x0

    goto :goto_1

    :cond_4
    add-int/2addr v0, v2

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    .line 832
    :goto_1
    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v4}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v5, "controls"

    const/4 v6, -0x1

    sparse-switch v0, :sswitch_data_0

    :goto_2
    move v1, v6

    goto :goto_3

    :sswitch_0
    const-string v0, "shop"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5

    goto :goto_2

    :cond_5
    move v1, v3

    goto :goto_3

    :sswitch_1
    const-string v0, "play"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    goto :goto_2

    :cond_6
    const/4 v1, 0x4

    goto :goto_3

    :sswitch_2
    const-string v0, "mp"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2

    :cond_7
    const/4 v1, 0x3

    goto :goto_3

    :sswitch_3
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    goto :goto_2

    :cond_8
    const/4 v1, 0x2

    goto :goto_3

    :sswitch_4
    const-string v0, "update"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2

    :cond_9
    move v1, v2

    goto :goto_3

    :sswitch_5
    const-string v0, "social"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    goto :goto_2

    :cond_a
    :goto_3
    packed-switch v1, :pswitch_data_0

    .line 837
    const-string p1, "donate|saves|settings|mods|log|google"

    invoke-virtual {v4, p1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->open(Ljava/lang/String;)V

    :cond_b
    return-void

    .line 833
    :pswitch_0
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->playGame()V

    return-void

    :pswitch_1
    if-eqz p1, :cond_c

    .line 835
    const-string v0, "buttons|aim|gamepad"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c

    goto :goto_4

    :cond_c
    move-object p1, v5

    :goto_4
    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->open(Ljava/lang/String;)V

    return-void

    .line 834
    :pswitch_2
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->showUpdateDialog()V

    return-void

    .line 836
    :pswitch_3
    invoke-direct {p0, v4, p1}, Lru/stalker/hub/HubActivity;->open(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3577e893 -> :sswitch_5
        -0x31ffc737 -> :sswitch_4
        -0x21cab94a -> :sswitch_3
        0xda3 -> :sswitch_2
        0x348b34 -> :sswitch_1
        0x35daf6 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_3
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method private newsBannerClick()V
    .locals 3

    .line 799
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->newsBanner:Lru/stalker/hub/HubNews$Item;

    if-nez v0, :cond_0

    return-void

    .line 801
    :cond_0
    iget-object v1, v0, Lru/stalker/hub/HubNews$Item;->buttons:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    const-string v1, ""

    goto :goto_0

    :cond_1
    iget-object v1, v0, Lru/stalker/hub/HubNews$Item;->buttons:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/hub/HubNews$Button;

    iget-object v1, v1, Lru/stalker/hub/HubNews$Button;->url:Ljava/lang/String;

    :goto_0
    if-eqz v1, :cond_4

    .line 802
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4

    iget-object v2, v0, Lru/stalker/hub/HubNews$Item;->body:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x1

    .line 803
    invoke-static {v0, v2}, Lru/stalker/hub/HubNews;->markClicked(Lru/stalker/hub/HubNews$Item;Z)V

    .line 804
    const-string v0, "app:"

    invoke-virtual {v1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x4

    invoke-virtual {v1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->newsApp(Ljava/lang/String;)V

    return-void

    .line 805
    :cond_2
    const-string v0, "download"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lru/stalker/soc/HubLinks;->downloadUrl(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    :cond_3
    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->openUrl(Ljava/lang/String;)V

    return-void

    .line 807
    :cond_4
    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->showNews(Lru/stalker/hub/HubNews$Item;)Z

    return-void
.end method

.method private nsStatus(Ljava/io/File;)Ljava/lang/String;
    .locals 8

    .line 423
    const-string v0, "\u0438\u0433\u0440\u0430 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u00b7 "

    if-eqz p1, :cond_0

    invoke-static {p1}, Lru/stalker/hub/NsGithub;->complete(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    const-wide/16 v1, 0x0

    if-eqz p1, :cond_2

    .line 425
    invoke-static {p1}, Lru/stalker/hub/NsGithub;->spaceNeeded(Ljava/io/File;)J

    move-result-wide v3

    cmp-long v5, v3, v1

    if-lez v5, :cond_1

    const-wide v6, 0x7dd342000L

    cmp-long v6, v3, v6

    if-gez v6, :cond_1

    .line 427
    invoke-static {v3, v4}, Lru/stalker/hub/HubActivity;->gb(J)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0441\u043a\u0430\u0447\u0430\u043d\u0430 \u043d\u0435 \u0434\u043e \u043a\u043e\u043d\u0446\u0430 \u00b7 \u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0413\u0411 \u2014 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb \u2192 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u0434\u043e\u043a\u0430\u0447\u0430\u0435\u0442"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    if-nez v5, :cond_2

    .line 428
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 430
    :cond_2
    new-instance p1, Ljava/io/File;

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    const-string v3, "Download"

    invoke-direct {p1, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {p1}, Lru/stalker/hub/NsGithub;->usable(Ljava/io/File;)J

    move-result-wide v3

    const-wide v5, 0x8cb9f4800L    # 1.8663800059E-313

    .line 431
    invoke-static {v5, v6}, Lru/stalker/hub/HubActivity;->gb(J)Ljava/lang/String;

    move-result-object p1

    cmp-long v0, v3, v1

    if-lez v0, :cond_3

    .line 432
    invoke-static {v3, v4}, Lru/stalker/hub/HubActivity;->gb(J)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, " (\u0441\u0435\u0439\u0447\u0430\u0441 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_3
    const-string v0, ""

    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0438\u0433\u0440\u0430 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u00b7 \u043d\u0443\u0436\u043d\u043e "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u0413\u0411 \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e\u0439 \u043f\u0430\u043c\u044f\u0442\u0438"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u2014 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb \u043f\u043e\u043c\u043e\u0436\u0435\u0442 \u043d\u0430\u0439\u0442\u0438 \u0435\u0451 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0442\u044c"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private onNews(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/hub/HubNews$Item;",
            ">;)V"
        }
    .end annotation

    .line 759
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto/16 :goto_2

    .line 761
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 762
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v1, 0x0

    move-object v2, v1

    :cond_1
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/hub/HubNews$Item;

    .line 763
    const-string v4, "banner"

    iget-object v5, v3, Lru/stalker/hub/HubNews$Item;->kind:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    if-nez v1, :cond_2

    move-object v1, v3

    .line 764
    :cond_2
    invoke-static {v3}, Lru/stalker/hub/HubNews;->isWindow(Lru/stalker/hub/HubNews$Item;)Z

    move-result v4

    if-eqz v4, :cond_3

    if-nez v2, :cond_3

    invoke-static {v3}, Lru/stalker/hub/HubNews;->isDue(Lru/stalker/hub/HubNews$Item;)Z

    move-result v4

    if-eqz v4, :cond_3

    move-object v2, v3

    .line 765
    :cond_3
    const-string v4, "notification"

    iget-object v5, v3, Lru/stalker/hub/HubNews$Item;->kind:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 767
    :cond_4
    iput-object v1, p0, Lru/stalker/hub/HubActivity;->newsBanner:Lru/stalker/hub/HubNews$Item;

    if-eqz v1, :cond_5

    .line 768
    invoke-static {v1}, Lru/stalker/hub/HubNews;->isDue(Lru/stalker/hub/HubNews$Item;)Z

    move-result p1

    if-eqz p1, :cond_5

    invoke-static {v1}, Lru/stalker/hub/HubNews;->markShown(Lru/stalker/hub/HubNews$Item;)V

    .line 769
    :cond_5
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v3, p0, Lru/stalker/hub/HubActivity;->newsRotate:Ljava/lang/Runnable;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-eqz v1, :cond_6

    .line 770
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->newsRotate:Ljava/lang/Runnable;

    const-wide/16 v3, 0x1f40

    invoke-virtual {p1, v1, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 771
    :cond_6
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyPromo()V

    if-eqz v2, :cond_7

    .line 772
    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->showNews(Lru/stalker/hub/HubNews$Item;)Z

    move-result p1

    if-eqz p1, :cond_7

    const/4 p1, 0x1

    goto :goto_1

    :cond_7
    const/4 p1, 0x0

    .line 773
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_8

    goto :goto_2

    .line 776
    :cond_8
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    .line 777
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda15;

    invoke-direct {v3, p0, v1, v0, p1}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda15;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;Ljava/util/List;Z)V

    const-string p1, "hub-news-notify"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 784
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    :cond_9
    :goto_2
    return-void
.end method

.method private open(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x0

    .line 286
    invoke-direct {p0, p1, v0}, Lru/stalker/hub/HubActivity;->open(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private open(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 291
    sget-object v0, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    iget v1, p0, Lru/stalker/hub/HubActivity;->sel:I

    aget-object v0, v0, v1

    .line 292
    invoke-virtual {v0}, Lru/stalker/hub/HubActivity$Game;->localOnly()Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "controls|buttons|aim|gamepad"

    invoke-virtual {p1, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 295
    :cond_0
    const-string v1, "donate"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    iget-boolean v1, v0, Lru/stalker/hub/HubActivity$Game;->donate:Z

    if-eqz v1, :cond_2

    :cond_1
    const-string v1, "google"

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    :cond_2
    const-string v0, "soc"

    goto :goto_0

    :cond_3
    iget-object v0, v0, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    .line 297
    :goto_0
    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->gameIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "page"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->gameOf(Ljava/lang/String;)Lru/stalker/hub/HubActivity$Game;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->gameDir(Lru/stalker/hub/HubActivity$Game;)Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_4

    const/4 v0, 0x1

    goto :goto_1

    :cond_4
    const/4 v0, 0x0

    :goto_1
    const-string v1, "no_dir"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    if-eqz p2, :cond_5

    .line 298
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "sub"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 299
    :cond_5
    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->launch(Landroid/content/Intent;)V

    return-void
.end method

.method private openNewsExtra(Landroid/content/Intent;)V
    .locals 2

    .line 843
    const-string v0, "hub_news"

    if-nez p1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_1

    goto :goto_1

    .line 845
    :cond_1
    invoke-virtual {p1, v0}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    .line 847
    :try_start_0
    new-instance p1, Lorg/json/JSONObject;

    invoke-direct {p1, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-static {p1}, Lru/stalker/hub/HubNews;->parse(Lorg/json/JSONObject;)Lru/stalker/hub/HubNews$Item;

    move-result-object p1

    if-nez p1, :cond_2

    goto :goto_1

    :cond_2
    const/4 v0, 0x1

    .line 849
    invoke-static {p1, v0}, Lru/stalker/hub/HubNews;->markClicked(Lru/stalker/hub/HubNews$Item;Z)V

    .line 850
    const-string v0, "dialog"

    iput-object v0, p1, Lru/stalker/hub/HubNews$Item;->kind:Ljava/lang/String;

    .line 851
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda9;-><init>(Lru/stalker/hub/HubActivity;Lru/stalker/hub/HubNews$Item;)V

    const-string p1, "hub-news-open"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 854
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :goto_1
    return-void
.end method

.method private openUrl(Ljava/lang/String;)V
    .locals 3

    .line 355
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Lru/stalker/hub/HubActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    const/4 v0, 0x1

    .line 357
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private pillLp()Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1388
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v1, 0x42000000    # 32.0f

    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v1

    const/4 v2, -0x2

    invoke-direct {v0, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 1389
    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v1

    iput v1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    return-object v0
.end method

.method private static pingDirect()J
    .locals 8

    .line 1332
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    const/4 v4, 0x0

    .line 1335
    :try_start_0
    new-instance v5, Ljava/net/URL;

    const-string v6, "https://stalker-mobile.ru/api/version?g=soc"

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    check-cast v5, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_3

    const/16 v4, 0x1f40

    .line 1336
    :try_start_1
    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x2710

    .line 1337
    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v4, 0x0

    .line 1338
    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 1339
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v6, 0x190

    if-lt v4, v6, :cond_0

    .line 1340
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v6

    goto :goto_0

    :cond_0
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    :goto_0
    if-eqz v6, :cond_2

    :goto_1
    :try_start_2
    invoke-virtual {v6}, Ljava/io/InputStream;->read()I

    move-result v7
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-ltz v7, :cond_2

    goto :goto_1

    :catchall_0
    move-exception v0

    if-eqz v6, :cond_1

    :try_start_3
    invoke-virtual {v6}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_2
    throw v0

    :cond_2
    if-eqz v6, :cond_3

    invoke-virtual {v6}, Ljava/io/InputStream;->close()V

    :cond_3
    const/16 v6, 0xc8

    if-ne v4, v6, :cond_4

    .line 1341
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    sub-long/2addr v6, v0

    const-wide/32 v0, 0xf4240

    div-long v2, v6, v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :cond_4
    if-eqz v5, :cond_5

    .line 1345
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    return-wide v2

    :catchall_2
    move-object v4, v5

    :catchall_3
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_6
    return-wide v2
.end method

.method private playGame()V
    .locals 3

    .line 386
    sget-object v0, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    iget v1, p0, Lru/stalker/hub/HubActivity;->sel:I

    aget-object v0, v0, v1

    .line 389
    iget-object v0, v0, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->gameIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "autoplay"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->launch(Landroid/content/Intent;)V

    return-void
.end method

.method private static plural(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 1838
    rem-int/lit8 v0, p0, 0xa

    rem-int/lit8 p0, p0, 0x64

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const/16 v1, 0xb

    if-eq p0, v1, :cond_0

    return-object p1

    :cond_0
    const/4 p1, 0x2

    if-lt v0, p1, :cond_2

    const/4 p1, 0x4

    if-gt v0, p1, :cond_2

    const/16 p1, 0xc

    if-lt p0, p1, :cond_1

    const/16 p1, 0xe

    if-le p0, p1, :cond_2

    :cond_1
    return-object p2

    :cond_2
    return-object p3
.end method

.method private static promoColor(Lorg/json/JSONObject;I)I
    .locals 2

    .line 582
    const-string v0, "color"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 584
    :try_start_0
    const-string v0, "#[0-9a-fA-F]{6}"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :cond_0
    return p1
.end method

.method private promoFor(Ljava/lang/String;Ljava/lang/String;J)Lorg/json/JSONObject;
    .locals 4

    .line 572
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->promoGames:Lorg/json/JSONObject;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    invoke-static {p1}, Lru/stalker/hub/HubActivity;->gameOf(Ljava/lang/String;)Lru/stalker/hub/HubActivity$Game;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/hub/HubActivity$Game;->localOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->promoGames:Lorg/json/JSONObject;

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    goto :goto_1

    :cond_1
    :goto_0
    move-object p1, v1

    :goto_1
    if-eqz p1, :cond_4

    if-nez p2, :cond_2

    goto :goto_3

    :cond_2
    const/4 v0, 0x0

    .line 574
    :goto_2
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 575
    invoke-virtual {p1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 576
    invoke-static {v2, p3, p4}, Lru/stalker/hub/HubActivity;->livePromo(Lorg/json/JSONObject;J)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "place"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    const-string v3, "text"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    return-object v2

    :cond_3
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_4
    :goto_3
    return-object v1
.end method

.method private promoLineView()Landroid/view/View;
    .locals 8

    .line 718
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 719
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 720
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v2, 0x40800000    # 4.0f

    .line 721
    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v3

    const/high16 v4, 0x41400000    # 12.0f

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    invoke-virtual {v0, v3, v1, v5, v1}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 722
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v5, -0x4cf5f2f6

    .line 723
    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v5, 0x41600000    # 14.0f

    .line 724
    invoke-direct {p0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v5, 0x3f800000    # 1.0f

    .line 725
    invoke-direct {p0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    const/4 v6, 0x1

    invoke-static {v6, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    const v7, 0x55ffffff    # 3.518437E13f

    invoke-virtual {v3, v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 726
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 727
    new-instance v3, Lru/stalker/hub/PromoBadge;

    iget v5, p0, Lru/stalker/hub/HubActivity;->density:F

    iget v7, p0, Lru/stalker/hub/HubActivity;->k:F

    mul-float/2addr v5, v7

    invoke-direct {v3, p0, v5}, Lru/stalker/hub/PromoBadge;-><init>(Landroid/content/Context;F)V

    iput-object v3, p0, Lru/stalker/hub/HubActivity;->promoBadge:Lru/stalker/hub/PromoBadge;

    .line 728
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v5, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 729
    sget-object v3, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    const/high16 v5, 0x41380000    # 11.5f

    const v7, -0xf1320

    invoke-direct {p0, v5, v7, v3}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, p0, Lru/stalker/hub/HubActivity;->promoText:Landroid/widget/TextView;

    .line 730
    invoke-virtual {v5, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 731
    iget-object v5, p0, Lru/stalker/hub/HubActivity;->promoText:Landroid/widget/TextView;

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 732
    iget-object v5, p0, Lru/stalker/hub/HubActivity;->promoText:Landroid/widget/TextView;

    const/high16 v7, 0x43a50000    # 330.0f

    invoke-direct {p0, v7}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 733
    iget-object v5, p0, Lru/stalker/hub/HubActivity;->promoText:Landroid/widget/TextView;

    const v7, 0x3cf5c28f    # 0.03f

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 734
    iget-object v5, p0, Lru/stalker/hub/HubActivity;->promoText:Landroid/widget/TextView;

    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v2

    invoke-static {v1, v2}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v0, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, -0x1

    .line 735
    invoke-direct {p0, v4, v2, v3}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lru/stalker/hub/HubActivity;->promoTimer:Landroid/widget/TextView;

    .line 736
    invoke-virtual {v2, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 737
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->promoTimer:Landroid/widget/TextView;

    const v3, 0x3d23d70a    # 0.04f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 738
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->promoTimer:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 739
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->promoTimer:Landroid/widget/TextView;

    const/high16 v4, 0x41200000    # 10.0f

    invoke-direct {p0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    invoke-static {v1, v4}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 740
    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda19;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda19;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 745
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 746
    iput-object v0, p0, Lru/stalker/hub/HubActivity;->promoLine:Landroid/view/View;

    return-object v0
.end method

.method private rebuild()V
    .locals 3

    .line 908
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v1

    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    .line 909
    iget v2, p0, Lru/stalker/hub/HubActivity;->builtW:I

    if-ne v0, v2, :cond_0

    iget v2, p0, Lru/stalker/hub/HubActivity;->builtH:I

    if-ne v1, v2, :cond_0

    iget-object v2, p0, Lru/stalker/hub/HubActivity;->content:Landroid/view/View;

    if-eqz v2, :cond_0

    goto :goto_0

    .line 910
    :cond_0
    iput v0, p0, Lru/stalker/hub/HubActivity;->builtW:I

    .line 911
    iput v1, p0, Lru/stalker/hub/HubActivity;->builtH:I

    .line 912
    iget v2, p0, Lru/stalker/hub/HubActivity;->cutL:I

    sub-int/2addr v0, v2

    iget v2, p0, Lru/stalker/hub/HubActivity;->cutR:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    iget v2, p0, Lru/stalker/hub/HubActivity;->density:F

    div-float/2addr v0, v2

    int-to-float v1, v1

    div-float/2addr v1, v2

    const/high16 v2, 0x43d70000    # 430.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x44750000    # 980.0f

    div-float/2addr v0, v2

    .line 913
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3fb33333    # 1.4f

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const v1, 0x3f2e147b    # 0.68f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lru/stalker/hub/HubActivity;->k:F

    .line 914
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->content:Landroid/view/View;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v0}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 915
    :cond_1
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->buildContent()Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->content:Landroid/view/View;

    .line 916
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/hub/HubActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 917
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->reservePanel:Landroid/view/View;

    if-eqz v0, :cond_2

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->closeReserve()V

    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda20;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 918
    :cond_2
    iget v0, p0, Lru/stalker/hub/HubActivity;->sel:I

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lru/stalker/hub/HubActivity;->select(IZ)V

    .line 919
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyOnline()V

    .line 920
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyPromo()V

    .line 921
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyUpdate()V

    :cond_3
    :goto_0
    return-void
.end method

.method private reserveButton(Ljava/lang/String;Z)Landroid/widget/TextView;
    .locals 4

    if-eqz p2, :cond_0

    const v0, -0xefeff0

    goto :goto_0

    :cond_0
    const v0, -0x171b28

    .line 1370
    :goto_0
    sget-object v1, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    const/high16 v2, 0x41480000    # 12.5f

    invoke-direct {p0, v2, v0, v1}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v0

    .line 1371
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x3da3d70a    # 0.08f

    .line 1372
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    const/16 p1, 0x11

    .line 1373
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 p1, 0x1

    .line 1374
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setSingleLine(Z)V

    const/high16 v1, 0x41900000    # 18.0f

    .line 1375
    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v2

    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v1

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v1, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1376
    new-instance v1, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v1}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const/high16 v2, 0x41980000    # 19.0f

    .line 1377
    invoke-direct {p0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    if-eqz p2, :cond_1

    const p1, -0xd3eb2

    .line 1378
    invoke-virtual {v1, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_1

    :cond_1
    const p2, 0x26ffffff

    .line 1380
    invoke-virtual {v1, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 1381
    invoke-direct {p0, p2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    const p2, 0x40ffffff    # 7.9999995f

    invoke-virtual {v1, p1, p2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1383
    :goto_1
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    return-object v0
.end method

.method private select(IZ)V
    .locals 8

    .line 456
    iput p1, p0, Lru/stalker/hub/HubActivity;->sel:I

    .line 457
    sget-object v0, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    aget-object v0, v0, p1

    .line 458
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "hub_game"

    iget-object v3, v0, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p2, :cond_0

    .line 460
    iget-object p2, p0, Lru/stalker/hub/HubActivity;->hero:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->cancel()V

    .line 461
    iget-object p2, p0, Lru/stalker/hub/HubActivity;->hero:Landroid/widget/ImageView;

    const v1, 0x3eb33333    # 0.35f

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setAlpha(F)V

    .line 462
    iget-object p2, p0, Lru/stalker/hub/HubActivity;->hero:Landroid/widget/ImageView;

    iget v1, v0, Lru/stalker/hub/HubActivity$Game;->hero:I

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 463
    iget-object p2, p0, Lru/stalker/hub/HubActivity;->hero:Landroid/widget/ImageView;

    invoke-virtual {p2}, Landroid/widget/ImageView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {p2, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    const-wide/16 v1, 0x118

    invoke-virtual {p2, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_0

    .line 464
    :cond_0
    iget-object p2, p0, Lru/stalker/hub/HubActivity;->hero:Landroid/widget/ImageView;

    iget v1, v0, Lru/stalker/hub/HubActivity$Game;->hero:I

    invoke-virtual {p2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 467
    :goto_0
    iget-object p2, v0, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    const-string v1, "ns"

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_1

    .line 468
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->hero:Landroid/widget/ImageView;

    const/high16 v3, 0x73000000

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v2, v3, v4}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    goto :goto_1

    .line 469
    :cond_1
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->hero:Landroid/widget/ImageView;

    invoke-virtual {v2}, Landroid/widget/ImageView;->clearColorFilter()V

    .line 470
    :goto_1
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->shade:Lru/stalker/hub/HubActivity$Shade;

    if-eqz v2, :cond_2

    invoke-virtual {v2, p2}, Lru/stalker/hub/HubActivity$Shade;->setStrong(Z)V

    .line 471
    :cond_2
    iget-object p2, p0, Lru/stalker/hub/HubActivity;->content:Landroid/view/View;

    if-nez p2, :cond_3

    return-void

    .line 472
    :cond_3
    invoke-virtual {v0}, Lru/stalker/hub/HubActivity$Game;->localOnly()Z

    move-result p2

    .line 473
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->title:Landroid/widget/ImageView;

    iget v3, v0, Lru/stalker/hub/HubActivity$Game;->logo:I

    invoke-virtual {v2, v3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 474
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->title:Landroid/widget/ImageView;

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz p2, :cond_4

    move v5, v3

    goto :goto_2

    :cond_4
    move v5, v4

    :goto_2
    invoke-virtual {v2, v5}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 475
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->textTitle:Landroid/widget/TextView;

    if-eqz p2, :cond_5

    move v5, v4

    goto :goto_3

    :cond_5
    move v5, v3

    :goto_3
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setVisibility(I)V

    if-eqz p2, :cond_6

    .line 476
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->textTitle:Landroid/widget/TextView;

    iget-object v5, v0, Lru/stalker/hub/HubActivity$Game;->title:Ljava/lang/String;

    invoke-direct {p0, v5}, Lru/stalker/hub/HubActivity;->gammaText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 477
    :cond_6
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->tagline:Landroid/widget/TextView;

    iget-object v5, v0, Lru/stalker/hub/HubActivity$Game;->tagline:Ljava/lang/String;

    if-eqz p2, :cond_7

    invoke-direct {p0, v5}, Lru/stalker/hub/HubActivity;->gammaText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_7
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 478
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->desc:Landroid/widget/TextView;

    iget-object v5, v0, Lru/stalker/hub/HubActivity$Game;->desc:Ljava/lang/String;

    if-eqz p2, :cond_8

    invoke-direct {p0, v5}, Lru/stalker/hub/HubActivity;->gammaText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_8
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 479
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->status:Landroid/widget/TextView;

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->statusText(Lru/stalker/hub/HubActivity$Game;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 480
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->play:Lru/stalker/hub/HubActivity$PlayButton;

    iget v5, v0, Lru/stalker/hub/HubActivity$Game;->accent:I

    invoke-virtual {v2, v5}, Lru/stalker/hub/HubActivity$PlayButton;->setAccent(I)V

    .line 481
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->radar:Lru/stalker/hub/HubActivity$Radar;

    iget v5, v0, Lru/stalker/hub/HubActivity$Game;->accent:I

    invoke-virtual {v2, v5}, Lru/stalker/hub/HubActivity$Radar;->setAccent(I)V

    .line 482
    iget-object v2, p0, Lru/stalker/hub/HubActivity;->onlineNum:Landroid/widget/TextView;

    iget v5, v0, Lru/stalker/hub/HubActivity$Game;->accent:I

    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setTextColor(I)V

    move v2, v4

    .line 483
    :goto_4
    iget-object v5, p0, Lru/stalker/hub/HubActivity;->tiles:[Lru/stalker/hub/HubActivity$Tile;

    array-length v6, v5

    const/4 v7, 0x1

    if-ge v2, v6, :cond_a

    aget-object v5, v5, v2

    if-ne v2, p1, :cond_9

    goto :goto_5

    :cond_9
    move v7, v4

    :goto_5
    sget-object v6, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    aget-object v6, v6, v2

    iget v6, v6, Lru/stalker/hub/HubActivity$Game;->accent:I

    invoke-virtual {v5, v7, v6}, Lru/stalker/hub/HubActivity$Tile;->setSelected(ZI)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 485
    :cond_a
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->menu:[Landroid/view/View;

    aget-object p1, p1, v4

    if-nez p2, :cond_c

    iget-object v2, v0, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    const-string v1, "ts"

    iget-object v2, v0, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_6

    :cond_b
    move v1, v4

    goto :goto_7

    :cond_c
    :goto_6
    move v1, v3

    :goto_7
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 486
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->menu:[Landroid/view/View;

    aget-object p1, p1, v7

    if-eqz p2, :cond_d

    move v1, v3

    goto :goto_8

    :cond_d
    move v1, v4

    :goto_8
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 487
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->menu:[Landroid/view/View;

    const/4 v1, 0x2

    aget-object p1, p1, v1

    iget-boolean v1, v0, Lru/stalker/hub/HubActivity$Game;->mods:Z

    if-eqz v1, :cond_e

    move v1, v4

    goto :goto_9

    :cond_e
    move v1, v3

    :goto_9
    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 488
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->menu:[Landroid/view/View;

    const/4 v1, 0x3

    aget-object p1, p1, v1

    iget-boolean v0, v0, Lru/stalker/hub/HubActivity$Game;->saves:Z

    if-eqz v0, :cond_f

    move v0, v4

    goto :goto_a

    :cond_f
    move v0, v3

    :goto_a
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 489
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->menu:[Landroid/view/View;

    const/4 v0, 0x5

    aget-object p1, p1, v0

    if-eqz p2, :cond_10

    move v0, v3

    goto :goto_b

    :cond_10
    move v0, v4

    :goto_b
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 490
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->menu:[Landroid/view/View;

    const/4 v0, 0x6

    aget-object p1, p1, v0

    if-eqz p2, :cond_11

    move v0, v3

    goto :goto_c

    :cond_11
    move v0, v4

    :goto_c
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 491
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->logLink:Landroid/view/View;

    if-eqz p2, :cond_12

    move v0, v3

    goto :goto_d

    :cond_12
    move v0, v4

    :goto_d
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 492
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->links:Landroid/view/View;

    if-eqz p2, :cond_13

    move v0, v3

    goto :goto_e

    :cond_13
    move v0, v4

    :goto_e
    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 493
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->community:Landroid/view/View;

    if-eqz p2, :cond_14

    goto :goto_f

    :cond_14
    move v3, v4

    :goto_f
    invoke-virtual {p1, v3}, Landroid/view/View;->setVisibility(I)V

    .line 494
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyGoogle()V

    .line 495
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyPromo()V

    return-void
.end method

.method private static showBadge(Lru/stalker/hub/PromoBadge;Lorg/json/JSONObject;I)V
    .locals 2

    if-nez p0, :cond_0

    return-void

    :cond_0
    if-nez p1, :cond_1

    .line 592
    invoke-virtual {p0}, Lru/stalker/hub/PromoBadge;->hide()V

    return-void

    .line 593
    :cond_1
    const-string v0, "text"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, p2}, Lru/stalker/hub/HubActivity;->promoColor(Lorg/json/JSONObject;I)I

    move-result p2

    const-string v1, "anim"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/hub/PromoBadge;->animOf(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0, v0, p2, p1}, Lru/stalker/hub/PromoBadge;->set(Ljava/lang/String;II)V

    return-void
.end method

.method private showNews(Lru/stalker/hub/HubNews$Item;)Z
    .locals 3

    .line 789
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->isDestroyed()Z

    move-result v0

    if-nez v0, :cond_1

    iget-boolean v0, p0, Lru/stalker/hub/HubActivity;->importing:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/hub/HubActivity;->newsDialog:Landroid/app/Dialog;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 790
    :cond_0
    sget-object v0, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    iget v1, p0, Lru/stalker/hub/HubActivity;->sel:I

    aget-object v0, v0, v1

    iget v0, v0, Lru/stalker/hub/HubActivity$Game;->accent:I

    iget v1, p0, Lru/stalker/hub/HubActivity;->density:F

    iget v2, p0, Lru/stalker/hub/HubActivity;->k:F

    mul-float/2addr v1, v2

    new-instance v2, Lru/stalker/hub/HubActivity$5;

    invoke-direct {v2, p0}, Lru/stalker/hub/HubActivity$5;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-static {p0, p1, v0, v1, v2}, Lru/stalker/hub/HubNews;->show(Landroid/app/Activity;Lru/stalker/hub/HubNews$Item;IFLru/stalker/hub/HubNews$Actions;)Landroid/app/Dialog;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/hub/HubActivity;->newsDialog:Landroid/app/Dialog;

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method private showReserve()V
    .locals 17

    move-object/from16 v0, p0

    .line 1159
    iget-object v1, v0, Lru/stalker/hub/HubActivity;->reservePanel:Landroid/view/View;

    if-eqz v1, :cond_0

    return-void

    .line 1160
    :cond_0
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-direct {v1, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const/high16 v2, -0x38000000    # -131072.0f

    .line 1161
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    const/4 v2, 0x1

    .line 1162
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1163
    new-instance v3, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda27;

    invoke-direct {v3, v0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda27;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v1, v3}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1165
    new-instance v3, Landroid/widget/ScrollView;

    invoke-direct {v3, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x0

    .line 1166
    invoke-virtual {v3, v4}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1167
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1168
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v6, 0x41b00000    # 22.0f

    .line 1169
    invoke-direct {v0, v6}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    const/high16 v8, 0x41900000    # 18.0f

    invoke-direct {v0, v8}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v9

    invoke-direct {v0, v6}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v6

    invoke-direct {v0, v8}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v8

    invoke-virtual {v5, v7, v9, v6, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1170
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 1171
    new-instance v6, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v6}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    const v7, -0xaefebf0

    .line 1172
    invoke-virtual {v6, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    const/high16 v7, 0x41400000    # 12.0f

    .line 1173
    invoke-direct {v0, v7}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v8

    int-to-float v8, v8

    invoke-virtual {v6, v8}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    const/high16 v8, 0x3f800000    # 1.0f

    .line 1174
    invoke-direct {v0, v8}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v9

    invoke-static {v2, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    const v10, 0x55f2c14e

    invoke-virtual {v6, v9, v10}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 1175
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1177
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1178
    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v9, 0x10

    .line 1179
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1180
    new-instance v10, Lru/stalker/hub/HubActivity$SignalBars;

    invoke-direct {v10, v0, v0}, Lru/stalker/hub/HubActivity$SignalBars;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;)V

    const v11, -0xd3eb2

    .line 1181
    invoke-virtual {v10, v11}, Lru/stalker/hub/HubActivity$SignalBars;->setColor(I)V

    .line 1182
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v12, 0x41e00000    # 28.0f

    invoke-direct {v0, v12}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v12

    const/high16 v13, 0x41c00000    # 24.0f

    invoke-direct {v0, v13}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v13

    invoke-direct {v11, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v10, -0xf1320

    .line 1183
    sget-object v11, Lru/stalker/hub/HubActivity;->COND:Landroid/graphics/Typeface;

    const/high16 v12, 0x41880000    # 17.0f

    invoke-direct {v0, v12, v10, v11}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v10

    .line 1184
    const-string v11, "\u0421\u0412\u042f\u0417\u042c \u0421 \u0421\u0415\u0420\u0412\u0415\u0420\u041e\u041c"

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v11, 0x3da3d70a    # 0.08f

    .line 1185
    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 1186
    new-instance v11, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v11, v4, v12, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v13, 0x41200000    # 10.0f

    .line 1187
    invoke-direct {v0, v13}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v14

    iput v14, v11, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1188
    invoke-virtual {v6, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1189
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1191
    sget-object v6, Lru/stalker/hub/HubActivity;->COND_REG:Landroid/graphics/Typeface;

    const/high16 v10, 0x41500000    # 13.0f

    const v11, -0x1f2330

    invoke-direct {v0, v10, v11, v6}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v10

    const v11, 0x3f933333    # 1.15f

    const/4 v14, 0x0

    .line 1192
    invoke-virtual {v10, v14, v11}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1193
    const-string v11, "\u041a\u0430\u043a \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0441\u0432\u044f\u0437\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u0438\u0433\u0440\u044b. \u0415\u0441\u043b\u0438 \u043c\u0430\u0433\u0430\u0437\u0438\u043d, \u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e \u0438\u043b\u0438 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u044e\u0442\u0441\u044f \u2014 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u0427\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441\u00bb."

    invoke-virtual {v10, v11}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1195
    invoke-direct {v0, v13}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v11

    invoke-static {v11, v4}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1197
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1198
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1200
    const-string v11, "\u043e\u0431\u044b\u0447\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c"

    const-string v15, "\u0420\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432\u0441\u0451: \u043c\u0430\u0433\u0430\u0437\u0438\u043d, \u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e, \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f, \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u043c\u043e\u0434\u043e\u0432 \u0438 \u0438\u0433\u0440, \u0431\u043e\u0438 \u043f\u043e \u0441\u0435\u0442\u0438."

    move/from16 v16, v2

    const-string v2, "\u041d\u0410\u041f\u0420\u042f\u041c\u0423\u042e"

    invoke-direct {v0, v2, v11, v15}, Lru/stalker/hub/HubActivity;->netOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v2

    .line 1202
    const-string v11, "\u0435\u0441\u043b\u0438 \u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u0442\u0441\u044f"

    const-string v15, "\u041c\u0430\u0433\u0430\u0437\u0438\u043d, \u0441\u043e\u043e\u0431\u0449\u0435\u0441\u0442\u0432\u043e, \u043d\u043e\u0432\u043e\u0441\u0442\u0438 \u0438 \u043e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u044f \u0438\u0434\u0443\u0442 \u0447\u0435\u0440\u0435\u0437 \u0441\u0435\u0442\u044c \u042f\u043d\u0434\u0435\u043a\u0441\u0430. \u041c\u043e\u0434\u044b \u0438 \u0438\u0433\u0440\u044b \u043a\u0430\u0447\u0430\u044e\u0442\u0441\u044f \u0438 \u0431\u043e\u0438 \u043f\u043e \u0441\u0435\u0442\u0438 \u0438\u0434\u0443\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e."

    const-string v9, "\u0427\u0415\u0420\u0415\u0417 \u042f\u041d\u0414\u0415\u041a\u0421"

    invoke-direct {v0, v9, v11, v15}, Lru/stalker/hub/HubActivity;->netOption(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    filled-new-array {v2, v9}, [Landroid/view/View;

    move-result-object v2

    .line 1205
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v9, v4, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1206
    aget-object v15, v2, v4

    invoke-virtual {v10, v15, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1207
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v4, v11, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1208
    invoke-direct {v0, v7}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v15

    iput v15, v9, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1209
    aget-object v15, v2, v16

    invoke-virtual {v10, v15, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1210
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1211
    invoke-direct {v0, v7}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v15

    iput v15, v9, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1212
    invoke-virtual {v5, v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v9, 0x41380000    # 11.5f

    const v10, -0x636774

    .line 1214
    invoke-direct {v0, v9, v10, v6}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v9

    const v10, 0x3f8f5c29    # 1.12f

    .line 1215
    invoke-virtual {v9, v14, v10}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 1216
    const-string v10, "\u0422\u0440\u0430\u0444\u0438\u043a \u0447\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441 \u043f\u0440\u043e\u0435\u043a\u0442 \u043e\u043f\u043b\u0430\u0447\u0438\u0432\u0430\u0435\u0442 \u0441\u0430\u043c, \u043f\u043e\u044d\u0442\u043e\u043c\u0443 \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u0447\u0435\u0440\u0435\u0437 \u043d\u0435\u0433\u043e \u0437\u0430\u043a\u0440\u044b\u0442\u043e."

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1217
    invoke-direct {v0, v13}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v10

    invoke-static {v10, v4}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v10

    invoke-virtual {v5, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v9, -0x373b48

    .line 1219
    invoke-direct {v0, v7, v9, v6}, Lru/stalker/hub/HubActivity;->text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;

    move-result-object v6

    const/16 v9, 0x8

    .line 1220
    invoke-virtual {v6, v9}, Landroid/widget/TextView;->setVisibility(I)V

    const/high16 v9, 0x41000000    # 8.0f

    .line 1221
    invoke-direct {v0, v9}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v9

    invoke-static {v9, v4}, Lru/stalker/hub/HubActivity;->wrap(II)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v9

    invoke-virtual {v5, v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1223
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1224
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v10, 0x10

    .line 1225
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1226
    const-string v10, "\u041f\u0420\u041e\u0412\u0415\u0420\u0418\u0422\u042c \u0421\u0412\u042f\u0417\u042c"

    invoke-direct {v0, v10, v4}, Lru/stalker/hub/HubActivity;->reserveButton(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v10

    .line 1227
    const-string v13, "\u0413\u041e\u0422\u041e\u0412\u041e"

    move/from16 v15, v16

    invoke-direct {v0, v13, v15}, Lru/stalker/hub/HubActivity;->reserveButton(Ljava/lang/String;Z)Landroid/widget/TextView;

    move-result-object v13

    .line 1228
    new-instance v15, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda28;

    invoke-direct {v15, v0, v2}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda28;-><init>(Lru/stalker/hub/HubActivity;[Landroid/view/View;)V

    .line 1234
    new-instance v14, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda29;

    invoke-direct {v14, v0, v6, v10}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda29;-><init>(Lru/stalker/hub/HubActivity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    .line 1255
    aget-object v6, v2, v4

    new-instance v7, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda30;

    invoke-direct {v7, v15, v14}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda30;-><init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1256
    aget-object v2, v2, v16

    new-instance v6, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda31;

    invoke-direct {v6, v15, v14}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda31;-><init>(Ljava/lang/Runnable;Ljava/lang/Runnable;)V

    invoke-virtual {v2, v6}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1257
    new-instance v2, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda32;

    invoke-direct {v2, v14}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda32;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v10, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1258
    new-instance v2, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda33;

    invoke-direct {v2, v0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda33;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v13, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1259
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42180000    # 38.0f

    invoke-direct {v0, v6}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v7

    invoke-direct {v2, v12, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1260
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, 0x1

    invoke-direct {v7, v4, v10, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v9, v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1261
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v6}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    invoke-direct {v2, v12, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v9, v13, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1262
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v12}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41600000    # 14.0f

    .line 1263
    invoke-direct {v0, v4}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v4

    iput v4, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1264
    invoke-virtual {v5, v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1265
    invoke-interface {v15}, Ljava/lang/Runnable;->run()V

    .line 1267
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v11, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v2}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v2, 0x442a0000    # 680.0f

    .line 1268
    invoke-direct {v0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v2

    iget-object v4, v0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v4

    iget v5, v0, Lru/stalker/hub/HubActivity;->cutL:I

    sub-int/2addr v4, v5

    iget v5, v0, Lru/stalker/hub/HubActivity;->cutR:I

    sub-int/2addr v4, v5

    const/high16 v5, 0x42000000    # 32.0f

    invoke-direct {v0, v5}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    sub-int/2addr v4, v5

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 1269
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x11

    invoke-direct {v4, v2, v12, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 1270
    invoke-direct {v0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v5

    iput v5, v4, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1271
    invoke-direct {v0, v2}, Lru/stalker/hub/HubActivity;->u(F)I

    move-result v2

    iput v2, v4, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    .line 1272
    invoke-virtual {v1, v3, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1273
    iput-object v1, v0, Lru/stalker/hub/HubActivity;->reservePanel:Landroid/view/View;

    .line 1274
    iget-object v2, v0, Lru/stalker/hub/HubActivity;->root:Landroid/widget/FrameLayout;

    invoke-static {}, Lru/stalker/hub/HubActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v3

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/4 v2, 0x0

    .line 1275
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setAlpha(F)V

    .line 1276
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1, v8}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xa0

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method private showUpdateDialog()V
    .locals 7

    .line 935
    invoke-static {p0}, Lru/stalker/soc/HubLinks;->update(Landroid/content/Context;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 936
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 937
    :cond_0
    invoke-static {p0}, Lru/stalker/soc/HubLinks;->cancelUpdateNotice(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 939
    aget-object v1, v0, v1

    invoke-static {v1}, Lru/stalker/hub/HubNews;->plain(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 940
    new-instance v2, Landroid/app/AlertDialog$Builder;

    const v3, 0x10302d1

    invoke-direct {v2, p0, v3}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    const/4 v3, 0x0

    aget-object v4, v0, v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0414\u043e\u0441\u0442\u0443\u043f\u043d\u0430 \u0432\u0435\u0440\u0441\u0438\u044f "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 941
    invoke-virtual {v2, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v2

    const/4 v4, 0x3

    aget-object v4, v0, v4

    aget-object v3, v0, v3

    .line 942
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_1

    const-string v1, "\u0421\u043f\u0438\u0441\u043e\u043a \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u0439 \u2014 \u043d\u0430 \u0441\u0430\u0439\u0442\u0435."

    :cond_1
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ", \u0432\u044b\u0448\u043b\u0430 "

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, ".\n\n"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\n\n\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u0435 \u043f\u043e\u0432\u0435\u0440\u0445 \u2014 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438 \u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0432\u0441\u0435\u0445 \u0447\u0435\u0442\u044b\u0440\u0451\u0445 \u0438\u0433\u0440 \u043e\u0441\u0442\u0430\u043d\u0443\u0442\u0441\u044f."

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda35;

    invoke-direct {v2, p0, v0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda35;-><init>(Lru/stalker/hub/HubActivity;[Ljava/lang/String;)V

    .line 945
    const-string v3, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda36;

    invoke-direct {v2, p0, v0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda36;-><init>(Lru/stalker/hub/HubActivity;[Ljava/lang/String;)V

    .line 946
    const-string v0, "\u0421\u0430\u0439\u0442"

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "\u041f\u043e\u0437\u0436\u0435"

    const/4 v2, 0x0

    .line 947
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 948
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_2
    :goto_0
    return-void
.end method

.method private startImport()V
    .locals 3

    .line 324
    invoke-static {p0}, Lru/stalker/hub/SettingsImport;->pending(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 325
    iput-boolean v0, p0, Lru/stalker/hub/HubActivity;->importing:Z

    .line 326
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 327
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda39;

    invoke-direct {v2, p0, v0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda39;-><init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;)V

    const-string v0, "settings-import"

    invoke-direct {v1, v2, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 339
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private statusText(Lru/stalker/hub/HubActivity$Game;)Ljava/lang/String;
    .locals 4

    .line 404
    invoke-virtual {p1}, Lru/stalker/hub/HubActivity$Game;->localOnly()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 405
    const-string p1, "\u041e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0438\u0433\u0440\u0443, \u0447\u0442\u043e\u0431\u044b \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0438\u0442\u044c \u0444\u0430\u0439\u043b\u044b \u0413\u0410\u041c\u041c\u042b"

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->gammaText(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 407
    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->gameDir(Lru/stalker/hub/HubActivity$Game;)Ljava/io/File;

    move-result-object v0

    .line 408
    iget-object v1, p1, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    const-string v2, "ns"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->nsStatus(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 410
    :cond_1
    iget-object v1, p1, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    const-string v2, "cop"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_3

    .line 411
    iget-object p1, p1, Lru/stalker/hub/HubActivity$Game;->prefs:Ljava/lang/String;

    const/4 v1, 0x4

    invoke-virtual {p0, p1, v1}, Lru/stalker/hub/HubActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 412
    const-string v1, "coc_mode"

    const/4 v3, 0x0

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string p1, "Call of Chernobyl 1.4.22 \u00b7 "

    :goto_0
    move-object v2, p1

    goto :goto_1

    .line 413
    :cond_2
    const-string v1, "gunslinger_mode"

    invoke-interface {p1, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_3

    const-string p1, "Gunslinger \u00b7 "

    goto :goto_0

    :cond_3
    :goto_1
    if-eqz v0, :cond_4

    .line 415
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u0438\u0433\u0440\u0430 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u00b7 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_4
    const-string p1, "\u0438\u0433\u0440\u0430 \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u2014 \u00ab\u0418\u0413\u0420\u0410\u0422\u042c\u00bb \u043f\u043e\u043c\u043e\u0436\u0435\u0442 \u043d\u0430\u0439\u0442\u0438 \u0435\u0451 \u0438\u043b\u0438 \u0441\u043a\u0430\u0447\u0430\u0442\u044c"

    return-object p1
.end method

.method private text(FILandroid/graphics/Typeface;)Landroid/widget/TextView;
    .locals 2

    .line 1817
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1818
    iget v1, p0, Lru/stalker/hub/HubActivity;->density:F

    mul-float/2addr p1, v1

    iget v1, p0, Lru/stalker/hub/HubActivity;->k:F

    mul-float/2addr p1, v1

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1819
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1820
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 1821
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method

.method static timeLeft(J)Ljava/lang/String;
    .locals 7

    const-wide/16 v0, 0x0

    cmp-long v0, p0, v0

    if-gtz v0, :cond_0

    .line 710
    const-string p0, ""

    return-object p0

    :cond_0
    const-wide/16 v0, 0x3e8

    .line 711
    div-long/2addr p0, v0

    const-wide/16 v0, 0xe10

    div-long v0, p0, v0

    const-wide/16 v2, 0x30

    cmp-long v2, v0, v2

    if-ltz v2, :cond_1

    const-wide/16 p0, 0x18

    .line 712
    div-long/2addr v0, p0

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "\u0435\u0449\u0451 "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, " \u0434\u043d."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 713
    :cond_1
    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    const-wide/16 v3, 0x3c

    div-long v5, p0, v3

    rem-long/2addr v5, v3

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    rem-long/2addr p0, v3

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "\u0434\u043e \u043a\u043e\u043d\u0446\u0430 %d:%02d:%02d"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private u(F)I
    .locals 1

    .line 1855
    iget v0, p0, Lru/stalker/hub/HubActivity;->density:F

    mul-float/2addr p1, v0

    iget v0, p0, Lru/stalker/hub/HubActivity;->k:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static wrap(II)Landroid/widget/LinearLayout$LayoutParams;
    .locals 2

    .line 1826
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1827
    iput p0, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1828
    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    return-object v0
.end method


# virtual methods
.method synthetic lambda$askNotifications$12$ru-stalker-hub-HubActivity()V
    .locals 2

    .line 863
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x33

    invoke-virtual {p0, v0, v1}, Lru/stalker/hub/HubActivity;->requestPermissions([Ljava/lang/String;I)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildContent$16$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 972
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->showUpdateDialog()V

    return-void
.end method

.method synthetic lambda$buildContent$17$ru-stalker-hub-HubActivity(Ljava/lang/String;Landroid/view/View;)V
    .locals 0

    .line 0
    if-nez p1, :cond_0

    .line 996
    invoke-direct {p0, p2}, Lru/stalker/hub/HubActivity;->controlsMenu(Landroid/view/View;)V

    return-void

    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildContent$18$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 1028
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->playGame()V

    return-void
.end method

.method synthetic lambda$buildContent$19$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 1041
    const-string p1, "log"

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$buildContent$20$ru-stalker-hub-HubActivity(ILandroid/view/View;)V
    .locals 0

    .line 1079
    iget p2, p0, Lru/stalker/hub/HubActivity;->sel:I

    if-eq p1, p2, :cond_0

    const/4 p2, 0x1

    invoke-direct {p0, p1, p2}, Lru/stalker/hub/HubActivity;->select(IZ)V

    :cond_0
    return-void
.end method

.method synthetic lambda$buildRoot$13$ru-stalker-hub-HubActivity(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .locals 4

    .line 887
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    const/4 v2, 0x0

    if-lt v0, v1, :cond_0

    .line 888
    invoke-virtual {p2}, Landroid/view/WindowInsets;->getDisplayCutout()Landroid/view/DisplayCutout;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 889
    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetLeft()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/DisplayCutout;->getSafeInsetRight()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v2

    move v1, v0

    .line 891
    :goto_0
    iget v3, p0, Lru/stalker/hub/HubActivity;->cutL:I

    if-ne v1, v3, :cond_2

    iget v3, p0, Lru/stalker/hub/HubActivity;->cutR:I

    if-eq v0, v3, :cond_1

    goto :goto_1

    :cond_1
    return-object p2

    .line 892
    :cond_2
    :goto_1
    iput v1, p0, Lru/stalker/hub/HubActivity;->cutL:I

    iput v0, p0, Lru/stalker/hub/HubActivity;->cutR:I

    .line 893
    iput v2, p0, Lru/stalker/hub/HubActivity;->builtW:I

    .line 894
    new-instance v0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda10;

    invoke-direct {v0, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    return-object p2
.end method

.method synthetic lambda$communityCard$35$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 1440
    const-string p1, "social"

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$controlsMenu$2$ru-stalker-hub-HubActivity([Ljava/lang/String;Landroid/view/MenuItem;)Z
    .locals 0

    .line 367
    invoke-interface {p2}, Landroid/view/MenuItem;->getItemId()I

    move-result p2

    aget-object p1, p1, p2

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->open(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method synthetic lambda$fetchGoogle$3$ru-stalker-hub-HubActivity([Ljava/lang/Object;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 375
    aget-object p1, p1, v0

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lru/stalker/hub/HubActivity;->googleState:I

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyGoogle()V

    return-void
.end method

.method synthetic lambda$fetchGoogle$4$ru-stalker-hub-HubActivity()V
    .locals 3

    .line 373
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/soc/HubLinks;->google(Landroid/content/Context;)[Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 375
    :cond_0
    iget-object v1, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda26;

    invoke-direct {v2, p0, v0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda26;-><init>(Lru/stalker/hub/HubActivity;[Ljava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$fetchOnline$5$ru-stalker-hub-HubActivity(Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 6

    .line 0
    const/4 v0, -0x1

    if-eqz p1, :cond_3

    .line 513
    const-string v1, "online"

    invoke-virtual {p1, v1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Lru/stalker/hub/HubActivity;->online:I

    .line 514
    const-string v1, "playing"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const/4 v2, 0x0

    .line 515
    :goto_0
    sget-object v3, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    array-length v4, v3

    if-ge v2, v4, :cond_2

    iget-object v4, p0, Lru/stalker/hub/HubActivity;->playing:[I

    if-eqz v1, :cond_1

    aget-object v5, v3, v2

    invoke-virtual {v5}, Lru/stalker/hub/HubActivity$Game;->localOnly()Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_1

    :cond_0
    aget-object v3, v3, v2

    iget-object v3, v3, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v3

    goto :goto_2

    :cond_1
    :goto_1
    move v3, v0

    :goto_2
    aput v3, v4, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 516
    :cond_2
    const-string v1, "legend"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/hub/HubActivity;->legendNow:Lorg/json/JSONObject;

    .line 517
    const-string v1, "legendDay"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/hub/HubActivity;->legendDay:Lorg/json/JSONObject;

    :cond_3
    if-eqz p2, :cond_4

    .line 519
    const-string p1, "today"

    invoke-virtual {p2, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lru/stalker/hub/HubActivity;->today:I

    :cond_4
    if-eqz p3, :cond_5

    .line 520
    const-string p1, "fund"

    invoke-virtual {p3, p1, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Lru/stalker/hub/HubActivity;->prizeFund:I

    :cond_5
    if-eqz p4, :cond_6

    .line 521
    const-string p1, "games"

    invoke-virtual {p4, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p2

    if-eqz p2, :cond_6

    .line 522
    invoke-virtual {p4, p1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/hub/HubActivity;->promoGames:Lorg/json/JSONObject;

    .line 523
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p2, "hub_promo"

    invoke-virtual {p4}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 525
    :cond_6
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyOnline()V

    .line 526
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyPromo()V

    return-void
.end method

.method synthetic lambda$fetchOnline$6$ru-stalker-hub-HubActivity()V
    .locals 7

    .line 510
    const-string v0, "https://stalker-mobile.ru/api/social/zone?lv=2"

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->getJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    const-string v0, "https://stalker-mobile.ru/api/presence"

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->getJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    const-string v0, "https://stalker-mobile.ru/api/promo"

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->getJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v6

    const-string v0, "https://stalker-mobile.ru/api/social/prizes"

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->getJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    .line 511
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda24;-><init>(Lru/stalker/hub/HubActivity;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$linksRow$21$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 1099
    invoke-static {p0}, Lru/stalker/soc/HubLinks;->vk(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$linksRow$22$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 1102
    invoke-static {p0}, Lru/stalker/soc/HubLinks;->channel(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$linksRow$23$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 1105
    const-string p1, "google"

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->open(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$linksRow$24$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 1108
    invoke-static {}, Lru/stalker/soc/HubLinks;->site()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$netButton$25$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 1144
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->showReserve()V

    return-void
.end method

.method synthetic lambda$onNews$8$ru-stalker-hub-HubActivity(Ljava/util/List;)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 781
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/hub/HubNews$Item;

    .line 782
    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->showNews(Lru/stalker/hub/HubNews$Item;)Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p1}, Lru/stalker/hub/HubNews;->markNotified(Lru/stalker/hub/HubNews$Item;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$onNews$9$ru-stalker-hub-HubActivity(Landroid/content/Context;Ljava/util/List;Z)V
    .locals 0

    .line 778
    invoke-static {p1, p2}, Lru/stalker/hub/HubNews;->notifyItems(Landroid/content/Context;Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    .line 779
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_1

    if-eqz p3, :cond_0

    goto :goto_0

    .line 780
    :cond_0
    iget-object p2, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    new-instance p3, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p1}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/hub/HubActivity;Ljava/util/List;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method synthetic lambda$openNewsExtra$10$ru-stalker-hub-HubActivity(Lru/stalker/hub/HubNews$Item;)V
    .locals 0

    .line 853
    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->showNews(Lru/stalker/hub/HubNews$Item;)Z

    return-void
.end method

.method synthetic lambda$openNewsExtra$11$ru-stalker-hub-HubActivity(Lru/stalker/hub/HubNews$Item;)V
    .locals 2

    .line 852
    invoke-static {p1}, Lru/stalker/hub/HubNews;->loadImageInto(Lru/stalker/hub/HubNews$Item;)V

    .line 853
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda38;

    invoke-direct {v1, p0, p1}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda38;-><init>(Lru/stalker/hub/HubActivity;Lru/stalker/hub/HubNews$Item;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$promoLineView$7$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 1

    .line 741
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->promoPlace:Ljava/lang/String;

    if-eqz p1, :cond_0

    const-string v0, "help:"

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    iget-object p1, p0, Lru/stalker/hub/HubActivity;->promoPlace:Ljava/lang/String;

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->helpClick(Ljava/lang/String;)V

    return-void

    .line 742
    :cond_0
    const-string p1, "news"

    iget-object v0, p0, Lru/stalker/hub/HubActivity;->promoPlace:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->newsBannerClick()V

    return-void

    .line 743
    :cond_1
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->promoPlace:Ljava/lang/String;

    if-eqz p1, :cond_2

    const-string v0, "shop|mp|social|donate|saves|settings|mods"

    invoke-virtual {p1, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_2

    iget-object p1, p0, Lru/stalker/hub/HubActivity;->promoPlace:Ljava/lang/String;

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->open(Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method synthetic lambda$showReserve$26$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 1163
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->closeReserve()V

    return-void
.end method

.method synthetic lambda$showReserve$27$ru-stalker-hub-HubActivity([Landroid/view/View;)V
    .locals 3

    .line 1229
    invoke-static {}, Lru/stalker/hub/Channel;->on()Z

    move-result v0

    const/4 v1, 0x0

    .line 1230
    aget-object v1, p1, v1

    xor-int/lit8 v2, v0, 0x1

    invoke-direct {p0, v1, v2}, Lru/stalker/hub/HubActivity;->markOption(Landroid/view/View;Z)V

    const/4 v1, 0x1

    .line 1231
    aget-object p1, p1, v1

    invoke-direct {p0, p1, v0}, Lru/stalker/hub/HubActivity;->markOption(Landroid/view/View;Z)V

    .line 1232
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyReserve()V

    return-void
.end method

.method synthetic lambda$showReserve$28$ru-stalker-hub-HubActivity(Landroid/widget/TextView;JJLandroid/widget/TextView;)V
    .locals 6

    .line 0
    const/4 v0, 0x1

    .line 1243
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1244
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->reservePanel:Landroid/view/View;

    if-nez p1, :cond_0

    return-void

    :cond_0
    const-wide/16 v1, 0x0

    cmp-long p1, p2, v1

    .line 1245
    const-string v3, " \u043c\u0441"

    if-ltz p1, :cond_1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "\u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e \u2014 "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_1
    const-string p2, "\u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e \u2014 \u043d\u0435\u0442 \u043e\u0442\u0432\u0435\u0442\u0430"

    :goto_0
    cmp-long p3, p4, v1

    if-ltz p3, :cond_2

    .line 1246
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0447\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441 \u2014 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    goto :goto_1

    :cond_2
    const-string p4, "\u0447\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441 \u2014 \u043d\u0435\u0442 \u043e\u0442\u0432\u0435\u0442\u0430"

    .line 1247
    :goto_1
    invoke-static {}, Lru/stalker/hub/Channel;->on()Z

    move-result p5

    const/4 v1, 0x0

    if-eqz p5, :cond_3

    if-ltz p3, :cond_4

    goto :goto_2

    :cond_3
    if-ltz p1, :cond_4

    goto :goto_2

    :cond_4
    move v0, v1

    :goto_2
    if-eqz v0, :cond_5

    const p1, -0x641f86

    goto :goto_3

    :cond_5
    const p1, -0x177596

    .line 1249
    :goto_3
    invoke-virtual {p6, p1}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz v0, :cond_6

    .line 1250
    const-string p1, ""

    goto :goto_4

    :cond_6
    const-string p1, "  \u00b7  \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442"

    if-eqz p5, :cond_7

    goto :goto_4

    :cond_7
    if-ltz p3, :cond_8

    const-string p1, "  \u00b7  \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u0427\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441\u00bb"

    .line 1251
    :cond_8
    :goto_4
    new-instance p3, Ljava/lang/StringBuilder;

    const-string p5, "\u0421\u0432\u044f\u0437\u044c: "

    invoke-direct {p3, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ", "

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p6, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$showReserve$29$ru-stalker-hub-HubActivity(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 9

    .line 1240
    invoke-static {}, Lru/stalker/hub/HubActivity;->pingDirect()J

    move-result-wide v3

    .line 1241
    invoke-static {}, Lru/stalker/hub/Channel;->ping()J

    move-result-wide v5

    .line 1242
    iget-object v8, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    new-instance v0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;

    move-object v1, p0

    move-object v2, p1

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/hub/HubActivity;Landroid/widget/TextView;JJLandroid/widget/TextView;)V

    invoke-virtual {v8, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$showReserve$30$ru-stalker-hub-HubActivity(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 1235
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const v1, -0x373b48

    .line 1236
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1237
    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u043e\u0431\u0430 \u043f\u0443\u0442\u0438\u2026"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1238
    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 1239
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda25;

    invoke-direct {v1, p0, p2, p1}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda25;-><init>(Lru/stalker/hub/HubActivity;Landroid/widget/TextView;Landroid/widget/TextView;)V

    const-string p1, "net-ping"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 1253
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method synthetic lambda$showReserve$34$ru-stalker-hub-HubActivity(Landroid/view/View;)V
    .locals 0

    .line 1258
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->closeReserve()V

    return-void
.end method

.method synthetic lambda$showUpdateDialog$14$ru-stalker-hub-HubActivity([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 945
    invoke-static {p0}, Lru/stalker/soc/HubLinks;->downloadUpdate(Landroid/content/Context;)Z

    move-result p2

    if-nez p2, :cond_0

    const/4 p2, 0x2

    aget-object p1, p1, p2

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->openUrl(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$showUpdateDialog$15$ru-stalker-hub-HubActivity([Ljava/lang/String;Landroid/content/DialogInterface;I)V
    .locals 0

    .line 0
    const/4 p2, 0x2

    .line 946
    aget-object p1, p1, p2

    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->openUrl(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startImport$0$ru-stalker-hub-HubActivity(Ljava/util/List;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 330
    iput-boolean v0, p0, Lru/stalker/hub/HubActivity;->importing:Z

    .line 331
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    .line 332
    const-string v0, ", "

    invoke-static {v0, p1}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041f\u0435\u0440\u0435\u043d\u0435\u0441\u0435\u043d\u043e \u0438\u0437 \u043f\u0440\u0435\u0436\u043d\u0438\u0445 \u043b\u0430\u0443\u043d\u0447\u0435\u0440\u043e\u0432 ("

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "): \u043f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b, \u0443\u043f\u0440\u0430\u0432\u043b\u0435\u043d\u0438\u0435, \u0440\u0430\u0441\u043a\u043b\u0430\u0434\u043a\u0438 \u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x1

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 333
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 334
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->status:Landroid/widget/TextView;

    if-eqz p1, :cond_0

    sget-object v0, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    iget v1, p0, Lru/stalker/hub/HubActivity;->sel:I

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->statusText(Lru/stalker/hub/HubActivity$Game;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 336
    :cond_0
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->afterImport:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    invoke-virtual {p0, v0}, Lru/stalker/hub/HubActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 337
    :cond_1
    iget-object p1, p0, Lru/stalker/hub/HubActivity;->afterImport:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method

.method synthetic lambda$startImport$1$ru-stalker-hub-HubActivity(Landroid/content/Context;)V
    .locals 2

    .line 328
    invoke-static {p1}, Lru/stalker/hub/SettingsImport;->run(Landroid/content/Context;)Ljava/util/List;

    move-result-object p1

    .line 329
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda34;

    invoke-direct {v1, p0, p1}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda34;-><init>(Lru/stalker/hub/HubActivity;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 233
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->reservePanel:Landroid/view/View;

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->closeReserve()V

    return-void

    .line 234
    :cond_0
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 206
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 207
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    iput v0, p0, Lru/stalker/hub/HubActivity;->density:F

    .line 208
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "hub_game"

    const-string v2, "soc"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->indexOf(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lru/stalker/hub/HubActivity;->sel:I

    .line 210
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "hub_promo"

    const-string v3, "{}"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "games"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/hub/HubActivity;->promoGames:Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 213
    :catch_0
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->buildRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, v0}, Lru/stalker/hub/HubActivity;->setContentView(Landroid/view/View;)V

    .line 214
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->immersive()V

    .line 215
    invoke-static {p0}, Lru/stalker/soc/HubLinks;->refresh(Landroid/content/Context;)V

    .line 216
    invoke-static {p0}, Lru/stalker/soc/HubLinks;->sendCrash(Landroid/content/Context;)V

    .line 217
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->startImport()V

    .line 218
    new-instance v0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda17;

    invoke-direct {v0, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda17;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-static {p0, v0}, Lru/stalker/soc/HubLinks;->checkUpdates(Landroid/content/Context;Ljava/lang/Runnable;)V

    if-nez p1, :cond_0

    .line 219
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "show_update"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda18;

    invoke-direct {v1, p0}, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda18;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_0
    if-nez p1, :cond_1

    .line 220
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->openNewsExtra(Landroid/content/Intent;)V

    .line 221
    :cond_1
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->askNotifications()V

    .line 223
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "game"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    if-nez p1, :cond_3

    .line 225
    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->gameIntent(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 226
    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lru/stalker/hub/HubActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 227
    :cond_2
    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->launch(Landroid/content/Intent;)V

    :cond_3
    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 3

    .line 256
    invoke-super {p0, p1}, Landroid/app/Activity;->onNewIntent(Landroid/content/Intent;)V

    .line 257
    invoke-virtual {p0, p1}, Lru/stalker/hub/HubActivity;->setIntent(Landroid/content/Intent;)V

    .line 259
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    move-result-object v0

    sget-object v1, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    iget v2, p0, Lru/stalker/hub/HubActivity;->sel:I

    aget-object v1, v1, v2

    iget-object v1, v1, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    const-string v2, "hub_game"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/hub/HubActivity;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 260
    iget v1, p0, Lru/stalker/hub/HubActivity;->sel:I

    if-eq v0, v1, :cond_0

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->content:Landroid/view/View;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lru/stalker/hub/HubActivity;->select(IZ)V

    .line 261
    :cond_0
    invoke-direct {p0, p1}, Lru/stalker/hub/HubActivity;->openNewsExtra(Landroid/content/Intent;)V

    return-void
.end method

.method protected onPause()V
    .locals 2

    .line 266
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    .line 267
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->onlineTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 268
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->helpTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 269
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->promoTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 270
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->newsRotate:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onResume()V
    .locals 4

    .line 239
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    .line 240
    invoke-static {}, Lru/stalker/hub/App;->common()Landroid/content/SharedPreferences;

    .line 241
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->immersive()V

    .line 242
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->status:Landroid/widget/TextView;

    if-eqz v0, :cond_0

    sget-object v1, Lru/stalker/hub/HubActivity;->GAMES:[Lru/stalker/hub/HubActivity$Game;

    iget v2, p0, Lru/stalker/hub/HubActivity;->sel:I

    aget-object v1, v1, v2

    invoke-direct {p0, v1}, Lru/stalker/hub/HubActivity;->statusText(Lru/stalker/hub/HubActivity$Game;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 243
    :cond_0
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->applyReserve()V

    .line 244
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->onlineTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 245
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->onlineTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 246
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->helpTick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 247
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->helpTick:Ljava/lang/Runnable;

    const-wide/16 v2, 0x5dc

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 248
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->fetchGoogle()V

    .line 250
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/hub/HubActivity;->newsAt:J

    sub-long/2addr v0, v2

    const-wide/32 v2, 0x927c0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1

    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->fetchNews()V

    .line 251
    :cond_1
    iget-object v0, p0, Lru/stalker/hub/HubActivity;->newsBanner:Lru/stalker/hub/HubNews$Item;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->newsRotate:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lru/stalker/hub/HubActivity;->ui:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/hub/HubActivity;->newsRotate:Ljava/lang/Runnable;

    const-wide/16 v2, 0x1f40

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_2
    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 275
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 276
    invoke-direct {p0}, Lru/stalker/hub/HubActivity;->immersive()V

    :cond_0
    return-void
.end method
