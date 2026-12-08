.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/util/ArrayList;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/widget/LinearLayout;

.field public final synthetic f$5:Lru/stalker/soc/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;JLjava/util/ArrayList;Landroid/widget/TextView;Landroid/widget/LinearLayout;Lru/stalker/soc/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$0:Lru/stalker/soc/SocialPage;

    iput-wide p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$1:J

    iput-object p4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$2:Ljava/util/ArrayList;

    iput-object p5, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$3:Landroid/widget/TextView;

    iput-object p6, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$4:Landroid/widget/LinearLayout;

    iput-object p7, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$5:Lru/stalker/soc/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 8

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$0:Lru/stalker/soc/SocialPage;

    iget-wide v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$1:J

    iget-object v3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$2:Ljava/util/ArrayList;

    iget-object v4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$3:Landroid/widget/TextView;

    iget-object v5, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$4:Landroid/widget/LinearLayout;

    iget-object v6, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda325;->f$5:Lru/stalker/soc/SocialViews$Plate;

    move-object v7, p1

    invoke-virtual/range {v0 .. v7}, Lru/stalker/soc/SocialPage;->lambda$shareDialog$192$ru-stalker-soc-SocialPage(JLjava/util/ArrayList;Landroid/widget/TextView;Landroid/widget/LinearLayout;Lru/stalker/soc/SocialViews$Plate;Landroid/view/View;)V

    return-void
.end method
