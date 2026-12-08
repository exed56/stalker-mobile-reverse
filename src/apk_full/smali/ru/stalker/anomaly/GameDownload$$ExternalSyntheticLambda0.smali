.class public final synthetic Lru/stalker/anomaly/GameDownload$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SevenZip$Ranges;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/GameDownload;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GameDownload$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/GameDownload;

    iput-object p2, p0, Lru/stalker/anomaly/GameDownload$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final open(JJ)Ljava/io/InputStream;
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/GameDownload;

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    move-wide v2, p1

    move-wide v4, p3

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/GameDownload;->lambda$download7z$0$ru-stalker-anomaly-GameDownload(Ljava/lang/String;JJ)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method
