.class final Lru/stalker/anomaly/GameDownload$HttpError;
.super Ljava/io/IOException;
.source "GameDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/GameDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HttpError"
.end annotation


# instance fields
.field final code:I


# direct methods
.method constructor <init>(ILjava/lang/String;)V
    .locals 1

    .line 1124
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p0, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    .line 1125
    iput p1, p0, Lru/stalker/anomaly/GameDownload$HttpError;->code:I

    return-void
.end method
