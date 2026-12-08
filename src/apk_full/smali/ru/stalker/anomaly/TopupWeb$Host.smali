.class interface abstract Lru/stalker/anomaly/TopupWeb$Host;
.super Ljava/lang/Object;
.source "TopupWeb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/TopupWeb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract close()V
.end method

.method public abstract context()Ljava/lang/String;
.end method

.method public abstract custom()V
.end method

.method public abstract failed()V
.end method

.method public abstract get(Ljava/lang/String;Lru/stalker/anomaly/TopupWeb$Reply;)V
.end method

.method public abstract pay(Ljava/lang/String;I)V
.end method
