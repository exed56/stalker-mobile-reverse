.class public final synthetic Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda424;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SocialPage;

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SocialPage;JLandroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda424;->f$0:Lru/stalker/ns/SocialPage;

    iput-wide p2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda424;->f$1:J

    iput-object p4, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda424;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda424;->f$0:Lru/stalker/ns/SocialPage;

    iget-wide v1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda424;->f$1:J

    iget-object v3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda424;->f$2:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/ns/SocialPage;->lambda$coopLinkLine$374$ru-stalker-ns-SocialPage(JLandroid/widget/TextView;)V

    return-void
.end method
