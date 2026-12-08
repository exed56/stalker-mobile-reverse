.class public final Lru/stalker/anomaly/Channel;
.super Ljava/lang/Object;
.source "Channel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/Channel$Conn;
    }
.end annotation


# static fields
.field static final BASE:Ljava/lang/String; = "https://cdn.stalker-mobile.ru"

.field static final BLOCK_TEXT:Ljava/lang/String; = "\u0421\u0432\u044f\u0437\u044c \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u0438\u0434\u0451\u0442 \u0447\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441, \u0430 \u043c\u043e\u0434\u044b, \u0441\u0431\u043e\u0440\u043a\u0438 \u0438 \u0438\u0433\u0440\u044b \u0447\u0435\u0440\u0435\u0437 \u043d\u0435\u0433\u043e \u043d\u0435 \u043a\u0430\u0447\u0430\u044e\u0442\u0441\u044f \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0434\u0451\u0442 \u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e. \u0415\u0441\u043b\u0438 \u043e\u043d\u0430 \u043d\u0435 \u0438\u0434\u0451\u0442, \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u0421\u0432\u044f\u0437\u044c \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u2192 \u041d\u0430\u043f\u0440\u044f\u043c\u0443\u044e\u00bb \u043d\u0430 \u0433\u043b\u0430\u0432\u043d\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435."

.field static final BODY_MAX:I = 0x28000

.field static final INLINE_MAX:I = 0x3000

.field static final PART:I = 0x3000

.field static final PREF:Ljava/lang/String; = "sm_channel"

.field private static final RND:Ljava/security/SecureRandom;

.field static final SITE_HOST:Ljava/lang/String; = "stalker-mobile.ru"

.field private static volatile app:Landroid/content/Context;

.field private static volatile auto:Z

.field private static volatile autoChecked:Z

.field private static volatile noticeAt:J


# direct methods
.method public static synthetic $r8$lambda$D-oBpdfDTHvP2slvtkxP09hizao()V
    .locals 0

    invoke-static {}, Lru/stalker/anomaly/Channel;->autoProbe()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetRND()Ljava/security/SecureRandom;
    .locals 1

    sget-object v0, Lru/stalker/anomaly/Channel;->RND:Ljava/security/SecureRandom;

    return-object v0
.end method

