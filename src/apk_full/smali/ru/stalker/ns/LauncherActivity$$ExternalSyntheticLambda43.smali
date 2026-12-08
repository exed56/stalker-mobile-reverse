.class public final synthetic Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda43;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LauncherActivity;

.field public final synthetic f$1:Ljava/io/IOException;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LauncherActivity;Ljava/io/IOException;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda43;->f$0:Lru/stalker/ns/LauncherActivity;

    iput-object p2, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda43;->f$1:Ljava/io/IOException;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda43;->f$0:Lru/stalker/ns/LauncherActivity;

    iget-object v1, p0, Lru/stalker/ns/LauncherActivity$$ExternalSyntheticLambda43;->f$1:Ljava/io/IOException;

    invoke-virtual {v0, v1}, Lru/stalker/ns/LauncherActivity;->lambda$play$102$ru-stalker-ns-LauncherActivity(Ljava/io/IOException;)V

    return-void
.end method
