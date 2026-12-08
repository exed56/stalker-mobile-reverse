.class final Lru/stalker/anomaly/ModImport$Archive;
.super Ljava/lang/Object;
.source "ModImport.java"

# interfaces
.implements Ljava/lang/AutoCloseable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Archive"
.end annotation


# instance fields
.field ch:Ljava/nio/channels/FileChannel;

.field fileName:Ljava/lang/String;

.field fileSize:J

.field fomod:Z

.field final items:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModImport$Item;",
            ">;"
        }
    .end annotation
.end field

.field final options:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModImport$Option;",
            ">;"
        }
    .end annotation
.end field

.field pfd:Landroid/os/ParcelFileDescriptor;

.field rar:Z

.field seven:Lru/stalker/anomaly/SevenZip;

.field title:Ljava/lang/String;

.field unsupported:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 83
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$Archive;->items:Ljava/util/List;

    .line 84
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModImport$Archive;->options:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 99
    :try_start_0
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$Archive;->ch:Ljava/nio/channels/FileChannel;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    :catch_0
    :cond_0
    :try_start_1
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$Archive;->pfd:Landroid/os/ParcelFileDescriptor;

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/os/ParcelFileDescriptor;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_1
    return-void
.end method

.method unpacked()J
    .locals 5

    .line 94
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$Archive;->items:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v1, 0x0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/ModImport$Item;

    iget-wide v3, v3, Lru/stalker/anomaly/ModImport$Item;->size:J

    add-long/2addr v1, v3

    goto :goto_0

    :cond_0
    return-wide v1
.end method
