.class interface abstract Lru/stalker/anomaly/ModManager$Host;
.super Ljava/lang/Object;
.source "ModManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract openMode(Ljava/lang/String;)V
.end method

.method public abstract openShop()V
.end method

.method public abstract pickArchive(Ljava/util/function/Consumer;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/function/Consumer<",
            "Landroid/net/Uri;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract rerender()V
.end method
