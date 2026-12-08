.class final Lru/stalker/hub/NsGithub$Piece;
.super Ljava/lang/Object;
.source "NsGithub.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/NsGithub;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Piece"
.end annotation


# instance fields
.field final asset:Ljava/lang/String;

.field final file:Ljava/lang/String;

.field final idx:I

.field final offset:J

.field final sha:Ljava/lang/String;

.field final size:J


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;JJLjava/lang/String;)V
    .locals 0

    .line 70
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 71
    iput p1, p0, Lru/stalker/hub/NsGithub$Piece;->idx:I

    .line 72
    iput-object p2, p0, Lru/stalker/hub/NsGithub$Piece;->file:Ljava/lang/String;

    .line 73
    iput-object p3, p0, Lru/stalker/hub/NsGithub$Piece;->asset:Ljava/lang/String;

    .line 74
    iput-wide p4, p0, Lru/stalker/hub/NsGithub$Piece;->offset:J

    .line 75
    iput-wide p6, p0, Lru/stalker/hub/NsGithub$Piece;->size:J

    .line 76
    iput-object p8, p0, Lru/stalker/hub/NsGithub$Piece;->sha:Ljava/lang/String;

    return-void
.end method
