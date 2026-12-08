.class public Lru/stalker/cop/SavesActivity;
.super Landroid/app/Activity;
.source "SavesActivity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/SavesActivity$Shade;,
        Lru/stalker/cop/SavesActivity$Shot;,
        Lru/stalker/cop/SavesActivity$Item;,
        Lru/stalker/cop/SavesActivity$Card;
    }
.end annotation


# static fields
.field static final EXTRA_LOAD:Ljava/lang/String; = "load"

.field private static final MONTHS:[Ljava/lang/String;

.field private static final TAB_ALL:I = 0x0

.field private static final TAB_CLOUD:I = 0x2

.field private static final TAB_PHONE:I = 0x1


# instance fields
.field private btnGap:I

.field private busy:Z

.field private cloudBtn:Lru/stalker/cop/DonateActivity$Btn;

.field private cloudKnown:Z

.field private delBtn:Lru/stalker/cop/DonateActivity$Btn;

.field private empty:Landroid/widget/TextView;

.field private gameDir:Ljava/io/File;

.field private go:Lru/stalker/cop/DonateActivity$Btn;

.field private grid:Landroid/widget/LinearLayout;

.field private final io:Ljava/util/concurrent/ExecutorService;

.field private final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/cop/SavesActivity$Item;",
            ">;"
        }
    .end annotation
.end field

.field private kList:F

.field private kPanel:F

.field private final net:Ljava/util/concurrent/ExecutorService;

.field private noProfile:Z

.field private offline:Z

.field private pMeta:Landroid/widget/TextView;

.field private pName:Landroid/widget/TextView;

.field private pPlace:Landroid/widget/TextView;

.field private pState:Landroid/widget/TextView;

.field private pTime:Landroid/widget/TextView;

.field private panelForm:Landroid/widget/LinearLayout;

.field private refits:I

.field private selected:Lru/stalker/cop/SavesActivity$Item;

.field private shot:Lru/stalker/cop/SavesActivity$Shot;

.field private slot:Lru/stalker/cop/CloudSaves$Slot;

.field private stats:Landroid/widget/TextView;

.field private tab:I

.field private tabAll:Lru/stalker/cop/DonateActivity$Btn;

.field private tabCloud:Lru/stalker/cop/DonateActivity$Btn;

.field private tabPhone:Lru/stalker/cop/DonateActivity$Btn;

.field private final thumbs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final ui:Landroid/os/Handler;


