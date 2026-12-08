.class public final synthetic Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/io/FileFilter;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Ljava/util/regex/Pattern;


# direct methods
.method public synthetic constructor <init>(JLjava/util/regex/Pattern;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda2;->f$0:J

    iput-object p3, p0, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda2;->f$1:Ljava/util/regex/Pattern;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/io/File;)Z
    .locals 3

    .line 0
    iget-wide v0, p0, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda2;->f$0:J

    iget-object v2, p0, Lru/stalker/hub/NsGithub$$ExternalSyntheticLambda2;->f$1:Ljava/util/regex/Pattern;

    invoke-static {v0, v1, v2, p1}, Lru/stalker/hub/NsGithub;->lambda$sameSizeCopy$0(JLjava/util/regex/Pattern;Ljava/io/File;)Z

    move-result p1

    return p1
.end method
