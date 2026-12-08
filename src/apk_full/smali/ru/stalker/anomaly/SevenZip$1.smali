.class Lru/stalker/anomaly/SevenZip$1;
.super Ljava/lang/Object;
.source "SevenZip.java"

# interfaces
.implements Lru/stalker/anomaly/SevenZip$FolderSink;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SevenZip;->read(Lru/stalker/anomaly/SevenZip$Ranges;)Lru/stalker/anomaly/SevenZip;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$out:Ljava/io/ByteArrayOutputStream;


# direct methods
.method constructor <init>(Ljava/io/ByteArrayOutputStream;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 415
    iput-object p1, p0, Lru/stalker/anomaly/SevenZip$1;->val$out:Ljava/io/ByteArrayOutputStream;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public checkpoint(JJ)V
    .locals 0

    return-void
.end method

.method public data([BII)V
    .locals 1

    .line 416
    iget-object v0, p0, Lru/stalker/anomaly/SevenZip$1;->val$out:Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0, p1, p2, p3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    return-void
.end method