# direct methods
.method static bridge synthetic -$$Nest$fgetkList(Lru/stalker/cop/SavesActivity;)F
    .locals 0

    iget p0, p0, Lru/stalker/cop/SavesActivity;->kList:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetkPanel(Lru/stalker/cop/SavesActivity;)F
    .locals 0

    iget p0, p0, Lru/stalker/cop/SavesActivity;->kPanel:F

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpanelForm(Lru/stalker/cop/SavesActivity;)Landroid/widget/LinearLayout;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/SavesActivity;->panelForm:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetrefits(Lru/stalker/cop/SavesActivity;)I
    .locals 0

    iget p0, p0, Lru/stalker/cop/SavesActivity;->refits:I

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetselected(Lru/stalker/cop/SavesActivity;)Lru/stalker/cop/SavesActivity$Item;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetshot(Lru/stalker/cop/SavesActivity;)Lru/stalker/cop/SavesActivity$Shot;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/SavesActivity;->shot:Lru/stalker/cop/SavesActivity$Shot;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetthumbs(Lru/stalker/cop/SavesActivity;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/SavesActivity;->thumbs:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputkPanel(Lru/stalker/cop/SavesActivity;F)V
    .locals 0

    iput p1, p0, Lru/stalker/cop/SavesActivity;->kPanel:F

    return-void
.end method

.method static bridge synthetic -$$Nest$fputrefits(Lru/stalker/cop/SavesActivity;I)V
    .locals 0

    iput p1, p0, Lru/stalker/cop/SavesActivity;->refits:I

    return-void
.end method

.method static bridge synthetic -$$Nest$mbuild(Lru/stalker/cop/SavesActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->build()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mload(Lru/stalker/cop/SavesActivity;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->load()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mpx(Lru/stalker/cop/SavesActivity;F)I
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$mselect(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Item;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/cop/SavesActivity;->select(Lru/stalker/cop/SavesActivity$Item;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mthumb(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Item;Ljava/lang/Runnable;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/cop/SavesActivity;->thumb(Lru/stalker/cop/SavesActivity$Item;Ljava/lang/Runnable;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smkind(Lru/stalker/cop/SavesActivity$Item;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/cop/SavesActivity;->kind(Lru/stalker/cop/SavesActivity$Item;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 12

    .line 47
    const-string v10, "\u043d\u043e\u044f\u0431\u0440\u044f"

    const-string v11, "\u0434\u0435\u043a\u0430\u0431\u0440\u044f"

    const-string v0, "\u044f\u043d\u0432\u0430\u0440\u044f"

    const-string v1, "\u0444\u0435\u0432\u0440\u0430\u043b\u044f"

    const-string v2, "\u043c\u0430\u0440\u0442\u0430"

    const-string v3, "\u0430\u043f\u0440\u0435\u043b\u044f"

    const-string v4, "\u043c\u0430\u044f"

    const-string v5, "\u0438\u044e\u043d\u044f"

    const-string v6, "\u0438\u044e\u043b\u044f"

    const-string v7, "\u0430\u0432\u0433\u0443\u0441\u0442\u0430"

    const-string v8, "\u0441\u0435\u043d\u0442\u044f\u0431\u0440\u044f"

    const-string v9, "\u043e\u043a\u0442\u044f\u0431\u0440\u044f"

    filled-new-array/range {v0 .. v11}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/SavesActivity;->MONTHS:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 44
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 51
    invoke-static {}, Lru/stalker/cop/SavesActivity;->quietExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/SavesActivity;->io:Ljava/util/concurrent/ExecutorService;

    .line 52
    invoke-static {}, Lru/stalker/cop/SavesActivity;->quietExecutor()Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/SavesActivity;->net:Ljava/util/concurrent/ExecutorService;

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cop/SavesActivity;->ui:Landroid/os/Handler;

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/SavesActivity;->items:Ljava/util/List;

    .line 55
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/SavesActivity;->thumbs:Ljava/util/Map;

    const/4 v0, 0x0

    .line 60
    iput v0, p0, Lru/stalker/cop/SavesActivity;->tab:I

    return-void
.end method

.method private askDelete()V
    .locals 12

    .line 530
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    if-eqz v0, :cond_2

    .line 531
    iget-object v1, v0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v1, :cond_2

    iget-boolean v1, p0, Lru/stalker/cop/SavesActivity;->busy:Z

    if-eqz v1, :cond_0

    goto :goto_1

    .line 532
    :cond_0
    iget-object v1, v0, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/cop/CloudSaves;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 533
    iget-object v2, v0, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    if-eqz v2, :cond_1

    const-string v2, " \u041a\u043e\u043f\u0438\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435 \u043e\u0441\u0442\u0430\u043d\u0435\u0442\u0441\u044f \u2014 \u0435\u0451 \u043c\u043e\u0436\u043d\u043e \u0431\u0443\u0434\u0435\u0442 \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0441\u043d\u043e\u0432\u0430."

    goto :goto_0

    :cond_1
    const-string v2, " \u041a\u043e\u043f\u0438\u0438 \u0432 \u043e\u0431\u043b\u0430\u043a\u0435 \u0443 \u043d\u0435\u0433\u043e \u043d\u0435\u0442."

    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u00ab"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\u00bb \u0431\u0443\u0434\u0435\u0442 \u0443\u0434\u0430\u043b\u0435\u043d\u043e \u0441 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430."

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda0;

    invoke-direct {v8, p0, v0}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Item;)V

    const/4 v10, 0x0

    const-string v11, "\u041e\u0442\u043c\u0435\u043d\u0430"

    .line 532
    const-string v5, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435"

    const-string v7, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    const/4 v9, 0x0

    move-object v4, p0

    invoke-static/range {v4 .. v11}, Lru/stalker/cop/CopHome;->dialog(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;Ljava/lang/Runnable;Ljava/lang/String;)V

    :cond_2
    :goto_1
    return-void
.end method

.method private bindGrid()V
    .locals 5

    .line 389
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 390
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->visible()Ljava/util/List;

    move-result-object v0

    .line 391
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 392
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 393
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    const-string v1, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430 \u2014 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0435\u0451 \u043d\u0430 \u0433\u043b\u0430\u0432\u043d\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 394
    :cond_0
    iget v1, p0, Lru/stalker/cop/SavesActivity;->tab:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_1

    iget-boolean v3, p0, Lru/stalker/cop/SavesActivity;->noProfile:Z

    if-eqz v3, :cond_1

    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    const-string v1, "\u0417\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb, \u0438 \u043f\u0440\u043e\u0445\u043e\u0436\u0434\u0435\u043d\u0438\u0435 \u0431\u0443\u0434\u0435\u0442 \u0445\u0440\u0430\u043d\u0438\u0442\u044c\u0441\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435 \u2014 \u0435\u0433\u043e \u043c\u043e\u0436\u043d\u043e \u0431\u0443\u0434\u0435\u0442 \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u043d\u0430 \u043b\u044e\u0431\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_1
    if-ne v1, v2, :cond_2

    .line 395
    iget-boolean v3, p0, Lru/stalker/cop/SavesActivity;->offline:Z

    if-eqz v3, :cond_2

    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    const-string v1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u2014 \u043e\u0431\u043b\u0430\u0447\u043d\u044b\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f, \u043a\u043e\u0433\u0434\u0430 \u0441\u0432\u044f\u0437\u044c \u0432\u0435\u0440\u043d\u0451\u0442\u0441\u044f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2
    if-ne v1, v2, :cond_4

    .line 396
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    iget-boolean v1, p0, Lru/stalker/cop/SavesActivity;->cloudKnown:Z

    if-eqz v1, :cond_3

    const-string v1, "\u0412 \u043e\u0431\u043b\u0430\u043a\u0435 \u043f\u043e\u043a\u0430 \u043f\u0443\u0441\u0442\u043e. \u041f\u043e\u0441\u043b\u0435 \u043a\u0430\u0436\u0434\u043e\u0439 \u0438\u0433\u0440\u044b \u043d\u043e\u0432\u044b\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0443\u0445\u043e\u0434\u044f\u0442 \u0442\u0443\u0434\u0430 \u0441\u0430\u043c\u0438"

    goto :goto_0

    :cond_3
    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u0435\u043c \u043e\u0431\u043b\u0430\u043a\u043e\u2026"

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 397
    :cond_4
    invoke-static {v0}, Lru/stalker/cop/GameFiles;->hiddenGunslingerSaves(Ljava/io/File;)I

    move-result v0

    if-lez v0, :cond_5

    .line 398
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->gameDir:Ljava/io/File;

    invoke-static {v1}, Lru/stalker/cop/GameFiles;->hiddenGunslingerSaves(Ljava/io/File;)I

    move-result v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0417\u0434\u0435\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0431\u0435\u0437 \u043c\u043e\u0434\u0430. \u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u00ab\u0413\u0430\u043d\u0441\u043b\u0438\u043d\u0433\u0435\u0440\u0430\u00bb ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") \u0432\u0438\u0434\u043d\u044b, \u043a\u043e\u0433\u0434\u0430 \u043c\u043e\u0434 \u0432\u043a\u043b\u044e\u0447\u0451\u043d: \u00ab\u041c\u043e\u0434\u044b\u00bb \u2192 \u00ab\u0413\u0430\u043d\u0441\u043b\u0438\u043d\u0433\u0435\u0440\u00bb"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 400
    :cond_5
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    const-string v1, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439 \u043f\u043e\u043a\u0430 \u043d\u0435\u0442.\n\u041d\u0430\u0447\u043d\u0438\u0442\u0435 \u0438\u0433\u0440\u0443 \u2014 \u043a\u0430\u0436\u0434\u043e\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u043f\u043e\u044f\u0432\u0438\u0442\u0441\u044f \u0437\u0434\u0435\u0441\u044c \u0441\u043e \u0441\u043d\u0438\u043c\u043a\u043e\u043c \u0438\u0437 \u0438\u0433\u0440\u044b"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 403
    :cond_6
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 404
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/SavesActivity$Item;

    .line 405
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42c00000    # 96.0f

    invoke-direct {p0, v3}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v3, 0x41000000    # 8.0f

    .line 406
    invoke-direct {p0, v3}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 407
    iget-object v3, p0, Lru/stalker/cop/SavesActivity;->grid:Landroid/widget/LinearLayout;

    new-instance v4, Lru/stalker/cop/SavesActivity$Card;

    invoke-direct {v4, p0, p0, v1}, Lru/stalker/cop/SavesActivity$Card;-><init>(Lru/stalker/cop/SavesActivity;Landroid/content/Context;Lru/stalker/cop/SavesActivity$Item;)V

    invoke-virtual {v3, v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1

    :cond_7
    return-void
.end method

.method private bindPanel()V
    .locals 9

    .line 412
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    move v3, v1

    goto :goto_0

    :cond_0
    move v3, v2

    .line 414
    :goto_0
    iget-object v4, p0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    if-eqz v3, :cond_1

    iget-boolean v5, p0, Lru/stalker/cop/SavesActivity;->busy:Z

    if-nez v5, :cond_1

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v4, v1}, Lru/stalker/cop/DonateActivity$Btn;->setEnabled(Z)V

    .line 415
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    if-eqz v3, :cond_2

    iget-boolean v4, p0, Lru/stalker/cop/SavesActivity;->busy:Z

    if-nez v4, :cond_2

    const/high16 v4, 0x3f800000    # 1.0f

    goto :goto_2

    :cond_2
    const v4, 0x3ee66666    # 0.45f

    :goto_2
    invoke-virtual {v1, v4}, Lru/stalker/cop/DonateActivity$Btn;->setAlpha(F)V

    .line 416
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->cloudBtn:Lru/stalker/cop/DonateActivity$Btn;

    const/16 v4, 0x8

    if-eqz v3, :cond_4

    iget-object v5, v0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-nez v5, :cond_3

    iget-object v5, v0, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    if-eqz v5, :cond_4

    :cond_3
    move v5, v2

    goto :goto_3

    :cond_4
    move v5, v4

    :goto_3
    invoke-virtual {v1, v5}, Lru/stalker/cop/DonateActivity$Btn;->setVisibility(I)V

    .line 417
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->delBtn:Lru/stalker/cop/DonateActivity$Btn;

    if-eqz v3, :cond_5

    iget-object v5, v0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v5, :cond_5

    move v5, v2

    goto :goto_4

    :cond_5
    move v5, v4

    :goto_4
    invoke-virtual {v1, v5}, Lru/stalker/cop/DonateActivity$Btn;->setVisibility(I)V

    .line 418
    const-string v1, ""

    if-nez v3, :cond_8

    .line 419
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->pName:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/cop/SavesActivity;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_6

    move-object v2, v1

    goto :goto_5

    :cond_6
    const-string v2, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435"

    :goto_5
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 420
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->pPlace:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 421
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->pTime:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 422
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->pMeta:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 423
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->pState:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 424
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->shot:Lru/stalker/cop/SavesActivity$Shot;

    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "\u0417\u0414\u0415\u0421\u042c \u041f\u041e\u042f\u0412\u0418\u0422\u0421\u042f \u0421\u041d\u0418\u041c\u041e\u041a \u0418\u0417 \u0418\u0413\u0420\u042b"

    goto :goto_6

    :cond_7
    const-string v1, "\u0412\u042b\u0411\u0415\u0420\u0418\u0422\u0415 \u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u0415"

    :goto_6
    iput-object v1, v0, Lru/stalker/cop/SavesActivity$Shot;->hint:Ljava/lang/String;

    .line 425
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->shot:Lru/stalker/cop/SavesActivity$Shot;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Lru/stalker/cop/SavesActivity$Shot;->set(Landroid/graphics/Bitmap;Lru/stalker/cop/SavesActivity$Item;)V

    return-void

    .line 428
    :cond_8
    iget-object v3, p0, Lru/stalker/cop/SavesActivity;->pName:Landroid/widget/TextView;

    iget-object v5, v0, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-static {v5}, Lru/stalker/cop/CloudSaves;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 429
    iget-object v3, v0, Lru/stalker/cop/SavesActivity$Item;->info:Ljava/util/Map;

    const-string v5, "level_name"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 430
    iget-object v5, p0, Lru/stalker/cop/SavesActivity;->pPlace:Landroid/widget/TextView;

    if-eqz v3, :cond_9

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_9

    iget-object v6, v0, Lru/stalker/cop/SavesActivity$Item;->info:Ljava/util/Map;

    const-string v7, "level"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9

    sget-object v6, Lru/stalker/cop/SocialViews;->RU:Ljava/util/Locale;

    invoke-virtual {v3, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_7

    :cond_9
    invoke-static {v0}, Lru/stalker/cop/SavesActivity;->kind(Lru/stalker/cop/SavesActivity$Item;)Ljava/lang/String;

    move-result-object v3

    :goto_7
    invoke-virtual {v5, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 431
    iget-object v3, v0, Lru/stalker/cop/SavesActivity$Item;->info:Ljava/util/Map;

    const-string v5, "game_time"

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lru/stalker/cop/SavesActivity;->gameTime(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 432
    iget-object v5, p0, Lru/stalker/cop/SavesActivity;->pTime:Landroid/widget/TextView;

    const-string v6, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u043e "

    if-eqz v3, :cond_a

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u0418\u0433\u0440\u043e\u0432\u043e\u0435 \u0432\u0440\u0435\u043c\u044f: "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_8

    :cond_a
    invoke-virtual {v0}, Lru/stalker/cop/SavesActivity$Item;->at()J

    move-result-wide v7

    invoke-static {v7, v8}, Lru/stalker/cop/SavesActivity;->when(J)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    :goto_8
    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 433
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    if-eqz v3, :cond_b

    .line 434
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Lru/stalker/cop/SavesActivity$Item;->at()J

    move-result-wide v6

    invoke-static {v6, v7}, Lru/stalker/cop/SavesActivity;->when(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 435
    :cond_b
    iget-object v3, v0, Lru/stalker/cop/SavesActivity$Item;->info:Ljava/util/Map;

    const-string v6, "health"

    invoke-interface {v3, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v6, v0, Lru/stalker/cop/SavesActivity$Item;->info:Ljava/util/Map;

    const-string v7, "money"

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 436
    const-string v7, "\n"

    if-eqz v3, :cond_d

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v8

    if-lez v8, :cond_c

    move-object v8, v7

    goto :goto_9

    :cond_c
    move-object v8, v1

    :goto_9
    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, "\u0417\u0434\u043e\u0440\u043e\u0432\u044c\u0435 "

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " %"

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_d
    if-eqz v6, :cond_10

    if-eqz v3, :cond_e

    .line 437
    const-string v1, " \u00b7 "

    goto :goto_a

    :cond_e
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    if-lez v3, :cond_f

    move-object v1, v7

    :cond_f
    :goto_a
    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v6}, Lru/stalker/cop/SavesActivity;->parse(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v6, v7}, Lru/stalker/cop/DonateActivity;->money(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0440\u0443\u0431."

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 438
    :cond_10
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->pMeta:Landroid/widget/TextView;

    invoke-virtual {v1, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 439
    iget-object v1, v0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v1, :cond_12

    iget-object v1, v0, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    if-eqz v1, :cond_12

    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->pState:Landroid/widget/TextView;

    invoke-virtual {v0}, Lru/stalker/cop/SavesActivity$Item;->synced()Z

    move-result v3

    if-eqz v3, :cond_11

    const-string v3, "\u2601  \u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u041e \u0412 \u041e\u0411\u041b\u0410\u041a\u0415"

    goto :goto_b

    :cond_11
    const-string v3, "\u2601  \u0412 \u041e\u0411\u041b\u0410\u041a\u0415 \u0414\u0420\u0423\u0413\u0410\u042f \u041a\u041e\u041f\u0418\u042f \u042d\u0422\u041e\u0413\u041e \u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u042f"

    :goto_b
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_d

    .line 440
    :cond_12
    iget-object v1, v0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v1, :cond_14

    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->pState:Landroid/widget/TextView;

    iget-boolean v3, p0, Lru/stalker/cop/SavesActivity;->noProfile:Z

    if-eqz v3, :cond_13

    const-string v3, "\u0422\u041e\u041b\u042c\u041a\u041e \u041d\u0410 \u042d\u0422\u041e\u041c \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415"

    goto :goto_c

    :cond_13
    const-string v3, "\u0422\u041e\u041b\u042c\u041a\u041e \u041d\u0410 \u042d\u0422\u041e\u041c \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415 \u2014 \u0412 \u041e\u0411\u041b\u0410\u041a\u041e \u0423\u0419\u0414\u0401\u0422 \u041f\u041e\u0421\u041b\u0415 \u0418\u0413\u0420\u042b"

    :goto_c
    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_d

    .line 441
    :cond_14
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->pState:Landroid/widget/TextView;

    const-string v3, "\u2601  \u0422\u041e\u041b\u042c\u041a\u041e \u0412 \u041e\u0411\u041b\u0410\u041a\u0415 \u2014 \u0421\u041a\u0410\u0427\u0410\u0415\u0422\u0421\u042f \u041f\u0415\u0420\u0415\u0414 \u0417\u0410\u0413\u0420\u0423\u0417\u041a\u041e\u0419"

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 442
    :goto_d
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->cloudBtn:Lru/stalker/cop/DonateActivity$Btn;

    iget-object v3, v0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v3, :cond_15

    const-string v3, "\u0412 \u041e\u0411\u041b\u0410\u041a\u041e"

    goto :goto_e

    :cond_15
    const-string v3, "\u0421\u041a\u0410\u0427\u0410\u0422\u042c"

    :goto_e
    iput-object v3, v1, Lru/stalker/cop/DonateActivity$Btn;->title:Ljava/lang/String;

    .line 443
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->cloudBtn:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v1}, Lru/stalker/cop/DonateActivity$Btn;->invalidate()V

    .line 444
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->cloudBtn:Lru/stalker/cop/DonateActivity$Btn;

    iget-object v3, v0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v3, :cond_16

    iget-boolean v3, p0, Lru/stalker/cop/SavesActivity;->noProfile:Z

    if-nez v3, :cond_17

    invoke-virtual {v0}, Lru/stalker/cop/SavesActivity$Item;->synced()Z

    move-result v3

    if-eqz v3, :cond_16

    goto :goto_f

    :cond_16
    move v4, v2

    :cond_17
    :goto_f
    invoke-virtual {v1, v4}, Lru/stalker/cop/DonateActivity$Btn;->setVisibility(I)V

    .line 446
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->cloudBtn:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v1}, Lru/stalker/cop/DonateActivity$Btn;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v3, p0, Lru/stalker/cop/SavesActivity;->delBtn:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v3}, Lru/stalker/cop/DonateActivity$Btn;->getVisibility()I

    move-result v3

    if-nez v3, :cond_18

    iget v2, p0, Lru/stalker/cop/SavesActivity;->btnGap:I

    :cond_18
    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 447
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->cloudBtn:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v1}, Lru/stalker/cop/DonateActivity$Btn;->requestLayout()V

    .line 448
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    iget-object v2, v0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v2, :cond_19

    const-string v2, "\u0418\u0413\u0420\u0410 \u0417\u0410\u041f\u0423\u0421\u0422\u0418\u0422\u0421\u042f \u0421 \u042d\u0422\u041e\u0413\u041e \u041c\u0415\u0421\u0422\u0410"

    goto :goto_10

    :cond_19
    const-string v2, "\u0421\u041a\u0410\u0427\u0410\u0415\u0422\u0421\u042f \u0418\u0417 \u041e\u0411\u041b\u0410\u041a\u0410 \u0418 \u0417\u0410\u041f\u0423\u0421\u0422\u0418\u0422\u0421\u042f"

    :goto_10
    iput-object v2, v1, Lru/stalker/cop/DonateActivity$Btn;->sub:Ljava/lang/String;

    .line 449
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v1}, Lru/stalker/cop/DonateActivity$Btn;->invalidate()V

    .line 450
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->thumbs:Ljava/util/Map;

    iget-object v2, v0, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Bitmap;

    .line 451
    iget-object v2, p0, Lru/stalker/cop/SavesActivity;->shot:Lru/stalker/cop/SavesActivity$Shot;

    invoke-virtual {v2, v1, v0}, Lru/stalker/cop/SavesActivity$Shot;->set(Landroid/graphics/Bitmap;Lru/stalker/cop/SavesActivity$Item;)V

    .line 452
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->thumbs:Ljava/util/Map;

    iget-object v2, v0, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1a

    new-instance v1, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda6;

    invoke-direct {v1}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda6;-><init>()V

    invoke-direct {p0, v0, v1}, Lru/stalker/cop/SavesActivity;->thumb(Lru/stalker/cop/SavesActivity$Item;Ljava/lang/Runnable;)V

    :cond_1a
    return-void
.end method

.method private bindStats()V
    .locals 5

    .line 365
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 366
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->stats:Landroid/widget/TextView;

    const-string v1, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    .line 370
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/SavesActivity$Item;

    .line 371
    iget-object v4, v3, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v4, :cond_2

    add-int/lit8 v1, v1, 0x1

    .line 372
    :cond_2
    iget-object v3, v3, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 374
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0410 \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415 "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 375
    iget-boolean v1, p0, Lru/stalker/cop/SavesActivity;->cloudKnown:Z

    if-nez v1, :cond_4

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u041f\u0420\u041e\u0412\u0415\u0420\u042f\u0415\u041c \u041e\u0411\u041b\u0410\u041a\u041e\u2026"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 376
    :cond_4
    iget-boolean v1, p0, Lru/stalker/cop/SavesActivity;->noProfile:Z

    if-eqz v1, :cond_5

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u041e\u0411\u041b\u0410\u041a\u041e \u2014 \u041f\u041e\u0421\u041b\u0415 \u041f\u0420\u041e\u0424\u0418\u041b\u042f \u0412 \u00ab\u0421\u0422\u0410\u041b\u041a\u0415\u0420\u0410\u0425\u00bb"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 377
    :cond_5
    iget-boolean v1, p0, Lru/stalker/cop/SavesActivity;->offline:Z

    if-eqz v1, :cond_6

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u041e\u0411\u041b\u0410\u041a\u041e \u041d\u0415\u0414\u041e\u0421\u0422\u0423\u041f\u041d\u041e \u2014 \u041d\u0415\u0422 \u0421\u0412\u042f\u0417\u0418"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 378
    :cond_6
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 \u0412 \u041e\u0411\u041b\u0410\u041a\u0415 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 379
    :goto_1
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->stats:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private bindTabs()V
    .locals 5

    .line 383
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->tabAll:Lru/stalker/cop/DonateActivity$Btn;

    iget v1, p0, Lru/stalker/cop/SavesActivity;->tab:I

    const v2, 0x7f010438

    const v3, 0x7f010437

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    invoke-virtual {v0, v1}, Lru/stalker/cop/DonateActivity$Btn;->setImage(I)V

    .line 384
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->tabPhone:Lru/stalker/cop/DonateActivity$Btn;

    iget v1, p0, Lru/stalker/cop/SavesActivity;->tab:I

    const/4 v4, 0x1

    if-ne v1, v4, :cond_1

    move v1, v2

    goto :goto_1

    :cond_1
    move v1, v3

    :goto_1
    invoke-virtual {v0, v1}, Lru/stalker/cop/DonateActivity$Btn;->setImage(I)V

    .line 385
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->tabCloud:Lru/stalker/cop/DonateActivity$Btn;

    iget v1, p0, Lru/stalker/cop/SavesActivity;->tab:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_2

    goto :goto_2

    :cond_2
    move v2, v3

    :goto_2
    invoke-virtual {v0, v2}, Lru/stalker/cop/DonateActivity$Btn;->setImage(I)V

    return-void
.end method

.method private build()V
    .locals 18

    move-object/from16 v0, p0

    .line 100
    iget v1, v0, Lru/stalker/cop/SavesActivity;->kList:F

    sput v1, Lru/stalker/cop/DonateActivity;->K:F

    .line 101
    new-instance v6, Landroid/widget/FrameLayout;

    invoke-direct {v6, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 102
    const-string v1, "cop"

    invoke-static {v0, v1}, Lru/stalker/hub/Skin;->backdrop(Landroid/content/Context;Ljava/lang/String;)Landroid/view/View;

    move-result-object v1

    invoke-static {}, Lru/stalker/cop/SavesActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 103
    new-instance v1, Lru/stalker/cop/SavesActivity$Shade;

    invoke-direct {v1, v0}, Lru/stalker/cop/SavesActivity$Shade;-><init>(Landroid/content/Context;)V

    invoke-static {}, Lru/stalker/cop/SavesActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v6, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 104
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v8, 0x0

    .line 105
    invoke-virtual {v7, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v1, 0x41600000    # 14.0f

    .line 106
    invoke-direct {v0, v1}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v4

    invoke-direct {v0, v1}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v1

    invoke-direct {v0, v3}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    invoke-virtual {v7, v2, v4, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 107
    invoke-static {}, Lru/stalker/cop/SavesActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {v6, v7, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 110
    new-instance v9, Landroid/widget/LinearLayout;

    invoke-direct {v9, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 111
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 112
    new-instance v11, Landroid/widget/LinearLayout;

    invoke-direct {v11, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 113
    invoke-virtual {v11, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v1, 0x10

    .line 114
    invoke-virtual {v11, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 115
    new-instance v1, Lru/stalker/cop/DonateActivity$Btn;

    const v2, 0x7f01042c

    const-string v3, "\u2039  \u041d\u0410\u0417\u0410\u0414"

    const/high16 v12, 0x41300000    # 11.0f

    invoke-direct {v1, v0, v2, v3, v12}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    .line 116
    new-instance v2, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda8;

    invoke-direct {v2, v0}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda8;-><init>(Lru/stalker/cop/SavesActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 117
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x42d00000    # 104.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    const/high16 v4, 0x42100000    # 36.0f

    invoke-direct {v0, v4}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v11, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 118
    new-instance v13, Landroid/widget/LinearLayout;

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 119
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/high16 v14, 0x41400000    # 12.0f

    .line 120
    invoke-direct {v0, v14}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v1

    invoke-virtual {v13, v1, v8, v8, v8}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 121
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3dcccccd    # 0.1f

    const-string v1, "\u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u042f"

    const/high16 v2, 0x41c80000    # 25.0f

    const v3, -0x121c3a

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/SavesActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    const/high16 v15, 0x40c00000    # 6.0f

    .line 122
    invoke-direct {v0, v15}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v4

    int-to-float v4, v4

    const/4 v5, 0x0

    const/high16 v12, -0x1a000000

    invoke-virtual {v1, v2, v5, v4, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 123
    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    move v1, v5

    const v5, 0x3e0f5c29    # 0.14f

    move v2, v1

    const-string v1, "\u0418\u0449\u0435\u043c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f\u2026"

    move/from16 v16, v2

    const/high16 v2, 0x41300000    # 11.0f

    move/from16 v17, v3

    const v3, -0xf4ab8

    move/from16 v14, v16

    move/from16 v16, v10

    move/from16 v10, v17

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/SavesActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/SavesActivity;->stats:Landroid/widget/TextView;

    const/high16 v2, 0x40800000    # 4.0f

    .line 125
    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3, v14, v14, v12}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 126
    iget-object v1, v0, Lru/stalker/cop/SavesActivity;->stats:Landroid/widget/TextView;

    invoke-virtual {v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 127
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v8, v3, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v11, v13, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 130
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 131
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 132
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v11, -0x1

    invoke-direct {v4, v11, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v13, 0x41000000    # 8.0f

    .line 133
    invoke-direct {v0, v13}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 134
    new-instance v5, Lru/stalker/cop/DonateActivity$Btn;

    const v2, 0x7f010438

    const-string v13, "\u0412\u0421\u0415"

    const/high16 v10, 0x41380000    # 11.5f

    invoke-direct {v5, v0, v2, v13, v10}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    iput-object v5, v0, Lru/stalker/cop/SavesActivity;->tabAll:Lru/stalker/cop/DonateActivity$Btn;

    .line 135
    new-instance v2, Lru/stalker/cop/DonateActivity$Btn;

    const-string v5, "\u041d\u0410 \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415"

    const v13, 0x7f010437

    invoke-direct {v2, v0, v13, v5, v10}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    iput-object v2, v0, Lru/stalker/cop/SavesActivity;->tabPhone:Lru/stalker/cop/DonateActivity$Btn;

    .line 136
    new-instance v2, Lru/stalker/cop/DonateActivity$Btn;

    const-string v5, "\u0412 \u041e\u0411\u041b\u0410\u041a\u0415"

    invoke-direct {v2, v0, v13, v5, v10}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    iput-object v2, v0, Lru/stalker/cop/SavesActivity;->tabCloud:Lru/stalker/cop/DonateActivity$Btn;

    const/4 v5, 0x3

    .line 137
    new-array v10, v5, [Lru/stalker/cop/DonateActivity$Btn;

    iget-object v13, v0, Lru/stalker/cop/SavesActivity;->tabAll:Lru/stalker/cop/DonateActivity$Btn;

    aput-object v13, v10, v8

    iget-object v13, v0, Lru/stalker/cop/SavesActivity;->tabPhone:Lru/stalker/cop/DonateActivity$Btn;

    aput-object v13, v10, v16

    const/4 v13, 0x2

    aput-object v2, v10, v13

    move v2, v8

    :goto_0
    const/high16 v13, 0x42000000    # 32.0f

    if-ge v2, v5, :cond_1

    .line 140
    aget-object v5, v10, v2

    new-instance v12, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda9;

    invoke-direct {v12, v0, v2}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda9;-><init>(Lru/stalker/cop/SavesActivity;I)V

    invoke-virtual {v5, v12}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    if-nez v2, :cond_0

    const/high16 v12, 0x42b80000    # 92.0f

    goto :goto_1

    :cond_0
    const/high16 v12, 0x43040000    # 132.0f

    :goto_1
    invoke-direct {v0, v12}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v12

    invoke-direct {v0, v13}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v13

    invoke-direct {v5, v12, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 142
    invoke-direct {v0, v15}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v12

    iput v12, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 143
    aget-object v12, v10, v2

    invoke-virtual {v1, v12, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    add-int/lit8 v2, v2, 0x1

    const/4 v5, 0x3

    const/high16 v12, -0x1a000000

    goto :goto_0

    .line 145
    :cond_1
    invoke-virtual {v9, v1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 147
    new-instance v1, Landroid/widget/ScrollView;

    invoke-direct {v1, v0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 148
    invoke-virtual {v1, v8}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    const/high16 v2, 0x41900000    # 18.0f

    .line 149
    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setFadingEdgeLength(I)V

    move/from16 v2, v16

    .line 150
    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->setVerticalFadingEdgeEnabled(Z)V

    .line 151
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 152
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-direct {v5, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lru/stalker/cop/SavesActivity;->grid:Landroid/widget/LinearLayout;

    .line 153
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 154
    iget-object v2, v0, Lru/stalker/cop/SavesActivity;->grid:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v5, v11, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 155
    invoke-virtual {v1, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 156
    new-instance v10, Landroid/widget/FrameLayout;

    invoke-direct {v10, v0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 157
    invoke-static {}, Lru/stalker/cop/SavesActivity;->match()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {v10, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3d23d70a    # 0.04f

    const-string v1, ""

    const/high16 v2, 0x41500000    # 13.0f

    move v12, v3

    const v3, -0x4c5772

    move v13, v12

    const/high16 v12, 0x40800000    # 4.0f

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/SavesActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    .line 159
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 160
    iget-object v1, v0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setGravity(I)V

    .line 161
    iget-object v1, v0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    invoke-direct {v0, v12}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    int-to-float v3, v3

    const/high16 v4, -0x1a000000

    invoke-virtual {v1, v3, v14, v14, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 162
    iget-object v1, v0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 163
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v11, v13, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    const/high16 v2, 0x41f00000    # 30.0f

    .line 164
    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    invoke-virtual {v1, v3, v8, v2, v8}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    .line 165
    iget-object v2, v0, Lru/stalker/cop/SavesActivity;->empty:Landroid/widget/TextView;

    invoke-virtual {v10, v2, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v1, v11, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 167
    invoke-direct {v0, v15}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 168
    invoke-virtual {v9, v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 169
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3f147ae1    # 0.58f

    invoke-direct {v1, v8, v11, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v7, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 172
    iget v1, v0, Lru/stalker/cop/SavesActivity;->kPanel:F

    sput v1, Lru/stalker/cop/DonateActivity;->K:F

    .line 173
    new-instance v9, Lru/stalker/cop/DonateActivity$Crate;

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {v0, v1}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    invoke-direct {v9, v0, v2}, Lru/stalker/cop/DonateActivity$Crate;-><init>(Landroid/content/Context;I)V

    .line 174
    new-instance v10, Landroid/widget/LinearLayout;

    invoke-direct {v10, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v10, v0, Lru/stalker/cop/SavesActivity;->panelForm:Landroid/widget/LinearLayout;

    const/4 v2, 0x1

    .line 175
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 176
    invoke-virtual {v9, v10}, Lru/stalker/cop/DonateActivity$Crate;->addView(Landroid/view/View;)V

    .line 177
    new-instance v1, Lru/stalker/cop/SavesActivity$Shot;

    invoke-direct {v1, v0, v0}, Lru/stalker/cop/SavesActivity$Shot;-><init>(Lru/stalker/cop/SavesActivity;Landroid/content/Context;)V

    iput-object v1, v0, Lru/stalker/cop/SavesActivity;->shot:Lru/stalker/cop/SavesActivity$Shot;

    .line 178
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v2, v11, v8, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 179
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const-string v1, ""

    const/high16 v2, 0x41980000    # 19.0f

    const v3, -0x121c3a

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/SavesActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/SavesActivity;->pName:Landroid/widget/TextView;

    const/high16 v2, 0x40a00000    # 5.0f

    .line 180
    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v0, v3}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v4

    int-to-float v3, v4

    const/high16 v4, -0x1a000000

    invoke-virtual {v1, v2, v14, v3, v4}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    .line 181
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 182
    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    iput v3, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 183
    iget-object v2, v0, Lru/stalker/cop/SavesActivity;->pName:Landroid/widget/TextView;

    invoke-virtual {v10, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 184
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3d75c28f    # 0.06f

    const-string v1, ""

    const/high16 v2, 0x41500000    # 13.0f

    const v3, -0xf4ab8

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/SavesActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/SavesActivity;->pPlace:Landroid/widget/TextView;

    .line 185
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 186
    sget-object v4, Lru/stalker/cop/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const v5, 0x3ca3d70a    # 0.02f

    const-string v1, ""

    const/high16 v2, 0x41380000    # 11.5f

    const v3, -0x4c5772

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/SavesActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/SavesActivity;->pTime:Landroid/widget/TextView;

    .line 187
    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 188
    sget-object v4, Lru/stalker/cop/MpLobby;->COND_REG:Landroid/graphics/Typeface;

    const-string v1, ""

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/SavesActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/SavesActivity;->pMeta:Landroid/widget/TextView;

    .line 189
    invoke-virtual {v1, v8}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 190
    iget-object v1, v0, Lru/stalker/cop/SavesActivity;->pMeta:Landroid/widget/TextView;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setLines(I)V

    .line 191
    iget-object v1, v0, Lru/stalker/cop/SavesActivity;->pMeta:Landroid/widget/TextView;

    invoke-virtual {v10, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 192
    sget-object v4, Lru/stalker/cop/MpLobby;->COND:Landroid/graphics/Typeface;

    const v5, 0x3da3d70a    # 0.08f

    const-string v1, ""

    const/high16 v2, 0x41300000    # 11.0f

    const v3, -0x365da6

    invoke-direct/range {v0 .. v5}, Lru/stalker/cop/SavesActivity;->lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/DonateActivity;->fitLine(Landroid/widget/TextView;)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/cop/SavesActivity;->pState:Landroid/widget/TextView;

    .line 193
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 194
    invoke-direct {v0, v12}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 195
    iget-object v2, v0, Lru/stalker/cop/SavesActivity;->pState:Landroid/widget/TextView;

    invoke-virtual {v10, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 196
    new-instance v1, Lru/stalker/cop/DonateActivity$Btn;

    const-string v2, "\u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c"

    const/high16 v3, 0x41980000    # 19.0f

    const v4, 0x7f01042e

    invoke-direct {v1, v0, v4, v2, v3}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    iput-object v1, v0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    .line 197
    const-string v2, "\u0418\u0413\u0420\u0410 \u0417\u0410\u041f\u0423\u0421\u0422\u0418\u0422\u0421\u042f \u0421 \u042d\u0422\u041e\u0413\u041e \u041c\u0415\u0421\u0422\u0410"

    iput-object v2, v1, Lru/stalker/cop/DonateActivity$Btn;->sub:Ljava/lang/String;

    .line 198
    iget-object v1, v0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    new-instance v2, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda10;

    invoke-direct {v2, v0}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda10;-><init>(Lru/stalker/cop/SavesActivity;)V

    invoke-virtual {v1, v2}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 199
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42700000    # 60.0f

    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    invoke-direct {v1, v11, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/high16 v2, 0x41000000    # 8.0f

    .line 200
    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 201
    iget-object v2, v0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v10, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 202
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 203
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 204
    new-instance v2, Lru/stalker/cop/DonateActivity$Btn;

    const-string v3, "\u0412 \u041e\u0411\u041b\u0410\u041a\u041e"

    const/high16 v4, 0x41300000    # 11.0f

    const v5, 0x7f010437

    invoke-direct {v2, v0, v5, v3, v4}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    iput-object v2, v0, Lru/stalker/cop/SavesActivity;->cloudBtn:Lru/stalker/cop/DonateActivity$Btn;

    .line 205
    new-instance v3, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda11;

    invoke-direct {v3, v0}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda11;-><init>(Lru/stalker/cop/SavesActivity;)V

    invoke-virtual {v2, v3}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 206
    new-instance v2, Lru/stalker/cop/DonateActivity$Btn;

    const-string v3, "\u0423\u0414\u0410\u041b\u0418\u0422\u042c"

    invoke-direct {v2, v0, v5, v3, v4}, Lru/stalker/cop/DonateActivity$Btn;-><init>(Landroid/content/Context;ILjava/lang/String;F)V

    iput-object v2, v0, Lru/stalker/cop/SavesActivity;->delBtn:Lru/stalker/cop/DonateActivity$Btn;

    .line 207
    new-instance v3, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda12;

    invoke-direct {v3, v0}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda12;-><init>(Lru/stalker/cop/SavesActivity;)V

    invoke-virtual {v2, v3}, Lru/stalker/cop/DonateActivity$Btn;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/high16 v2, 0x42000000    # 32.0f

    .line 208
    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    .line 209
    invoke-direct {v0, v15}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    iput v3, v0, Lru/stalker/cop/SavesActivity;->btnGap:I

    .line 210
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v8, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 211
    iget v4, v0, Lru/stalker/cop/SavesActivity;->btnGap:I

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 212
    iget-object v4, v0, Lru/stalker/cop/SavesActivity;->cloudBtn:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v1, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 213
    iget-object v3, v0, Lru/stalker/cop/SavesActivity;->delBtn:Lru/stalker/cop/DonateActivity$Btn;

    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    invoke-direct {v4, v8, v2, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 214
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 215
    invoke-direct {v0, v15}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 216
    invoke-virtual {v10, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 217
    iget v1, v0, Lru/stalker/cop/SavesActivity;->kList:F

    sput v1, Lru/stalker/cop/DonateActivity;->K:F

    .line 218
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const v2, 0x3ed70a3d    # 0.42f

    invoke-direct {v1, v8, v11, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/high16 v2, 0x41400000    # 12.0f

    .line 219
    invoke-direct {v0, v2}, Lru/stalker/cop/SavesActivity;->px(F)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 220
    invoke-virtual {v7, v9, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 222
    invoke-virtual {v0, v6}, Lru/stalker/cop/SavesActivity;->setContentView(Landroid/view/View;)V

    .line 223
    invoke-direct {v0}, Lru/stalker/cop/SavesActivity;->hideBars()V

    .line 224
    invoke-direct {v0}, Lru/stalker/cop/SavesActivity;->bindTabs()V

    .line 225
    iget-object v1, v0, Lru/stalker/cop/SavesActivity;->slot:Lru/stalker/cop/CloudSaves$Slot;

    if-nez v1, :cond_2

    iget-object v1, v0, Lru/stalker/cop/SavesActivity;->gameDir:Ljava/io/File;

    if-nez v1, :cond_3

    .line 226
    :cond_2
    invoke-direct {v0}, Lru/stalker/cop/SavesActivity;->bindStats()V

    .line 227
    invoke-direct {v0}, Lru/stalker/cop/SavesActivity;->bindGrid()V

    .line 229
    :cond_3
    invoke-direct {v0}, Lru/stalker/cop/SavesActivity;->bindPanel()V

    .line 230
    invoke-direct {v0}, Lru/stalker/cop/SavesActivity;->fitPanel()V

    return-void
.end method

.method private cloudAction()V
    .locals 3

    .line 500
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    if-eqz v0, :cond_2

    .line 501
    iget-boolean v1, p0, Lru/stalker/cop/SavesActivity;->busy:Z

    if-nez v1, :cond_2

    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->slot:Lru/stalker/cop/CloudSaves$Slot;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    .line 502
    iput-boolean v1, p0, Lru/stalker/cop/SavesActivity;->busy:Z

    .line 503
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->bindPanel()V

    .line 504
    iget-object v1, v0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v1, :cond_1

    .line 505
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->pState:Landroid/widget/TextView;

    const-string v2, "\u041e\u0422\u041f\u0420\u0410\u0412\u041b\u042f\u042e \u0412 \u041e\u0411\u041b\u0410\u041a\u041e\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 506
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->net:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda15;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda15;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Item;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 517
    :cond_1
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->pState:Landroid/widget/TextView;

    const-string v2, "\u0421\u041a\u0410\u0427\u0418\u0412\u0410\u042e\u2026"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 518
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->net:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda16;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda16;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Item;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method static dds([B)Landroid/graphics/Bitmap;
    .locals 18

    move-object/from16 v0, p0

    const/4 v1, 0x0

    if-eqz v0, :cond_b

    .line 552
    array-length v2, v0

    const/16 v3, 0x80

    if-lt v2, v3, :cond_b

    const/4 v2, 0x0

    aget-byte v4, v0, v2

    const/16 v5, 0x44

    if-ne v4, v5, :cond_b

    const/4 v4, 0x1

    aget-byte v4, v0, v4

    if-ne v4, v5, :cond_b

    const/4 v4, 0x2

    aget-byte v4, v0, v4

    const/16 v5, 0x53

    if-ne v4, v5, :cond_b

    const/4 v4, 0x3

    aget-byte v4, v0, v4

    const/16 v5, 0x20

    if-eq v4, v5, :cond_0

    goto/16 :goto_6

    :cond_0
    const/16 v4, 0xc

    .line 553
    invoke-static {v0, v4}, Lru/stalker/cop/SavesActivity;->le([BI)I

    move-result v4

    const/16 v6, 0x10

    invoke-static {v0, v6}, Lru/stalker/cop/SavesActivity;->le([BI)I

    move-result v7

    const/16 v8, 0x50

    invoke-static {v0, v8}, Lru/stalker/cop/SavesActivity;->le([BI)I

    move-result v8

    const/16 v9, 0x54

    invoke-static {v0, v9}, Lru/stalker/cop/SavesActivity;->le([BI)I

    move-result v9

    const/16 v10, 0x58

    invoke-static {v0, v10}, Lru/stalker/cop/SavesActivity;->le([BI)I

    move-result v10

    const/16 v11, 0x5c

    .line 554
    invoke-static {v0, v11}, Lru/stalker/cop/SavesActivity;->le([BI)I

    move-result v11

    const/16 v12, 0x60

    invoke-static {v0, v12}, Lru/stalker/cop/SavesActivity;->le([BI)I

    move-result v12

    const/16 v13, 0x64

    invoke-static {v0, v13}, Lru/stalker/cop/SavesActivity;->le([BI)I

    move-result v13

    const/16 v14, 0x68

    invoke-static {v0, v14}, Lru/stalker/cop/SavesActivity;->le([BI)I

    and-int/lit8 v8, v8, 0x4

    const/16 v14, 0xff

    if-eqz v8, :cond_7

    const v8, 0x30315844

    if-ne v9, v8, :cond_6

    .line 557
    array-length v8, v0

    const/16 v9, 0x94

    if-ge v8, v9, :cond_1

    goto :goto_2

    .line 558
    :cond_1
    invoke-static {v0, v3}, Lru/stalker/cop/SavesActivity;->le([BI)I

    move-result v3

    const/16 v8, 0x1c

    const/high16 v11, 0xff0000

    const v12, 0xff00

    if-eq v3, v8, :cond_5

    const/16 v8, 0x1d

    if-ne v3, v8, :cond_2

    goto :goto_1

    :cond_2
    const/16 v8, 0x57

    if-eq v3, v8, :cond_4

    const/16 v8, 0x5b

    if-ne v3, v8, :cond_3

    goto :goto_0

    :cond_3
    return-object v1

    :cond_4
    :goto_0
    move v10, v5

    move v3, v9

    move v13, v14

    goto :goto_3

    :cond_5
    :goto_1
    move v10, v5

    move v3, v9

    move v13, v11

    move v11, v14

    goto :goto_3

    :cond_6
    :goto_2
    return-object v1

    :cond_7
    :goto_3
    if-ne v10, v5, :cond_a

    if-lez v7, :cond_a

    if-lez v4, :cond_a

    const/16 v5, 0x400

    if-gt v7, v5, :cond_a

    if-gt v4, v5, :cond_a

    int-to-long v8, v3

    const-wide/16 v15, 0x4

    move-object v5, v1

    int-to-long v1, v7

    mul-long/2addr v1, v15

    move-object/from16 v16, v5

    move v15, v6

    int-to-long v5, v4

    mul-long/2addr v1, v5

    add-long/2addr v8, v1

    .line 565
    array-length v1, v0

    int-to-long v1, v1

    cmp-long v1, v8, v1

    if-lez v1, :cond_8

    goto :goto_5

    .line 566
    :cond_8
    invoke-static {v11}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v1

    invoke-static {v12}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v2

    invoke-static {v13}, Ljava/lang/Integer;->numberOfTrailingZeros(I)I

    move-result v5

    mul-int v6, v7, v4

    .line 567
    new-array v8, v6, [I

    const/4 v10, 0x0

    :goto_4
    if-ge v10, v6, :cond_9

    mul-int/lit8 v9, v10, 0x4

    add-int/2addr v9, v3

    .line 569
    invoke-static {v0, v9}, Lru/stalker/cop/SavesActivity;->le([BI)I

    move-result v9

    and-int v16, v9, v11

    move/from16 v17, v15

    ushr-int v15, v16, v1

    and-int/2addr v15, v14

    shl-int/lit8 v15, v15, 0x10

    const/high16 v16, -0x1000000

    or-int v15, v15, v16

    and-int v16, v9, v12

    ushr-int v0, v16, v2

    and-int/2addr v0, v14

    shl-int/lit8 v0, v0, 0x8

    or-int/2addr v0, v15

    and-int/2addr v9, v13

    ushr-int/2addr v9, v5

    and-int/2addr v9, v14

    or-int/2addr v0, v9

    .line 570
    aput v0, v8, v10

    add-int/lit8 v10, v10, 0x1

    move-object/from16 v0, p0

    move/from16 v15, v17

    goto :goto_4

    .line 572
    :cond_9
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v7, v4, v0}, Landroid/graphics/Bitmap;->createBitmap([IIILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :cond_a
    move-object/from16 v16, v1

    :goto_5
    return-object v16

    :cond_b
    :goto_6
    move-object/from16 v16, v1

    return-object v16
.end method

.method private fitPanel()V
    .locals 3

    .line 239
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->shot:Lru/stalker/cop/SavesActivity$Shot;

    .line 240
    invoke-virtual {v0}, Lru/stalker/cop/SavesActivity$Shot;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    new-instance v2, Lru/stalker/cop/SavesActivity$1;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/SavesActivity$1;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Shot;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method

.method static gameTime(Ljava/lang/String;)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 584
    :cond_0
    const-string v1, "(\\d{1,2})\\.(\\d{1,2})\\.(\\d{4}) (\\d{1,2}):(\\d{2})"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 585
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v1

    if-nez v1, :cond_1

    return-object v0

    :cond_1
    const/4 v1, 0x2

    .line 586
    invoke-virtual {p0, v1}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-lt v1, v2, :cond_3

    const/16 v3, 0xc

    if-le v1, v3, :cond_2

    goto :goto_0

    .line 588
    :cond_2
    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    sget-object v3, Lru/stalker/cop/SavesActivity;->MONTHS:[Ljava/lang/String;

    sub-int/2addr v1, v2

    aget-object v1, v3, v1

    const/4 v2, 0x3

    invoke-virtual {p0, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-virtual {p0, v3}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x5

    invoke-virtual {p0, v4}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    :goto_0
    return-object v0
.end method

.method private hideBars()V
    .locals 0

    .line 622
    invoke-static {p0}, Lru/stalker/cop/DonateActivity;->immersive(Landroid/app/Activity;)V

    return-void
.end method

.method static intent(Landroid/content/Context;Ljava/io/File;)Landroid/content/Intent;
    .locals 2

    .line 85
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cop/SavesActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    if-nez p1, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p0

    :goto_0
    const-string p1, "dir"

    invoke-virtual {v0, p1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method private static kind(Lru/stalker/cop/SavesActivity$Item;)Ljava/lang/String;
    .locals 1

    .line 456
    iget-object p0, p0, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 457
    const-string v0, "autosave"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string p0, "\u0410\u0412\u0422\u041e\u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u0415"

    return-object p0

    .line 458
    :cond_0
    const-string v0, "quicksave"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    const-string p0, "\u0411\u042b\u0421\u0422\u0420\u041e\u0415 \u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u0415"

    return-object p0

    .line 459
    :cond_1
    const-string p0, "\u0421\u041e\u0425\u0420\u0410\u041d\u0415\u041d\u0418\u0415"

    return-object p0
.end method

.method static synthetic lambda$bindPanel$12()V
    .locals 0

    return-void
.end method

.method static synthetic lambda$merge$9(Lru/stalker/cop/SavesActivity$Item;Lru/stalker/cop/SavesActivity$Item;)I
    .locals 2

    .line 327
    invoke-virtual {p1}, Lru/stalker/cop/SavesActivity$Item;->at()J

    move-result-wide v0

    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity$Item;->at()J

    move-result-wide p0

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private lbl(Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;
    .locals 0

    .line 613
    invoke-static/range {p0 .. p5}, Lru/stalker/cop/CopHome;->label(Landroid/content/Context;Ljava/lang/String;FILandroid/graphics/Typeface;F)Landroid/widget/TextView;

    move-result-object p1

    .line 614
    sget p3, Lru/stalker/cop/DonateActivity;->K:F

    mul-float/2addr p2, p3

    const/4 p3, 0x1

    invoke-virtual {p1, p3, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    return-object p1
.end method

.method private static le([BI)I
    .locals 2

    .line 576
    aget-byte v0, p0, p1

    and-int/lit16 v0, v0, 0xff

    add-int/lit8 v1, p1, 0x1

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p1, 0x2

    aget-byte v1, p0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    and-int/lit16 p0, p0, 0xff

    shl-int/lit8 p0, p0, 0x18

    or-int/2addr p0, v0

    return p0
.end method

.method private load()V
    .locals 3

    .line 471
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    if-eqz v0, :cond_2

    .line 472
    iget-boolean v1, p0, Lru/stalker/cop/SavesActivity;->busy:Z

    if-eqz v1, :cond_0

    goto :goto_0

    .line 473
    :cond_0
    iget-object v1, v0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v1, :cond_1

    .line 474
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1}, Landroid/content/Intent;-><init>()V

    iget-object v0, v0, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "load"

    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0}, Lru/stalker/cop/SavesActivity;->setResult(ILandroid/content/Intent;)V

    .line 475
    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity;->finish()V

    return-void

    :cond_1
    const/4 v1, 0x1

    .line 478
    iput-boolean v1, p0, Lru/stalker/cop/SavesActivity;->busy:Z

    .line 479
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    const-string v2, "\u0421\u041a\u0410\u0427\u0418\u0412\u0410\u042e\u2026"

    iput-object v2, v1, Lru/stalker/cop/DonateActivity$Btn;->title:Ljava/lang/String;

    .line 480
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v1}, Lru/stalker/cop/DonateActivity$Btn;->invalidate()V

    .line 481
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->bindPanel()V

    .line 482
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->net:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda19;

    invoke-direct {v2, p0, v0}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda19;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Item;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    :cond_2
    :goto_0
    return-void
.end method

.method private static match()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 619
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private merge(Ljava/util/List;Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/cop/SavesActivity$Item;",
            ">;",
            "Ljava/util/List<",
            "Lru/stalker/cop/CloudSaves$Remote;",
            ">;)V"
        }
    .end annotation

    .line 305
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-object v0, v0, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 306
    :goto_0
    iget-object v2, p0, Lru/stalker/cop/SavesActivity;->items:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 307
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 308
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/SavesActivity$Item;

    .line 309
    new-instance v4, Lru/stalker/cop/SavesActivity$Item;

    invoke-direct {v4}, Lru/stalker/cop/SavesActivity$Item;-><init>()V

    .line 310
    iget-object v5, v3, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    iput-object v5, v4, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    .line 311
    iget-object v5, v3, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    iput-object v5, v4, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    .line 312
    iget-object v3, v3, Lru/stalker/cop/SavesActivity$Item;->info:Ljava/util/Map;

    iput-object v3, v4, Lru/stalker/cop/SavesActivity$Item;->info:Ljava/util/Map;

    .line 313
    iget-object v3, p0, Lru/stalker/cop/SavesActivity;->items:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 314
    iget-object v3, v4, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    :cond_1
    if-eqz p2, :cond_3

    .line 317
    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/cop/CloudSaves$Remote;

    .line 318
    iget-object v3, p2, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/SavesActivity$Item;

    if-nez v3, :cond_2

    .line 320
    new-instance v3, Lru/stalker/cop/SavesActivity$Item;

    invoke-direct {v3}, Lru/stalker/cop/SavesActivity$Item;-><init>()V

    .line 321
    iget-object v4, p2, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    iput-object v4, v3, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    .line 322
    iget-object v4, p0, Lru/stalker/cop/SavesActivity;->items:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 323
    iget-object v4, v3, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 325
    :cond_2
    iput-object p2, v3, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    goto :goto_2

    .line 327
    :cond_3
    iget-object p1, p0, Lru/stalker/cop/SavesActivity;->items:Ljava/util/List;

    new-instance p2, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda18;

    invoke-direct {p2}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda18;-><init>()V

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    if-eqz v0, :cond_4

    .line 328
    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    move-object v1, p1

    check-cast v1, Lru/stalker/cop/SavesActivity$Item;

    :cond_4
    iput-object v1, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    if-nez v1, :cond_5

    .line 329
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->visible()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_5

    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->visible()Ljava/util/List;

    move-result-object p1

    const/4 p2, 0x0

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cop/SavesActivity$Item;

    iput-object p1, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    .line 330
    :cond_5
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->bindStats()V

    .line 331
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->bindGrid()V

    .line 332
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->bindPanel()V

    return-void
.end method

.method private static parse(Ljava/lang/String;)J
    .locals 2

    .line 604
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    :catch_0
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method private px(F)I
    .locals 1

    .line 609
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

    .line 807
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

.method private reload()V
    .locals 2

    .line 272
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->gameDir:Ljava/io/File;

    if-nez v0, :cond_0

    .line 273
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->stats:Landroid/widget/TextView;

    const-string v1, "\u041f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b \u043d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d\u0430"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 274
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->bindGrid()V

    return-void

    .line 277
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda21;

    invoke-direct {v1, p0}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda21;-><init>(Lru/stalker/cop/SavesActivity;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method private select(Lru/stalker/cop/SavesActivity$Item;)V
    .locals 1

    .line 463
    iput-object p1, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    const/4 p1, 0x0

    .line 464
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-ge p1, v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 465
    :cond_0
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->bindPanel()V

    return-void
.end method

.method private thumb(Lru/stalker/cop/SavesActivity$Item;Ljava/lang/Runnable;)V
    .locals 3

    .line 344
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->thumbs:Ljava/util/Map;

    iget-object v1, p1, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 345
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->thumbs:Ljava/util/Map;

    iget-object v1, p1, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 346
    new-instance v0, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda13;

    invoke-direct {v0, p0, p1, p2}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda13;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Item;Ljava/lang/Runnable;)V

    .line 359
    iget-object p1, p1, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lru/stalker/cop/SavesActivity;->io:Ljava/util/concurrent/ExecutorService;

    :goto_0
    invoke-interface {p1, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    :cond_1
    iget-object p1, p0, Lru/stalker/cop/SavesActivity;->net:Ljava/util/concurrent/ExecutorService;

    goto :goto_0
.end method

.method private toast(Ljava/lang/String;)V
    .locals 1

    const/4 v0, 0x1

    .line 607
    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private visible()Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lru/stalker/cop/SavesActivity$Item;",
            ">;"
        }
    .end annotation

    .line 336
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 337
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->items:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/SavesActivity$Item;

    .line 338
    iget v3, p0, Lru/stalker/cop/SavesActivity;->tab:I

    if-eqz v3, :cond_2

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    iget-object v3, v2, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-nez v3, :cond_2

    :cond_1
    iget v3, p0, Lru/stalker/cop/SavesActivity;->tab:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    iget-object v3, v2, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    if-eqz v3, :cond_0

    :cond_2
    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method static when(J)Ljava/lang/String;
    .locals 5

    .line 592
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v0

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    .line 593
    invoke-virtual {v0, p0, p1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 594
    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const/16 p1, 0xb

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/16 v2, 0xc

    invoke-virtual {v0, v2}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {p1, v2}, [Ljava/lang/Object;

    move-result-object p1

    const-string v2, "%02d:%02d"

    invoke-static {p0, v2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x1

    .line 595
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result v3

    const/4 v4, 0x6

    if-ne v2, v3, :cond_0

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-ne v2, v3, :cond_0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u0441\u0435\u0433\u043e\u0434\u043d\u044f, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v2, -0x1

    .line 596
    invoke-virtual {v1, v4, v2}, Ljava/util/Calendar;->add(II)V

    .line 597
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, p1}, Ljava/util/Calendar;->get(I)I

    move-result v3

    if-ne v2, v3, :cond_1

    invoke-virtual {v0, v4}, Ljava/util/Calendar;->get(I)I

    move-result v2

    invoke-virtual {v1, v4}, Ljava/util/Calendar;->get(I)I

    move-result v1

    if-ne v2, v1, :cond_1

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u0432\u0447\u0435\u0440\u0430, "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 v1, 0x5

    .line 598
    invoke-virtual {v0, v1}, Ljava/util/Calendar;->get(I)I

    move-result v1

    sget-object v2, Lru/stalker/cop/SavesActivity;->MONTHS:[Ljava/lang/String;

    const/4 v3, 0x2

    invoke-virtual {v0, v3}, Ljava/util/Calendar;->get(I)I

    move-result v3

    aget-object v2, v2, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 599
    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result v3

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v4

    invoke-virtual {v4, p1}, Ljava/util/Calendar;->get(I)I

    move-result v4

    if-eq v3, v4, :cond_2

    invoke-virtual {v0, p1}, Ljava/util/Calendar;->get(I)I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 600
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method synthetic lambda$askDelete$19$ru-stalker-cop-SavesActivity(ZLru/stalker/cop/SavesActivity$Item;)V
    .locals 0

    .line 0
    if-eqz p1, :cond_0

    .line 537
    const-string p1, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0443\u0434\u0430\u043b\u0435\u043d\u043e"

    goto :goto_0

    :cond_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0443\u0434\u0430\u043b\u0438\u0442\u044c \u0444\u0430\u0439\u043b"

    :goto_0
    invoke-direct {p0, p1}, Lru/stalker/cop/SavesActivity;->toast(Ljava/lang/String;)V

    .line 538
    iget-object p1, p0, Lru/stalker/cop/SavesActivity;->thumbs:Ljava/util/Map;

    iget-object p2, p2, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    .line 539
    iput-object p1, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    .line 540
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->reload()V

    return-void
.end method

.method synthetic lambda$askDelete$20$ru-stalker-cop-SavesActivity(Lru/stalker/cop/SavesActivity$Item;)V
    .locals 3

    .line 535
    iget-object v0, p1, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->deleteLocal(Lru/stalker/cop/CloudSaves$Local;)Z

    move-result v0

    .line 536
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda4;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda4;-><init>(Lru/stalker/cop/SavesActivity;ZLru/stalker/cop/SavesActivity$Item;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$askDelete$21$ru-stalker-cop-SavesActivity(Lru/stalker/cop/SavesActivity$Item;)V
    .locals 2

    .line 534
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Item;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$build$0$ru-stalker-cop-SavesActivity(Landroid/view/View;)V
    .locals 0

    .line 116
    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity;->finish()V

    return-void
.end method

.method synthetic lambda$build$1$ru-stalker-cop-SavesActivity(ILandroid/view/View;)V
    .locals 0

    .line 140
    iput p1, p0, Lru/stalker/cop/SavesActivity;->tab:I

    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->bindTabs()V

    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->bindGrid()V

    return-void
.end method

.method synthetic lambda$build$2$ru-stalker-cop-SavesActivity(Landroid/view/View;)V
    .locals 0

    .line 198
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->load()V

    return-void
.end method

.method synthetic lambda$build$3$ru-stalker-cop-SavesActivity(Landroid/view/View;)V
    .locals 0

    .line 205
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->cloudAction()V

    return-void
.end method

.method synthetic lambda$build$4$ru-stalker-cop-SavesActivity(Landroid/view/View;)V
    .locals 0

    .line 207
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->askDelete()V

    return-void
.end method

.method synthetic lambda$cloudAction$15$ru-stalker-cop-SavesActivity(I)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 509
    iput-boolean v0, p0, Lru/stalker/cop/SavesActivity;->busy:Z

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_0

    .line 510
    const-string p1, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0432 \u043e\u0431\u043b\u0430\u043a\u0435"

    goto :goto_0

    :cond_0
    const/16 v0, 0xcc

    if-ne p1, v0, :cond_1

    const-string p1, "\u0412 \u043e\u0431\u043b\u0430\u043a\u0435 \u0443\u0436\u0435 \u043b\u0435\u0436\u0438\u0442 \u0431\u043e\u043b\u0435\u0435 \u043d\u043e\u0432\u0430\u044f \u043a\u043e\u043f\u0438\u044f"

    goto :goto_0

    :cond_1
    const/16 v0, 0x194

    if-ne p1, v0, :cond_2

    .line 511
    const-string p1, "\u0417\u0430\u0432\u0435\u0434\u0438\u0442\u0435 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u0430 \u0432 \u00ab\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u0430\u0445\u00bb, \u0447\u0442\u043e\u0431\u044b \u0445\u0440\u0430\u043d\u0438\u0442\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0432 \u043e\u0431\u043b\u0430\u043a\u0435"

    goto :goto_0

    :cond_2
    const/16 v0, 0x19d

    if-ne p1, v0, :cond_3

    .line 512
    const-string p1, "\u0412 \u043e\u0431\u043b\u0430\u043a\u0435 \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043c\u0435\u0441\u0442\u0430"

    goto :goto_0

    :cond_3
    const/16 v0, 0x1fb

    if-ne p1, v0, :cond_4

    const-string p1, "\u041e\u0431\u043b\u0430\u043a\u043e \u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u043f\u0435\u0440\u0435\u043f\u043e\u043b\u043d\u0435\u043d\u043e \u2014 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0443\u0439\u0434\u0451\u0442 \u043f\u043e\u0437\u0436\u0435 \u0441\u0430\u043c\u043e"

    goto :goto_0

    :cond_4
    if-gez p1, :cond_5

    const-string p1, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    goto :goto_0

    :cond_5
    const-string p1, "\u041e\u0431\u043b\u0430\u043a\u043e \u043d\u0435 \u043f\u0440\u0438\u043d\u044f\u043b\u043e \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435"

    .line 510
    :goto_0
    invoke-direct {p0, p1}, Lru/stalker/cop/SavesActivity;->toast(Ljava/lang/String;)V

    .line 513
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->reload()V

    return-void
.end method

.method synthetic lambda$cloudAction$16$ru-stalker-cop-SavesActivity(Lru/stalker/cop/SavesActivity$Item;)V
    .locals 2

    .line 507
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->slot:Lru/stalker/cop/CloudSaves$Slot;

    iget-object p1, p1, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    invoke-static {v0, p1}, Lru/stalker/cop/CloudSaves;->uploadOne(Lru/stalker/cop/CloudSaves$Slot;Lru/stalker/cop/CloudSaves$Local;)I

    move-result p1

    .line 508
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda17;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda17;-><init>(Lru/stalker/cop/SavesActivity;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$cloudAction$17$ru-stalker-cop-SavesActivity(Z)V
    .locals 1

    .line 0
    const/4 v0, 0x0

    .line 521
    iput-boolean v0, p0, Lru/stalker/cop/SavesActivity;->busy:Z

    if-eqz p1, :cond_0

    .line 522
    const-string p1, "\u0421\u043a\u0430\u0447\u0430\u043d\u043e \u043d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d"

    goto :goto_0

    :cond_0
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u2014 \u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    :goto_0
    invoke-direct {p0, p1}, Lru/stalker/cop/SavesActivity;->toast(Ljava/lang/String;)V

    .line 523
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->reload()V

    return-void
.end method

.method synthetic lambda$cloudAction$18$ru-stalker-cop-SavesActivity(Lru/stalker/cop/SavesActivity$Item;)V
    .locals 2

    .line 519
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->slot:Lru/stalker/cop/CloudSaves$Slot;

    iget-object p1, p1, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    invoke-static {v0, p1}, Lru/stalker/cop/CloudSaves;->downloadOne(Lru/stalker/cop/CloudSaves$Slot;Lru/stalker/cop/CloudSaves$Remote;)Z

    move-result p1

    .line 520
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda20;

    invoke-direct {v1, p0, p1}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda20;-><init>(Lru/stalker/cop/SavesActivity;Z)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$load$13$ru-stalker-cop-SavesActivity(ZLru/stalker/cop/SavesActivity$Item;)V
    .locals 2

    .line 0
    const/4 v0, 0x0

    .line 485
    iput-boolean v0, p0, Lru/stalker/cop/SavesActivity;->busy:Z

    .line 486
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    const-string v1, "\u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c"

    iput-object v1, v0, Lru/stalker/cop/DonateActivity$Btn;->title:Ljava/lang/String;

    .line 487
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->go:Lru/stalker/cop/DonateActivity$Btn;

    invoke-virtual {v0}, Lru/stalker/cop/DonateActivity$Btn;->invalidate()V

    if-nez p1, :cond_0

    .line 489
    const-string p1, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u2014 \u043d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-direct {p0, p1}, Lru/stalker/cop/SavesActivity;->toast(Ljava/lang/String;)V

    .line 490
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->bindPanel()V

    return-void

    .line 493
    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    iget-object p2, p2, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-static {p2}, Lru/stalker/cop/CloudSaves;->baseName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "load"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/4 p2, -0x1

    invoke-virtual {p0, p2, p1}, Lru/stalker/cop/SavesActivity;->setResult(ILandroid/content/Intent;)V

    .line 494
    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity;->finish()V

    return-void
.end method

.method synthetic lambda$load$14$ru-stalker-cop-SavesActivity(Lru/stalker/cop/SavesActivity$Item;)V
    .locals 3

    .line 483
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->slot:Lru/stalker/cop/CloudSaves$Slot;

    if-eqz v0, :cond_0

    iget-object v1, p1, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    invoke-static {v0, v1}, Lru/stalker/cop/CloudSaves;->downloadOne(Lru/stalker/cop/CloudSaves$Slot;Lru/stalker/cop/CloudSaves$Remote;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 484
    :goto_0
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda7;

    invoke-direct {v2, p0, v0, p1}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda7;-><init>(Lru/stalker/cop/SavesActivity;ZLru/stalker/cop/SavesActivity$Item;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$reload$5$ru-stalker-cop-SavesActivity(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V
    .locals 0

    .line 289
    iput-object p1, p0, Lru/stalker/cop/SavesActivity;->slot:Lru/stalker/cop/CloudSaves$Slot;

    const/4 p1, 0x0

    .line 290
    invoke-direct {p0, p2, p1}, Lru/stalker/cop/SavesActivity;->merge(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method synthetic lambda$reload$6$ru-stalker-cop-SavesActivity(Lru/stalker/cop/CloudSaves$Cloud;Ljava/util/List;)V
    .locals 3

    .line 0
    const/4 v0, 0x1

    .line 295
    iput-boolean v0, p0, Lru/stalker/cop/SavesActivity;->cloudKnown:Z

    const/4 v1, 0x0

    if-nez p1, :cond_0

    move v2, v0

    goto :goto_0

    :cond_0
    move v2, v1

    .line 296
    :goto_0
    iput-boolean v2, p0, Lru/stalker/cop/SavesActivity;->offline:Z

    if-eqz p1, :cond_1

    .line 297
    iget-boolean v2, p1, Lru/stalker/cop/CloudSaves$Cloud;->noProfile:Z

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    move v0, v1

    :goto_1
    iput-boolean v0, p0, Lru/stalker/cop/SavesActivity;->noProfile:Z

    if-eqz p1, :cond_3

    .line 298
    iget-boolean v0, p1, Lru/stalker/cop/CloudSaves$Cloud;->noProfile:Z

    if-eqz v0, :cond_2

    goto :goto_2

    :cond_2
    iget-object p1, p1, Lru/stalker/cop/CloudSaves$Cloud;->list:Ljava/util/List;

    goto :goto_3

    :cond_3
    :goto_2
    const/4 p1, 0x0

    :goto_3
    invoke-direct {p0, p2, p1}, Lru/stalker/cop/SavesActivity;->merge(Ljava/util/List;Ljava/util/List;)V

    return-void
.end method

.method synthetic lambda$reload$7$ru-stalker-cop-SavesActivity(Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V
    .locals 2

    .line 293
    invoke-static {p1}, Lru/stalker/cop/CloudSaves;->list(Lru/stalker/cop/CloudSaves$Slot;)Lru/stalker/cop/CloudSaves$Cloud;

    move-result-object p1

    .line 294
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->ui:Landroid/os/Handler;

    new-instance v1, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda14;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda14;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/CloudSaves$Cloud;Ljava/util/List;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method synthetic lambda$reload$8$ru-stalker-cop-SavesActivity()V
    .locals 6

    .line 278
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->gameDir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->slot(Ljava/io/File;)Lru/stalker/cop/CloudSaves$Slot;

    move-result-object v0

    .line 279
    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->scan(Lru/stalker/cop/CloudSaves$Slot;)Ljava/util/List;

    move-result-object v1

    .line 280
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 281
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/cop/CloudSaves$Local;

    .line 282
    new-instance v4, Lru/stalker/cop/SavesActivity$Item;

    invoke-direct {v4}, Lru/stalker/cop/SavesActivity$Item;-><init>()V

    .line 283
    iget-object v5, v3, Lru/stalker/cop/CloudSaves$Local;->name:Ljava/lang/String;

    iput-object v5, v4, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    .line 284
    iput-object v3, v4, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    .line 285
    invoke-static {v3}, Lru/stalker/cop/CloudSaves;->localInfo(Lru/stalker/cop/CloudSaves$Local;)Ljava/util/Map;

    move-result-object v3

    iput-object v3, v4, Lru/stalker/cop/SavesActivity$Item;->info:Ljava/util/Map;

    .line 286
    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 288
    :cond_0
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->ui:Landroid/os/Handler;

    new-instance v3, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3, p0, v0, v2}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V

    invoke-virtual {v1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 292
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->net:Ljava/util/concurrent/ExecutorService;

    new-instance v3, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda2;

    invoke-direct {v3, p0, v0, v2}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/CloudSaves$Slot;Ljava/util/List;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void
.end method

.method synthetic lambda$thumb$10$ru-stalker-cop-SavesActivity(Lru/stalker/cop/SavesActivity$Item;Landroid/graphics/Bitmap;Ljava/lang/Runnable;)V
    .locals 2

    .line 351
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->thumbs:Ljava/util/Map;

    iget-object v1, p1, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-interface {v0, v1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 352
    invoke-interface {p3}, Ljava/lang/Runnable;->run()V

    const/4 p3, 0x0

    .line 355
    :goto_0
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    if-ge p3, v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->grid:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 356
    :cond_0
    iget-object p3, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    if-eqz p3, :cond_1

    iget-object p3, p3, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-virtual {p3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lru/stalker/cop/SavesActivity;->shot:Lru/stalker/cop/SavesActivity$Shot;

    iget-object p3, p0, Lru/stalker/cop/SavesActivity;->selected:Lru/stalker/cop/SavesActivity$Item;

    invoke-virtual {p1, p2, p3}, Lru/stalker/cop/SavesActivity$Shot;->set(Landroid/graphics/Bitmap;Lru/stalker/cop/SavesActivity$Item;)V

    :cond_1
    return-void
.end method

.method synthetic lambda$thumb$11$ru-stalker-cop-SavesActivity(Lru/stalker/cop/SavesActivity$Item;Ljava/lang/Runnable;)V
    .locals 3

    .line 347
    iget-object v0, p1, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v0, :cond_0

    iget-object v0, p1, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->localThumb(Lru/stalker/cop/CloudSaves$Local;)[B

    move-result-object v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    if-nez v0, :cond_1

    .line 348
    iget-object v1, p1, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    if-eqz v1, :cond_1

    iget-object v1, p1, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    iget-boolean v1, v1, Lru/stalker/cop/CloudSaves$Remote;->thumb:Z

    if-eqz v1, :cond_1

    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->slot:Lru/stalker/cop/CloudSaves$Slot;

    if-eqz v1, :cond_1

    iget-object v0, p1, Lru/stalker/cop/SavesActivity$Item;->name:Ljava/lang/String;

    invoke-static {v1, v0}, Lru/stalker/cop/CloudSaves;->cloudThumb(Lru/stalker/cop/CloudSaves$Slot;Ljava/lang/String;)[B

    move-result-object v0

    .line 349
    :cond_1
    invoke-static {v0}, Lru/stalker/cop/SavesActivity;->dds([B)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 350
    iget-object v1, p0, Lru/stalker/cop/SavesActivity;->ui:Landroid/os/Handler;

    new-instance v2, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;

    invoke-direct {v2, p0, p1, v0, p2}, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;-><init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Item;Landroid/graphics/Bitmap;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 89
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const/high16 p1, 0x43fa0000    # 500.0f

    .line 90
    invoke-static {p0, p1}, Lru/stalker/cop/DonateActivity;->fitScale(Landroid/content/Context;F)F

    move-result p1

    iput p1, p0, Lru/stalker/cop/SavesActivity;->kPanel:F

    iput p1, p0, Lru/stalker/cop/SavesActivity;->kList:F

    sput p1, Lru/stalker/cop/DonateActivity;->K:F

    .line 91
    invoke-virtual {p0}, Lru/stalker/cop/SavesActivity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "dir"

    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    .line 92
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object p1, v0

    :goto_0
    iput-object p1, p0, Lru/stalker/cop/SavesActivity;->gameDir:Ljava/io/File;

    .line 93
    invoke-static {p0, p1}, Lru/stalker/cop/CloudSaves;->useGameDir(Landroid/content/Context;Ljava/io/File;)V

    .line 94
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->build()V

    .line 95
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->reload()V

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 263
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 264
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->io:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    .line 265
    iget-object v0, p0, Lru/stalker/cop/SavesActivity;->net:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public onWindowFocusChanged(Z)V
    .locals 0

    .line 258
    invoke-super {p0, p1}, Landroid/app/Activity;->onWindowFocusChanged(Z)V

    if-eqz p1, :cond_0

    .line 259
    invoke-direct {p0}, Lru/stalker/cop/SavesActivity;->hideBars()V

    :cond_0
    return-void
.end method
