.class final Lru/stalker/anomaly/LegendBanner$Big;
.super Ljava/lang/Object;
.source "LegendBanner.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LegendBanner;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Big"
.end annotation


# instance fields
.field face:Landroid/graphics/Bitmap;

.field head:Ljava/lang/String;

.field final kind:I

.field final me:Z

.field monster:Ljava/lang/String;

.field reward:I

.field sub:Ljava/lang/String;

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(IZLjava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput p1, p0, Lru/stalker/anomaly/LegendBanner$Big;->kind:I

    .line 63
    iput-boolean p2, p0, Lru/stalker/anomaly/LegendBanner$Big;->me:Z

    .line 64
    iput-object p3, p0, Lru/stalker/anomaly/LegendBanner$Big;->title:Ljava/lang/String;

    .line 65
    iput-object p4, p0, Lru/stalker/anomaly/LegendBanner$Big;->sub:Ljava/lang/String;

    .line 66
    iput p5, p0, Lru/stalker/anomaly/LegendBanner$Big;->reward:I

    return-void
.end method

.method constructor <init>(IZLjava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 70
    invoke-direct/range {p0 .. p5}, Lru/stalker/anomaly/LegendBanner$Big;-><init>(IZLjava/lang/String;Ljava/lang/String;I)V

    move-object p1, p0

    .line 71
    invoke-static {p6}, Lru/stalker/anomaly/Legends;->norm(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lru/stalker/anomaly/LegendBanner$Big;->monster:Ljava/lang/String;

    return-void
.end method
