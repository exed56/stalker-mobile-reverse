.class public final synthetic Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda110;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LauncherActivity;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LauncherActivity;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda110;->f$0:Lru/stalker/ns/LauncherActivity;

    iput p2, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda110;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda110;->f$0:Lru/stalker/ns/LauncherActivity;

    iget v1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda110;->f$1:I

    invoke-virtual {v0, v1}, Lru/stalker/ns/LauncherActivity;->lambda$sendManual$29$ru-stalker-ns-LauncherActivity(I)V

    return-void
.end method
