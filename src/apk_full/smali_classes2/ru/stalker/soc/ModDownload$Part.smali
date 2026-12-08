.class final Lru/stalker/soc/ModDownload$Part;
.super Ljava/lang/Object;
.source "ModDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/ModDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Part"
.end annotation


# instance fields
.field about:Ljava/lang/String;

.field def:Z

.field final files:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ModDownload$FileEntry;",
            ">;"
        }
    .end annotation
.end field

.field id:Ljava/lang/String;

.field required:Z

.field title:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 45
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/ModDownload$Part;->files:Ljava/util/List;

    return-void
.end method
