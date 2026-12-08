.class final Lru/stalker/cop/GameDownload$Entry;
.super Ljava/lang/Object;
.source "GameDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/GameDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field crc:J

.field csize:J

.field flags:I

.field method:I

.field name:Ljava/lang/String;

.field usize:J

.field zip64:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 538
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/cop/GameDownload-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/GameDownload$Entry;-><init>()V

    return-void
.end method
