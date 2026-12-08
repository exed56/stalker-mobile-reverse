.class public final synthetic Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda62;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/anomaly/Broadcasts$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/Broadcasts$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda62;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda62;->f$1:Lru/stalker/anomaly/Broadcasts$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda62;->f$0:Lru/stalker/anomaly/LauncherActivity;

    iget-object v1, p0, Lru/stalker/anomaly/LauncherActivity$$ExternalSyntheticLambda62;->f$1:Lru/stalker/anomaly/Broadcasts$Item;

    invoke-virtual {v0, v1, p1, p2}, Lru/stalker/anomaly/LauncherActivity;->lambda$showBroadcastDialog$6$ru-stalker-anomaly-LauncherActivity(Lru/stalker/anomaly/Broadcasts$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method
