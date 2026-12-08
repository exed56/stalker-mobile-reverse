.class interface abstract Lru/stalker/anomaly/ShopPage$Host;
.super Ljava/lang/Object;
.source "ShopPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract bought(Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract close()V
.end method

.method public gameDir()Ljava/io/File;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public abstract inGame()Z
.end method

.method public abstract openPay(Ljava/lang/String;Ljava/lang/String;)V
.end method

.method public abstract shopDir()Ljava/io/File;
.end method

.method public abstract slat(Ljava/lang/String;ZF)Landroid/widget/TextView;
.end method

.method public abstract wallet()Ljava/lang/String;
.end method
