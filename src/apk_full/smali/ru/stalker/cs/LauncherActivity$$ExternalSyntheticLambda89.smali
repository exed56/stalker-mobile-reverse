.class public final synthetic Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda89;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/UpdateChecker$Result;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/LauncherActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/LauncherActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda89;->f$0:Lru/stalker/cs/LauncherActivity;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cs/UpdateChecker$Info;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/LauncherActivity$$ExternalSyntheticLambda89;->f$0:Lru/stalker/cs/LauncherActivity;

    invoke-virtual {v0, p1}, Lru/stalker/cs/LauncherActivity;->lambda$onResume$16$ru-stalker-cs-LauncherActivity(Lru/stalker/cs/UpdateChecker$Info;)V

    return-void
.end method
