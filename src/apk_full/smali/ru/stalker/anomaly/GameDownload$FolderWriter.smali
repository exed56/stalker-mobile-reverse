.class final Lru/stalker/anomaly/GameDownload$FolderWriter;
.super Ljava/lang/Object;
.source "GameDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/GameDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "FolderWriter"
.end annotation


# instance fields
.field private final crc:Ljava/util/zip/CRC32;

.field private final files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/SevenZip$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private fin:Ljava/io/File;

.field private idx:I

.field private opened:Z

.field private out:Ljava/io/FileOutputStream;

.field private part:Ljava/io/File;

.field private pos:J

.field final synthetic this$0:Lru/stalker/anomaly/GameDownload;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameDownload;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/SevenZip$Entry;",
            ">;)V"
        }
    .end annotation

    .line 738
    iput-object p1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->this$0:Lru/stalker/anomaly/GameDownload;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 736
    new-instance p1, Ljava/util/zip/CRC32;

    invoke-direct {p1}, Ljava/util/zip/CRC32;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->crc:Ljava/util/zip/CRC32;

    .line 739
    iput-object p2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    return-void
.end method

.method private completeAtPos()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 810
    :goto_0
    iget v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->end(I)J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->pos:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 811
    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->ensureOpen()V

    .line 812
    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->done()V

    goto :goto_0

    :cond_0
    return-void
.end method

