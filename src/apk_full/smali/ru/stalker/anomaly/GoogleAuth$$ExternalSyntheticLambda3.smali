.class public final synthetic Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/accounts/AccountManagerCallback;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/GoogleAuth$Done;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Z

.field public final synthetic f$5:Landroid/accounts/AccountManager;

.field public final synthetic f$6:Landroid/accounts/Account;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLandroid/accounts/AccountManager;Landroid/accounts/Account;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$0:Lru/stalker/anomaly/GoogleAuth$Done;

    iput-object p2, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    iput-boolean p5, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$4:Z

    iput-object p6, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$5:Landroid/accounts/AccountManager;

    iput-object p7, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$6:Landroid/accounts/Account;

    return-void
.end method


# virtual methods
.method public final run(Landroid/accounts/AccountManagerFuture;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$0:Lru/stalker/anomaly/GoogleAuth$Done;

    iget-object v1, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$3:Ljava/lang/String;

    iget-boolean v4, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$4:Z

    iget-object v5, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$5:Landroid/accounts/AccountManager;

    iget-object v6, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda3;->f$6:Landroid/accounts/Account;

    move-object v7, p1

    invoke-static/range {v0 .. v7}, Lru/stalker/anomaly/GoogleAuth;->lambda$accountToken$4(Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ZLandroid/accounts/AccountManager;Landroid/accounts/Account;Landroid/accounts/AccountManagerFuture;)V

    return-void
.end method
