.class Lru/stalker/anomaly/ModImport$5;
.super Ljava/lang/Object;
.source "ModImport.java"

# interfaces
.implements Lru/stalker/anomaly/ModCheck$Files;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModImport;->files(Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;)Lru/stalker/anomaly/ModCheck$Files;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$by:Ljava/util/Map;


# direct methods
.method constructor <init>(Ljava/util/Map;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1144
    iput-object p1, p0, Lru/stalker/anomaly/ModImport$5;->val$by:Ljava/util/Map;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public paths()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 1145
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lru/stalker/anomaly/ModImport$5;->val$by:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public size(Ljava/lang/String;)J
    .locals 2

    .line 1148
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$5;->val$by:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/ModLibrary$Entry;

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 1149
    :cond_0
    iget-wide v0, p1, Lru/stalker/anomaly/ModLibrary$Entry;->size:J

    return-wide v0
.end method

.method public text(Ljava/lang/String;)[B
    .locals 1

    .line 1153
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$5;->val$by:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/ModLibrary$Entry;

    if-eqz v0, :cond_1

    .line 1154
    invoke-static {p1}, Lru/stalker/anomaly/ModImport;->-$$Nest$smtextual(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_0

    :cond_0
    const/high16 p1, 0x400000

    invoke-static {v0, p1}, Lru/stalker/anomaly/ModLibrary;->read(Lru/stalker/anomaly/ModLibrary$Entry;I)[B

    move-result-object p1

    return-object p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method
