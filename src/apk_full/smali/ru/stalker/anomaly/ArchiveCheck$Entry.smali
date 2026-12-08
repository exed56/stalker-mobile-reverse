.class final Lru/stalker/anomaly/ArchiveCheck$Entry;
.super Ljava/lang/Object;
.source "ArchiveCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ArchiveCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field final bytes:J

.field final crc:J

.field final path:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;JJ)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 28
    iput-object p1, p0, Lru/stalker/anomaly/ArchiveCheck$Entry;->path:Ljava/lang/String;

    .line 29
    iput-wide p2, p0, Lru/stalker/anomaly/ArchiveCheck$Entry;->bytes:J

    .line 30
    iput-wide p4, p0, Lru/stalker/anomaly/ArchiveCheck$Entry;->crc:J

    return-void
.end method
