.class final Lru/stalker/anomaly/ShopApi$Reply;
.super Ljava/lang/Object;
.source "ShopApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ShopApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Reply"
.end annotation


# instance fields
.field final body:Lorg/json/JSONObject;

.field final code:I


# direct methods
.method constructor <init>(ILorg/json/JSONObject;)V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    iput-object p2, p0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method ok()Z
    .locals 2

    .line 36
    iget v0, p0, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 v1, 0xc8

    if-lt v0, v1, :cond_0

    const/16 v1, 0x12c

    if-ge v0, v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
