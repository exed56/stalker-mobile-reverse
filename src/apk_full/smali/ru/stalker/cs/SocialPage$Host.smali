.class interface abstract Lru/stalker/cs/SocialPage$Host;
.super Ljava/lang/Object;
.source "SocialPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract badge(I)V
.end method

.method public abstract close()V
.end method

.method public abstract coopMode()Ljava/lang/String;
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract online(I)V
.end method

.method public openBattles()V
    .locals 0

    return-void
.end method

.method public abstract openGiftShop(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public pickImage(Ljava/util/function/Consumer;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 89
    invoke-interface {p1, v0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    return-void
.end method

.method public abstract shopDir()Ljava/io/File;
.end method

.method public abstract startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public startMpDownload(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
