.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Lru/stalker/soc/HubViews$HubMap;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/FrameLayout;

.field public final synthetic f$4:Landroid/widget/LinearLayout;

.field public final synthetic f$5:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Lru/stalker/soc/HubViews$HubMap;Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/widget/LinearLayout;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$1:Lru/stalker/soc/HubViews$HubMap;

    iput-object p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$3:Landroid/widget/FrameLayout;

    iput-object p5, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$4:Landroid/widget/LinearLayout;

    iput p6, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$5:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$1:Lru/stalker/soc/HubViews$HubMap;

    iget-object v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$3:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$4:Landroid/widget/LinearLayout;

    iget v5, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda316;->f$5:I

    invoke-virtual/range {v0 .. v5}, Lru/stalker/soc/SocialPage;->lambda$renderZone$212$ru-stalker-soc-SocialPage(Lru/stalker/soc/HubViews$HubMap;Ljava/lang/String;Landroid/widget/FrameLayout;Landroid/widget/LinearLayout;I)V

    return-void
.end method
