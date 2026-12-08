.class final Lru/stalker/anomaly/SevenZip$Streams;
.super Ljava/lang/Object;
.source "SevenZip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SevenZip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Streams"
.end annotation


# instance fields
.field folderCrc:[J

.field final folders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/SevenZip$Folder;",
            ">;"
        }
    .end annotation
.end field

.field packPos:J

.field packSizes:[J

.field subCount:[I

.field subCrc:[J

.field subSizes:[J


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 157
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 159
    new-array v0, v0, [J

    iput-object v0, p0, Lru/stalker/anomaly/SevenZip$Streams;->packSizes:[J

    .line 160
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SevenZip$Streams;->folders:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/SevenZip-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/SevenZip$Streams;-><init>()V

    return-void
.end method
