.class final Lru/stalker/anomaly/ShopPacks$Pack;
.super Ljava/lang/Object;
.source "ShopPacks.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPacks;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Pack"
.end annotation


# instance fields
.field final cat:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field dir:Ljava/lang/String;

.field hit:Ljava/lang/String;

.field final icon:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field id:Ljava/lang/String;

.field mod:Lru/stalker/anomaly/ModDownload$Mod;

.field size:J

.field title:Ljava/lang/String;

.field version:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ShopPacks$Pack;->cat:Ljava/util/Map;

    .line 50
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ShopPacks$Pack;->icon:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method gz()J
    .locals 6

    .line 55
    iget-object v0, p0, Lru/stalker/anomaly/ShopPacks$Pack;->mod:Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v0, v0, Lru/stalker/anomaly/ModDownload$Mod;->parts:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModDownload$Part;

    iget-object v3, v3, Lru/stalker/anomaly/ModDownload$Part;->files:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModDownload$FileEntry;

    iget-wide v4, v4, Lru/stalker/anomaly/ModDownload$FileEntry;->gz:J

    add-long/2addr v1, v4

    goto :goto_0

    :cond_1
    return-wide v1
.end method
