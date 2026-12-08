.class final Lru/stalker/anomaly/InvOverlay$Item;
.super Ljava/lang/Object;
.source "InvOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/InvOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field cond:I

.field count:I

.field desc:Ljava/lang/String;

.field flags:Ljava/lang/String;

.field icon:Ljava/lang/String;

.field id:I

.field list:Ljava/lang/String;

.field name:Ljava/lang/String;

.field price:I

.field section:Ljava/lang/String;

.field weight:F


# direct methods
.method constructor <init>()V
    .locals 0

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method has(C)Z
    .locals 1

    .line 61
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Item;->flags:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->indexOf(I)I

    move-result p1

    if-ltz p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method inDeal()Z
    .locals 2

    .line 62
    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v1, "ps"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/InvOverlay$Item;->list:Ljava/lang/String;

    const-string v1, "rs"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    return v0
.end method
