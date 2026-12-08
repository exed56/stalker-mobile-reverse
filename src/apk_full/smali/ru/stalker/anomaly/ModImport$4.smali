.class Lru/stalker/anomaly/ModImport$4;
.super Ljava/lang/Object;
.source "ModImport.java"

# interfaces
.implements Lru/stalker/anomaly/ModCheck$Files;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModImport;->files(Lru/stalker/anomaly/ModImport$Result;)Lru/stalker/anomaly/ModCheck$Files;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$res:Lru/stalker/anomaly/ModImport$Result;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModImport$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1127
    iput-object p1, p0, Lru/stalker/anomaly/ModImport$4;->val$res:Lru/stalker/anomaly/ModImport$Result;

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

    .line 1128
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lru/stalker/anomaly/ModImport$4;->val$res:Lru/stalker/anomaly/ModImport$Result;

    iget-object v1, v1, Lru/stalker/anomaly/ModImport$Result;->sizes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public size(Ljava/lang/String;)J
    .locals 2

    .line 1131
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$4;->val$res:Lru/stalker/anomaly/ModImport$Result;

    iget-object v0, v0, Lru/stalker/anomaly/ModImport$Result;->sizes:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    if-nez p1, :cond_0

    const-wide/16 v0, 0x0

    return-wide v0

    .line 1132
    :cond_0
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    return-wide v0
.end method

.method public text(Ljava/lang/String;)[B
    .locals 1

    .line 1135
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$4;->val$res:Lru/stalker/anomaly/ModImport$Result;

    iget-object v0, v0, Lru/stalker/anomaly/ModImport$Result;->texts:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [B

    return-object p1
.end method
