.class interface abstract Lru/stalker/anomaly/WarPage$Bridge;
.super Ljava/lang/Object;
.source "WarPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/WarPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Bridge"
.end annotation


# virtual methods
.method public abstract error(Ljava/lang/String;Ljava/lang/Runnable;)V
.end method

.method public abstract get(Ljava/lang/String;Lru/stalker/anomaly/WarPage$Callback;)V
.end method

.method public abstract go(Ljava/lang/Runnable;)V
.end method

.method public abstract loading(Ljava/lang/String;)V
.end method

.method public abstract me()Ljava/lang/String;
.end method

.method public abstract myClan()Lorg/json/JSONObject;
.end method

.method public abstract openClan(Ljava/lang/String;)V
.end method

.method public abstract post(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/WarPage$Callback;)V
.end method

.method public abstract show(Landroid/view/View;)V
.end method

.method public abstract startRoom(Lorg/json/JSONObject;)V
.end method

.method public abstract toast(Ljava/lang/String;)V
.end method
