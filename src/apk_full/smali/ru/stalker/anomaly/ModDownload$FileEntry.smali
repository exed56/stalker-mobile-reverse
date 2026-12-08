.class final Lru/stalker/anomaly/ModDownload$FileEntry;
.super Ljava/lang/Object;
.source "ModDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "FileEntry"
.end annotation


# instance fields
.field crc:Ljava/lang/String;

.field gz:J

.field name:Ljava/lang/String;

.field path:Ljava/lang/String;

.field size:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
