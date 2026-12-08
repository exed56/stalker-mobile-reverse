.class final Lru/stalker/anomaly/LiveTalkLines;
.super Ljava/lang/Object;
.source "LiveTalkLines.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static greet(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 24
    invoke-static {p0}, Lru/stalker/anomaly/LiveTalkLines;->of(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    return-object p0
.end method

.method private static of(Ljava/lang/String;)[Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 11
    const-string p0, ""

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "ghost"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x7

    goto :goto_0

    :sswitch_1
    const-string v0, "drunk"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_2
    const-string v0, "assault"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_3
    const-string v0, "trader"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_4
    const-string v0, "sniper"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_5
    const-string v0, "rookie"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_6
    const-string v0, "raider"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_7
    const-string v0, "hunter"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    .line 20
    const-string p0, "\u0411\u0443\u0434\u044c \u043e\u0441\u0442\u043e\u0440\u043e\u0436\u0435\u043d \u0443 \u043c\u043e\u0441\u0442\u0430 \u2014 \u0442\u0430\u043c \u0441\u043d\u043e\u0440\u043a\u0438 \u0448\u0430\u043b\u044f\u0442."

    const-string v0, "\u041f\u0440\u0438\u0441\u044f\u0434\u044c \u0443 \u043a\u043e\u0441\u0442\u0440\u0430, \u0435\u0441\u043b\u0438 \u043d\u0435 \u0441\u043f\u0435\u0448\u0438\u0448\u044c."

    const-string v1, "\u0423\u0434\u0430\u0447\u043d\u043e\u0439 \u043e\u0445\u043e\u0442\u044b, \u0441\u0442\u0430\u043b\u043a\u0435\u0440."

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 19
    :pswitch_0
    const-string p0, "\u0417\u043e\u043d\u0430 \u0441\u0430\u043c\u0430 \u0440\u0435\u0448\u0438\u0442, \u043a\u043e\u043c\u0443 \u0434\u043e\u0439\u0442\u0438, \u0430 \u043a\u043e\u043c\u0443 \u043e\u0441\u0442\u0430\u0442\u044c\u0441\u044f."

    const-string v0, "\u0422\u0438\u0448\u0435. \u0421\u043b\u044b\u0448\u0438\u0448\u044c? \u042d\u0442\u043e \u043d\u0435 \u0432\u0435\u0442\u0435\u0440."

    const-string v1, "\u0422\u044b \u043c\u0435\u043d\u044f \u043d\u0435 \u0432\u0438\u0434\u0435\u043b. \u0418 \u044f \u0442\u0435\u0431\u044f \u043d\u0435 \u0432\u0438\u0434\u0435\u043b."

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 18
    :pswitch_1
    const-string p0, "\u0417\u043d\u0430\u0435\u0448\u044c \u0430\u043d\u0435\u043a\u0434\u043e\u0442 \u043f\u0440\u043e \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u0451\u0440\u0430 \u0438 \u0434\u043e\u043b\u0433\u043e\u0432\u0446\u0430? \u041b\u0430\u0434\u043d\u043e, \u043f\u043e\u0442\u043e\u043c."

    const-string v0, "\u0420\u0430\u0434\u0438\u0430\u0446\u0438\u044e \u0432\u043e\u0434\u043a\u043e\u0439 \u2014 \u043f\u0435\u0440\u0432\u043e\u0435 \u0434\u0435\u043b\u043e. \u041f\u0440\u043e\u0432\u0435\u0440\u0435\u043d\u043e."

    const-string v1, "\u0411\u0443\u0434\u0435\u0448\u044c? \u041f\u043e\u0441\u043b\u0435\u0434\u043d\u044f\u044f \u0431\u0443\u0442\u044b\u043b\u043a\u0430 \u00ab\u041a\u0430\u0437\u0430\u043a\u043e\u0432\u00bb \u043d\u0430 \u0432\u0441\u044e \u043e\u043a\u0440\u0443\u0433\u0443."

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_2
    const-string p0, "\u041f\u043e\u0439\u0434\u0451\u0448\u044c \u0441\u043e \u043c\u043d\u043e\u0439 \u043d\u0430 \u0431\u0430\u0437\u0443 \u0431\u0430\u043d\u0434\u0438\u0442\u043e\u0432? \u0412\u0434\u0432\u043e\u0451\u043c \u0432\u0435\u0441\u0435\u043b\u0435\u0435."

    const-string v0, "\u042f \u043d\u0435 \u043f\u0440\u044f\u0447\u0443\u0441\u044c. \u041f\u0443\u0441\u0442\u044c \u043e\u043d\u0438 \u043e\u0442 \u043c\u0435\u043d\u044f \u043f\u0440\u044f\u0447\u0443\u0442\u0441\u044f."

    const-string v1, "\u0421\u0442\u0432\u043e\u043b \u0443 \u0442\u0435\u0431\u044f \u043d\u0438\u0447\u0435\u0433\u043e. \u0423 \u043c\u0435\u043d\u044f \u043b\u0443\u0447\u0448\u0435."

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 16
    :pswitch_3
    const-string p0, "\u0414\u0435\u043d\u044c\u0433\u0438 \u0432 \u0417\u043e\u043d\u0435 \u2014 \u043f\u044b\u043b\u044c, \u043d\u043e \u0431\u0435\u0437 \u043f\u044b\u043b\u0438 \u0438 \u043f\u0430\u0442\u0440\u043e\u043d\u043e\u0432 \u043d\u0435 \u043a\u0443\u043f\u0438\u0448\u044c."

    const-string v0, "\u0421\u043b\u044b\u0448\u0430\u043b, \u043d\u0430 \u0410\u0433\u0440\u043e\u043f\u0440\u043e\u043c\u0435 \u0432\u043e\u0435\u043d\u043d\u044b\u0435 \u0448\u0443\u0440\u0443\u044e\u0442. \u0426\u0435\u043d\u044b \u043d\u0430 \u043f\u0430\u0442\u0440\u043e\u043d\u044b \u043f\u043e\u0434\u0441\u043a\u043e\u0447\u0430\u0442."

    const-string v1, "\u0415\u0441\u0442\u044c \u0447\u0442\u043e \u043f\u0440\u043e\u0434\u0430\u0442\u044c? \u042f \u0447\u0435\u0441\u0442\u043d\u0443\u044e \u0446\u0435\u043d\u0443 \u0434\u0430\u043c. \u041d\u0443, \u043f\u043e\u0447\u0442\u0438 \u0447\u0435\u0441\u0442\u043d\u0443\u044e."

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 13
    :pswitch_4
    const-string p0, "\u041e\u0434\u0438\u043d \u0432\u044b\u0441\u0442\u0440\u0435\u043b \u2014 \u043e\u0434\u043d\u0430 \u043f\u0440\u043e\u0431\u043b\u0435\u043c\u0430 \u043c\u0435\u043d\u044c\u0448\u0435. \u0422\u0430\u043a \u0438 \u0436\u0438\u0432\u0443."

    const-string v0, "\u0412\u0435\u0442\u0435\u0440 \u0441 \u0441\u0435\u0432\u0435\u0440\u0430. \u0425\u043e\u0440\u043e\u0448\u0438\u0439 \u0434\u0435\u043d\u044c, \u0447\u0442\u043e\u0431\u044b \u043d\u0438\u043a\u0442\u043e \u043d\u0435 \u0443\u0437\u043d\u0430\u043b, \u0433\u0434\u0435 \u044f."

    const-string v1, "\u0413\u043e\u0432\u043e\u0440\u0438 \u0442\u0438\u0448\u0435. \u042f \u0442\u0435\u0431\u044f \u0435\u0449\u0451 \u043d\u0430 \u043f\u043e\u0434\u0445\u043e\u0434\u0435 \u0441\u0440\u0438\u0441\u043e\u0432\u0430\u043b."

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 12
    :pswitch_5
    const-string p0, "\u041d\u0435 \u0441\u0442\u0440\u0435\u043b\u044f\u0439, \u044f \u0441\u0432\u043e\u0439! \u041f\u0440\u043e\u0441\u0442\u043e \u0438\u0434\u0443 \u043a \u0411\u0430\u0440\u0443."

    const-string v0, "\u0413\u043e\u0432\u043e\u0440\u044f\u0442, \u0437\u0430 \u0421\u0432\u0430\u043b\u043a\u043e\u0439 \u0430\u043d\u043e\u043c\u0430\u043b\u0438\u0439 \u2014 \u043a\u0430\u043a \u0433\u0440\u044f\u0437\u0438. \u041f\u0440\u0430\u0432\u0434\u0430?"

    const-string v1, "\u0421\u043b\u044b\u0448\u044c, \u0430 \u0442\u044b \u0434\u0430\u0432\u043d\u043e \u0442\u0443\u0442? \u042f \u0432\u043e\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u0442\u0440\u0435\u0442\u044c\u044e \u043d\u0435\u0434\u0435\u043b\u044e \u2014 \u0443\u0436\u0435 \u0434\u0432\u0430\u0436\u0434\u044b \u0447\u0443\u0442\u044c \u043d\u0435 \u043f\u043e\u043c\u0435\u0440."

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 14
    :pswitch_6
    const-string p0, "\u0417\u043e\u043d\u0430 \u2014 \u043d\u0435 \u0431\u043e\u0433\u0430\u0434\u0435\u043b\u044c\u043d\u044f. \u041a\u0442\u043e \u043f\u0435\u0440\u0432\u044b\u0439 \u0432\u044b\u0441\u0442\u0440\u0435\u043b\u0438\u043b, \u0442\u043e\u0442 \u0438 \u043f\u0440\u0430\u0432."

    const-string v0, "\u0418\u0434\u0438 \u0441\u0432\u043e\u0435\u0439 \u0434\u043e\u0440\u043e\u0433\u043e\u0439, \u043f\u043e\u043a\u0430 \u044f \u0434\u043e\u0431\u0440\u044b\u0439."

    const-string v1, "\u0427\u0435\u0433\u043e \u0443\u0441\u0442\u0430\u0432\u0438\u043b\u0441\u044f? \u0420\u044e\u043a\u0437\u0430\u043a \u0443 \u0442\u0435\u0431\u044f \u0442\u044f\u0436\u0451\u043b\u044b\u0439, \u0441\u043c\u043e\u0442\u0440\u044e."

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 15
    :pswitch_7
    const-string p0, "\u042f \u0442\u0443\u0442 \u00ab\u041c\u0435\u0434\u0443\u0437\u0443\u00bb \u0432\u0438\u0434\u0435\u043b \u0443 \u0441\u0442\u0430\u0440\u043e\u0439 \u0444\u0435\u0440\u043c\u044b. \u0422\u043e\u043b\u044c\u043a\u043e \u0442\u0443\u0434\u0430 \u0431\u0435\u0437 \u0431\u043e\u043b\u0442\u043e\u0432 \u043d\u0435 \u0441\u0443\u0439\u0441\u044f."

    const-string v0, "\u0425\u0430\u0431\u0430\u0440 \u043b\u044e\u0431\u0438\u0442 \u0442\u0435\u0445, \u043a\u0442\u043e \u043f\u043e\u0434 \u043d\u043e\u0433\u0438 \u0441\u043c\u043e\u0442\u0440\u0438\u0442."

    const-string v1, "\u0427\u0443\u0435\u0448\u044c? \u0412\u044b\u0431\u0440\u043e\u0441 \u0441\u043a\u043e\u0440\u043e. \u0410\u0440\u0442\u0435\u0444\u0430\u043a\u0442\u044b \u043f\u043e\u0441\u043b\u0435 \u043d\u0435\u0433\u043e \u0441\u0430\u043c\u0438 \u0432 \u0440\u0443\u043a\u0438 \u0438\u0434\u0443\u0442."

    filled-new-array {v1, p0, v0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x47e38080 -> :sswitch_7
        -0x37ef6249 -> :sswitch_6
        -0x3727444b -> :sswitch_5
        -0x35832b11 -> :sswitch_4
        -0x3399c472 -> :sswitch_3
        -0x2a03d143 -> :sswitch_2
        0x5b6c5a4 -> :sswitch_1
        0x5dc6a8f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method static offline(Ljava/lang/String;I)Ljava/lang/String;
    .locals 1

    .line 30
    invoke-static {p0}, Lru/stalker/anomaly/LiveTalkLines;->of(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    add-int/lit8 p1, p1, 0x1

    .line 31
    array-length v0, p0

    rem-int/2addr p1, v0

    aget-object p0, p0, p1

    return-object p0
.end method

.method static options()[Ljava/lang/String;
    .locals 3

    .line 27
    const-string v0, "\u0427\u0442\u043e \u0441\u043b\u044b\u0448\u043d\u043e \u0432 \u0417\u043e\u043d\u0435?"

    const-string v1, "\u0420\u0430\u0441\u0441\u043a\u0430\u0436\u0438 \u043e \u0441\u0435\u0431\u0435"

    const-string v2, "\u041a\u0430\u043a \u0441\u0430\u043c, \u0441\u0442\u0430\u043b\u043a\u0435\u0440?"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
