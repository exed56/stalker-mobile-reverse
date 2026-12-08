.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda450;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/GoogleAuth$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:Lru/stalker/cop/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;Lru/stalker/cop/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda450;->f$0:Lru/stalker/cop/SocialPage;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda450;->f$1:Lru/stalker/cop/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final done(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda450;->f$0:Lru/stalker/cop/SocialPage;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda450;->f$1:Lru/stalker/cop/SocialViews$Plate;

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Lru/stalker/cop/SocialPage;->lambda$googleStart$24$ru-stalker-cop-SocialPage(Lru/stalker/cop/SocialViews$Plate;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
