.class final Lru/stalker/anomaly/ModCheck$Finding;
.super Ljava/lang/Object;
.source "ModCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Finding"
.end annotation


# instance fields
.field final detail:Ljava/lang/String;

.field final level:I

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(ILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 41
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    iput p1, p0, Lru/stalker/anomaly/ModCheck$Finding;->level:I

    .line 43
    iput-object p2, p0, Lru/stalker/anomaly/ModCheck$Finding;->title:Ljava/lang/String;

    .line 44
    iput-object p3, p0, Lru/stalker/anomaly/ModCheck$Finding;->detail:Ljava/lang/String;

    return-void
.end method
