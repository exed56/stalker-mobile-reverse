.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:[B

.field public final synthetic f$4:Lru/stalker/anomaly/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;Ljava/lang/String;Ljava/lang/String;[BLru/stalker/anomaly/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;->f$3:[B

    iput-object p5, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;->f$4:Lru/stalker/anomaly/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;->f$3:[B

    iget-object v4, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda376;->f$4:Lru/stalker/anomaly/SocialViews$Plate;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/SocialPage;->lambda$photoUpload$118$ru-stalker-anomaly-SocialPage(Ljava/lang/String;Ljava/lang/String;[BLru/stalker/anomaly/SocialViews$Plate;)V

    return-void
.end method
