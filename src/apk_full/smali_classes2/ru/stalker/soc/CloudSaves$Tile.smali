.class final Lru/stalker/soc/CloudSaves$Tile;
.super Landroid/widget/LinearLayout;
.source "CloudSaves.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/CloudSaves;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Tile"
.end annotation


# instance fields
.field private final buttons:Landroid/widget/LinearLayout;

.field private final get:Landroid/widget/TextView;

.field private final hint:Landroid/widget/TextView;

.field private final send:Landroid/widget/TextView;

.field state:Ljava/lang/String;

.field private final status:Landroid/widget/TextView;

.field private final sw:Lru/stalker/soc/SettingsWidgets$SwitchView;


# direct methods
.method constructor <init>(Landroid/content/Context;Lru/stalker/soc/SettingsPage$Host;)V
    .locals 10

    .line 1004
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1001
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/soc/CloudSaves$Tile;->state:Ljava/lang/String;

    const/4 v1, 0x1

    .line 1005
    invoke-virtual {p0, v1}, Lru/stalker/soc/CloudSaves$Tile;->setOrientation(I)V

    .line 1006
    new-instance v2, Lru/stalker/soc/SettingsWidgets$TileBg;

    invoke-direct {v2, p1}, Lru/stalker/soc/SettingsWidgets$TileBg;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v2}, Lru/stalker/soc/CloudSaves$Tile;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 1007
    invoke-direct {p0, v2}, Lru/stalker/soc/CloudSaves$Tile;->px(F)I

    move-result v3

    const/high16 v4, 0x41100000    # 9.0f

    invoke-direct {p0, v4}, Lru/stalker/soc/CloudSaves$Tile;->px(F)I

    move-result v5

    invoke-direct {p0, v2}, Lru/stalker/soc/CloudSaves$Tile;->px(F)I

    move-result v2

    invoke-direct {p0, v4}, Lru/stalker/soc/CloudSaves$Tile;->px(F)I

    move-result v4

    invoke-virtual {p0, v3, v5, v2, v4}, Lru/stalker/soc/CloudSaves$Tile;->setPadding(IIII)V

    .line 1008
    new-instance v2, Landroid/widget/LinearLayout;

    invoke-direct {v2, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 1009
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 1010
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/high16 v4, 0x41680000    # 14.5f

    const v5, -0x131c38

    .line 1011
    const-string v6, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435"

    invoke-static {p1, v6, v4, v5, v1}, Lru/stalker/soc/CloudSaves$Tile;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v4, v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1012
    new-instance v1, Lru/stalker/soc/SettingsWidgets$SwitchView;

    invoke-direct {v1, p1}, Lru/stalker/soc/SettingsWidgets$SwitchView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lru/stalker/soc/CloudSaves$Tile;->sw:Lru/stalker/soc/SettingsWidgets$SwitchView;

    .line 1013
    invoke-static {}, Lru/stalker/soc/CloudSaves;->enabled()Z

    move-result v4

    invoke-virtual {v1, v4, v3}, Lru/stalker/soc/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 1014
    new-instance v4, Lru/stalker/soc/CloudSaves$Tile$$ExternalSyntheticLambda0;

    invoke-direct {v4}, Lru/stalker/soc/CloudSaves$Tile$$ExternalSyntheticLambda0;-><init>()V

    invoke-virtual {v1, v4}, Lru/stalker/soc/SettingsWidgets$SwitchView;->setListener(Lru/stalker/soc/SettingsWidgets$OnToggle;)V

    .line 1019
    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1020
    invoke-virtual {p0, v2}, Lru/stalker/soc/CloudSaves$Tile;->addView(Landroid/view/View;)V

    const v1, -0x65697c

    const/high16 v2, 0x41380000    # 11.5f

    .line 1021
    invoke-static {p1, v0, v2, v1, v3}, Lru/stalker/soc/CloudSaves$Tile;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, p0, Lru/stalker/soc/CloudSaves$Tile;->hint:Landroid/widget/TextView;

    const/4 v4, 0x2

    .line 1022
    invoke-direct {p0, v4}, Lru/stalker/soc/CloudSaves$Tile;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v7

    invoke-virtual {p0, v1, v7}, Lru/stalker/soc/CloudSaves$Tile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const v1, -0x171b28

    .line 1023
    invoke-static {p1, v0, v2, v1, v3}, Lru/stalker/soc/CloudSaves$Tile;->text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/CloudSaves$Tile;->status:Landroid/widget/TextView;

    const/4 v1, 0x4

    .line 1024
    invoke-direct {p0, v1}, Lru/stalker/soc/CloudSaves$Tile;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Lru/stalker/soc/CloudSaves$Tile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1025
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lru/stalker/soc/CloudSaves$Tile;->buttons:Landroid/widget/LinearLayout;

    .line 1026
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1027
    const-string p1, "\u041e\u0442\u043f\u0440\u0430\u0432\u0438\u0442\u044c \u0441\u0435\u0439\u0447\u0430\u0441"

    const/high16 v0, 0x42180000    # 38.0f

    invoke-interface {p2, p1, v3, v0}, Lru/stalker/soc/SettingsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/soc/CloudSaves$Tile;->send:Landroid/widget/TextView;

    .line 1028
    const-string v1, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u0437 \u043e\u0431\u043b\u0430\u043a\u0430"

    invoke-interface {p2, v1, v3, v0}, Lru/stalker/soc/SettingsPage$Host;->slat(Ljava/lang/String;ZF)Landroid/widget/TextView;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/soc/CloudSaves$Tile;->get:Landroid/widget/TextView;

    .line 1029
    filled-new-array {p1, p2}, [Landroid/widget/TextView;

    move-result-object p1

    move p2, v3

    :goto_0
    if-ge p2, v4, :cond_1

    aget-object v0, p1, p2

    const/high16 v1, 0x41600000    # 14.0f

    .line 1030
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const/high16 v1, 0x41000000    # 8.0f

    .line 1031
    invoke-direct {p0, v1}, Lru/stalker/soc/CloudSaves$Tile;->px(F)I

    move-result v2

    const/high16 v7, 0x40800000    # 4.0f

    invoke-direct {p0, v7}, Lru/stalker/soc/CloudSaves$Tile;->px(F)I

    move-result v7

    invoke-direct {p0, v1}, Lru/stalker/soc/CloudSaves$Tile;->px(F)I

    move-result v8

    const/high16 v9, 0x40c00000    # 6.0f

    invoke-direct {p0, v9}, Lru/stalker/soc/CloudSaves$Tile;->px(F)I

    move-result v9

    invoke-virtual {v0, v2, v7, v8, v9}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1032
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1033
    iget-object v7, p0, Lru/stalker/soc/CloudSaves$Tile;->get:Landroid/widget/TextView;

    if-ne v0, v7, :cond_0

    invoke-direct {p0, v1}, Lru/stalker/soc/CloudSaves$Tile;->px(F)I

    move-result v1

    iput v1, v2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1034
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/CloudSaves$Tile;->buttons:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 1036
    :cond_1
    iget-object p1, p0, Lru/stalker/soc/CloudSaves$Tile;->send:Landroid/widget/TextView;

    new-instance p2, Lru/stalker/soc/CloudSaves$Tile$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lru/stalker/soc/CloudSaves$Tile$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/CloudSaves$Tile;)V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1037
    iget-object p1, p0, Lru/stalker/soc/CloudSaves$Tile;->get:Landroid/widget/TextView;

    new-instance p2, Lru/stalker/soc/CloudSaves$Tile$$ExternalSyntheticLambda2;

    invoke-direct {p2}, Lru/stalker/soc/CloudSaves$Tile$$ExternalSyntheticLambda2;-><init>()V

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1038
    iget-object p1, p0, Lru/stalker/soc/CloudSaves$Tile;->buttons:Landroid/widget/LinearLayout;

    const/16 p2, 0x8

    invoke-direct {p0, p2}, Lru/stalker/soc/CloudSaves$Tile;->lp(I)Landroid/widget/LinearLayout$LayoutParams;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/soc/CloudSaves$Tile;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1039
    invoke-virtual {p0}, Lru/stalker/soc/CloudSaves$Tile;->show()V

    return-void
.end method

.method static synthetic lambda$new$0(Z)V
    .locals 2

    .line 1015
    invoke-static {}, Lru/stalker/soc/CloudSaves;->-$$Nest$smprefs()Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "on"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    if-eqz p0, :cond_0

    .line 1016
    invoke-static {}, Lru/stalker/soc/CloudSaves;->profileChanged()V

    return-void

    :cond_0
    const/4 p0, 0x1

    .line 1017
    invoke-static {p0}, Lru/stalker/soc/CloudSaves;->-$$Nest$smupdateTile(Z)V

    return-void
.end method

.method static synthetic lambda$new$2(Landroid/view/View;)V
    .locals 0

    .line 1037
    invoke-static {}, Lru/stalker/soc/CloudSaves;->enabled()Z

    move-result p0

    if-eqz p0, :cond_0

    invoke-static {}, Lru/stalker/soc/CloudSaves;->-$$Nest$sfgetprogress()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    invoke-static {}, Lru/stalker/soc/CloudSaves;->restore()V

    :cond_0
    return-void
.end method

.method private lp(I)Landroid/widget/LinearLayout$LayoutParams;
    .locals 3

    .line 1067
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    int-to-float p1, p1

    .line 1068
    invoke-direct {p0, p1}, Lru/stalker/soc/CloudSaves$Tile;->px(F)I

    move-result p1

    iput p1, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    return-object v0
.end method

.method private px(F)I
    .locals 1

    .line 1073
    invoke-virtual {p0}, Lru/stalker/soc/CloudSaves$Tile;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/soc/SettingsWidgets;->dp(Landroid/content/Context;F)F

    move-result p1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .locals 1

    .line 1077
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1078
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1079
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1080
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_0

    .line 1081
    sget-object p0, Lru/stalker/soc/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p0, Lru/stalker/soc/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const/4 p0, 0x0

    .line 1082
    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    return-object v0
.end method


# virtual methods
.method synthetic lambda$new$1$ru-stalker-soc-CloudSaves$Tile(Landroid/view/View;)V
    .locals 1

    .line 1036
    invoke-static {}, Lru/stalker/soc/CloudSaves;->enabled()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-static {}, Lru/stalker/soc/CloudSaves;->-$$Nest$sfgetprogress()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    invoke-static {}, Lru/stalker/soc/CloudSaves;->sendNow()V

    iget-object p1, p0, Lru/stalker/soc/CloudSaves$Tile;->status:Landroid/widget/TextView;

    const-string v0, "\u041e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u044e\u2026"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method public onVisibilityAggregated(Z)V
    .locals 0

    .line 1059
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->onVisibilityAggregated(Z)V

    if-eqz p1, :cond_1

    .line 1061
    iget-object p1, p0, Lru/stalker/soc/CloudSaves$Tile;->state:Ljava/lang/String;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    const-string p1, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u043e\u0431\u043b\u0430\u043a\u043e\u2026"

    iput-object p1, p0, Lru/stalker/soc/CloudSaves$Tile;->state:Ljava/lang/String;

    :cond_0
    const/4 p1, 0x1

    .line 1062
    invoke-static {p1}, Lru/stalker/soc/CloudSaves;->-$$Nest$smupdateTile(Z)V

    :cond_1
    return-void
.end method

.method show()V
    .locals 7

    .line 1043
    invoke-static {}, Lru/stalker/soc/CloudSaves;->enabled()Z

    move-result v0

    .line 1044
    iget-object v1, p0, Lru/stalker/soc/CloudSaves$Tile;->sw:Lru/stalker/soc/SettingsWidgets$SwitchView;

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Lru/stalker/soc/SettingsWidgets$SwitchView;->setOn(ZZ)V

    .line 1045
    invoke-static {}, Lru/stalker/soc/CloudSaves;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object v1

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-static {}, Lru/stalker/soc/CloudSaves;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/soc/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 1046
    :goto_0
    iget-object v3, p0, Lru/stalker/soc/CloudSaves$Tile;->state:Ljava/lang/String;

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    invoke-static {}, Lru/stalker/soc/CloudSaves;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_1

    invoke-static {}, Lru/stalker/soc/CloudSaves;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object v3

    const-string v5, "cloud_saves"

    const/4 v6, 0x4

    invoke-virtual {v3, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "profile:"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1

    goto :goto_1

    :cond_1
    move v4, v2

    .line 1047
    :cond_2
    :goto_1
    iget-object v1, p0, Lru/stalker/soc/CloudSaves$Tile;->hint:Landroid/widget/TextView;

    if-eqz v4, :cond_3

    const-string v3, "\u0417\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb, \u0438 \u043f\u0440\u043e\u0445\u043e\u0436\u0434\u0435\u043d\u0438\u0435 \u0431\u0443\u0434\u0435\u0442 \u0445\u0440\u0430\u043d\u0438\u0442\u044c\u0441\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435"

    goto :goto_2

    .line 1048
    :cond_3
    const-string v3, "\u041f\u0440\u043e\u0445\u043e\u0436\u0434\u0435\u043d\u0438\u0435 \u0445\u0440\u0430\u043d\u0438\u0442\u0441\u044f \u0432 \u043f\u0440\u043e\u0444\u0438\u043b\u0435 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432\u00bb: \u043f\u043e\u0441\u043b\u0435 \u043a\u0430\u0436\u0434\u043e\u0439 \u0438\u0433\u0440\u044b \u043d\u043e\u0432\u044b\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0443\u0445\u043e\u0434\u044f\u0442 \u0432 \u043e\u0431\u043b\u0430\u043a\u043e. \u041d\u0430 \u043d\u043e\u0432\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0432\u043e\u0439\u0434\u0438\u0442\u0435 \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b \u0432 \u0442\u043e\u0442 \u0436\u0435 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0438 \u0441\u043a\u0430\u0447\u0430\u0439\u0442\u0435 \u0438\u0445."

    .line 1047
    :goto_2
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1050
    invoke-static {}, Lru/stalker/soc/CloudSaves;->-$$Nest$sfgetprogress()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-static {}, Lru/stalker/soc/CloudSaves;->-$$Nest$sfgetprogress()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_4
    iget-object v1, p0, Lru/stalker/soc/CloudSaves$Tile;->state:Ljava/lang/String;

    .line 1051
    :goto_3
    iget-object v3, p0, Lru/stalker/soc/CloudSaves$Tile;->status:Landroid/widget/TextView;

    if-nez v1, :cond_5

    const-string v5, ""

    goto :goto_4

    :cond_5
    move-object v5, v1

    :goto_4
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1052
    iget-object v3, p0, Lru/stalker/soc/CloudSaves$Tile;->status:Landroid/widget/TextView;

    const/16 v5, 0x8

    if-nez v4, :cond_7

    if-eqz v1, :cond_7

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    goto :goto_5

    :cond_6
    move v1, v2

    goto :goto_6

    :cond_7
    :goto_5
    move v1, v5

    :goto_6
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1053
    iget-object v1, p0, Lru/stalker/soc/CloudSaves$Tile;->buttons:Landroid/widget/LinearLayout;

    if-eqz v4, :cond_8

    move v2, v5

    :cond_8
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1054
    iget-object v1, p0, Lru/stalker/soc/CloudSaves$Tile;->send:Landroid/widget/TextView;

    const/high16 v2, 0x3f800000    # 1.0f

    const v3, 0x3ee66666    # 0.45f

    if-eqz v0, :cond_9

    move v4, v2

    goto :goto_7

    :cond_9
    move v4, v3

    :goto_7
    invoke-virtual {v1, v4}, Landroid/widget/TextView;->setAlpha(F)V

    .line 1055
    iget-object v1, p0, Lru/stalker/soc/CloudSaves$Tile;->get:Landroid/widget/TextView;

    if-eqz v0, :cond_a

    goto :goto_8

    :cond_a
    move v2, v3

    :goto_8
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    return-void
.end method
