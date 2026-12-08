.class Lru/stalker/anomaly/GoogleAuth$1;
.super Ljava/lang/Object;
.source "GoogleAuth.java"

# interfaces
.implements Landroid/os/OutcomeReceiver;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/GoogleAuth;->credentialReply(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZZ)Landroid/os/OutcomeReceiver;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/OutcomeReceiver<",
        "Landroid/credentials/GetCredentialResponse;",
        "Landroid/credentials/GetCredentialException;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic val$a:Landroid/app/Activity;

.field final synthetic val$cb:Lru/stalker/anomaly/GoogleAuth$Done;

.field final synthetic val$plain:Z

.field final synthetic val$retried:Z

.field final synthetic val$token:Ljava/lang/String;

.field final synthetic val$url:Ljava/lang/String;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GoogleAuth$Done;Ljava/lang/String;ZLandroid/app/Activity;Ljava/lang/String;Z)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 107
    iput-object p1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$cb:Lru/stalker/anomaly/GoogleAuth$Done;

    iput-object p2, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$token:Ljava/lang/String;

    iput-boolean p3, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$retried:Z

    iput-object p4, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$a:Landroid/app/Activity;

    iput-object p5, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$url:Ljava/lang/String;

    iput-boolean p6, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$plain:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/credentials/GetCredentialException;)V
    .locals 6

    .line 116
    invoke-virtual {p1}, Landroid/credentials/GetCredentialException;->getType()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 117
    invoke-virtual {p1}, Landroid/credentials/GetCredentialException;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0441\u0438\u0441\u0442\u0435\u043c\u043d\u043e\u0435 \u043e\u043a\u043d\u043e: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "StalkerGoogle"

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 118
    const-string p1, "TYPE_USER_CANCELED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "TYPE_INTERRUPTED"

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    const-string p1, "TYPE_NO_CREDENTIAL"

    invoke-virtual {v0, p1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_1

    iget-boolean p1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$retried:Z

    if-nez p1, :cond_1

    iget-object p1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$token:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$url:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$cb:Lru/stalker/anomaly/GoogleAuth$Done;

    iget-boolean v3, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$plain:Z

    invoke-static {p1, v0, v1, v2, v3}, Lru/stalker/anomaly/GoogleAuth;->-$$Nest$smaddAccount(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;Z)V

    return-void

    .line 121
    :cond_1
    iget-boolean p1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$plain:Z

    if-nez p1, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$a:Landroid/app/Activity;

    iget-object v1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$token:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$url:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$cb:Lru/stalker/anomaly/GoogleAuth$Done;

    iget-boolean v4, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$retried:Z

    const/4 v5, 0x1

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/GoogleAuth;->-$$Nest$sminApp(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;ZZ)V

    return-void

    .line 122
    :cond_2
    iget-object p1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$a:Landroid/app/Activity;

    iget-object v0, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$token:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$url:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$cb:Lru/stalker/anomaly/GoogleAuth$Done;

    invoke-static {p1, v0, v1, v2}, Lru/stalker/anomaly/GoogleAuth;->-$$Nest$smaccounts(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void

    .line 118
    :cond_3
    :goto_0
    iget-object p1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$cb:Lru/stalker/anomaly/GoogleAuth$Done;

    const-string v0, "cancel"

    const/4 v1, 0x0

    invoke-interface {p1, v0, v1, v1, v1}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onError(Ljava/lang/Throwable;)V
    .locals 0

    .line 107
    check-cast p1, Landroid/credentials/GetCredentialException;

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/GoogleAuth$1;->onError(Landroid/credentials/GetCredentialException;)V

    return-void
.end method

.method public onResult(Landroid/credentials/GetCredentialResponse;)V
    .locals 3

    .line 109
    invoke-virtual {p1}, Landroid/credentials/GetCredentialResponse;->getCredential()Landroid/credentials/Credential;

    move-result-object p1

    invoke-virtual {p1}, Landroid/credentials/Credential;->getData()Landroid/os/Bundle;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    .line 110
    :cond_0
    const-string v1, "com.google.android.libraries.identity.googleid.BUNDLE_KEY_ID_TOKEN"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_0
    if-eqz p1, :cond_2

    .line 111
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_1

    .line 112
    :cond_1
    iget-object v0, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$token:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$cb:Lru/stalker/anomaly/GoogleAuth$Done;

    invoke-static {v0, p1, v1}, Lru/stalker/anomaly/GoogleAuth;->-$$Nest$smsendToken(Ljava/lang/String;Ljava/lang/String;Lru/stalker/anomaly/GoogleAuth$Done;)V

    return-void

    .line 111
    :cond_2
    :goto_1
    iget-object p1, p0, Lru/stalker/anomaly/GoogleAuth$1;->val$cb:Lru/stalker/anomaly/GoogleAuth$Done;

    const-string v1, "error"

    const-string v2, "\u0413\u0443\u0433\u043b \u043d\u0435 \u0432\u0435\u0440\u043d\u0443\u043b \u0432\u0445\u043e\u0434"

    invoke-interface {p1, v1, v0, v0, v2}, Lru/stalker/anomaly/GoogleAuth$Done;->done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public bridge synthetic onResult(Ljava/lang/Object;)V
    .locals 0

    .line 107
    check-cast p1, Landroid/credentials/GetCredentialResponse;

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/GoogleAuth$1;->onResult(Landroid/credentials/GetCredentialResponse;)V

    return-void
.end method
