.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:J

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;JZLjava/lang/String;Landroid/widget/ImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;->f$0:Lru/stalker/cs/SocialPage;

    iput-wide p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;->f$1:J

    iput-boolean p4, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;->f$2:Z

    iput-object p5, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;->f$3:Ljava/lang/String;

    iput-object p6, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;->f$4:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;->f$0:Lru/stalker/cs/SocialPage;

    iget-wide v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;->f$1:J

    iget-boolean v3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;->f$2:Z

    iget-object v4, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;->f$3:Ljava/lang/String;

    iget-object v5, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda395;->f$4:Landroid/widget/ImageView;

    invoke-virtual/range {v0 .. v5}, Lru/stalker/cs/SocialPage;->lambda$loadPhoto$100$ru-stalker-cs-SocialPage(JZLjava/lang/String;Landroid/widget/ImageView;)V

    return-void
.end method
