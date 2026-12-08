.class final Lru/stalker/anomaly/ModDeps;
.super Ljava/lang/Object;
.source "ModDeps.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModDeps$Result;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static fix(Landroid/content/Context;Ljava/io/File;)Lru/stalker/anomaly/ModDeps$Result;
    .locals 11

    .line 40
    new-instance v0, Lru/stalker/anomaly/ModDeps$Result;

    invoke-direct {v0}, Lru/stalker/anomaly/ModDeps$Result;-><init>()V

    .line 42
    :try_start_0
    new-instance v1, Lru/stalker/anomaly/ModLibrary;

    invoke-direct {v1, p1}, Lru/stalker/anomaly/ModLibrary;-><init>(Ljava/io/File;)V

    .line 43
    invoke-virtual {v1}, Lru/stalker/anomaly/ModLibrary;->allOff()Z

    move-result p1

    if-nez p1, :cond_9

    invoke-virtual {v1}, Lru/stalker/anomaly/ModLibrary;->enabled()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto/16 :goto_4

    .line 44
    :cond_0
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    .line 45
    invoke-static {p0}, Lru/stalker/anomaly/ModCatalog;->load(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v3, v2, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-interface {p1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    move v2, p0

    :goto_1
    const/4 v3, 0x4

    if-ge v2, v3, :cond_9

    .line 49
    new-instance v3, Ljava/util/ArrayList;

    invoke-virtual {v1}, Lru/stalker/anomaly/ModLibrary;->enabled()Ljava/util/List;

    move-result-object v4

    invoke-direct {v3, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move v4, p0

    :cond_2
    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/ModLibrary$Mod;

    .line 50
    iget-object v5, v5, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {p1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/ModDownload$Mod;

    if-nez v5, :cond_3

    goto :goto_2

    .line 52
    :cond_3
    iget-object v5, v5, Lru/stalker/anomaly/ModDownload$Mod;->requires:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_4
    :goto_3
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    .line 53
    invoke-virtual {v1, v6}, Lru/stalker/anomaly/ModLibrary;->find(Ljava/lang/String;)Lru/stalker/anomaly/ModLibrary$Mod;

    move-result-object v7
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 54
    const-string v8, "\u00bb"

    const-string v9, "\u00ab"

    if-nez v7, :cond_6

    .line 55
    :try_start_1
    invoke-interface {p1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/anomaly/ModDownload$Mod;

    .line 56
    iget-object v10, v0, Lru/stalker/anomaly/ModDeps$Result;->missing:Ljava/util/Set;

    if-eqz v7, :cond_5

    iget-object v6, v7, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    :cond_5
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v10, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 57
    :cond_6
    iget-boolean v6, v7, Lru/stalker/anomaly/ModLibrary$Mod;->enabled:Z

    if-nez v6, :cond_4

    const/4 v4, 0x1

    .line 58
    invoke-virtual {v1, v7, v4}, Lru/stalker/anomaly/ModLibrary;->setEnabled(Lru/stalker/anomaly/ModLibrary$Mod;Z)V

    .line 59
    iget-object v6, v0, Lru/stalker/anomaly/ModDeps$Result;->enabled:Ljava/util/Set;

    invoke-virtual {v7}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v7

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_3

    :cond_7
    if-nez v4, :cond_8

    goto :goto_4

    :cond_8
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :catch_0
    move-exception p0

    .line 67
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "\u043f\u0440\u043e\u0432\u0435\u0440\u043a\u0430 \u0437\u0430\u0432\u0438\u0441\u0438\u043c\u043e\u0441\u0442\u0435\u0439 \u043c\u043e\u0434\u043e\u0432: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "ModDeps"

    invoke-static {p1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_9
    :goto_4
    return-object v0
.end method
