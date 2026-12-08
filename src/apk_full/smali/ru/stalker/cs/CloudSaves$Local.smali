.class final Lru/stalker/cs/CloudSaves$Local;
.super Ljava/lang/Object;
.source "CloudSaves.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/CloudSaves;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Local"
.end annotation


# instance fields
.field final mtime:J

.field final name:Ljava/lang/String;

.field final path:Ljava/nio/file/Path;

.field final raw:[B

.field final size:J


# direct methods
.method constructor <init>(Ljava/nio/file/Path;[BLjava/lang/String;JJ)V
    .locals 0

    .line 184
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 185
    iput-object p1, p0, Lru/stalker/cs/CloudSaves$Local;->path:Ljava/nio/file/Path;

    .line 186
    iput-object p2, p0, Lru/stalker/cs/CloudSaves$Local;->raw:[B

    .line 187
    iput-object p3, p0, Lru/stalker/cs/CloudSaves$Local;->name:Ljava/lang/String;

    .line 188
    iput-wide p4, p0, Lru/stalker/cs/CloudSaves$Local;->size:J

    .line 189
    iput-wide p6, p0, Lru/stalker/cs/CloudSaves$Local;->mtime:J

    return-void
.end method
