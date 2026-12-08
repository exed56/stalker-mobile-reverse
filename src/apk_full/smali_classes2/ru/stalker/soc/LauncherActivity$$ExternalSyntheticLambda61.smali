.class public final synthetic Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LauncherActivity;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Z

.field public final synthetic f$3:Ljava/io/File;

.field public final synthetic f$4:[I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LauncherActivity;ZZLjava/io/File;[I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;->f$0:Lru/stalker/soc/LauncherActivity;

    iput-boolean p2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;->f$1:Z

    iput-boolean p3, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;->f$2:Z

    iput-object p4, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;->f$3:Ljava/io/File;

    iput-object p5, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;->f$4:[I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;->f$0:Lru/stalker/soc/LauncherActivity;

    iget-boolean v1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;->f$1:Z

    iget-boolean v2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;->f$2:Z

    iget-object v3, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;->f$3:Ljava/io/File;

    iget-object v4, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda61;->f$4:[I

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/soc/LauncherActivity;->lambda$play$95$ru-stalker-soc-LauncherActivity(ZZLjava/io/File;[I)V

    return-void
.end method
