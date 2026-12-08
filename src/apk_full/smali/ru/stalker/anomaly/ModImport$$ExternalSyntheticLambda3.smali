.class public final synthetic Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SevenZip$Ranges;


# instance fields
.field public final synthetic f$0:Ljava/nio/channels/FileChannel;


# direct methods
.method public synthetic constructor <init>(Ljava/nio/channels/FileChannel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda3;->f$0:Ljava/nio/channels/FileChannel;

    return-void
.end method


# virtual methods
.method public final open(JJ)Ljava/io/InputStream;
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ModImport$$ExternalSyntheticLambda3;->f$0:Ljava/nio/channels/FileChannel;

    invoke-static {v0, p1, p2, p3, p4}, Lru/stalker/anomaly/ModImport;->lambda$read7z$0(Ljava/nio/channels/FileChannel;JJ)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method
