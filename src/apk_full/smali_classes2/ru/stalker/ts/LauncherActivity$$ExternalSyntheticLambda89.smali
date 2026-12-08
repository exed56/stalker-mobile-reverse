.class public final synthetic Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/LauncherActivity;

.field public final synthetic f$1:J

.field public final synthetic f$2:Z

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/LauncherActivity;JZZLjava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;->f$0:Lru/stalker/ts/LauncherActivity;

    iput-wide p2, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;->f$1:J

    iput-boolean p4, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;->f$2:Z

    iput-boolean p5, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;->f$3:Z

    iput-object p6, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;->f$4:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;->f$0:Lru/stalker/ts/LauncherActivity;

    iget-wide v1, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;->f$1:J

    iget-boolean v3, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;->f$2:Z

    iget-boolean v4, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;->f$3:Z

    iget-object v5, p0, Lru/stalker/ts/LauncherActivity$$ExternalSyntheticLambda89;->f$4:Ljava/io/File;

    invoke-virtual/range {v0 .. v5}, Lru/stalker/ts/LauncherActivity;->lambda$sendRunReport$27$ru-stalker-ts-LauncherActivity(JZZLjava/io/File;)V

    return-void
.end method
