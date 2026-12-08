.class Lru/stalker/anomaly/GameDownload$3;
.super Ljava/lang/Object;
.source "GameDownload.java"

# interfaces
.implements Lru/stalker/anomaly/SevenZip$FolderSink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GameDownload;->unpackFolder(Lru/stalker/anomaly/GameDownload$Item;Lru/stalker/anomaly/SevenZip$Folder;Ljava/lang/String;JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/GameDownload;

.field final synthetic val$key:Ljava/lang/String;

.field final synthetic val$lastSnap:[J

.field final synthetic val$lastSnapAt:[J

.field final synthetic val$reached:[J

.field final synthetic val$snapSlot:[I

.field final synthetic val$w:Lru/stalker/anomaly/GameDownload$FolderWriter;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameDownload;Lru/stalker/anomaly/GameDownload$FolderWriter;[JLjava/lang/String;[J[J[I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 674
    iput-object p1, p0, Lru/stalker/anomaly/GameDownload$3;->this$0:Lru/stalker/anomaly/GameDownload;

    iput-object p2, p0, Lru/stalker/anomaly/GameDownload$3;->val$w:Lru/stalker/anomaly/GameDownload$FolderWriter;

    iput-object p3, p0, Lru/stalker/anomaly/GameDownload$3;->val$reached:[J

    iput-object p4, p0, Lru/stalker/anomaly/GameDownload$3;->val$key:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/anomaly/GameDownload$3;->val$lastSnap:[J

    iput-object p6, p0, Lru/stalker/anomaly/GameDownload$3;->val$lastSnapAt:[J

    iput-object p7, p0, Lru/stalker/anomaly/GameDownload$3;->val$snapSlot:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public boundary(JLru/stalker/anomaly/LzmaDecoder;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 688
    iget-wide v0, p3, Lru/stalker/anomaly/LzmaDecoder;->total:J

    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$3;->val$lastSnap:[J

    const/4 v3, 0x0

    aget-wide v4, v2, v3

    sub-long/2addr v0, v4

    const-wide/32 v4, 0x10000000

    cmp-long v2, v0, v4

    if-gez v2, :cond_1

    const-wide/32 v4, 0x1000000

    cmp-long v0, v0, v4

    if-ltz v0, :cond_0

    .line 690
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$3;->val$lastSnapAt:[J

    aget-wide v4, v2, v3

    sub-long/2addr v0, v4

    const-wide/32 v4, 0xea60

    cmp-long v0, v0, v4

    if-gez v0, :cond_1

    :cond_0
    return-void

    .line 691
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$3;->val$w:Lru/stalker/anomaly/GameDownload$FolderWriter;

    invoke-virtual {v0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->sync()V

    .line 692
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$3;->val$snapSlot:[I

    aget v0, v0, v3

    if-nez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    move v0, v3

    .line 693
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$3;->this$0:Lru/stalker/anomaly/GameDownload;

    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$3;->val$key:Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lru/stalker/anomaly/GameDownload;->-$$Nest$msnapshotFile(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;I)Ljava/io/File;

    move-result-object v1

    .line 694
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ".tmp"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 695
    new-instance v4, Ljava/io/DataOutputStream;

    new-instance v5, Ljava/io/BufferedOutputStream;

    new-instance v6, Ljava/io/FileOutputStream;

    invoke-direct {v6, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/high16 v7, 0x100000

    invoke-direct {v5, v6, v7}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;I)V

    invoke-direct {v4, v5}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 697
    :try_start_0
    invoke-virtual {p3, v4}, Lru/stalker/anomaly/LzmaDecoder;->save(Ljava/io/DataOutputStream;)V

    .line 698
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->flush()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 699
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V

    .line 700
    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 701
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$3;->val$lastSnap:[J

    iget-wide v4, p3, Lru/stalker/anomaly/LzmaDecoder;->total:J

    aput-wide v4, v1, v3

    .line 702
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$3;->val$lastSnapAt:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    aput-wide v4, v1, v3

    .line 703
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$3;->val$reached:[J

    iget-wide v4, p3, Lru/stalker/anomaly/LzmaDecoder;->total:J

    aput-wide v4, v1, v3

    .line 704
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$3;->this$0:Lru/stalker/anomaly/GameDownload;

    invoke-static {v1}, Lru/stalker/anomaly/GameDownload;->-$$Nest$fgetprefs(Lru/stalker/anomaly/GameDownload;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    iget-object v2, p0, Lru/stalker/anomaly/GameDownload$3;->val$key:Ljava/lang/String;

    iget-wide v4, p3, Lru/stalker/anomaly/LzmaDecoder;->total:J

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v6, "s:"

    invoke-direct {p3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 706
    iget-object p1, p0, Lru/stalker/anomaly/GameDownload$3;->this$0:Lru/stalker/anomaly/GameDownload;

    iget-object p2, p0, Lru/stalker/anomaly/GameDownload$3;->val$key:Ljava/lang/String;

    iget-object p3, p0, Lru/stalker/anomaly/GameDownload$3;->val$snapSlot:[I

    aget p3, p3, v3

    invoke-static {p1, p2, p3}, Lru/stalker/anomaly/GameDownload;->-$$Nest$msnapshotFile(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;I)Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->delete()Z

    .line 707
    iget-object p1, p0, Lru/stalker/anomaly/GameDownload$3;->val$snapSlot:[I

    aput v0, p1, v3

    return-void

    .line 700
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u043d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c \u043c\u0435\u0441\u0442\u043e \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0438"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 695
    :try_start_1
    invoke-virtual {v4}, Ljava/io/DataOutputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p2

    invoke-virtual {p1, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_1
    throw p1
.end method

.method public checkpoint(JJ)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 680
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$3;->val$reached:[J

    const/4 v1, 0x0

    aget-wide v2, v0, v1

    cmp-long v0, p3, v2

    if-gtz v0, :cond_0

    return-void

    .line 681
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$3;->val$w:Lru/stalker/anomaly/GameDownload$FolderWriter;

    invoke-virtual {v0}, Lru/stalker/anomaly/GameDownload$FolderWriter;->sync()V

    .line 682
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$3;->val$reached:[J

    aput-wide p3, v0, v1

    .line 683
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$3;->this$0:Lru/stalker/anomaly/GameDownload;

    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->-$$Nest$fgetprefs(Lru/stalker/anomaly/GameDownload;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$3;->val$key:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p3, p4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 684
    iget-object p1, p0, Lru/stalker/anomaly/GameDownload$3;->this$0:Lru/stalker/anomaly/GameDownload;

    iget-object p2, p0, Lru/stalker/anomaly/GameDownload$3;->val$key:Ljava/lang/String;

    invoke-static {p1, p2}, Lru/stalker/anomaly/GameDownload;->-$$Nest$mdeleteSnapshots(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;)V

    return-void
.end method

.method public data([BII)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 676
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$3;->val$w:Lru/stalker/anomaly/GameDownload$FolderWriter;

    invoke-virtual {v0, p1, p2, p3}, Lru/stalker/anomaly/GameDownload$FolderWriter;->write([BII)V

    return-void
.end method
