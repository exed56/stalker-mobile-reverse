.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;->f$0:Lru/stalker/cop/SocialPage;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;->f$3:Ljava/lang/String;

    iput p5, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;->f$0:Lru/stalker/cop/SocialPage;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;->f$3:Ljava/lang/String;

    iget v4, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda482;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/cop/SocialPage;->lambda$addClanBase$87$ru-stalker-cop-SocialPage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method
