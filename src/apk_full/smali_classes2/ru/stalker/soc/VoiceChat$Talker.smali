.class final Lru/stalker/soc/VoiceChat$Talker;
.super Ljava/lang/Object;
.source "VoiceChat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/VoiceChat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Talker"
.end annotation


# static fields
.field private static final CLICK:[S


# instance fields
.field private lastAt:J

.field private final track:Landroid/media/AudioTrack;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/16 v0, 0x190

    .line 365
    new-array v0, v0, [S

    sput-object v0, Lru/stalker/soc/VoiceChat$Talker;->CLICK:[S

    .line 367
    new-instance v0, Ljava/util/Random;

    const-wide/16 v1, 0x7

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    const/4 v1, 0x0

    .line 368
    :goto_0
    sget-object v2, Lru/stalker/soc/VoiceChat$Talker;->CLICK:[S

    array-length v3, v2

    if-ge v1, v3, :cond_0

    const/16 v3, 0x960

    invoke-virtual {v0, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v3

    add-int/lit16 v3, v3, -0x4b0

    int-to-float v3, v3

    int-to-float v4, v1

    array-length v5, v2

    int-to-float v5, v5

    div-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v5, v4

    mul-float/2addr v3, v5

    float-to-int v3, v3

    int-to-short v3, v3

    aput-short v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method constructor <init>()V
    .locals 1

    .line 334
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0xfa0

    .line 335
    invoke-static {v0}, Lru/stalker/soc/VoiceChat$Talker;->make(I)Landroid/media/AudioTrack;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/VoiceChat$Talker;->track:Landroid/media/AudioTrack;

    .line 336
    invoke-virtual {v0}, Landroid/media/AudioTrack;->play()V

    return-void
.end method

.method static click()V
    .locals 5

    .line 373
    :try_start_0
    sget-object v0, Lru/stalker/soc/VoiceChat$Talker;->CLICK:[S

    array-length v1, v0

    invoke-static {v1}, Lru/stalker/soc/VoiceChat$Talker;->make(I)Landroid/media/AudioTrack;

    move-result-object v1

    .line 374
    array-length v2, v0

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v3, v2}, Landroid/media/AudioTrack;->write([SII)I

    .line 375
    invoke-virtual {v1}, Landroid/media/AudioTrack;->play()V

    .line 376
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lru/stalker/cop/VoiceChat$Talker$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lru/stalker/cop/VoiceChat$Talker$$ExternalSyntheticLambda0;-><init>(Landroid/media/AudioTrack;)V

    const-wide/16 v3, 0x190

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method static make(I)Landroid/media/AudioTrack;
    .locals 7

    const/16 v0, 0x1f40

    const/4 v1, 0x4

    const/4 v2, 0x2

    .line 340
    invoke-static {v0, v1, v2}, Landroid/media/AudioTrack;->getMinBufferSize(III)I

    move-result v3

    .line 341
    new-instance v4, Landroid/media/AudioTrack$Builder;

    invoke-direct {v4}, Landroid/media/AudioTrack$Builder;-><init>()V

    new-instance v5, Landroid/media/AudioAttributes$Builder;

    invoke-direct {v5}, Landroid/media/AudioAttributes$Builder;-><init>()V

    const/16 v6, 0xe

    .line 342
    invoke-virtual {v5, v6}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v5

    const/4 v6, 0x1

    .line 343
    invoke-virtual {v5, v6}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;

    move-result-object v5

    invoke-virtual {v5}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;

    move-result-object v5

    .line 342
    invoke-virtual {v4, v5}, Landroid/media/AudioTrack$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioTrack$Builder;

    move-result-object v4

    new-instance v5, Landroid/media/AudioFormat$Builder;

    invoke-direct {v5}, Landroid/media/AudioFormat$Builder;-><init>()V

    .line 344
    invoke-virtual {v5, v0}, Landroid/media/AudioFormat$Builder;->setSampleRate(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/media/AudioFormat$Builder;->setChannelMask(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    .line 345
    invoke-virtual {v0, v2}, Landroid/media/AudioFormat$Builder;->setEncoding(I)Landroid/media/AudioFormat$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/media/AudioFormat$Builder;->build()Landroid/media/AudioFormat;

    move-result-object v0

    .line 344
    invoke-virtual {v4, v0}, Landroid/media/AudioTrack$Builder;->setAudioFormat(Landroid/media/AudioFormat;)Landroid/media/AudioTrack$Builder;

    move-result-object v0

    mul-int/2addr p0, v2

    .line 346
    invoke-static {v3, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/media/AudioTrack$Builder;->setBufferSizeInBytes(I)Landroid/media/AudioTrack$Builder;

    move-result-object p0

    .line 347
    invoke-virtual {p0, v6}, Landroid/media/AudioTrack$Builder;->setTransferMode(I)Landroid/media/AudioTrack$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/media/AudioTrack$Builder;->build()Landroid/media/AudioTrack;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method play([S)V
    .locals 7

    .line 351
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    .line 352
    iget-wide v2, p0, Lru/stalker/soc/VoiceChat$Talker;->lastAt:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x2bc

    cmp-long v2, v2, v4

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-lez v2, :cond_0

    iget-object v2, p0, Lru/stalker/soc/VoiceChat$Talker;->track:Landroid/media/AudioTrack;

    sget-object v5, Lru/stalker/soc/VoiceChat$Talker;->CLICK:[S

    array-length v6, v5

    invoke-virtual {v2, v5, v4, v6, v3}, Landroid/media/AudioTrack;->write([SIII)I

    .line 353
    :cond_0
    iput-wide v0, p0, Lru/stalker/soc/VoiceChat$Talker;->lastAt:J

    .line 354
    iget-object v0, p0, Lru/stalker/soc/VoiceChat$Talker;->track:Landroid/media/AudioTrack;

    array-length v1, p1

    invoke-virtual {v0, p1, v4, v1, v3}, Landroid/media/AudioTrack;->write([SIII)I

    return-void
.end method

.method release()V
    .locals 1

    .line 359
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/VoiceChat$Talker;->track:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 361
    :catch_0
    iget-object v0, p0, Lru/stalker/soc/VoiceChat$Talker;->track:Landroid/media/AudioTrack;

    invoke-virtual {v0}, Landroid/media/AudioTrack;->release()V

    return-void
.end method
