.class public final synthetic Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/ns/Broadcasts$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LauncherActivity;Lru/stalker/ns/Broadcasts$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda20;->f$0:Lru/stalker/ns/LauncherActivity;

    iput-object p2, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda20;->f$1:Lru/stalker/ns/Broadcasts$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda20;->f$0:Lru/stalker/ns/LauncherActivity;

    iget-object v1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda20;->f$1:Lru/stalker/ns/Broadcasts$Item;

    invoke-virtual {v0, v1, p1}, Lru/stalker/ns/LauncherActivity;->lambda$onBroadcasts$4$ru-stalker-ns-LauncherActivity(Lru/stalker/ns/Broadcasts$Item;Landroid/view/View;)V

    return-void
.end method
