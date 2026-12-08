.class public final synthetic Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda62;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/UpdateChecker$Result;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LauncherActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LauncherActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda62;->f$0:Lru/stalker/ns/LauncherActivity;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ns/UpdateChecker$Info;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda62;->f$0:Lru/stalker/ns/LauncherActivity;

    invoke-virtual {v0, p1}, Lru/stalker/ns/LauncherActivity;->lambda$onResume$17$ru-stalker-ns-LauncherActivity(Lru/stalker/ns/UpdateChecker$Info;)V

    return-void
.end method
