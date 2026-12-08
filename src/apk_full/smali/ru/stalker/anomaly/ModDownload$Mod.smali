.class final Lru/stalker/anomaly/ModDownload$Mod;
.super Ljava/lang/Object;
.source "ModDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Mod"
.end annotation


# instance fields
.field about:Ljava/lang/String;

.field authors:Ljava/lang/String;

.field base:Ljava/lang/String;

.field category:Ljava/lang/String;

.field compat:Ljava/lang/String;

.field final conflicts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field cover:Ljava/lang/String;

.field coverAsset:Ljava/lang/String;

.field final description:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field dir:Ljava/lang/String;

.field download:Ljava/lang/String;

.field external:Z

.field final features:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final gallery:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModDownload$Shot;",
            ">;"
        }
    .end annotation
.end field

.field id:Ljava/lang/String;

.field final installDirs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field license:Ljava/lang/String;

.field final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModDownload$Part;",
            ">;"
        }
    .end annotation
.end field

.field port:Ljava/lang/String;

.field final requirements:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final requires:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field saves:Ljava/lang/String;

.field size:J

.field sourceTitle:Ljava/lang/String;

.field sourceUrl:Ljava/lang/String;

.field tagline:Ljava/lang/String;

.field final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field title:Ljava/lang/String;

.field version:Ljava/lang/String;

.field warning:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 2

    .line 71
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    .line 76
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->tagline:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->authors:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->port:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->sourceTitle:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->warning:Ljava/lang/String;

    .line 78
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/ModDownload$Mod;->description:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/ModDownload$Mod;->tags:Ljava/util/List;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/ModDownload$Mod;->requirements:Ljava/util/List;

    .line 79
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/ModDownload$Mod;->features:Ljava/util/List;

    .line 80
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/ModDownload$Mod;->gallery:Ljava/util/List;

    .line 83
    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->category:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->compat:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->saves:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->license:Ljava/lang/String;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->requires:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->conflicts:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->installDirs:Ljava/util/List;

    return-void
.end method


# virtual methods
.method part(Ljava/lang/String;)Lru/stalker/anomaly/ModDownload$Part;
    .locals 3

    .line 87
    iget-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModDownload$Part;

    iget-object v2, v1, Lru/stalker/anomaly/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method warningText()Ljava/lang/String;
    .locals 1

    .line 93
    iget-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->warning:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u0441\u0434\u0435\u043b\u0430\u043d\u043d\u044b\u0435 \u0441 \u044d\u0442\u0438\u043c \u043c\u043e\u0434\u043e\u043c, \u043f\u043e\u0441\u043b\u0435 \u0435\u0433\u043e \u0443\u0434\u0430\u043b\u0435\u043d\u0438\u044f \u043d\u0435 \u0437\u0430\u0433\u0440\u0443\u0437\u044f\u0442\u0441\u044f \u2014 \u043a\u0430\u043a \u0438 \u043d\u0430 \u041f\u041a. \u0423\u0434\u0430\u043b\u0438\u0442\u044c \u043c\u043e\u0434 \u043c\u043e\u0436\u043d\u043e \u0432 \u043b\u044e\u0431\u043e\u0439 \u043c\u043e\u043c\u0435\u043d\u0442, \u043d\u043e \u0438\u0433\u0440\u0430\u0442\u044c \u0434\u0430\u043b\u044c\u0448\u0435 \u043f\u0440\u0438\u0434\u0451\u0442\u0441\u044f \u0441 \u0431\u043e\u043b\u0435\u0435 \u0440\u0430\u043d\u043d\u0438\u0445 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0439 \u0438\u043b\u0438 \u043d\u0430\u0447\u0430\u0442\u044c \u0437\u0430\u043d\u043e\u0432\u043e."

    return-object v0

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModDownload$Mod;->warning:Ljava/lang/String;

    return-object v0
.end method
