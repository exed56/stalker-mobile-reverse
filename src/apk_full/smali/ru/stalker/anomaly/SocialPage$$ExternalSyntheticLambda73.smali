.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Lru/stalker/anomaly/SocialViews$Plate;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;Landroid/widget/EditText;Lru/stalker/anomaly/SocialViews$Plate;Landroid/widget/EditText;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;->f$2:Lru/stalker/anomaly/SocialViews$Plate;

    iput-object p4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;->f$3:Landroid/widget/EditText;

    iput-boolean p5, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;->f$4:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;->f$2:Lru/stalker/anomaly/SocialViews$Plate;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;->f$3:Landroid/widget/EditText;

    iget-boolean v4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda73;->f$4:Z

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/SocialPage;->lambda$buildEditor$461$ru-stalker-anomaly-SocialPage(Landroid/widget/EditText;Lru/stalker/anomaly/SocialViews$Plate;Landroid/widget/EditText;ZLandroid/view/View;)V

    return-void
.end method
