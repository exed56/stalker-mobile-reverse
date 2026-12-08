.class public final synthetic Lru/stalker/anomaly/CoopChat$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/CoopChat;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/CoopChat;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/CoopChat$$ExternalSyntheticLambda5;->f$0:Lru/stalker/anomaly/CoopChat;

    iput-object p2, p0, Lru/stalker/anomaly/CoopChat$$ExternalSyntheticLambda5;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/CoopChat$$ExternalSyntheticLambda5;->f$0:Lru/stalker/anomaly/CoopChat;

    iget-object v1, p0, Lru/stalker/anomaly/CoopChat$$ExternalSyntheticLambda5;->f$1:Landroid/view/View;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/CoopChat;->lambda$schedule$4$ru-stalker-anomaly-CoopChat(Landroid/view/View;)V

    return-void
.end method
