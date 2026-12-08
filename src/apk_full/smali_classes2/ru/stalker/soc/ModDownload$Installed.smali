.class final Lru/stalker/soc/ModDownload$Installed;
.super Ljava/lang/Object;
.source "ModDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/ModDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Installed"
.end annotation


# instance fields
.field complete:Z

.field manual:Z

.field final parts:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field version:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 82
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Installed;->parts:Ljava/util/Set;

    const/4 v0, 0x1

    .line 84
    iput-boolean v0, p0, Lru/stalker/soc/ModDownload$Installed;->complete:Z

    return-void
.end method
