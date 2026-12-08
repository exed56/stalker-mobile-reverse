.class final Lru/stalker/anomaly/SevenZip$Entry;
.super Ljava/lang/Object;
.source "SevenZip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SevenZip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field crc:J

.field dir:Z

.field folder:I

.field name:Ljava/lang/String;

.field offset:J

.field size:J


# direct methods
.method constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 35
    iput-wide v0, p0, Lru/stalker/anomaly/SevenZip$Entry;->crc:J

    const/4 v0, -0x1

    .line 37
    iput v0, p0, Lru/stalker/anomaly/SevenZip$Entry;->folder:I

    return-void
.end method
