.class public final synthetic Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/ts/Broadcasts$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/LauncherActivity;Lru/stalker/ts/Broadcasts$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda10;->f$0:Lru/stalker/ts/LauncherActivity;

    iput-object p2, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda10;->f$1:Lru/stalker/ts/Broadcasts$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda10;->f$0:Lru/stalker/ts/LauncherActivity;

    iget-object v1, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda10;->f$1:Lru/stalker/ts/Broadcasts$Item;

    invoke-virtual {v0, v1, p1}, Lru/stalker/ts/LauncherActivity;->lambda$onBroadcasts$4$ru-stalker-ts-LauncherActivity(Lru/stalker/ts/Broadcasts$Item;Landroid/view/View;)V

    return-void
.end method
