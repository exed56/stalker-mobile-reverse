.class public final Lorg/libtorrent4j/swig/torrent_status$state_t;
.super Ljava/lang/Object;
.source "torrent_status.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/swig/torrent_status;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "state_t"
.end annotation


# static fields
.field public static final checking_files:Lorg/libtorrent4j/swig/torrent_status$state_t;

.field public static final checking_resume_data:Lorg/libtorrent4j/swig/torrent_status$state_t;

.field public static final downloading:Lorg/libtorrent4j/swig/torrent_status$state_t;

.field public static final downloading_metadata:Lorg/libtorrent4j/swig/torrent_status$state_t;

.field public static final finished:Lorg/libtorrent4j/swig/torrent_status$state_t;

.field public static final seeding:Lorg/libtorrent4j/swig/torrent_status$state_t;

.field private static swigNext:I

.field private static swigValues:[Lorg/libtorrent4j/swig/torrent_status$state_t;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 602
    new-instance v0, Lorg/libtorrent4j/swig/torrent_status$state_t;

    const-string v1, "checking_files"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->torrent_status_checking_files_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/libtorrent4j/swig/torrent_status$state_t;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/libtorrent4j/swig/torrent_status$state_t;->checking_files:Lorg/libtorrent4j/swig/torrent_status$state_t;

    .line 603
    new-instance v1, Lorg/libtorrent4j/swig/torrent_status$state_t;

    const-string v2, "downloading_metadata"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->torrent_status_downloading_metadata_get()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lorg/libtorrent4j/swig/torrent_status$state_t;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/libtorrent4j/swig/torrent_status$state_t;->downloading_metadata:Lorg/libtorrent4j/swig/torrent_status$state_t;

    .line 604
    new-instance v2, Lorg/libtorrent4j/swig/torrent_status$state_t;

    const-string v3, "downloading"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->torrent_status_downloading_get()I

    move-result v4

    invoke-direct {v2, v3, v4}, Lorg/libtorrent4j/swig/torrent_status$state_t;-><init>(Ljava/lang/String;I)V

    sput-object v2, Lorg/libtorrent4j/swig/torrent_status$state_t;->downloading:Lorg/libtorrent4j/swig/torrent_status$state_t;

    .line 605
    new-instance v3, Lorg/libtorrent4j/swig/torrent_status$state_t;

    const-string v4, "finished"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->torrent_status_finished_get()I

    move-result v5

    invoke-direct {v3, v4, v5}, Lorg/libtorrent4j/swig/torrent_status$state_t;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lorg/libtorrent4j/swig/torrent_status$state_t;->finished:Lorg/libtorrent4j/swig/torrent_status$state_t;

    .line 606
    new-instance v4, Lorg/libtorrent4j/swig/torrent_status$state_t;

    const-string v5, "seeding"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->torrent_status_seeding_get()I

    move-result v6

    invoke-direct {v4, v5, v6}, Lorg/libtorrent4j/swig/torrent_status$state_t;-><init>(Ljava/lang/String;I)V

    sput-object v4, Lorg/libtorrent4j/swig/torrent_status$state_t;->seeding:Lorg/libtorrent4j/swig/torrent_status$state_t;

    .line 607
    new-instance v5, Lorg/libtorrent4j/swig/torrent_status$state_t;

    const-string v6, "checking_resume_data"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->torrent_status_checking_resume_data_get()I

    move-result v7

    invoke-direct {v5, v6, v7}, Lorg/libtorrent4j/swig/torrent_status$state_t;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lorg/libtorrent4j/swig/torrent_status$state_t;->checking_resume_data:Lorg/libtorrent4j/swig/torrent_status$state_t;

    .line 643
    filled-new-array/range {v0 .. v5}, [Lorg/libtorrent4j/swig/torrent_status$state_t;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValues:[Lorg/libtorrent4j/swig/torrent_status$state_t;

    const/4 v0, 0x0

    .line 644
    sput v0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 626
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 627
    iput-object p1, p0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigName:Ljava/lang/String;

    .line 628
    sget p1, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigNext:I

    iput p1, p0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValue:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 631
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 632
    iput-object p1, p0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigName:Ljava/lang/String;

    .line 633
    iput p2, p0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValue:I

    add-int/lit8 p2, p2, 0x1

    .line 634
    sput p2, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/libtorrent4j/swig/torrent_status$state_t;)V
    .locals 0

    .line 637
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 638
    iput-object p1, p0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigName:Ljava/lang/String;

    .line 639
    iget p1, p2, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValue:I

    iput p1, p0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    .line 640
    sput p1, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigNext:I

    return-void
.end method

.method public static swigToEnum(I)Lorg/libtorrent4j/swig/torrent_status$state_t;
    .locals 3

    .line 618
    sget-object v0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValues:[Lorg/libtorrent4j/swig/torrent_status$state_t;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    if-ltz p0, :cond_0

    aget-object v0, v0, p0

    iget v1, v0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValue:I

    if-ne v1, p0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 620
    :goto_0
    sget-object v1, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValues:[Lorg/libtorrent4j/swig/torrent_status$state_t;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 621
    aget-object v1, v1, v0

    iget v2, v1, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValue:I

    if-ne v2, p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 623
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No enum "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/libtorrent4j/swig/torrent_status$state_t;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " with value "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final swigValue()I
    .locals 1

    .line 610
    iget v0, p0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 614
    iget-object v0, p0, Lorg/libtorrent4j/swig/torrent_status$state_t;->swigName:Ljava/lang/String;

    return-object v0
.end method
