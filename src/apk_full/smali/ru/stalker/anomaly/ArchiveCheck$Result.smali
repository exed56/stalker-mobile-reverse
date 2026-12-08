.class final Lru/stalker/anomaly/ArchiveCheck$Result;
.super Ljava/lang/Object;
.source "ArchiveCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ArchiveCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Result"
.end annotation


# instance fields
.field final problems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final total:I


# direct methods
.method constructor <init>(I)V
    .locals 1

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ArchiveCheck$Result;->problems:Ljava/util/List;

    .line 38
    iput p1, p0, Lru/stalker/anomaly/ArchiveCheck$Result;->total:I

    return-void
.end method
