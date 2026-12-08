.class interface abstract Lru/stalker/cop/MpLobby$Host;
.super Ljava/lang/Object;
.source "MpLobby.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/MpLobby;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract back()V
.end method

.method public abstract gameDir()Ljava/io/File;
.end method

.method public abstract openSettings()V
.end method

.method public abstract openSocial()V
.end method

.method public abstract openTopup()V
.end method

.method public abstract shopDir()Ljava/io/File;
.end method

.method public abstract startCoop(Lorg/json/JSONObject;Ljava/lang/String;)Ljava/lang/String;
.end method

.method public abstract startMpDownload(Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation
.end method
