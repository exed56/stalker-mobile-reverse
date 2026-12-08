.class public final synthetic Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/cs/Broadcasts$Button;

.field public final synthetic f$2:Lru/stalker/cs/Broadcasts$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/LauncherActivity;Lru/stalker/cs/Broadcasts$Button;Lru/stalker/cs/Broadcasts$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda6;->f$0:Lru/stalker/cs/LauncherActivity;

    iput-object p2, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda6;->f$1:Lru/stalker/cs/Broadcasts$Button;

    iput-object p3, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda6;->f$2:Lru/stalker/cs/Broadcasts$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda6;->f$0:Lru/stalker/cs/LauncherActivity;

    iget-object v1, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda6;->f$1:Lru/stalker/cs/Broadcasts$Button;

    iget-object v2, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda6;->f$2:Lru/stalker/cs/Broadcasts$Item;

    invoke-virtual {v0, v1, v2, p1, p2}, Lru/stalker/cs/LauncherActivity;->lambda$showBroadcastDialog$8$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/Broadcasts$Button;Lru/stalker/cs/Broadcasts$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method
