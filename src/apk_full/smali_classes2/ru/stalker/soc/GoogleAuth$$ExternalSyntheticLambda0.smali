.class public final synthetic Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/accounts/AccountManagerCallback;


# instance fields
.field public final synthetic f$0:Landroid/app/Activity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lru/stalker/soc/GoogleAuth$Done;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/soc/GoogleAuth$Done;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iput-object p2, p0, Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;->f$3:Lru/stalker/soc/GoogleAuth$Done;

    iput-boolean p5, p0, Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run(Landroid/accounts/AccountManagerFuture;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;->f$0:Landroid/app/Activity;

    iget-object v1, p0, Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;->f$3:Lru/stalker/soc/GoogleAuth$Done;

    iget-boolean v4, p0, Lru/stalker/soc/GoogleAuth$$ExternalSyntheticLambda0;->f$4:Z

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/GoogleAuth;->lambda$addAccount$2(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lru/stalker/soc/GoogleAuth$Done;ZLandroid/accounts/AccountManagerFuture;)V

    return-void
.end method
