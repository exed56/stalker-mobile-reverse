.class interface abstract Lru/stalker/anomaly/MercPanel$Host;
.super Ljava/lang/Object;
.source "MercPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/MercPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract balance()J
.end method

.method public abstract balanceChanged(JJ)V
.end method

.method public abstract bought(Ljava/lang/String;Ljava/lang/String;I)V
.end method

.method public abstract inGame()Z
.end method

.method public abstract item(Ljava/lang/String;)Lru/stalker/anomaly/ShopPage$Item;
.end method

.method public abstract shopDir()Ljava/io/File;
.end method

.method public abstract toast(Ljava/lang/String;Z)V
.end method

.method public abstract topup()V
.end method

.method public abstract wallet()Ljava/lang/String;
.end method
