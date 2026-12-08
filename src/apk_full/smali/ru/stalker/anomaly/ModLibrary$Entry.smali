.class final Lru/stalker/anomaly/ModLibrary$Entry;
.super Ljava/lang/Object;
.source "ModLibrary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModLibrary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Entry"
.end annotation


# instance fields
.field archive:Ljava/io/File;

.field crc:I

.field offset:J

.field packed:Z

.field path:Ljava/lang/String;

.field size:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
