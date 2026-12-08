.class final Lru/stalker/cs/ModDownload$Mod;
.super Ljava/lang/Object;
.source "ModDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/ModDownload;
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
            "Lru/stalker/cs/ModDownload$Shot;",
            ">;"
        }
    .end annotation
.end field

.field id:Ljava/lang/String;

.field final parts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/cs/ModDownload$Part;",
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

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->parts:Ljava/util/List;

    .line 63
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->tagline:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->authors:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->port:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->sourceTitle:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->sourceUrl:Ljava/lang/String;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->description:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->tags:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->requirements:Ljava/util/List;

    .line 66
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->features:Ljava/util/List;

    .line 67
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->gallery:Ljava/util/List;

    return-void
.end method


# virtual methods
.method part(Ljava/lang/String;)Lru/stalker/cs/ModDownload$Part;
    .locals 3

    .line 70
    iget-object v0, p0, Lru/stalker/cs/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cs/ModDownload$Part;

    iget-object v2, v1, Lru/stalker/cs/ModDownload$Part;->id:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
