.class final Lru/stalker/cop/VoiceChat;
.super Ljava/lang/Object;
.source "VoiceChat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/VoiceChat$Talker;,
        Lru/stalker/cop/VoiceChat$Adpcm;
    }
.end annotation


# static fields
.field static final FRAME:I = 0x140

.field static final PORT:I = 0x1554

.field static final RATE:I = 0x1f40

.field private static final REQ_MIC:I = 0x1c85

.field private static volatile cur:Lru/stalker/cop/VoiceChat;

.field static volatile overlay:Landroid/view/View;

.field static volatile pressed:Z

.field static volatile talking:Ljava/lang/String;

.field static volatile talkingAt:J


# instance fields
.field private final dm:Z

.field private final host:Ljava/lang/String;

.field private final key:Ljava/lang/String;

.field private mic:Ljava/lang/Thread;

.field private final mpDir:Ljava/io/File;

.field private final names:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final nick:Ljava/lang/String;

.field private volatile out:Ljava/io/OutputStream;

.field private final room:Ljava/lang/String;

.field private volatile sock:Ljava/net/Socket;

.field private volatile stop:Z

.field private final talkers:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lru/stalker/cop/VoiceChat$Talker;",
            ">;"
        }
    .end annotation
.end field

.field private volatile team:I


# direct methods
.method public static synthetic $r8$lambda$Q61YLsr5gn6Jv3wEETrhjuEXlG0(Lru/stalker/cop/VoiceChat;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/VoiceChat;->run()V

    return-void
.end method

.method public static synthetic $r8$lambda$UliSRDl3XoiRmYnZg26wt--l4sU(Lru/stalker/cop/VoiceChat;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/VoiceChat;->micLoop()V

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Z)V
    .locals 1

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 56
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/VoiceChat;->names:Ljava/util/Map;

    .line 57
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    .line 61
    iput-object p1, p0, Lru/stalker/cop/VoiceChat;->host:Ljava/lang/String;

    .line 62
    iput-object p2, p0, Lru/stalker/cop/VoiceChat;->room:Ljava/lang/String;

    .line 63
    iput-object p3, p0, Lru/stalker/cop/VoiceChat;->key:Ljava/lang/String;

    if-nez p4, :cond_0

    .line 64
    const-string p4, ""

    :cond_0
    iput-object p4, p0, Lru/stalker/cop/VoiceChat;->nick:Ljava/lang/String;

    .line 65
    iput-object p5, p0, Lru/stalker/cop/VoiceChat;->mpDir:Ljava/io/File;

    .line 66
    iput-boolean p6, p0, Lru/stalker/cop/VoiceChat;->dm:Z

    if-eqz p6, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    const/16 p1, 0xff

    .line 67
    :goto_0
    iput p1, p0, Lru/stalker/cop/VoiceChat;->team:I

    return-void
.end method

.method private micLoop()V
    .locals 12

    const/16 v0, 0x10

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/16 v3, 0x1f40

    .line 283
    :try_start_0
    invoke-static {v3, v0, v1}, Landroid/media/AudioRecord;->getMinBufferSize(III)I

    move-result v0

    .line 284
    new-instance v3, Landroid/media/AudioRecord;

    const/16 v1, 0xa00

    .line 285
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v8

    const/4 v4, 0x7

    const/16 v5, 0x1f40

    const/16 v6, 0x10

    const/4 v7, 0x2

    invoke-direct/range {v3 .. v8}, Landroid/media/AudioRecord;-><init>(IIIII)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 286
    :try_start_1
    invoke-virtual {v3}, Landroid/media/AudioRecord;->getState()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 287
    const-string v0, "\u0433\u043e\u043b\u043e\u0441: \u043c\u0438\u043a\u0440\u043e\u0444\u043e\u043d \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b\u0441\u044f"

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->note(Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_2
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 318
    :try_start_2
    invoke-virtual {v3}, Landroid/media/AudioRecord;->stop()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 320
    :catch_0
    invoke-virtual {v3}, Landroid/media/AudioRecord;->release()V

    .line 322
    sget-object v0, Lru/stalker/cop/VoiceChat;->overlay:Landroid/view/View;

    if-eqz v0, :cond_8

    .line 323
    :goto_0
    invoke-virtual {v0}, Landroid/view/View;->postInvalidate()V

    goto/16 :goto_6

    .line 290
    :cond_0
    :try_start_3
    invoke-virtual {v3}, Landroid/media/AudioRecord;->startRecording()V

    const/16 v0, 0x140

    .line 291
    new-array v2, v0, [S

    .line 292
    invoke-static {}, Lru/stalker/cop/VoiceChat$Talker;->click()V

    const-wide/16 v4, 0x0

    move-wide v6, v4

    .line 294
    :cond_1
    :goto_1
    iget-boolean v8, p0, Lru/stalker/cop/VoiceChat;->stop:Z

    if-nez v8, :cond_6

    const/4 v8, 0x0

    move v9, v8

    :goto_2
    if-ge v9, v0, :cond_3

    rsub-int v10, v9, 0x140

    .line 297
    invoke-virtual {v3, v2, v9, v10}, Landroid/media/AudioRecord;->read([SII)I

    move-result v10

    if-gtz v10, :cond_2

    goto :goto_3

    :cond_2
    add-int/2addr v9, v10

    goto :goto_2

    :cond_3
    :goto_3
    if-ge v9, v0, :cond_4

    goto :goto_4

    .line 302
    :cond_4
    invoke-static {v2}, Lru/stalker/cop/VoiceChat$Adpcm;->encode([S)[B

    move-result-object v9

    .line 303
    array-length v10, v9

    add-int/2addr v10, v1

    new-array v10, v10, [B

    .line 304
    aput-byte v1, v10, v8

    .line 305
    array-length v11, v9

    invoke-static {v9, v8, v10, v1, v11}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 306
    invoke-direct {p0, v10}, Lru/stalker/cop/VoiceChat;->send([B)V

    .line 308
    sget-boolean v8, Lru/stalker/cop/VoiceChat;->pressed:Z

    if-nez v8, :cond_1

    cmp-long v8, v6, v4

    if-nez v8, :cond_5

    .line 309
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v6

    goto :goto_1

    .line 310
    :cond_5
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    sub-long/2addr v8, v6

    const-wide/16 v10, 0x78

    cmp-long v8, v8, v10

    if-lez v8, :cond_1

    .line 318
    :cond_6
    :goto_4
    :try_start_4
    invoke-virtual {v3}, Landroid/media/AudioRecord;->stop()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_1

    .line 320
    :catch_1
    invoke-virtual {v3}, Landroid/media/AudioRecord;->release()V

    .line 322
    sget-object v0, Lru/stalker/cop/VoiceChat;->overlay:Landroid/view/View;

    if-eqz v0, :cond_8

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v2, v3

    goto :goto_7

    :catch_2
    move-exception v0

    move-object v2, v3

    goto :goto_5

    :catchall_1
    move-exception v0

    goto :goto_7

    :catch_3
    move-exception v0

    .line 314
    :goto_5
    :try_start_5
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0433\u043e\u043b\u043e\u0441: \u043c\u0438\u043a\u0440\u043e\u0444\u043e\u043d "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->note(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    if-eqz v2, :cond_7

    .line 318
    :try_start_6
    invoke-virtual {v2}, Landroid/media/AudioRecord;->stop()V
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_4

    .line 320
    :catch_4
    invoke-virtual {v2}, Landroid/media/AudioRecord;->release()V

    .line 322
    :cond_7
    sget-object v0, Lru/stalker/cop/VoiceChat;->overlay:Landroid/view/View;

    if-eqz v0, :cond_8

    goto/16 :goto_0

    :cond_8
    :goto_6
    return-void

    :goto_7
    if-eqz v2, :cond_9

    .line 318
    :try_start_7
    invoke-virtual {v2}, Landroid/media/AudioRecord;->stop()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_7} :catch_5

    .line 320
    :catch_5
    invoke-virtual {v2}, Landroid/media/AudioRecord;->release()V

    .line 322
    :cond_9
    sget-object v1, Lru/stalker/cop/VoiceChat;->overlay:Landroid/view/View;

    if-eqz v1, :cond_a

    .line 323
    invoke-virtual {v1}, Landroid/view/View;->postInvalidate()V

    .line 324
    :cond_a
    throw v0
.end method

.method private myTeam()I
    .locals 5

    const/16 v0, 0xff

    .line 219
    :try_start_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cop/VoiceChat;->mpDir:Ljava/io/File;

    const-string v3, "mp.json"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 220
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v2

    if-nez v2, :cond_0

    return v0

    .line 221
    :cond_0
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object v1

    invoke-static {v1}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object v1

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 222
    const-string v1, "dm"

    const-string v3, "m"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x0

    return v0

    .line 223
    :cond_1
    const-string v1, "p"

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v1

    .line 224
    const-string v3, "mi"

    const/4 v4, -0x1

    invoke-virtual {v2, v3, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;I)I

    move-result v2

    if-eqz v1, :cond_2

    if-ltz v2, :cond_2

    .line 225
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_2

    invoke-virtual {v1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    :goto_0
    if-nez v1, :cond_3

    return v0

    .line 226
    :cond_3
    const-string v2, "t"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    const/16 v2, 0xfe

    invoke-static {v2, v1}, Ljava/lang/Math;->min(II)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return v0
.end method

.method private onFrame([B)V
    .locals 6

    const/4 v0, 0x0

    .line 172
    aget-byte v0, p1, v0

    and-int/lit16 v0, v0, 0xff

    .line 173
    array-length v1, p1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_0

    goto/16 :goto_1

    :cond_0
    const/4 v1, 0x1

    .line 174
    aget-byte v3, p1, v1

    and-int/lit16 v3, v3, 0xff

    if-ne v0, v2, :cond_1

    .line 176
    iget-object v0, p0, Lru/stalker/cop/VoiceChat;->names:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v3, Ljava/lang/String;

    array-length v4, p1

    sub-int/2addr v4, v2

    sget-object v5, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p1, v2, v4, v5}, Ljava/lang/String;-><init>([BIILjava/nio/charset/Charset;)V

    invoke-interface {v0, v1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_1
    const/4 v4, 0x3

    if-ne v0, v4, :cond_3

    .line 178
    iget-object p1, p0, Lru/stalker/cop/VoiceChat;->names:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 179
    iget-object v4, p0, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    monitor-enter v4

    .line 180
    :try_start_0
    iget-object p1, p0, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/cop/VoiceChat$Talker;

    if-eqz p1, :cond_2

    .line 181
    invoke-virtual {p1}, Lru/stalker/cop/VoiceChat$Talker;->release()V

    .line 182
    :cond_2
    monitor-exit v4

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v4
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    :cond_3
    if-ne v0, v1, :cond_6

    .line 183
    array-length v0, p1

    const/4 v1, 0x5

    if-lt v0, v1, :cond_6

    .line 184
    array-length v0, p1

    sub-int/2addr v0, v2

    invoke-static {p1, v2, v0}, Lru/stalker/cop/VoiceChat$Adpcm;->decode([BII)[S

    move-result-object p1

    .line 186
    iget-object v0, p0, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    monitor-enter v0

    .line 187
    :try_start_1
    iget-object v1, p0, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/cop/VoiceChat$Talker;

    if-nez v1, :cond_4

    .line 188
    iget-object v1, p0, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-instance v4, Lru/stalker/cop/VoiceChat$Talker;

    invoke-direct {v4}, Lru/stalker/cop/VoiceChat$Talker;-><init>()V

    invoke-interface {v1, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object v1, v4

    .line 189
    :cond_4
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 190
    invoke-virtual {v1, p1}, Lru/stalker/cop/VoiceChat$Talker;->play([S)V

    .line 191
    iget-object p1, p0, Lru/stalker/cop/VoiceChat;->names:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    iget-object p1, p0, Lru/stalker/cop/VoiceChat;->names:Ljava/util/Map;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    goto :goto_0

    :cond_5
    const-string p1, "\u0441\u0442\u0430\u043b\u043a\u0435\u0440"

    :goto_0
    sput-object p1, Lru/stalker/cop/VoiceChat;->talking:Ljava/lang/String;

    .line 192
    sget-wide v0, Lru/stalker/cop/VoiceChat;->talkingAt:J

    .line 193
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    sput-wide v2, Lru/stalker/cop/VoiceChat;->talkingAt:J

    .line 194
    sget-object p1, Lru/stalker/cop/VoiceChat;->overlay:Landroid/view/View;

    if-eqz p1, :cond_6

    .line 195
    sget-wide v2, Lru/stalker/cop/VoiceChat;->talkingAt:J

    sub-long/2addr v2, v0

    const-wide/16 v0, 0x190

    cmp-long v0, v2, v0

    if-lez v0, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->postInvalidate()V

    return-void

    :catchall_1
    move-exception p1

    .line 189
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw p1

    :cond_6
    :goto_1
    return-void
.end method

.method static ptt(Landroid/content/Context;Z)V
    .locals 3

    .line 95
    sget-object v0, Lru/stalker/cop/VoiceChat;->cur:Lru/stalker/cop/VoiceChat;

    if-nez p1, :cond_0

    const/4 p0, 0x0

    .line 97
    sput-boolean p0, Lru/stalker/cop/VoiceChat;->pressed:Z

    return-void

    :cond_0
    if-nez v0, :cond_1

    goto :goto_0

    .line 101
    :cond_1
    const-string p1, "android.permission.RECORD_AUDIO"

    invoke-virtual {p0, p1}, Landroid/content/Context;->checkSelfPermission(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_3

    .line 102
    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_2

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object p1

    const/16 v1, 0x1c85

    invoke-virtual {v0, p1, v1}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    .line 103
    :cond_2
    const-string p1, "\u0420\u0430\u0437\u0440\u0435\u0448\u0438\u0442\u0435 \u043c\u0438\u043a\u0440\u043e\u0444\u043e\u043d \u2014 \u0438 \u0433\u043e\u043b\u043e\u0441\u043e\u0432\u043e\u0439 \u0447\u0430\u0442 \u0437\u0430\u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442"

    invoke-static {p0, p1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 106
    :cond_3
    sput-boolean v2, Lru/stalker/cop/VoiceChat;->pressed:Z

    .line 107
    invoke-direct {v0}, Lru/stalker/cop/VoiceChat;->startMic()V

    .line 108
    sget-object p0, Lru/stalker/cop/VoiceChat;->overlay:Landroid/view/View;

    if-eqz p0, :cond_4

    .line 109
    invoke-virtual {p0}, Landroid/view/View;->postInvalidate()V

    :cond_4
    :goto_0
    return-void
.end method

.method private static readFully(Ljava/io/InputStream;[BIZ)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    :cond_0
    :goto_0
    if-ge v1, p2, :cond_2

    sub-int v2, p2, v1

    .line 255
    :try_start_0
    invoke-virtual {p0, p1, v1, v2}, Ljava/io/InputStream;->read([BII)I

    move-result v2
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    if-ltz v2, :cond_1

    add-int/2addr v1, v2

    goto :goto_0

    .line 260
    :cond_1
    new-instance p0, Ljava/io/EOFException;

    invoke-direct {p0}, Ljava/io/EOFException;-><init>()V

    throw p0

    :catch_0
    if-eqz p3, :cond_0

    if-nez v1, :cond_0

    return v0

    :cond_2
    const/4 p0, 0x1

    return p0
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 233
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 234
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3a98

    add-long/2addr v1, v3

    .line 235
    :catch_0
    :cond_0
    :goto_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    cmp-long v3, v3, v1

    const/4 v4, 0x0

    if-gez v3, :cond_3

    .line 238
    :try_start_0
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v3
    :try_end_0
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_0

    if-gez v3, :cond_1

    return-object v4

    :cond_1
    const/16 v4, 0xa

    if-ne v3, v4, :cond_2

    .line 243
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 244
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const/16 v5, 0x40

    if-ge v4, v5, :cond_0

    int-to-char v3, v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    return-object v4
.end method

.method private run()V
    .locals 20

    move-object/from16 v1, p0

    const-wide/16 v2, 0x0

    move-wide v4, v2

    .line 116
    :cond_0
    :goto_0
    iget-boolean v0, v1, Lru/stalker/cop/VoiceChat;->stop:Z

    if-nez v0, :cond_10

    const/4 v8, 0x0

    .line 117
    :try_start_0
    new-instance v9, Ljava/net/Socket;

    invoke-direct {v9}, Ljava/net/Socket;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_8

    .line 118
    :try_start_1
    iput-object v9, v1, Lru/stalker/cop/VoiceChat;->sock:Ljava/net/Socket;

    const/4 v0, 0x1

    .line 119
    invoke-virtual {v9, v0}, Ljava/net/Socket;->setTcpNoDelay(Z)V

    .line 120
    new-instance v10, Ljava/net/InetSocketAddress;

    iget-object v11, v1, Lru/stalker/cop/VoiceChat;->host:Ljava/lang/String;

    const/16 v12, 0x1554

    invoke-direct {v10, v11, v12}, Ljava/net/InetSocketAddress;-><init>(Ljava/lang/String;I)V

    const/16 v11, 0x1f40

    invoke-virtual {v9, v10, v11}, Ljava/net/Socket;->connect(Ljava/net/SocketAddress;I)V

    const/16 v10, 0x3e8

    .line 121
    invoke-virtual {v9, v10}, Ljava/net/Socket;->setSoTimeout(I)V

    .line 122
    iget-object v10, v1, Lru/stalker/cop/VoiceChat;->nick:Ljava/lang/String;

    sget-object v11, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v10, v11}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v10

    const/16 v11, 0xb

    invoke-static {v10, v11}, Landroid/util/Base64;->encodeToString([BI)Ljava/lang/String;

    move-result-object v10

    .line 124
    invoke-virtual {v9}, Ljava/net/Socket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v11

    .line 125
    iget-object v12, v1, Lru/stalker/cop/VoiceChat;->room:Ljava/lang/String;

    iget-object v13, v1, Lru/stalker/cop/VoiceChat;->key:Ljava/lang/String;

    iget v14, v1, Lru/stalker/cop/VoiceChat;->team:I

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v15
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_6

    if-eqz v15, :cond_1

    :try_start_2
    const-string v10, "-"
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    move-wide v11, v2

    const-wide/16 v16, 0xbb8

    goto/16 :goto_a

    :cond_1
    :goto_1
    :try_start_3
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    const-wide/16 v16, 0xbb8

    :try_start_4
    const-string v6, "VOICE "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "\n"

    invoke-virtual {v15, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    sget-object v7, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v6, v7}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v6

    invoke-virtual {v11, v6}, Ljava/io/OutputStream;->write([B)V

    .line 126
    invoke-virtual {v11}, Ljava/io/OutputStream;->flush()V

    .line 127
    invoke-virtual {v9}, Ljava/net/Socket;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    .line 128
    invoke-static {v6}, Lru/stalker/cop/VoiceChat;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_a

    .line 129
    const-string v10, "OK"

    invoke-virtual {v7, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_2

    goto/16 :goto_6

    .line 134
    :cond_2
    iput-object v11, v1, Lru/stalker/cop/VoiceChat;->out:Ljava/io/OutputStream;

    const/4 v10, 0x2

    .line 135
    invoke-virtual {v7, v10}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "\u0433\u043e\u043b\u043e\u0441: \u043d\u0430 \u0441\u0432\u044f\u0437\u0438, \u043c\u0435\u0441\u0442\u043e "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lru/stalker/cop/GameActivity;->note(Ljava/lang/String;)V

    .line 136
    new-array v7, v10, [B

    .line 137
    :goto_2
    iget-boolean v11, v1, Lru/stalker/cop/VoiceChat;->stop:Z

    if-nez v11, :cond_8

    .line 138
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v11
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_5

    sub-long v13, v11, v2

    const-wide/16 v18, 0x2710

    cmp-long v13, v13, v18

    const/4 v14, 0x0

    if-lez v13, :cond_3

    .line 141
    :try_start_5
    new-array v2, v14, [B

    invoke-direct {v1, v2}, Lru/stalker/cop/VoiceChat;->send([B)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    move-wide v2, v11

    goto :goto_3

    :catchall_1
    move-exception v0

    goto/16 :goto_a

    .line 143
    :cond_3
    :goto_3
    :try_start_6
    iget-boolean v13, v1, Lru/stalker/cop/VoiceChat;->dm:Z
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_5

    if-nez v13, :cond_5

    sub-long v18, v11, v4

    cmp-long v13, v18, v16

    if-lez v13, :cond_5

    .line 145
    :try_start_7
    invoke-direct {v1}, Lru/stalker/cop/VoiceChat;->myTeam()I

    move-result v4

    .line 146
    iget v5, v1, Lru/stalker/cop/VoiceChat;->team:I

    if-eq v4, v5, :cond_4

    .line 147
    iput v4, v1, Lru/stalker/cop/VoiceChat;->team:I

    int-to-byte v4, v4

    .line 148
    new-array v5, v10, [B

    const/4 v13, 0x4

    aput-byte v13, v5, v14

    aput-byte v4, v5, v0

    invoke-direct {v1, v5}, Lru/stalker/cop/VoiceChat;->send([B)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    :cond_4
    move-wide v4, v11

    goto :goto_4

    :catchall_2
    move-exception v0

    move-wide v4, v11

    goto/16 :goto_9

    .line 151
    :cond_5
    :goto_4
    :try_start_8
    invoke-static {v6, v7, v10, v0}, Lru/stalker/cop/VoiceChat;->readFully(Ljava/io/InputStream;[BIZ)Z

    move-result v11

    if-nez v11, :cond_6

    goto :goto_2

    .line 152
    :cond_6
    aget-byte v11, v7, v14

    and-int/lit16 v11, v11, 0xff

    shl-int/lit8 v11, v11, 0x8

    aget-byte v12, v7, v0

    and-int/lit16 v12, v12, 0xff

    or-int/2addr v11, v12

    if-nez v11, :cond_7

    goto :goto_2

    .line 154
    :cond_7
    new-array v12, v11, [B

    .line 155
    invoke-static {v6, v12, v11, v14}, Lru/stalker/cop/VoiceChat;->readFully(Ljava/io/InputStream;[BIZ)Z

    .line 156
    invoke-direct {v1, v12}, Lru/stalker/cop/VoiceChat;->onFrame([B)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_2

    .line 158
    :cond_8
    :try_start_9
    invoke-virtual {v9}, Ljava/net/Socket;->close()V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_9} :catch_0
    .catchall {:try_start_9 .. :try_end_9} :catchall_8

    .line 161
    iput-object v8, v1, Lru/stalker/cop/VoiceChat;->out:Ljava/io/OutputStream;

    .line 162
    iget-object v6, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    monitor-enter v6

    .line 163
    :try_start_a
    iget-object v0, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_9

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/cop/VoiceChat$Talker;

    invoke-virtual {v7}, Lru/stalker/cop/VoiceChat$Talker;->release()V

    goto :goto_5

    .line 164
    :cond_9
    iget-object v0, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 165
    monitor-exit v6

    goto/16 :goto_e

    :catchall_3
    move-exception v0

    monitor-exit v6
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_3

    throw v0

    .line 130
    :cond_a
    :goto_6
    :try_start_b
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "\u0433\u043e\u043b\u043e\u0441: \u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->note(Ljava/lang/String;)V

    if-eqz v7, :cond_b

    .line 131
    const-string v0, "DENIED"

    invoke-virtual {v7, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-wide/16 v6, 0x7530

    goto :goto_7

    :cond_b
    const-wide/16 v6, 0x1388

    :goto_7
    invoke-static {v6, v7}, Lru/stalker/cop/VoiceChat;->sleep(J)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_5

    .line 158
    :try_start_c
    invoke-virtual {v9}, Ljava/net/Socket;->close()V
    :try_end_c
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_c} :catch_0
    .catchall {:try_start_c .. :try_end_c} :catchall_8

    .line 161
    iput-object v8, v1, Lru/stalker/cop/VoiceChat;->out:Ljava/io/OutputStream;

    .line 162
    iget-object v6, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    monitor-enter v6

    .line 163
    :try_start_d
    iget-object v0, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/cop/VoiceChat$Talker;

    invoke-virtual {v7}, Lru/stalker/cop/VoiceChat$Talker;->release()V

    goto :goto_8

    .line 164
    :cond_c
    iget-object v0, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 165
    monitor-exit v6

    goto/16 :goto_0

    :catchall_4
    move-exception v0

    monitor-exit v6
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_4

    throw v0

    :catch_0
    move-exception v0

    goto :goto_c

    :catchall_5
    move-exception v0

    goto :goto_9

    :catchall_6
    move-exception v0

    const-wide/16 v16, 0xbb8

    :goto_9
    move-wide v11, v2

    :goto_a
    move-object v2, v0

    .line 117
    :try_start_e
    invoke-virtual {v9}, Ljava/net/Socket;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    goto :goto_b

    :catchall_7
    move-exception v0

    :try_start_f
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_b
    throw v2
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_f} :catch_1
    .catchall {:try_start_f .. :try_end_f} :catchall_8

    :catch_1
    move-exception v0

    move-wide v2, v11

    goto :goto_c

    :catchall_8
    move-exception v0

    goto :goto_f

    :catch_2
    move-exception v0

    const-wide/16 v16, 0xbb8

    .line 159
    :goto_c
    :try_start_10
    iget-boolean v6, v1, Lru/stalker/cop/VoiceChat;->stop:Z

    if-nez v6, :cond_d

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0433\u043e\u043b\u043e\u0441: \u043e\u0431\u0440\u044b\u0432 "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->note(Ljava/lang/String;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_8

    .line 161
    :cond_d
    iput-object v8, v1, Lru/stalker/cop/VoiceChat;->out:Ljava/io/OutputStream;

    .line 162
    iget-object v6, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    monitor-enter v6

    .line 163
    :try_start_11
    iget-object v0, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/cop/VoiceChat$Talker;

    invoke-virtual {v7}, Lru/stalker/cop/VoiceChat$Talker;->release()V

    goto :goto_d

    .line 164
    :cond_e
    iget-object v0, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 165
    monitor-exit v6
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_9

    .line 167
    :goto_e
    iget-boolean v0, v1, Lru/stalker/cop/VoiceChat;->stop:Z

    if-nez v0, :cond_0

    invoke-static/range {v16 .. v17}, Lru/stalker/cop/VoiceChat;->sleep(J)V

    goto/16 :goto_0

    :catchall_9
    move-exception v0

    .line 165
    :try_start_12
    monitor-exit v6
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_9

    throw v0

    .line 161
    :goto_f
    iput-object v8, v1, Lru/stalker/cop/VoiceChat;->out:Ljava/io/OutputStream;

    .line 162
    iget-object v2, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    monitor-enter v2

    .line 163
    :try_start_13
    iget-object v3, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_10
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/cop/VoiceChat$Talker;

    invoke-virtual {v4}, Lru/stalker/cop/VoiceChat$Talker;->release()V

    goto :goto_10

    .line 164
    :cond_f
    iget-object v3, v1, Lru/stalker/cop/VoiceChat;->talkers:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->clear()V

    .line 165
    monitor-exit v2
    :try_end_13
    .catchall {:try_start_13 .. :try_end_13} :catchall_a

    .line 166
    throw v0

    :catchall_a
    move-exception v0

    .line 165
    :try_start_14
    monitor-exit v2
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_a

    throw v0

    :cond_10
    return-void
.end method

.method private declared-synchronized send([B)V
    .locals 6

    monitor-enter p0

    .line 200
    :try_start_0
    iget-object v0, p0, Lru/stalker/cop/VoiceChat;->out:Ljava/io/OutputStream;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v0, :cond_0

    .line 201
    monitor-exit p0

    return-void

    .line 203
    :cond_0
    :try_start_1
    array-length v1, p1

    const/4 v2, 0x2

    add-int/2addr v1, v2

    new-array v1, v1, [B

    .line 204
    array-length v3, p1

    shr-int/lit8 v3, v3, 0x8

    int-to-byte v3, v3

    const/4 v4, 0x0

    aput-byte v3, v1, v4

    .line 205
    array-length v3, p1

    int-to-byte v3, v3

    const/4 v5, 0x1

    aput-byte v3, v1, v5

    .line 206
    array-length v3, p1

    invoke-static {p1, v4, v1, v2, v3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 207
    invoke-virtual {v0, v1}, Ljava/io/OutputStream;->write([B)V

    .line 208
    invoke-virtual {v0}, Ljava/io/OutputStream;->flush()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 211
    :catch_0
    :try_start_2
    iget-object p1, p0, Lru/stalker/cop/VoiceChat;->sock:Ljava/net/Socket;

    if-eqz p1, :cond_1

    iget-object p1, p0, Lru/stalker/cop/VoiceChat;->sock:Ljava/net/Socket;

    invoke-virtual {p1}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 214
    :catch_1
    :cond_1
    :goto_0
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p1
.end method

.method private static sleep(J)V
    .locals 0

    .line 268
    :try_start_0
    invoke-static {p0, p1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static declared-synchronized start(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;)V
    .locals 9

    const-class v1, Lru/stalker/cop/VoiceChat;

    monitor-enter v1

    .line 72
    :try_start_0
    invoke-static {}, Lru/stalker/cop/VoiceChat;->stopAll()V

    if-eqz p0, :cond_3

    if-eqz p1, :cond_3

    if-nez p2, :cond_0

    goto :goto_1

    :cond_0
    const/16 v0, 0x3a

    .line 74
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    .line 75
    new-instance v2, Lru/stalker/cop/VoiceChat;

    const/4 v3, 0x0

    if-lez v0, :cond_1

    invoke-virtual {p0, v3, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    const/4 v0, 0x1

    if-eqz p5, :cond_2

    const-string v4, "dm:"

    invoke-virtual {p5, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p5

    if-eqz p5, :cond_2

    move v8, v0

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    goto :goto_0

    :cond_2
    move v8, v3

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object v3, p0

    :goto_0
    invoke-direct/range {v2 .. v8}, Lru/stalker/cop/VoiceChat;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/io/File;Z)V

    .line 76
    sput-object v2, Lru/stalker/cop/VoiceChat;->cur:Lru/stalker/cop/VoiceChat;

    .line 77
    new-instance p0, Ljava/lang/Thread;

    new-instance p1, Lru/stalker/cop/VoiceChat$$ExternalSyntheticLambda1;

    invoke-direct {p1, v2}, Lru/stalker/cop/VoiceChat$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/VoiceChat;)V

    const-string p2, "voice-net"

    invoke-direct {p0, p1, p2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p0, v0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 79
    invoke-virtual {p0}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 80
    monitor-exit v1

    return-void

    .line 73
    :cond_3
    :goto_1
    monitor-exit v1

    return-void

    :catchall_0
    move-exception v0

    move-object p0, v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private declared-synchronized startMic()V
    .locals 3

    monitor-enter p0

    .line 275
    :try_start_0
    iget-object v0, p0, Lru/stalker/cop/VoiceChat;->mic:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Thread;->isAlive()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v0, :cond_0

    monitor-exit p0

    return-void

    .line 276
    :cond_0
    :try_start_1
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/cop/VoiceChat$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lru/stalker/cop/VoiceChat$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/VoiceChat;)V

    const-string v2, "voice-mic"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lru/stalker/cop/VoiceChat;->mic:Ljava/lang/Thread;

    .line 277
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 278
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0
.end method

.method static declared-synchronized stopAll()V
    .locals 3

    const-class v0, Lru/stalker/cop/VoiceChat;

    monitor-enter v0

    .line 83
    :try_start_0
    sget-object v1, Lru/stalker/cop/VoiceChat;->cur:Lru/stalker/cop/VoiceChat;

    const/4 v2, 0x0

    .line 84
    sput-object v2, Lru/stalker/cop/VoiceChat;->cur:Lru/stalker/cop/VoiceChat;

    const/4 v2, 0x0

    .line 85
    sput-boolean v2, Lru/stalker/cop/VoiceChat;->pressed:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v1, :cond_0

    .line 86
    monitor-exit v0

    return-void

    :cond_0
    const/4 v2, 0x1

    .line 87
    :try_start_1
    iput-boolean v2, v1, Lru/stalker/cop/VoiceChat;->stop:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 89
    :try_start_2
    iget-object v2, v1, Lru/stalker/cop/VoiceChat;->sock:Ljava/net/Socket;

    if-eqz v2, :cond_1

    iget-object v1, v1, Lru/stalker/cop/VoiceChat;->sock:Ljava/net/Socket;

    invoke-virtual {v1}, Ljava/net/Socket;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 91
    :catch_0
    :cond_1
    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v1
.end method
