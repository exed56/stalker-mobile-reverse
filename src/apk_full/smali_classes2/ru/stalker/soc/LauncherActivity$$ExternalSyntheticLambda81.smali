.class public final synthetic Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda81;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/soc/Broadcasts$Button;

.field public final synthetic f$2:Lru/stalker/soc/Broadcasts$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LauncherActivity;Lru/stalker/soc/Broadcasts$Button;Lru/stalker/soc/Broadcasts$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda81;->f$0:Lru/stalker/soc/LauncherActivity;

    iput-object p2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda81;->f$1:Lru/stalker/soc/Broadcasts$Button;

    iput-object p3, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda81;->f$2:Lru/stalker/soc/Broadcasts$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda81;->f$0:Lru/stalker/soc/LauncherActivity;

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda81;->f$1:Lru/stalker/soc/Broadcasts$Button;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda81;->f$2:Lru/stalker/soc/Broadcasts$Item;

    invoke-virtual {v0, v1, v2, p1, p2}, Lru/stalker/soc/LauncherActivity;->lambda$showBroadcastDialog$8$ru-stalker-soc-LauncherActivity(Lru/stalker/soc/Broadcasts$Button;Lru/stalker/soc/Broadcasts$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method
