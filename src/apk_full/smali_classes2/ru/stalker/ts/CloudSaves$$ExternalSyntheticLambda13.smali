.class public final synthetic Lru/stalker/ts/CloudSaves$$ExternalSyntheticLambda13;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Lru/stalker/ts/CloudSaves$Slot;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;Lru/stalker/ts/CloudSaves$Slot;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/CloudSaves$$ExternalSyntheticLambda13;->f$0:Ljava/util/List;

    iput-object p2, p0, Lru/stalker/ts/CloudSaves$$ExternalSyntheticLambda13;->f$1:Lru/stalker/ts/CloudSaves$Slot;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ts/CloudSaves$$ExternalSyntheticLambda13;->f$0:Ljava/util/List;

    iget-object v1, p0, Lru/stalker/ts/CloudSaves$$ExternalSyntheticLambda13;->f$1:Lru/stalker/ts/CloudSaves$Slot;

    invoke-static {v0, v1}, Lru/stalker/ts/CloudSaves;->lambda$restore$9(Ljava/util/List;Lru/stalker/ts/CloudSaves$Slot;)V

    return-void
.end method
