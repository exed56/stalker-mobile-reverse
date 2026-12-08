.class Lru/stalker/anomaly/DownloadService$4;
.super Ljava/lang/Object;
.source "DownloadService.java"

# interfaces
.implements Lru/stalker/anomaly/GameDownload$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/DownloadService;->startModWorker(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/DownloadService;

.field final synthetic val$last:[J


# direct methods
.method constructor <init>(Lru/stalker/anomaly/DownloadService;[J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 202
    iput-object p1, p0, Lru/stalker/anomaly/DownloadService$4;->this$0:Lru/stalker/anomaly/DownloadService;

    iput-object p2, p0, Lru/stalker/anomaly/DownloadService$4;->val$last:[J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgress(Ljava/lang/String;JJ)V
    .locals 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p2

    .line 205
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 206
    iget-object v6, v0, Lru/stalker/anomaly/DownloadService$4;->val$last:[J

    const/4 v7, 0x0

    aget-wide v8, v6, v7

    sub-long v8, v4, v8

    const-wide/16 v10, 0x3e8

    cmp-long v8, v8, v10

    if-ltz v8, :cond_1

    const/4 v8, 0x1

    .line 207
    aget-wide v12, v6, v8

    sub-long v12, v2, v12

    .line 208
    sget-object v6, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const-wide/16 v14, 0x0

    cmp-long v9, v12, v14

    if-ltz v9, :cond_0

    iget-object v9, v0, Lru/stalker/anomaly/DownloadService$4;->val$last:[J

    aget-wide v16, v9, v8

    cmp-long v14, v16, v14

    if-lez v14, :cond_0

    mul-long/2addr v12, v10

    aget-wide v10, v9, v7

    sub-long v9, v4, v10

    div-long/2addr v12, v9

    goto :goto_0

    :cond_0
    sget-object v9, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-wide v12, v9, Lru/stalker/anomaly/DownloadService$State;->speed:J

    :goto_0
    iput-wide v12, v6, Lru/stalker/anomaly/DownloadService$State;->speed:J

    .line 209
    iget-object v6, v0, Lru/stalker/anomaly/DownloadService$4;->val$last:[J

    aput-wide v4, v6, v7

    .line 210
    aput-wide v2, v6, v8

    .line 212
    :cond_1
    sget-object v4, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-object v1, v4, Lru/stalker/anomaly/DownloadService$State;->file:Ljava/lang/String;

    .line 213
    sget-object v4, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-wide v2, v4, Lru/stalker/anomaly/DownloadService$State;->done:J

    .line 214
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    move-wide/from16 v3, p4

    iput-wide v3, v2, Lru/stalker/anomaly/DownloadService$State;->total:J

    .line 215
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v2, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 1

    .line 203
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-object p1, v0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    return-void
.end method
