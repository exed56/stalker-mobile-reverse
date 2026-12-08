.class final Lru/stalker/soc/Haptics;
.super Ljava/lang/Object;
.source "Haptics.java"


# static fields
.field static final BLAST:I = 0x5

.field static final GEIGER:I = 0x6

.field static final HIT:I = 0x4

.field static final MEDAL:I = 0x8

.field static final PISTOL:I = 0x0

.field static final PSI:I = 0x7

.field static final RIFLE:I = 0x1

.field static final SHOTGUN:I = 0x2

.field static final SNIPER:I = 0x3


# instance fields
.field private final amp:Z

.field private final vib:Landroid/os/Vibrator;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 20
    const-string v0, "vibrator"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Vibrator;

    iput-object p1, p0, Lru/stalker/soc/Haptics;->vib:Landroid/os/Vibrator;

    if-eqz p1, :cond_0

    .line 21
    invoke-virtual {p1}, Landroid/os/Vibrator;->hasAmplitudeControl()Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput-boolean p1, p0, Lru/stalker/soc/Haptics;->amp:Z

    return-void
.end method

.method private wave([J[I)V
    .locals 2

    .line 52
    :try_start_0
    iget-boolean v0, p0, Lru/stalker/soc/Haptics;->amp:Z

    const/4 v1, -0x1

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/Haptics;->vib:Landroid/os/Vibrator;

    invoke-static {p1, p2, v1}, Landroid/os/VibrationEffect;->createWaveform([J[II)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V

    return-void

    .line 53
    :cond_0
    iget-object p2, p0, Lru/stalker/soc/Haptics;->vib:Landroid/os/Vibrator;

    invoke-static {p1, v1}, Landroid/os/VibrationEffect;->createWaveform([JI)Landroid/os/VibrationEffect;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/os/Vibrator;->vibrate(Landroid/os/VibrationEffect;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method


# virtual methods
.method available()Z
    .locals 1

    .line 24
    iget-object v0, p0, Lru/stalker/soc/Haptics;->vib:Landroid/os/Vibrator;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/Vibrator;->hasVibrator()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method event(I)V
    .locals 2

    and-int/lit16 v0, p1, 0xff

    shr-int/lit8 p1, p1, 0x8

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr p1, v1

    .line 28
    invoke-virtual {p0, v0, p1}, Lru/stalker/soc/Haptics;->play(IF)V

    return-void
.end method

.method play(IF)V
    .locals 12

    .line 32
    invoke-virtual {p0}, Lru/stalker/soc/Haptics;->available()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/high16 v0, 0x3f800000    # 1.0f

    .line 33
    invoke-static {v0, p2}, Ljava/lang/Math;->min(FF)F

    move-result p2

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    const/4 v0, 0x1

    const/16 v1, 0xff

    const/4 v2, 0x4

    const/4 v3, 0x6

    const/4 v4, 0x2

    const-wide/16 v5, 0x0

    const/4 v7, 0x0

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_0

    .line 44
    :pswitch_0
    new-array p1, v3, [J

    fill-array-data p1, :array_0

    new-array p2, v3, [I

    fill-array-data p2, :array_1

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/Haptics;->wave([J[I)V

    return-void

    .line 43
    :pswitch_1
    new-array p1, v3, [J

    fill-array-data p1, :array_2

    new-array p2, v3, [I

    fill-array-data p2, :array_3

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/Haptics;->wave([J[I)V

    return-void

    .line 42
    :pswitch_2
    new-array p1, v4, [J

    fill-array-data p1, :array_4

    const/high16 v0, 0x43020000    # 130.0f

    mul-float/2addr p2, v0

    const/high16 v0, 0x428c0000    # 70.0f

    add-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    filled-new-array {v7, p2}, [I

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/Haptics;->wave([J[I)V

    return-void

    :pswitch_3
    const/high16 p1, 0x42a00000    # 80.0f

    mul-float/2addr p1, p2

    const/high16 v1, 0x42200000    # 40.0f

    add-float/2addr p1, v1

    .line 40
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long v8, p1

    const/high16 p1, 0x42b40000    # 90.0f

    mul-float/2addr p1, p2

    const/high16 v1, 0x41f00000    # 30.0f

    add-float/2addr p1, v1

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long v10, p1

    new-array p1, v2, [J

    aput-wide v5, p1, v7

    aput-wide v8, p1, v0

    const-wide/16 v0, 0x1e

    aput-wide v0, p1, v4

    const/4 v0, 0x3

    aput-wide v10, p1, v0

    const/high16 v0, 0x43070000    # 135.0f

    mul-float/2addr v0, p2

    const/high16 v1, 0x42f00000    # 120.0f

    add-float/2addr v0, v1

    .line 41
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr p2, v1

    const/high16 v1, 0x42700000    # 60.0f

    add-float/2addr p2, v1

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    filled-new-array {v7, v0, v7, p2}, [I

    move-result-object p2

    .line 40
    invoke-direct {p0, p1, p2}, Lru/stalker/soc/Haptics;->wave([J[I)V

    return-void

    :pswitch_4
    const/high16 p1, 0x425c0000    # 55.0f

    mul-float/2addr p1, p2

    const/high16 v1, 0x41c80000    # 25.0f

    add-float/2addr p1, v1

    .line 39
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long v1, p1

    new-array p1, v4, [J

    aput-wide v5, p1, v7

    aput-wide v1, p1, v0

    const/high16 v0, 0x43110000    # 145.0f

    mul-float/2addr p2, v0

    const/high16 v0, 0x42dc0000    # 110.0f

    add-float/2addr p2, v0

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    filled-new-array {v7, p2}, [I

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/Haptics;->wave([J[I)V

    return-void

    .line 38
    :pswitch_5
    new-array p1, v2, [J

    fill-array-data p1, :array_5

    const/16 p2, 0x6e

    filled-new-array {v7, v1, v7, p2}, [I

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/Haptics;->wave([J[I)V

    return-void

    .line 37
    :pswitch_6
    new-array p1, v2, [J

    fill-array-data p1, :array_6

    const/16 p2, 0xbe

    filled-new-array {v7, v1, v7, p2}, [I

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/Haptics;->wave([J[I)V

    return-void

    .line 36
    :pswitch_7
    new-array p1, v4, [J

    fill-array-data p1, :array_7

    const/16 p2, 0x8c

    filled-new-array {v7, p2}, [I

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/Haptics;->wave([J[I)V

    return-void

    .line 35
    :pswitch_8
    new-array p1, v4, [J

    fill-array-data p1, :array_8

    const/16 p2, 0xaa

    filled-new-array {v7, p2}, [I

    move-result-object p2

    invoke-direct {p0, p1, p2}, Lru/stalker/soc/Haptics;->wave([J[I)V

    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch

    :array_0
    .array-data 8
        0x0
        0x23
        0x37
        0x23
        0x37
        0x6e
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x78
        0x0
        0xaa
        0x0
        0xff
    .end array-data

    :array_2
    .array-data 8
        0x0
        0x5a
        0x6e
        0x50
        0x82
        0x46
    .end array-data

    :array_3
    .array-data 4
        0x0
        0xd2
        0x0
        0x96
        0x0
        0x5a
    .end array-data

    :array_4
    .array-data 8
        0x0
        0x6
    .end array-data

    :array_5
    .array-data 8
        0x0
        0x1c
        0x12
        0x22
    .end array-data

    :array_6
    .array-data 8
        0x0
        0xc
        0xa
        0x2a
    .end array-data

    :array_7
    .array-data 8
        0x0
        0xc
    .end array-data

    :array_8
    .array-data 8
        0x0
        0x10
    .end array-data
.end method
