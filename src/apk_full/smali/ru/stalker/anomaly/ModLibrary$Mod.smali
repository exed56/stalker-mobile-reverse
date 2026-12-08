.class final Lru/stalker/anomaly/ModLibrary$Mod;
.super Ljava/lang/Object;
.source "ModLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Mod"
.end annotation


# instance fields
.field final archives:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field author:Ljava/lang/String;

.field dir:Ljava/io/File;

.field enabled:Z

.field id:Ljava/lang/String;

.field index:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Entry;",
            ">;"
        }
    .end annotation
.end field

.field indexStamp:J

.field local:Z

.field marker:Lorg/json/JSONObject;

.field size:J

.field source:Ljava/lang/String;

.field title:Ljava/lang/String;

.field version:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/anomaly/ModLibrary$Mod;->version:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModLibrary$Mod;->source:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/ModLibrary$Mod;->author:Ljava/lang/String;

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModLibrary$Mod;->archives:Ljava/util/List;

    return-void
.end method


# virtual methods
.method name()Ljava/lang/String;
    .locals 1

    .line 64
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary$Mod;->title:Ljava/lang/String;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary$Mod;->title:Ljava/lang/String;

    return-object v0

    :cond_1
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    return-object v0
.end method