.method private done()V
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 794
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    iget v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/SevenZip$Entry;

    .line 795
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->out:Ljava/io/FileOutputStream;

    const/4 v2, 0x0

    if-eqz v1, :cond_6

    .line 796
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V

    .line 797
    iput-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->out:Ljava/io/FileOutputStream;

    .line 798
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-wide v5, v0, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    cmp-long v1, v3, v5

    if-nez v1, :cond_5

    .line 799
    iget-wide v3, v0, Lru/stalker/anomaly/SevenZip$Entry;->crc:J

    const-wide/16 v5, 0x0

    cmp-long v1, v3, v5

    if-ltz v1, :cond_1

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v1}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v3

    iget-wide v0, v0, Lru/stalker/anomaly/SevenZip$Entry;->crc:J

    cmp-long v0, v3, v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 800
    :cond_0
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u0432 \u0430\u0440\u0445\u0438\u0432\u0435 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d (\u043d\u0435 \u0441\u0445\u043e\u0434\u0438\u0442\u0441\u044f \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u0430\u044f \u0441\u0443\u043c\u043c\u0430)."

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 801
    :cond_1
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_3

    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_2

    goto :goto_1

    :cond_2
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u0435\u043d\u0438\u0442\u044c "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 802
    :cond_3
    :goto_1
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    invoke-virtual {v0, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_2

    :cond_4
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 798
    :cond_5
    new-instance v1, Ljava/io/IOException;

    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v3

    iget-wide v5, v0, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v2, " \u0431\u0430\u0439\u0442 \u0432\u043c\u0435\u0441\u0442\u043e "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 804
    :cond_6
    :goto_2
    iput-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    iput-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    const/4 v0, 0x0

    .line 805
    iput-boolean v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->opened:Z

    .line 806
    iget v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    return-void
.end method

.method private end(I)J
    .locals 4

    .line 747
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/SevenZip$Entry;

    iget-wide v0, v0, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/SevenZip$Entry;

    iget-wide v2, p1, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    add-long/2addr v0, v2

    return-wide v0
.end method

.method private ensureOpen()V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 783
    iget-boolean v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->opened:Z

    if-eqz v0, :cond_0

    goto :goto_0

    .line 784
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    iget v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/SevenZip$Entry;

    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->target(Lru/stalker/anomaly/SevenZip$Entry;)V

    const/4 v0, 0x1

    .line 785
    iput-boolean v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->opened:Z

    .line 786
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v0}, Ljava/util/zip/CRC32;->reset()V

    .line 787
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    if-eqz v0, :cond_1

    .line 788
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    iput-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->out:Ljava/io/FileOutputStream;

    .line 789
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->this$0:Lru/stalker/anomaly/GameDownload;

    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->-$$Nest$fgetui(Lru/stalker/anomaly/GameDownload;)Lru/stalker/anomaly/GameDownload$Listener;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u044b\u0432\u0430\u044e "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private target(Lru/stalker/anomaly/SevenZip$Entry;)V
    .locals 6

    .line 752
    iget-object v0, p1, Lru/stalker/anomaly/SevenZip$Entry;->name:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->targetOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    .line 753
    :cond_0
    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->this$0:Lru/stalker/anomaly/GameDownload;

    invoke-static {v2, v0}, Lru/stalker/anomaly/GameDownload;->-$$Nest$mtarget(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    :goto_0
    iput-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    if-eqz v0, :cond_2

    .line 754
    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v2

    iget-wide v4, p1, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    cmp-long p1, v2, v4

    if-nez p1, :cond_1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->fin:Ljava/io/File;

    invoke-static {p1}, Lru/stalker/anomaly/GameDownload;->-$$Nest$smpartOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v1

    :cond_2
    :goto_1
    iput-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    return-void
.end method


# virtual methods
.method close()V
    .locals 1

    .line 846
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->out:Ljava/io/FileOutputStream;

    if-eqz v0, :cond_0

    :try_start_0
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_0
    const/4 v0, 0x0

    .line 847
    iput-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->out:Ljava/io/FileOutputStream;

    return-void
.end method

.method currentName()Ljava/lang/String;
    .locals 2

    .line 743
    iget v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    iget v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lru/stalker/anomaly/SevenZip$Entry;

    iget-object v0, v0, Lru/stalker/anomaly/SevenZip$Entry;->name:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->-$$Nest$smlastSegment(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_0
    const-string v0, ""

    return-object v0
.end method

.method finish()V
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 841
    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->completeAtPos()V

    .line 842
    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->close()V

    return-void
.end method

.method seek(J)Z
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 759
    iput-wide p1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->pos:J

    const/4 v0, 0x0

    .line 760
    iput v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    .line 761
    :goto_0
    iget v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x1

    if-ge v1, v2, :cond_0

    iget v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    invoke-direct {p0, v1}, Lru/stalker/anomaly/GameDownload$FolderWriter;->end(I)J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-gtz v1, :cond_0

    const-wide/16 v1, 0x0

    cmp-long v1, p1, v1

    if-lez v1, :cond_0

    iget v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    add-int/2addr v1, v3

    iput v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    goto :goto_0

    .line 762
    :cond_0
    iput-boolean v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->opened:Z

    .line 763
    iget v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_6

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    iget v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/SevenZip$Entry;

    iget-wide v1, v1, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    cmp-long v1, p1, v1

    if-gtz v1, :cond_1

    goto/16 :goto_5

    .line 764
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    iget v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/SevenZip$Entry;

    .line 765
    invoke-direct {p0, v1}, Lru/stalker/anomaly/GameDownload$FolderWriter;->target(Lru/stalker/anomaly/SevenZip$Entry;)V

    .line 766
    iput-boolean v3, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->opened:Z

    .line 767
    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v2}, Ljava/util/zip/CRC32;->reset()V

    .line 768
    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    if-nez v2, :cond_2

    return v3

    .line 769
    :cond_2
    iget-wide v1, v1, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    sub-long/2addr p1, v1

    .line 770
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v1

    if-eqz v1, :cond_5

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    cmp-long v1, v1, p1

    if-gez v1, :cond_3

    goto :goto_4

    .line 771
    :cond_3
    new-instance v1, Ljava/io/RandomAccessFile;

    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    const-string v4, "rw"

    invoke-direct {v1, v2, v4}, Ljava/io/RandomAccessFile;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 772
    :try_start_0
    invoke-virtual {v1, p1, p2}, Ljava/io/RandomAccessFile;->setLength(J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 773
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V

    const/high16 p1, 0x10000

    .line 774
    new-array p1, p1, [B

    .line 775
    new-instance p2, Ljava/io/FileInputStream;

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    invoke-direct {p2, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 776
    :goto_1
    :try_start_1
    invoke-virtual {p2, p1}, Ljava/io/FileInputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_4

    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v2, p1, v0, v1}, Ljava/util/zip/CRC32;->update([BII)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 777
    :cond_4
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V

    .line 778
    new-instance p1, Ljava/io/FileOutputStream;

    iget-object p2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->part:Ljava/io/File;

    invoke-direct {p1, p2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    iput-object p1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->out:Ljava/io/FileOutputStream;

    return v3

    :catchall_0
    move-exception p1

    .line 775
    :try_start_2
    invoke-virtual {p2}, Ljava/io/FileInputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p1

    :catchall_2
    move-exception p1

    .line 771
    :try_start_3
    invoke-virtual {v1}, Ljava/io/RandomAccessFile;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    goto :goto_3

    :catchall_3
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw p1

    :cond_5
    :goto_4
    return v0

    :cond_6
    :goto_5
    return v3
.end method

.method sync()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 834
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->out:Ljava/io/FileOutputStream;

    if-eqz v0, :cond_0

    .line 835
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->flush()V

    .line 836
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->out:Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/FileDescriptor;->sync()V

    :cond_0
    return-void
.end method

.method write([BII)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    :cond_0
    :goto_0
    if-lez p3, :cond_3

    .line 818
    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->completeAtPos()V

    .line 819
    iget v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->files:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2

    .line 820
    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->ensureOpen()V

    int-to-long v0, p3

    .line 821
    iget v2, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    invoke-direct {p0, v2}, Lru/stalker/anomaly/GameDownload$FolderWriter;->end(I)J

    move-result-wide v2

    iget-wide v4, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->pos:J

    sub-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    long-to-int v0, v0

    .line 822
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->out:Ljava/io/FileOutputStream;

    if-eqz v1, :cond_1

    .line 823
    invoke-virtual {v1, p1, p2, v0}, Ljava/io/FileOutputStream;->write([BII)V

    .line 824
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->crc:Ljava/util/zip/CRC32;

    invoke-virtual {v1, p1, p2, v0}, Ljava/util/zip/CRC32;->update([BII)V

    .line 826
    :cond_1
    iget-wide v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->pos:J

    int-to-long v3, v0

    add-long/2addr v1, v3

    iput-wide v1, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->pos:J

    add-int/2addr p2, v0

    sub-int/2addr p3, v0

    .line 829
    iget v0, p0, Lru/stalker/anomaly/GameDownload$FolderWriter;->idx:I

    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->end(I)J

    move-result-wide v3

    cmp-long v0, v1, v3

    if-nez v0, :cond_0

    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->done()V

    goto :goto_0

    .line 819
    :cond_2
    new-instance p1, Ljava/io/IOException;

    const-string p2, "7z: \u0432 \u0431\u043b\u043e\u043a\u0435 \u0431\u043e\u043b\u044c\u0448\u0435 \u0434\u0430\u043d\u043d\u044b\u0445, \u0447\u0435\u043c \u0444\u0430\u0439\u043b\u043e\u0432"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3
    return-void
.end method
