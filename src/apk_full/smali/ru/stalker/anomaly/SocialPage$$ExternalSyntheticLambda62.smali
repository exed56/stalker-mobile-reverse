.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda62;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:[I

.field public final synthetic f$3:Lru/stalker/anomaly/SocialViews$Avatar;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/widget/EditText;[ILru/stalker/anomaly/SocialViews$Avatar;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda62;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda62;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda62;->f$2:[I

    iput-object p4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda62;->f$3:Lru/stalker/anomaly/SocialViews$Avatar;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda62;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda62;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda62;->f$2:[I

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda62;->f$3:Lru/stalker/anomaly/SocialViews$Avatar;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/SocialPage;->lambda$buildJoin$16$ru-stalker-anomaly-SocialPage(Landroid/widget/EditText;[ILru/stalker/anomaly/SocialViews$Avatar;)V

    return-void
.end method
