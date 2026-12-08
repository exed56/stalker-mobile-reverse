.class public final synthetic Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/AvatarForge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/AvatarForge;Ljava/lang/String;III)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;->f$0:Lru/stalker/anomaly/AvatarForge;

    iput-object p2, p0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iput p3, p0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;->f$2:I

    iput p4, p0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;->f$3:I

    iput p5, p0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;->f$0:Lru/stalker/anomaly/AvatarForge;

    iget-object v1, p0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;->f$1:Ljava/lang/String;

    iget v2, p0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;->f$2:I

    iget v3, p0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;->f$3:I

    iget v4, p0, Lru/stalker/anomaly/AvatarForge$$ExternalSyntheticLambda2;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/AvatarForge;->lambda$generate$16$ru-stalker-anomaly-AvatarForge(Ljava/lang/String;III)V

    return-void
.end method
