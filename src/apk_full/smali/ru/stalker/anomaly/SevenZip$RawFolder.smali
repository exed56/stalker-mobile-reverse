.class final Lru/stalker/anomaly/SevenZip$RawFolder;
.super Ljava/lang/Object;
.source "SevenZip.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SevenZip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "RawFolder"
.end annotation


# instance fields
.field f:Lru/stalker/anomaly/SevenZip$Folder;

.field mainOut:I

.field outSizes:[J

.field packedStreams:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 167
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/SevenZip-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/SevenZip$RawFolder;-><init>()V

    return-void
.end method
