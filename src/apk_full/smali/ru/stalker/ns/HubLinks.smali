.class public final Lru/stalker/ns/HubLinks;
.super Ljava/lang/Object;
.source "HubLinks.java"


# static fields
.field public static final EXTRA_SHOW_UPDATE:Ljava/lang/String; = "show_update"

.field public static final GOOGLE_HIDDEN:I = 0x0

.field public static final GOOGLE_LINK:I = 0x1

.field public static final GOOGLE_LINKED:I = 0x3

.field public static final GOOGLE_RESTORE:I = 0x2


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static cancelUpdateNotice(Landroid/content/Context;)V
    .locals 0

    .line 45
    invoke-static {p0}, Lru/stalker/ns/UpdateChecker;->cancelNotification(Landroid/content/Context;)V

    return-void
.end method

.method public static channel(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 20
    const-string v0, "link.channel"

    const-string v1, "https://t.me/stalker_mobile_official"

    invoke-static {p0, v0, v1}, Lru/stalker/ns/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static checkUpdates(Landroid/content/Context;Ljava/lang/Runnable;)V
    .locals 1

    .line 41
    invoke-static {p0}, Lru/stalker/ns/UpdateChecker;->schedule(Landroid/content/Context;)V

    .line 42
    new-instance v0, Lru/stalker/ns/HubLinks$$ExternalSyntheticLambda2;

    invoke-direct {v0, p1}, Lru/stalker/ns/HubLinks$$ExternalSyntheticLambda2;-><init>(Ljava/lang/Runnable;)V

    invoke-static {p0, v0}, Lru/stalker/ns/UpdateChecker;->checkAsync(Landroid/content/Context;Lru/stalker/ns/UpdateChecker$Result;)V

    return-void
.end method

.method public static downloadUpdate(Landroid/content/Context;)Z
    .locals 1

    .line 52
    invoke-static {p0}, Lru/stalker/ns/UpdateChecker;->cached(Landroid/content/Context;)Lru/stalker/ns/UpdateChecker$Info;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 53
    invoke-static {p0, v0}, Lru/stalker/ns/UpdateChecker;->downloadApk(Landroid/content/Context;Lru/stalker/ns/UpdateChecker$Info;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public static downloadUrl(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 27
    const-string v0, "link.download"

    const-string v1, "https://stalker-mobile.ru/obnovlenie"

    invoke-static {p0, v0, v1}, Lru/stalker/ns/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static google(Landroid/content/Context;)[Ljava/lang/Object;
    .locals 5

    .line 104
    const-string v0, "email"

    .line 0
    const-string v1, "me?id="

    const/4 v2, 0x0

    .line 104
    :try_start_0
    invoke-static {p0}, Lru/stalker/ns/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/ns/SocialApi;->get(Ljava/lang/String;)Lru/stalker/ns/ShopApi$Reply;

    move-result-object p0

    .line 105
    iget v1, p0, Lru/stalker/ns/ShopApi$Reply;->code:I

    const/16 v3, 0x194

    const/4 v4, 0x0

    if-ne v1, v3, :cond_1

    iget-object p0, p0, Lru/stalker/ns/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "gon"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v4, 0x2

    :cond_0
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, v2}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 106
    :cond_1
    invoke-virtual {p0}, Lru/stalker/ns/ShopApi$Reply;->ok()Z

    move-result v1

    if-nez v1, :cond_2

    return-object v2

    .line 107
    :cond_2
    iget-object p0, p0, Lru/stalker/ns/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v1, "google"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    if-eqz p0, :cond_6

    .line 108
    const-string v1, "on"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_3

    goto :goto_2

    .line 109
    :cond_3
    const-string v1, "linked"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const/4 v1, 0x3

    goto :goto_0

    :cond_4
    const/4 v1, 0x1

    :goto_0
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5

    move-object p0, v2

    goto :goto_1

    :cond_5
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_1
    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    return-object p0

    .line 108
    :cond_6
    :goto_2
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    filled-new-array {p0, v2}, [Ljava/lang/Object;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    return-object v2
.end method

.method public static helpCalls(Landroid/content/Context;)Lorg/json/JSONArray;
    .locals 2

    const-string v0, "help?me="

    .line 121
    :try_start_0
    invoke-static {p0}, Lru/stalker/ns/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "&g=all"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/ns/SocialApi;->get(Ljava/lang/String;)Lru/stalker/ns/ShopApi$Reply;

    move-result-object p0

    if-eqz p0, :cond_0

    .line 122
    invoke-virtual {p0}, Lru/stalker/ns/ShopApi$Reply;->ok()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object p0, p0, Lru/stalker/ns/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "calls"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    .line 123
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    return-object p0

    .line 125
    :catch_0
    new-instance p0, Lorg/json/JSONArray;

    invoke-direct {p0}, Lorg/json/JSONArray;-><init>()V

    return-object p0
.end method

.method public static helpSkip(Landroid/content/Context;I)V
    .locals 2

    .line 132
    const-string p0, "help"

    :try_start_0
    const-string v0, "action"

    const-string v1, "skip"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v0, v1, p0, p1}, [Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/ns/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/ns/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/ns/ShopApi$Reply;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-void
.end method

.method public static installCrashHandler(Landroid/content/Context;)V
    .locals 3

    .line 62
    new-instance v0, Ljava/io/File;

    const-string v1, "files_ns"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object p0

    const-string v1, "launcher_crash.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 63
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object p0

    .line 64
    new-instance v1, Lru/stalker/ns/HubLinks$$ExternalSyntheticLambda1;

    invoke-direct {v1, v0, p0}, Lru/stalker/ns/HubLinks$$ExternalSyntheticLambda1;-><init>(Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method static synthetic lambda$checkUpdates$0(Ljava/lang/Runnable;Lru/stalker/ns/UpdateChecker$Info;)V
    .locals 0

    if-eqz p0, :cond_0

    .line 42
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    :cond_0
    return-void
.end method

.method static synthetic lambda$installCrashHandler$1(Ljava/io/File;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .locals 4

    const-string v0, "*** Java exception in thread \""

    .line 65
    :try_start_0
    new-instance v1, Ljava/io/PrintWriter;

    new-instance v2, Ljava/io/FileWriter;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V

    invoke-direct {v1, v2}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 66
    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Thread;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, "\" (\u043b\u0430\u0443\u043d\u0447\u0435\u0440) ***"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 67
    invoke-virtual {p3, v1}, Ljava/lang/Throwable;->printStackTrace(Ljava/io/PrintWriter;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 68
    :try_start_2
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 65
    :try_start_3
    invoke-virtual {v1}, Ljava/io/PrintWriter;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    :catchall_2
    :goto_1
    if-eqz p1, :cond_0

    .line 69
    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$sendCrash$2(Ljava/io/File;Landroid/content/Context;)V
    .locals 3

    const/high16 v0, 0x10000

    .line 79
    invoke-static {p0, v0}, Lru/stalker/ns/CrashReporter;->readLimited(Ljava/io/File;I)Ljava/lang/String;

    move-result-object v0

    .line 80
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    .line 81
    const-string p0, "launcher_ns"

    const/4 v1, 0x4

    invoke-virtual {p1, p0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    if-eqz v0, :cond_1

    .line 82
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-static {p0}, Lru/stalker/ns/CrashReporter;->allowed(Landroid/content/SharedPreferences;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 83
    :cond_0
    const-string v1, "crash"

    const/4 v2, 0x0

    invoke-static {p1, p0, v1, v2}, Lru/stalker/ns/CrashReporter;->base(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/io/File;)Lorg/json/JSONObject;

    move-result-object p0

    .line 85
    :try_start_0
    invoke-virtual {p0, v1, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 86
    const-string v0, "activity"

    const-string v1, "\u043b\u0430\u0443\u043d\u0447\u0435\u0440"

    invoke-virtual {p0, v0, v1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 88
    :catch_0
    invoke-static {p1, p0, v2}, Lru/stalker/ns/CrashReporter;->send(Landroid/content/Context;Lorg/json/JSONObject;Lru/stalker/ns/CrashReporter$Result;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public static refresh(Landroid/content/Context;)V
    .locals 1

    const/4 v0, 0x0

    .line 96
    invoke-static {p0, v0}, Lru/stalker/ns/RemoteConfig;->refreshAsync(Landroid/content/Context;Ljava/lang/Runnable;)V

    return-void
.end method

.method public static sendCrash(Landroid/content/Context;)V
    .locals 3

    .line 75
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 76
    new-instance v0, Ljava/io/File;

    const-string v1, "files_ns"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v1

    const-string v2, "launcher_crash.txt"

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 77
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-void

    .line 78
    :cond_0
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Lru/stalker/ns/HubLinks$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0, p0}, Lru/stalker/ns/HubLinks$$ExternalSyntheticLambda0;-><init>(Ljava/io/File;Landroid/content/Context;)V

    const-string p0, "launcher-crash"

    invoke-direct {v1, v2, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 89
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static site()Ljava/lang/String;
    .locals 1

    .line 22
    const-string v0, "https://stalker-mobile.ru"

    return-object v0
.end method

.method public static siteName()Ljava/lang/String;
    .locals 1

    .line 24
    const-string v0, "stalker-mobile.ru"

    return-object v0
.end method

.method public static update(Landroid/content/Context;)[Ljava/lang/String;
    .locals 3

    .line 34
    invoke-static {p0}, Lru/stalker/ns/UpdateChecker;->cached(Landroid/content/Context;)Lru/stalker/ns/UpdateChecker$Info;

    move-result-object v0

    .line 35
    invoke-static {p0, v0}, Lru/stalker/ns/UpdateChecker;->isNewer(Landroid/content/Context;Lru/stalker/ns/UpdateChecker$Info;)Z

    move-result v1

    if-nez v1, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 36
    :cond_0
    iget-object v1, v0, Lru/stalker/ns/UpdateChecker$Info;->version:Ljava/lang/String;

    iget-object v2, v0, Lru/stalker/ns/UpdateChecker$Info;->changelog:Ljava/lang/String;

    if-nez v2, :cond_1

    const-string v2, ""

    goto :goto_0

    :cond_1
    iget-object v2, v0, Lru/stalker/ns/UpdateChecker$Info;->changelog:Ljava/lang/String;

    :goto_0
    invoke-virtual {v0}, Lru/stalker/ns/UpdateChecker$Info;->downloadUrl()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0}, Lru/stalker/ns/UpdateChecker;->installedVersion(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, v2, v0, p0}, [Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static vk(Landroid/content/Context;)Ljava/lang/String;
    .locals 2

    .line 18
    const-string v0, "link.vk"

    const-string v1, "https://vk.ru/club242532755"

    invoke-static {p0, v0, v1}, Lru/stalker/ns/RemoteConfig;->text(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
