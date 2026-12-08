.class public final synthetic Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/ts/Broadcasts$Button;

.field public final synthetic f$2:Lru/stalker/ts/Broadcasts$Item;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/LauncherActivity;Lru/stalker/ts/Broadcasts$Button;Lru/stalker/ts/Broadcasts$Item;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda40;->f$0:Lru/stalker/ts/LauncherActivity;

    iput-object p2, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda40;->f$1:Lru/stalker/ts/Broadcasts$Button;

    iput-object p3, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda40;->f$2:Lru/stalker/ts/Broadcasts$Item;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda40;->f$0:Lru/stalker/ts/LauncherActivity;

    iget-object v1, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda40;->f$1:Lru/stalker/ts/Broadcasts$Button;

    iget-object v2, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda40;->f$2:Lru/stalker/ts/Broadcasts$Item;

    invoke-virtual {v0, v1, v2, p1, p2}, Lru/stalker/ts/LauncherActivity;->lambda$showBroadcastDialog$8$ru-stalker-ts-LauncherActivity(Lru/stalker/ts/Broadcasts$Button;Lru/stalker/ts/Broadcasts$Item;Landroid/content/DialogInterface;I)V

    return-void
.end method
