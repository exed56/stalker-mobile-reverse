.class public final synthetic Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda106;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LauncherActivity;

.field public final synthetic f$1:Lru/stalker/ns/UpdateChecker$Info;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LauncherActivity;Lru/stalker/ns/UpdateChecker$Info;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda106;->f$0:Lru/stalker/ns/LauncherActivity;

    iput-object p2, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda106;->f$1:Lru/stalker/ns/UpdateChecker$Info;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda106;->f$0:Lru/stalker/ns/LauncherActivity;

    iget-object v1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda106;->f$1:Lru/stalker/ns/UpdateChecker$Info;

    invoke-virtual {v0, v1}, Lru/stalker/ns/LauncherActivity;->lambda$showUpdateDialog$9$ru-stalker-ns-LauncherActivity(Lru/stalker/ns/UpdateChecker$Info;)V

    return-void
.end method
