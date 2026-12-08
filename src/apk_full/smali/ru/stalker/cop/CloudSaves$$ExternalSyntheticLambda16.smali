.class public final synthetic Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/CloudSaves$Slot;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/CloudSaves$Slot;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda16;->f$0:Lru/stalker/cop/CloudSaves$Slot;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/CloudSaves$$ExternalSyntheticLambda16;->f$0:Lru/stalker/cop/CloudSaves$Slot;

    invoke-static {v0}, Lru/stalker/cop/CloudSaves;->lambda$offerFirst$3(Lru/stalker/cop/CloudSaves$Slot;)V

    return-void
.end method
