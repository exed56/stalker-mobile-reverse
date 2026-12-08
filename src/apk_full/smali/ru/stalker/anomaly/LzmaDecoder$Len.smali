.class final Lru/stalker/anomaly/LzmaDecoder$Len;
.super Ljava/lang/Object;
.source "LzmaDecoder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LzmaDecoder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Len"
.end annotation


# instance fields
.field final choice:[S

.field final high:[S

.field final low:[S

.field final mid:[S

.field final synthetic this$0:Lru/stalker/anomaly/LzmaDecoder;


# direct methods
.method private constructor <init>(Lru/stalker/anomaly/LzmaDecoder;)V
    .locals 1

    .line 48
    iput-object p1, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->this$0:Lru/stalker/anomaly/LzmaDecoder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x2

    .line 49
    new-array p1, p1, [S

    iput-object p1, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->choice:[S

    const/16 p1, 0x80

    .line 50
    new-array v0, p1, [S

    iput-object v0, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->low:[S

    new-array p1, p1, [S

    iput-object p1, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->mid:[S

    const/16 p1, 0x100

    new-array p1, p1, [S

    iput-object p1, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->high:[S

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/LzmaDecoder;Lru/stalker/anomaly/LzmaDecoder-IA;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/LzmaDecoder$Len;-><init>(Lru/stalker/anomaly/LzmaDecoder;)V

    return-void
.end method


# virtual methods
.method decode(I)I
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 53
    iget-object v0, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->this$0:Lru/stalker/anomaly/LzmaDecoder;

    iget-object v1, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->choice:[S

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/LzmaDecoder;->-$$Nest$mbit(Lru/stalker/anomaly/LzmaDecoder;[SI)I

    move-result v0

    const/4 v1, 0x3

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->this$0:Lru/stalker/anomaly/LzmaDecoder;

    iget-object v2, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->low:[S

    shl-int/2addr p1, v1

    invoke-static {v0, v2, p1, v1}, Lru/stalker/anomaly/LzmaDecoder;->-$$Nest$mtree(Lru/stalker/anomaly/LzmaDecoder;[SII)I

    move-result p1

    return p1

    .line 54
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->this$0:Lru/stalker/anomaly/LzmaDecoder;

    iget-object v3, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->choice:[S

    const/4 v4, 0x1

    invoke-static {v0, v3, v4}, Lru/stalker/anomaly/LzmaDecoder;->-$$Nest$mbit(Lru/stalker/anomaly/LzmaDecoder;[SI)I

    move-result v0

    const/16 v3, 0x8

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->this$0:Lru/stalker/anomaly/LzmaDecoder;

    iget-object v2, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->mid:[S

    shl-int/2addr p1, v1

    invoke-static {v0, v2, p1, v1}, Lru/stalker/anomaly/LzmaDecoder;->-$$Nest$mtree(Lru/stalker/anomaly/LzmaDecoder;[SII)I

    move-result p1

    add-int/2addr p1, v3

    return p1

    .line 55
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->this$0:Lru/stalker/anomaly/LzmaDecoder;

    iget-object v0, p0, Lru/stalker/anomaly/LzmaDecoder$Len;->high:[S

    invoke-static {p1, v0, v2, v3}, Lru/stalker/anomaly/LzmaDecoder;->-$$Nest$mtree(Lru/stalker/anomaly/LzmaDecoder;[SII)I

    move-result p1

    add-int/lit8 p1, p1, 0x10

    return p1
.end method
