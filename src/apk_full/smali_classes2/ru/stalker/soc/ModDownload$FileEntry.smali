.class final Lru/stalker/soc/ModDownload$FileEntry;
.super Ljava/lang/Object;
.source "ModDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/ModDownload;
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

.field sha256:Ljava/lang/String;

.field size:J

.field subdir:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 58
    const-string v0, ""

    iput-object v0, p0, Lru/stalker/soc/ModDownload$FileEntry;->sha256:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/soc/ModDownload$FileEntry;->subdir:Ljava/lang/String;

    return-void
.end method
