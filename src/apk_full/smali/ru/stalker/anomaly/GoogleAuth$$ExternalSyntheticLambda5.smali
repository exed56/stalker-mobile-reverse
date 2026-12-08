.class public final synthetic Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/GoogleAuth$Picker$Result;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/GoogleAuth$Done;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;->f$0:Lru/stalker/anomaly/GoogleAuth$Done;

    iput-object p2, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(ILandroid/content/Intent;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;->f$0:Lru/stalker/anomaly/GoogleAuth$Done;

    iget-object v1, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/GoogleAuth$$ExternalSyntheticLambda5;->f$3:Ljava/lang/String;

    move v4, p1

    move-object v5, p2

    invoke-static/range {v0 .. v5}, Lru/stalker/anomaly/GoogleAuth;->lambda$accounts$3(Lru/stalker/anomaly/GoogleAuth$Done;Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;ILandroid/content/Intent;)V

    return-void
.end method
