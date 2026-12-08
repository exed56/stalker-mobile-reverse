.class public final synthetic Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LauncherActivity;

.field public final synthetic f$1:J

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LauncherActivity;JZZLjava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;->f$0:Lru/stalker/soc/LauncherActivity;

    iput-wide p2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;->f$1:J

    iput-boolean p4, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;->f$2:Z

    iput-boolean p5, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;->f$3:Z

    iput-object p6, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;->f$4:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;->f$0:Lru/stalker/soc/LauncherActivity;

    iget-wide v1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;->f$1:J

    iget-boolean v3, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;->f$2:Z

    iget-boolean v4, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;->f$3:Z

    iget-object v5, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda7;->f$4:Ljava/io/File;

    invoke-virtual/range {v0 .. v5}, Lru/stalker/soc/LauncherActivity;->lambda$sendRunReport$26$ru-stalker-soc-LauncherActivity(JZZLjava/io/File;)V

    return-void
.end method
