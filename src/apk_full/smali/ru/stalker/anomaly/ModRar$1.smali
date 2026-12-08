.class Lru/stalker/anomaly/ModRar$1;
.super Ljava/io/InputStream;
.source "ModRar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModRar;->stream()Ljava/io/InputStream;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final one:[B

.field final synthetic this$0:Lru/stalker/anomaly/ModRar;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModRar;)V
    .locals 0

    .line 80
    iput-object p1, p0, Lru/stalker/anomaly/ModRar$1;->this$0:Lru/stalker/anomaly/ModRar;

    invoke-direct {p0}, Ljava/io/InputStream;-><init>()V

    const/4 p1, 0x1

    .line 81
    new-array p1, p1, [B

    iput-object p1, p0, Lru/stalker/anomaly/ModRar$1;->one:[B

    return-void
.end method


# virtual methods
.method public read()I
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 84
    iget-object v0, p0, Lru/stalker/anomaly/ModRar$1;->one:[B

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lru/stalker/anomaly/ModRar$1;->read([BII)I

    move-result v0

    if-gtz v0, :cond_0

    const/4 v0, -0x1

    return v0

    .line 85
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModRar$1;->one:[B

    aget-byte v0, v0, v2

    and-int/lit16 v0, v0, 0xff

    return v0
.end method

.method public read([BII)I
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p3, :cond_0

    const/4 p1, 0x0

    return p1

    .line 90
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/ModRar$1;->this$0:Lru/stalker/anomaly/ModRar;

    invoke-static {v0}, Lru/stalker/anomaly/ModRar;->-$$Nest$fgeth(Lru/stalker/anomaly/ModRar;)J

    move-result-wide v0

    invoke-static {v0, v1, p1, p2, p3}, Lru/stalker/anomaly/ModRar;->-$$Nest$smread(J[BII)I

    move-result p1

    if-gtz p1, :cond_1

    const/4 p1, -0x1

    :cond_1
    return p1
.end method
