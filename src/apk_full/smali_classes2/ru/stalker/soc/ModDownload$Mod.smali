.class final Lru/stalker/soc/ModDownload$Mod;
.super Ljava/lang/Object;
.source "ModDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/ModDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Mod"
.end annotation


# instance fields
.field about:Ljava/lang/String;

.field authors:Ljava/lang/String;

.field base:Ljava/lang/String;

.field cover:Ljava/lang/String;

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
            "Lru/stalker/soc/ModDownload$Shot;",
            ">;"
        }
    .end annotation
.end field

.field id:Ljava/lang/String;

.field kind:Ljava/lang/String;

.field final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ModDownload$Part;",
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


# direct methods
.method constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    .line 67
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->tagline:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->authors:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->port:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->sourceTitle:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->kind:Ljava/lang/String;

    .line 69
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->description:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->tags:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->requirements:Ljava/util/List;

    .line 70
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->features:Ljava/util/List;

    .line 71
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->gallery:Ljava/util/List;

    return-void
.end method


# virtual methods
.method part(Ljava/lang/String;)Lru/stalker/soc/ModDownload$Part;
    .locals 3

    .line 74
    iget-object v0, p0, Lru/stalker/soc/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/soc/ModDownload$Part;

    iget-object v2, v1, Lru/stalker/soc/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
