.class final Lru/stalker/anomaly/GoogleAuth;
.super Ljava/lang/Object;
.source "GoogleAuth.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/GoogleAuth$Done;,
        Lru/stalker/anomaly/GoogleAuth$Picker;
    }
.end annotation


# static fields
.field private static final P:Ljava/lang/String; = "com.google.android.libraries.identity.googleid."

.field private static final TYPE:Ljava/lang/String; = "com.google.android.libraries.identity.googleid.TYPE_GOOGLE_ID_TOKEN_CREDENTIAL"

.field private static final UI:Landroid/os/Handler;

.field static final WEB_CLIENT_ID:Ljava/lang/String; = "7492181655-r5s8cm0sem800vlq5u3e25id2r0qrlj5.apps.googleusercontent.com"

.field private static volatile accountsOk:Z

.field private static volatile waiting:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$smaccounts(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lru/stalker/anomaly/GoogleAuth;->accounts(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smaddAccount(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;Z)V
    .locals 0

    invoke-static {p0, p1, p2, p3, p4}, Lru/stalker/anomaly/GoogleAuth;->addAccount(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;Z)V

    return-void
.end method

.method static bridge synthetic -$$Nest$sminApp(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZZ)V
    .locals 0

    invoke-static/range {p0 .. p5}, Lru/stalker/anomaly/GoogleAuth;->inApp(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZZ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$smsendToken(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 0

    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/GoogleAuth;->sendToken(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 2

    .line 35
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lru/stalker/anomaly/GoogleAuth;->UI:Landroid/os/Handler;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static accountToken(Landroid/app/Activity;Landroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;Z)V
    .locals 9

    .line 168
    invoke-static {p0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object v0

    .line 170
    :try_start_0
    const-string v8, "audience:server:client_id:7492181655-r5s8cm0sem800vlq5u3e25id2r0qrlj5.apps.googleusercontent.com"

    new-instance v5, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object v2, p0

    move-object v7, p1

    move-object v3, p2

    move-object v4, p3

    move-object v1, p4

    move-object v6, v0

    move-object v0, v5

    move v5, p5

    :try_start_1
    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLandroid/accounts/AccountManager;Landroid/accounts/Account;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object v5, v0

    move-object p2, v1

    move-object p0, v3

    move-object p1, v4

    move-object v0, v6

    move-object v1, v7

    :try_start_2
    sget-object v6, Lru/stalker/anomaly/GoogleAuth;->UI:Landroid/os/Handler;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    const/4 v3, 0x0

    move-object v4, v2

    move-object v2, v8

    :try_start_3
    invoke-virtual/range {v0 .. v6}, Landroid/accounts/AccountManager;->getAuthToken(Landroid/accounts/Account;Ljava/lang/String;Landroid/os/Bundle;Landroid/app/Activity;Landroid/accounts/AccountManagerCallback;Landroid/os/Handler;)Landroid/accounts/AccountManagerFuture;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catch_0
    move-object v2, v4

    goto :goto_0

    :catch_1
    move-object p2, v1

    move-object p0, v3

    move-object p1, v4

    goto :goto_0

    :catch_2
    move-object v2, p0

    move-object p0, p2

    move-object p1, p3

    move-object p2, p4

    .line 191
    :catch_3
    :goto_0
    invoke-static {v2, p0, p1, p2}, Lru/stalker/anomaly/GoogleAuth;->tab(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void
.end method

.method private static accounts(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 8

    .line 149
    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 151
    :cond_0
    sget-boolean v0, Lru/stalker/anomaly/GoogleAuth;->accountsOk:Z

    if-nez v0, :cond_1

    invoke-static {p0, p1, p2, p3}, Lru/stalker/anomaly/GoogleAuth;->tab(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void

    .line 154
    :cond_1
    :try_start_0
    const-string v0, "com.google"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v7}, Landroid/accounts/AccountManager;->newChooseAccountIntent(Landroid/accounts/Account;Ljava/util/List;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 159
    new-instance v1, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;

    invoke-direct {v1, p3, p0, p1, p2}, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v0, v1}, Lru/stalker/anomaly/GoogleAuth$Picker;->start(Landroid/app/Activity;Landroid/content/Intent;Lru/stalker/anomaly/GoogleAuth$Picker$Result;)V

    return-void

    .line 156
    :catchall_0
    invoke-static {p0, p1, p2, p3}, Lru/stalker/anomaly/GoogleAuth;->tab(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void

    .line 149
    :cond_2
    :goto_0
    const-string p0, "cancel"

    const/4 p1, 0x0

    invoke-interface {p3, p0, p1, p1, p1}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static addAccount(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;Z)V
    .locals 8

    .line 131
    :try_start_0
    invoke-static {p0}, Landroid/accounts/AccountManager;->get(Landroid/content/Context;)Landroid/accounts/AccountManager;

    move-result-object v0

    const-string v1, "com.google"

    new-instance v2, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda2;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    move-object v3, p0

    move-object v4, p1

    move-object v5, p2

    move-object v6, p3

    move v7, p4

    :try_start_1
    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-object p0, v4

    move-object p1, v5

    move-object p2, v6

    :try_start_2
    sget-object v7, Lru/stalker/anomaly/GoogleAuth;->UI:Landroid/os/Handler;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_3

    move-object v6, v2

    const/4 v2, 0x0

    move-object v5, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    :try_start_3
    invoke-virtual/range {v0 .. v7}, Landroid/accounts/AccountManager;->addAccount(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Landroid/os/Bundle;Landroid/app/Activity;Landroid/accounts/AccountManagerCallback;Landroid/os/Handler;)Landroid/accounts/AccountManagerFuture;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    return-void

    :catch_0
    move-object v3, v5

    goto :goto_0

    :catch_1
    move-object p0, v4

    move-object p1, v5

    move-object p2, v6

    goto :goto_0

    :catch_2
    move-object v3, p0

    move-object p0, p1

    move-object p1, p2

    move-object p2, p3

    .line 138
    :catch_3
    :goto_0
    invoke-static {v3, p0, p1, p2}, Lru/stalker/anomaly/GoogleAuth;->accounts(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void
.end method

.method private static credentialReply(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZZ)Landroid/os/OutcomeReceiver;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/app/Activity;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/GoogleAuth$Done;",
            "ZZ)",
            "Landroid/os/OutcomeReceiver<",
            "Landroid/credentials/GetCredentialResponse;",
            "Landroid/credentials/GetCredentialException;",
            ">;"
        }
    .end annotation

    .line 107
    new-instance v0, Lru/stalker/anomaly/GoogleAuth$1;

    move-object v4, p0

    move-object v2, p1

    move-object v5, p2

    move-object v1, p3

    move v3, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/GoogleAuth$1;-><init>(Lru/stalker/anomaly/GoogleAuth$Done;Ljava/lang/String;ZLandroid/app/Activity;Ljava/lang/String;Z)V

    return-object v0
.end method

.method private static finish(Lorg/json/JSONObject;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 5

    .line 311
    const-string v0, "status"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 312
    const-string v1, "email"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    move-object v1, v3

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 313
    :goto_0
    const-string v2, "profile"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_1

    move-object p0, v3

    goto :goto_1

    :cond_1
    invoke-virtual {p0, v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 314
    :goto_1
    const-string v2, "expired"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string p0, "error"

    const-string v0, "\u0412\u0440\u0435\u043c\u044f \u0432\u0445\u043e\u0434\u0430 \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b \u0432\u044b\u0448\u043b\u043e \u2014 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-interface {p1, p0, v3, v3, v0}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 315
    :cond_2
    invoke-interface {p1, v0, v1, p0, v3}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private static inApp(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZZ)V
    .locals 8

    .line 68
    const-string v0, "credential"

    .line 69
    invoke-virtual {p0, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/credentials/CredentialManager;

    if-nez v0, :cond_0

    .line 70
    invoke-static {p0, p1, p2, p3}, Lru/stalker/anomaly/GoogleAuth;->accounts(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void

    .line 71
    :cond_0
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    .line 72
    const-string v2, "7492181655-r5s8cm0sem800vlq5u3e25id2r0qrlj5.apps.googleusercontent.com"

    const/4 v3, 0x0

    if-nez p5, :cond_1

    .line 73
    const-string v4, "com.google.android.libraries.identity.googleid.siwg.BUNDLE_KEY_SERVER_CLIENT_ID"

    invoke-virtual {v1, v4, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 74
    const-string v4, "com.google.android.libraries.identity.googleid.siwg.BUNDLE_KEY_NONCE"

    invoke-virtual {v1, v4, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 75
    const-string v4, "com.google.android.libraries.identity.googleid.siwg.BUNDLE_KEY_HOSTED_DOMAIN_FILTER"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    const-string v4, "com.google.android.libraries.identity.googleid.siwg.BUNDLE_KEY_AUTO_SELECT_ENABLED"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    :cond_1
    if-eqz p5, :cond_2

    .line 79
    const-string v4, "TYPE_GOOGLE_ID_TOKEN_CREDENTIAL"

    goto :goto_0

    :cond_2
    const-string v4, "TYPE_GOOGLE_ID_TOKEN_SIWG_CREDENTIAL"

    :goto_0
    const-string v5, "com.google.android.libraries.identity.googleid."

    invoke-virtual {v5, v4}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "com.google.android.libraries.identity.googleid.BUNDLE_KEY_GOOGLE_ID_TOKEN_SUBTYPE"

    invoke-virtual {v1, v5, v4}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 80
    const-string v4, "com.google.android.libraries.identity.googleid.BUNDLE_KEY_SERVER_CLIENT_ID"

    invoke-virtual {v1, v4, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    const-string v2, "com.google.android.libraries.identity.googleid.BUNDLE_KEY_NONCE"

    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    const-string v2, "com.google.android.libraries.identity.googleid.BUNDLE_KEY_FILTER_BY_AUTHORIZED_ACCOUNTS"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 83
    const-string v2, "com.google.android.libraries.identity.googleid.BUNDLE_KEY_REQUEST_VERIFIED_PHONE_NUMBER"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 84
    const-string v2, "com.google.android.libraries.identity.googleid.BUNDLE_KEY_AUTO_SELECT_ENABLED"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 85
    const-string v2, "androidx.credentials.BUNDLE_KEY_IS_AUTO_SELECT_ALLOWED"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 88
    :try_start_0
    new-instance v2, Landroid/credentials/CredentialOption$Builder;

    const-string v3, "com.google.android.libraries.identity.googleid.TYPE_GOOGLE_ID_TOKEN_CREDENTIAL"

    invoke-direct {v2, v3, v1, v1}, Landroid/credentials/CredentialOption$Builder;-><init>(Ljava/lang/String;Landroid/os/Bundle;Landroid/os/Bundle;)V

    const/4 v1, 0x1

    .line 89
    invoke-virtual {v2, v1}, Landroid/credentials/CredentialOption$Builder;->setIsSystemProviderRequired(Z)Landroid/credentials/CredentialOption$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/credentials/CredentialOption$Builder;->build()Landroid/credentials/CredentialOption;

    move-result-object v1

    .line 90
    new-instance v2, Landroid/credentials/GetCredentialRequest$Builder;

    new-instance v3, Landroid/os/Bundle;

    invoke-direct {v3}, Landroid/os/Bundle;-><init>()V

    invoke-direct {v2, v3}, Landroid/credentials/GetCredentialRequest$Builder;-><init>(Landroid/os/Bundle;)V

    invoke-virtual {v2, v1}, Landroid/credentials/GetCredentialRequest$Builder;->addCredentialOption(Landroid/credentials/CredentialOption;)Landroid/credentials/GetCredentialRequest$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/credentials/GetCredentialRequest$Builder;->build()Landroid/credentials/GetCredentialRequest;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_4

    move-object v5, p3

    .line 96
    :try_start_1
    new-instance p3, Landroid/os/CancellationSignal;

    invoke-direct {p3}, Landroid/os/CancellationSignal;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_3

    move v6, p4

    :try_start_2
    invoke-virtual {p0}, Landroid/app/Activity;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object p4
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v7, p5

    :try_start_3
    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/GoogleAuth;->credentialReply(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZZ)Landroid/os/OutcomeReceiver;

    move-result-object p5
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    move-object p0, v0

    move-object p2, v1

    move-object p1, v2

    :try_start_4
    invoke-virtual/range {p0 .. p5}, Landroid/credentials/CredentialManager;->getCredential(Landroid/content/Context;Landroid/credentials/GetCredentialRequest;Landroid/os/CancellationSignal;Ljava/util/concurrent/Executor;Landroid/os/OutcomeReceiver;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    return-void

    :catchall_0
    move-exception v0

    move-object v2, p1

    goto :goto_2

    :catchall_1
    move-exception v0

    goto :goto_2

    :catchall_2
    move-exception v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    goto :goto_1

    :catchall_3
    move-exception v0

    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move v6, p4

    :goto_1
    move v7, p5

    :goto_2
    move-object p0, v0

    .line 98
    const-string p1, "StalkerGoogle"

    const-string p2, "\u0441\u0438\u0441\u0442\u0435\u043c\u043d\u043e\u0435 \u043e\u043a\u043d\u043e \u043d\u0435 \u043e\u0442\u043a\u0440\u044b\u043b\u043e\u0441\u044c"

    invoke-static {p1, p2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    if-eqz v7, :cond_3

    .line 99
    invoke-static {v2, v3, v4, v5}, Lru/stalker/anomaly/GoogleAuth;->accounts(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    goto :goto_3

    :cond_3
    const/4 v7, 0x1

    .line 100
    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/GoogleAuth;->inApp(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZZ)V

    :goto_3
    return-void

    :catchall_4
    move-object v2, p0

    move-object v3, p1

    move-object v4, p2

    move-object v5, p3

    .line 92
    invoke-static {v2, v3, v4, v5}, Lru/stalker/anomaly/GoogleAuth;->accounts(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void
.end method

.method private static issuedAgoSec(Ljava/lang/String;)J
    .locals 5

    .line 198
    :try_start_0
    const-string v0, "\\."

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 199
    new-instance v0, Lorg/json/JSONObject;

    new-instance v1, Ljava/lang/String;

    const/4 v2, 0x1

    aget-object p0, p0, v2

    const/16 v2, 0xb

    invoke-static {p0, v2}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v1, p0, v2}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v0, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 200
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    const-string p0, "iat"

    invoke-virtual {v0, p0}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    sub-long/2addr v1, v3

    return-wide v1

    :catch_0
    const-wide v0, 0x7fffffffffffffffL

    return-wide v0
.end method

.method static synthetic lambda$accountToken$4(Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLandroid/accounts/AccountManager;Landroid/accounts/Account;Landroid/accounts/AccountManagerFuture;)V
    .locals 8

    const/4 v1, 0x0

    .line 173
    :try_start_0
    invoke-interface {p7}, Landroid/accounts/AccountManagerFuture;->getResult()Ljava/lang/Object;

    move-result-object p7

    check-cast p7, Landroid/os/Bundle;

    if-nez p7, :cond_0

    goto :goto_0

    .line 174
    :cond_0
    const-string v0, "authtoken"

    invoke-virtual {p7, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p7
    :try_end_0
    .catch Landroid/accounts/OperationCanceledException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v1, p7

    goto :goto_0

    :catch_0
    move-exception v0

    move-object p7, v0

    .line 179
    const-string v0, "StalkerGoogle"

    const-string v2, "\u0442\u043e\u043a\u0435\u043d \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0430 \u043d\u0435 \u0432\u044b\u0434\u0430\u043d"

    invoke-static {v0, v2, p7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_0
    if-eqz v1, :cond_3

    .line 181
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p7

    if-eqz p7, :cond_1

    goto :goto_1

    :cond_1
    if-nez p4, :cond_2

    .line 183
    invoke-static {v1}, Lru/stalker/anomaly/GoogleAuth;->issuedAgoSec(Ljava/lang/String;)J

    move-result-wide v2

    const-wide/16 v4, 0x12c

    cmp-long p4, v2, v4

    if-lez p4, :cond_2

    .line 184
    iget-object p4, p6, Landroid/accounts/Account;->type:Ljava/lang/String;

    invoke-virtual {p5, p4, v1}, Landroid/accounts/AccountManager;->invalidateAuthToken(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x1

    move-object v6, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    move-object v3, p6

    .line 185
    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/GoogleAuth;->accountToken(Landroid/app/Activity;Landroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;Z)V

    return-void

    :cond_2
    move-object v6, p0

    move-object v4, p2

    .line 188
    invoke-static {v4, v1, v6}, Lru/stalker/anomaly/GoogleAuth;->sendToken(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void

    :cond_3
    :goto_1
    move-object v6, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    .line 181
    invoke-static {v2, v4, v5, v6}, Lru/stalker/anomaly/GoogleAuth;->tab(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void

    :catch_1
    move-object v6, p0

    .line 176
    const-string p0, "cancel"

    invoke-interface {v6, p0, v1, v1, v1}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$accounts$3(Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILandroid/content/Intent;)V
    .locals 8

    const/4 v0, 0x0

    if-nez p5, :cond_0

    move-object v1, v0

    goto :goto_0

    .line 160
    :cond_0
    const-string v1, "authAccount"

    invoke-virtual {p5, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_0
    const/4 v2, -0x1

    if-ne p4, v2, :cond_3

    if-nez v1, :cond_1

    goto :goto_1

    .line 162
    :cond_1
    const-string p4, "accountType"

    invoke-virtual {p5, p4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p4

    .line 163
    new-instance v3, Landroid/accounts/Account;

    if-nez p4, :cond_2

    const-string p4, "com.google"

    :cond_2
    invoke-direct {v3, v1, p4}, Landroid/accounts/Account;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v7, 0x0

    move-object v6, p0

    move-object v2, p1

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v2 .. v7}, Lru/stalker/anomaly/GoogleAuth;->accountToken(Landroid/app/Activity;Landroid/accounts/Account;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;Z)V

    return-void

    :cond_3
    :goto_1
    move-object v6, p0

    .line 161
    const-string p0, "cancel"

    invoke-interface {v6, p0, v0, v0, v0}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$addAccount$2(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZLandroid/accounts/AccountManagerFuture;)V
    .locals 6

    .line 133
    :try_start_0
    invoke-interface {p5}, Landroid/accounts/AccountManagerFuture;->getResult()Ljava/lang/Object;

    move-result-object p5
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz p5, :cond_0

    const/4 v4, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v5, p4

    .line 134
    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/GoogleAuth;->inApp(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZZ)V

    return-void

    :catch_0
    :cond_0
    move-object v3, p3

    .line 135
    const-string p0, "cancel"

    const/4 p1, 0x0

    invoke-interface {v3, p0, p1, p1, p1}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$poll$8(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 1

    .line 300
    sget-object v0, Lru/stalker/anomaly/GoogleAuth;->waiting:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Lru/stalker/anomaly/GoogleAuth;->waiting:Ljava/lang/String;

    invoke-static {p1, p2}, Lru/stalker/anomaly/GoogleAuth;->finish(Lorg/json/JSONObject;Lru/stalker/anomaly/GoogleAuth$Done;)V

    :cond_0
    return-void
.end method

.method static synthetic lambda$poll$9(Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 2

    .line 304
    sget-object v0, Lru/stalker/anomaly/GoogleAuth;->waiting:Ljava/lang/String;

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    return-void

    :cond_0
    const/4 p0, 0x0

    .line 305
    sput-object p0, Lru/stalker/anomaly/GoogleAuth;->waiting:Ljava/lang/String;

    .line 306
    const-string v0, "error"

    const-string v1, "\u0412\u0440\u0435\u043c\u044f \u0432\u0445\u043e\u0434\u0430 \u0447\u0435\u0440\u0435\u0437 \u0413\u0443\u0433\u043b \u0432\u044b\u0448\u043b\u043e \u2014 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0435\u0449\u0451 \u0440\u0430\u0437"

    invoke-interface {p1, v0, p0, p0, v1}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$sendToken$5(Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 3

    .line 257
    const-string v0, "error"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    const-string p0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-interface {p1, v0, v1, v1, p0}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 258
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, v1, v1, p0}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 259
    :cond_1
    iget-object p0, p0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    invoke-static {p0, p1}, Lru/stalker/anomaly/GoogleAuth;->finish(Lorg/json/JSONObject;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void
.end method

.method static synthetic lambda$sendToken$6(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 2

    .line 250
    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0}, Lorg/json/JSONObject;-><init>()V

    .line 251
    const-string v1, "t"

    invoke-virtual {v0, v1, p0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 252
    const-string p0, "idToken"

    invoke-virtual {v0, p0, p1}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 253
    const-string p0, "google/idtoken"

    invoke-static {p0, v0}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    .line 256
    :goto_0
    sget-object p1, Lru/stalker/anomaly/GoogleAuth;->UI:Landroid/os/Handler;

    new-instance v0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda7;

    invoke-direct {v0, p0, p2}, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda7;-><init>(Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/GoogleAuth$Done;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$start$0(Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;)V
    .locals 9

    .line 47
    const-string v0, "error"

    const/4 v1, 0x0

    if-nez p0, :cond_0

    const-string p0, "\u041d\u0435\u0442 \u0441\u0432\u044f\u0437\u0438 \u0441 \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u043c"

    invoke-interface {p1, v0, v1, v1, p0}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 48
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v2

    if-nez v2, :cond_1

    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->error(Lru/stalker/anomaly/ShopApi$Reply;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {p1, v0, v1, v1, p0}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 49
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "token"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v0, p0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v2, "url"

    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 50
    iget-object p0, p0, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    const-string v0, "acct"

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;Z)Z

    move-result p0

    sput-boolean p0, Lru/stalker/anomaly/GoogleAuth;->accountsOk:Z

    .line 51
    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result p0

    if-nez p0, :cond_4

    invoke-virtual {p2}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-eqz p0, :cond_2

    goto :goto_0

    .line 52
    :cond_2
    sget p0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x22

    if-lt p0, v0, :cond_3

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object v6, p1

    move-object v3, p2

    invoke-static/range {v3 .. v8}, Lru/stalker/anomaly/GoogleAuth;->inApp(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZZ)V

    return-void

    :cond_3
    move-object v6, p1

    move-object v3, p2

    .line 53
    invoke-static {v3, v4, v5, v6}, Lru/stalker/anomaly/GoogleAuth;->accounts(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void

    :cond_4
    :goto_0
    move-object v6, p1

    .line 51
    const-string p0, "cancel"

    invoke-interface {v6, p0, v1, v1, v1}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$start$1(Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;)V
    .locals 2

    .line 44
    :try_start_0
    const-string v0, "google/begin"

    const-string v1, "mode"

    filled-new-array {v1, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/anomaly/SocialApi;->body([Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p0

    invoke-static {v0, p0}, Lru/stalker/anomaly/SocialApi;->post(Ljava/lang/String;Lorg/json/JSONObject;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 p0, 0x0

    .line 46
    :goto_0
    sget-object v0, Lru/stalker/anomaly/GoogleAuth;->UI:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/ShopApi$Reply;Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method static synthetic lambda$tab$7(Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 0

    .line 279
    invoke-static {p0, p1}, Lru/stalker/anomaly/GoogleAuth;->poll(Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void
.end method

.method static message(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 320
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "taken"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_1
    const-string v0, "none"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_2
    const-string v0, "restored"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_3
    const-string v0, "linked"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_4
    const-string v0, "cancel"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    return-object p1

    .line 323
    :pswitch_0
    const-string p0, "\u042d\u0442\u043e\u0442 \u0430\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u0443\u0436\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043a \u0434\u0440\u0443\u0433\u043e\u043c\u0443 \u043f\u0440\u043e\u0444\u0438\u043b\u044e"

    return-object p0

    .line 324
    :pswitch_1
    const-string p0, "\u041a \u044d\u0442\u043e\u043c\u0443 \u0430\u043a\u043a\u0430\u0443\u043d\u0442\u0443 \u0413\u0443\u0433\u043b \u043d\u0435 \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u043d\u0438 \u043e\u0434\u0438\u043d \u043f\u0440\u043e\u0444\u0438\u043b\u044c"

    return-object p0

    .line 322
    :pswitch_2
    const-string p0, "\u041f\u0440\u043e\u0444\u0438\u043b\u044c \u0432\u043e\u0437\u0432\u0440\u0430\u0449\u0451\u043d"

    return-object p0

    .line 321
    :pswitch_3
    const-string p0, "\u0410\u043a\u043a\u0430\u0443\u043d\u0442 \u0413\u0443\u0433\u043b \u043f\u0440\u0438\u0432\u044f\u0437\u0430\u043d \u2014 \u043f\u0440\u043e\u0444\u0438\u043b\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0451\u043d"

    return-object p0

    :pswitch_4
    const/4 p0, 0x0

    return-object p0

    :sswitch_data_0
    .sparse-switch
        -0x5185d186 -> :sswitch_4
        -0x41b959e7 -> :sswitch_3
        -0x1410806a -> :sswitch_2
        0x33af38 -> :sswitch_1
        0x6905cc7 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private static poll(Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 12

    .line 283
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/32 v2, 0x927c0

    add-long/2addr v2, v0

    const-wide/16 v4, 0x9c4

    move-wide v6, v4

    .line 285
    :cond_0
    :goto_0
    sget-object v8, Lru/stalker/anomaly/GoogleAuth;->waiting:Ljava/lang/String;

    invoke-virtual {p0, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_8

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    cmp-long v8, v8, v2

    if-gez v8, :cond_8

    .line 286
    :try_start_0
    invoke-static {v6, v7}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_1

    .line 288
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sub-long/2addr v6, v0

    const-wide/32 v8, 0xea60

    cmp-long v6, v6, v8

    if-gez v6, :cond_1

    move-wide v6, v4

    goto :goto_1

    :cond_1
    const-wide/16 v6, 0x1770

    :goto_1
    const/4 v8, 0x0

    .line 291
    :try_start_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "google/result?t="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lru/stalker/anomaly/SocialApi;->get(Ljava/lang/String;)Lru/stalker/anomaly/ShopApi$Reply;

    move-result-object v9

    .line 292
    invoke-virtual {v9}, Lru/stalker/anomaly/ShopApi$Reply;->ok()Z

    move-result v10

    if-eqz v10, :cond_2

    iget-object v8, v9, Lru/stalker/anomaly/ShopApi$Reply;->body:Lorg/json/JSONObject;

    goto :goto_2

    .line 293
    :cond_2
    iget v10, v9, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 v11, 0x190

    if-eq v10, v11, :cond_7

    iget v10, v9, Lru/stalker/anomaly/ShopApi$Reply;->code:I

    const/16 v11, 0x194

    if-ne v10, v11, :cond_3

    goto :goto_3

    .line 294
    :cond_3
    iget v9, v9, Lru/stalker/anomaly/ShopApi$Reply;->code:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    const/16 v10, 0x1ad

    if-ne v9, v10, :cond_4

    const-wide/16 v6, 0x3a98

    :catch_0
    :cond_4
    :goto_2
    if-nez v8, :cond_5

    goto :goto_0

    .line 297
    :cond_5
    const-string v9, "status"

    invoke-virtual {v8, v9}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 298
    const-string v10, "wait"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_0

    const-string v10, "confirm"

    invoke-virtual {v10, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_6

    goto :goto_0

    .line 300
    :cond_6
    sget-object v0, Lru/stalker/anomaly/GoogleAuth;->UI:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0, v8, p1}, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda8;-><init>(Ljava/lang/String;Lorg/json/JSONObject;Lru/stalker/anomaly/GoogleAuth$Done;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :catch_1
    :cond_7
    :goto_3
    return-void

    .line 303
    :cond_8
    sget-object v0, Lru/stalker/anomaly/GoogleAuth;->UI:Landroid/os/Handler;

    new-instance v1, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda9;-><init>(Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private static sendToken(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 2

    .line 247
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda6;

    invoke-direct {v1, p0, p1, p2}, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda6;-><init>(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    const-string p0, "google-token"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 261
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method static start(Landroid/app/Activity;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 2

    .line 42
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda1;

    invoke-direct {v1, p1, p2, p0}, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda1;-><init>(Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;)V

    const-string p0, "google-begin"

    invoke-direct {v0, v1, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 55
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private static tab(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V
    .locals 3

    const/4 v0, 0x0

    .line 267
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.VIEW"

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    invoke-direct {v1, v2, p2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 268
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    .line 269
    const-string v2, "android.support.customtabs.extra.SESSION"

    invoke-virtual {p2, v2, v0}, Landroid/os/Bundle;->putBinder(Ljava/lang/String;Landroid/os/IBinder;)V

    .line 270
    invoke-virtual {v1, p2}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    .line 271
    const-string p2, "android.support.customtabs.extra.TOOLBAR_COLOR"

    const v2, -0xf4e8de

    invoke-virtual {v1, p2, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 272
    const-string p2, "androidx.browser.customtabs.extra.SHARE_STATE"

    const/4 v2, 0x2

    invoke-virtual {v1, p2, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 273
    invoke-virtual {p0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 278
    sput-object p1, Lru/stalker/anomaly/GoogleAuth;->waiting:Ljava/lang/String;

    .line 279
    new-instance p0, Ljava/lang/Thread;

    new-instance p2, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda4;

    invoke-direct {p2, p1, p3}, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda4;-><init>(Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    const-string p1, "google-wait"

    invoke-direct {p0, p2, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/lang/Thread;->start()V

    return-void

    .line 275
    :catch_0
    const-string p0, "error"

    const-string p1, "\u041d\u0435 \u043d\u0430\u0439\u0434\u0435\u043d \u0431\u0440\u0430\u0443\u0437\u0435\u0440"

    invoke-interface {p3, p0, v0, v0, p1}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