.method static bridge synthetic -$$Nest$smb64([BII)Ljava/lang/String;
    .locals 0

    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/Channel;->b64([BII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smnotSent(Ljava/io/IOException;)Z
    .locals 0

    invoke-static {p0}, Lru/stalker/anomaly/Channel;->notSent(Ljava/io/IOException;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$smread(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/anomaly/Channel;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lru/stalker/anomaly/Channel;->RND:Ljava/security/SecureRandom;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static autoProbe()V
    .locals 4

    .line 65
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/Channel;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 66
    const-string v1, "sm_channel"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 67
    :cond_0
    invoke-static {}, Lru/stalker/anomaly/Channel;->direct()Z

    move-result v0

    if-eqz v0, :cond_1

    goto :goto_0

    .line 68
    :cond_1
    invoke-static {}, Lru/stalker/anomaly/Channel;->ping()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-ltz v0, :cond_2

    const/4 v0, 0x1

    sput-boolean v0, Lru/stalker/anomaly/Channel;->auto:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :cond_2
    :goto_0
    return-void
.end method

.method private static b64([BII)Ljava/lang/String;
    .locals 1

    const/16 v0, 0xb

    .line 178
    invoke-static {p0, p1, p2, v0}, Landroid/util/Base64;->encodeToString([BIII)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static direct()Z
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 76
    :try_start_0
    new-instance v2, Ljava/net/URL;

    const-string v3, "https://stalker-mobile.ru/api/version?g=soc"

    invoke-direct {v2, v3}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v2

    check-cast v2, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v1, 0x1770

    .line 77
    :try_start_1
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v1, 0x1f40

    .line 78
    invoke-virtual {v2, v1}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 79
    invoke-virtual {v2, v0}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 80
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/16 v3, 0x1f4

    if-ge v1, v3, :cond_0

    const/4 v0, 0x1

    :cond_0
    if-eqz v2, :cond_1

    .line 84
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_1
    return v0

    :catchall_0
    move-object v1, v2

    :catchall_1
    if-eqz v1, :cond_2

    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    return v0
.end method

.method private static downloadNotice()V
    .locals 7

    .line 138
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 139
    sget-object v2, Lru/stalker/anomaly/Channel;->app:Landroid/content/Context;

    if-eqz v2, :cond_1

    .line 140
    sget-wide v3, Lru/stalker/anomaly/Channel;->noticeAt:J

    sub-long v3, v0, v3

    const-wide/32 v5, 0x1d4c0

    cmp-long v3, v3, v5

    if-gez v3, :cond_0

    goto :goto_0

    .line 141
    :cond_0
    sput-wide v0, Lru/stalker/anomaly/Channel;->noticeAt:J

    .line 142
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Lru/stalker/anomaly/Channel$$ExternalSyntheticLambda0;

    invoke-direct {v1, v2}, Lru/stalker/anomaly/Channel$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1
    :goto_0
    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 3

    if-eqz p0, :cond_0

    .line 50
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    sput-object p0, Lru/stalker/anomaly/Channel;->app:Landroid/content/Context;

    .line 53
    :cond_0
    sget-object p0, Lru/stalker/anomaly/Channel;->app:Landroid/content/Context;

    if-eqz p0, :cond_1

    sget-boolean p0, Lru/stalker/anomaly/Channel;->autoChecked:Z

    if-nez p0, :cond_1

    const/4 p0, 0x1

    .line 54
    sput-boolean p0, Lru/stalker/anomaly/Channel;->autoChecked:Z

    .line 55
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/Channel$$ExternalSyntheticLambda1;

    invoke-direct {v1}, Lru/stalker/anomaly/Channel$$ExternalSyntheticLambda1;-><init>()V

    const-string v2, "sm-channel-probe"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 56
    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 57
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    return-void
.end method

.method static synthetic lambda$downloadNotice$0(Landroid/content/Context;)V
    .locals 2

    .line 143
    :try_start_0
    const-string v0, "\u0421\u0432\u044f\u0437\u044c \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u0438\u0434\u0451\u0442 \u0447\u0435\u0440\u0435\u0437 \u042f\u043d\u0434\u0435\u043a\u0441, \u0430 \u043c\u043e\u0434\u044b, \u0441\u0431\u043e\u0440\u043a\u0438 \u0438 \u0438\u0433\u0440\u044b \u0447\u0435\u0440\u0435\u0437 \u043d\u0435\u0433\u043e \u043d\u0435 \u043a\u0430\u0447\u0430\u044e\u0442\u0441\u044f \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0434\u0451\u0442 \u043d\u0430\u043f\u0440\u044f\u043c\u0443\u044e. \u0415\u0441\u043b\u0438 \u043e\u043d\u0430 \u043d\u0435 \u0438\u0434\u0451\u0442, \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u0421\u0432\u044f\u0437\u044c \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c \u2192 \u041d\u0430\u043f\u0440\u044f\u043c\u0443\u044e\u00bb \u043d\u0430 \u0433\u043b\u0430\u0432\u043d\u043e\u043c \u044d\u043a\u0440\u0430\u043d\u0435."

    const/4 v1, 0x1

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method

.method private static notSent(Ljava/io/IOException;)Z
    .locals 2

    .line 182
    instance-of v0, p0, Ljava/net/UnknownHostException;

    const/4 v1, 0x1

    if-nez v0, :cond_2

    instance-of v0, p0, Ljava/net/ConnectException;

    if-nez v0, :cond_2

    instance-of v0, p0, Ljava/net/NoRouteToHostException;

    if-nez v0, :cond_2

    instance-of v0, p0, Ljavax/net/ssl/SSLException;

    if-eqz v0, :cond_0

    goto :goto_0

    .line 184
    :cond_0
    instance-of v0, p0, Ljava/net/SocketTimeoutException;

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "connect"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1

    return v1

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_0
    return v1
.end method

.method public static on()Z
    .locals 3

    const/4 v0, 0x0

    .line 95
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/Channel;->prefs()Landroid/content/SharedPreferences;

    move-result-object v1

    .line 96
    sget-boolean v2, Lru/stalker/anomaly/Channel;->auto:Z

    if-nez v2, :cond_1

    if-eqz v1, :cond_0

    const-string v2, "sm_channel"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    return v0

    :cond_1
    :goto_0
    const/4 v0, 0x1

    :catchall_0
    return v0
.end method

.method static open(Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 120
    new-instance v0, Ljava/net/URL;

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Lru/stalker/anomaly/Channel;->open(Ljava/net/URL;)Ljava/net/HttpURLConnection;

    move-result-object p0

    return-object p0
.end method

.method static open(Ljava/net/URL;)Ljava/net/HttpURLConnection;
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 124
    invoke-static {}, Lru/stalker/anomaly/Channel;->on()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 125
    invoke-static {p0}, Lru/stalker/anomaly/Channel;->routable(Ljava/net/URL;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lru/stalker/anomaly/Channel$Conn;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/Channel$Conn;-><init>(Ljava/net/URL;)V

    return-object v0

    .line 126
    :cond_0
    invoke-static {p0}, Lru/stalker/anomaly/Channel;->ours(Ljava/net/URL;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lru/stalker/anomaly/Channel;->downloadNotice()V

    .line 128
    :cond_1
    invoke-virtual {p0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljava/net/HttpURLConnection;

    return-object p0
.end method

.method private static ours(Ljava/net/URL;)Z
    .locals 1

    .line 132
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 133
    :goto_0
    const-string v0, "stalker-mobile.ru"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, ".stalker-mobile.ru"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1

    goto :goto_1

    :cond_1
    const/4 p0, 0x0

    return p0

    :cond_2
    :goto_1
    const/4 p0, 0x1

    return p0
.end method

.method public static ping()J
    .locals 8

    .line 149
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    const-wide/16 v2, -0x1

    const/4 v4, 0x0

    .line 152
    :try_start_0
    new-instance v5, Ljava/net/URL;

    const-string v6, "https://cdn.stalker-mobile.ru/__sm/ping"

    invoke-direct {v5, v6}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v5

    check-cast v5, Ljava/net/HttpURLConnection;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    const/16 v4, 0x1f40

    .line 153
    :try_start_1
    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const/16 v4, 0x2710

    .line 154
    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    const/4 v4, 0x0

    .line 155
    invoke-virtual {v5, v4}, Ljava/net/HttpURLConnection;->setUseCaches(Z)V

    .line 156
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v6, 0x190

    if-lt v4, v6, :cond_0

    .line 157
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getErrorStream()Ljava/io/InputStream;

    move-result-object v6

    goto :goto_0

    :cond_0
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v6

    :goto_0
    invoke-static {v6}, Lru/stalker/anomaly/Channel;->read(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v6

    const/16 v7, 0xc8

    if-ne v4, v7, :cond_1

    .line 158
    const-string v4, "\"channel\""

    invoke-virtual {v6, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v6

    sub-long/2addr v6, v0

    const-wide/32 v0, 0xf4240

    div-long v2, v6, v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_1
    if-eqz v5, :cond_2

    .line 162
    invoke-virtual {v5}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    return-wide v2

    :catchall_0
    move-object v4, v5

    :catchall_1
    if-eqz v4, :cond_3

    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_3
    return-wide v2
.end method

.method private static prefs()Landroid/content/SharedPreferences;
    .locals 3

    .line 89
    sget-object v0, Lru/stalker/anomaly/Channel;->app:Landroid/content/Context;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 90
    :cond_0
    const-string v1, "launcher"

    const/4 v2, 0x4

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static read(Ljava/io/InputStream;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    if-nez p0, :cond_0

    .line 167
    const-string p0, ""

    return-object p0

    .line 169
    :cond_0
    :try_start_0
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x1000

    .line 170
    new-array v1, v1, [B

    .line 172
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_1

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 173
    :cond_1
    const-string v1, "UTF-8"

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz p0, :cond_2

    .line 174
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    :cond_2
    return-object v0

    :catchall_0
    move-exception v0

    if-eqz p0, :cond_3

    .line 168
    :try_start_1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_1

    :catchall_1
    move-exception p0

    invoke-virtual {v0, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_1
    throw v0
.end method

.method static routable(Ljava/net/URL;)Z
    .locals 4

    const/4 v0, 0x0

    if-eqz p0, :cond_8

    .line 110
    const-string v1, "https"

    invoke-virtual {p0}, Ljava/net/URL;->getProtocol()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_3

    .line 111
    :cond_0
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_1

    move-object v1, v2

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Ljava/net/URL;->getHost()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 112
    :goto_0
    const-string v3, "stalker-mobile.ru"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2

    const-string v3, "www.stalker-mobile.ru"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v0

    .line 113
    :cond_2
    invoke-virtual {p0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v2

    .line 114
    :goto_1
    const-string p0, "/api/"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    const/4 v1, 0x1

    if-eqz p0, :cond_5

    const-string p0, "/api/upload"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "/api/admin"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    const-string p0, "/api/auth"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_4

    return v1

    :cond_4
    return v0

    .line 115
    :cond_5
    const-string p0, "/files/update/[A-Za-z0-9_.-]+\\.json"

    invoke-virtual {v2, p0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result p0

    if-nez p0, :cond_7

    const-string p0, "/files/mods/manifest.json"

    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_6

    goto :goto_2

    :cond_6
    return v0

    :cond_7
    :goto_2
    return v1

    :cond_8
    :goto_3
    return v0
.end method

.method public static set(Z)V
    .locals 2

    .line 103
    invoke-static {}, Lru/stalker/anomaly/Channel;->prefs()Landroid/content/SharedPreferences;

    move-result-object v0

    if-nez p0, :cond_0

    const/4 v1, 0x0

    .line 104
    sput-boolean v1, Lru/stalker/anomaly/Channel;->auto:Z

    :cond_0
    if-eqz v0, :cond_1

    .line 105
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "sm_channel"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_1
    return-void
.end method
