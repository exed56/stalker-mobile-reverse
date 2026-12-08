.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda505;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/LinearLayout;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/widget/ScrollView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/LinearLayout;ILandroid/widget/ScrollView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda505;->f$0:Landroid/widget/LinearLayout;

    iput p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda505;->f$1:I

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda505;->f$2:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda505;->f$0:Landroid/widget/LinearLayout;

    iget v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda505;->f$1:I

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda505;->f$2:Landroid/widget/ScrollView;

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/SocialPage;->lambda$renderLeague$138(Landroid/widget/LinearLayout;ILandroid/widget/ScrollView;)V

    return-void
.end method
