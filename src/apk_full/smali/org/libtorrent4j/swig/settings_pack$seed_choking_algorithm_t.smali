.class public final Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;
.super Ljava/lang/Object;
.source "settings_pack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/swig/settings_pack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "seed_choking_algorithm_t"
.end annotation


# static fields
.field public static final anti_leech:Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

.field public static final fastest_upload:Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

.field public static final round_robin:Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

.field private static swigNext:I

.field private static swigValues:[Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 634
    new-instance v0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

    const-string v1, "round_robin"

    invoke-direct {v0, v1}, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->round_robin:Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

    .line 635
    new-instance v1, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

    const-string v2, "fastest_upload"

    invoke-direct {v1, v2}, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;-><init>(Ljava/lang/String;)V

    sput-object v1, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->fastest_upload:Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

    .line 636
    new-instance v2, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

    const-string v3, "anti_leech"

    invoke-direct {v2, v3}, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;-><init>(Ljava/lang/String;)V

    sput-object v2, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->anti_leech:Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

    .line 672
    filled-new-array {v0, v1, v2}, [Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigValues:[Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

    const/4 v0, 0x0

    .line 673
    sput v0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 655
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 656
    iput-object p1, p0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigName:Ljava/lang/String;

    .line 657
    sget p1, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigNext:I

    iput p1, p0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigValue:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 660
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 661
    iput-object p1, p0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigName:Ljava/lang/String;

    .line 662
    iput p2, p0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigValue:I

    add-int/lit8 p2, p2, 0x1

    .line 663
    sput p2, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;)V
    .locals 0

    .line 666
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 667
    iput-object p1, p0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigName:Ljava/lang/String;

    .line 668
    iget p1, p2, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigValue:I

    iput p1, p0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    .line 669
    sput p1, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigNext:I

    return-void
.end method

.method public static swigToEnum(I)Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;
    .locals 3

    .line 647
    sget-object v0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigValues:[Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    if-ltz p0, :cond_0

    aget-object v0, v0, p0

    iget v1, v0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigValue:I

    if-ne v1, p0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 649
    :goto_0
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigValues:[Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 650
    aget-object v1, v1, v0

    iget v2, v1, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigValue:I

    if-ne v2, p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 652
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No enum "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;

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

    .line 639
    iget v0, p0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 643
    iget-object v0, p0, Lorg/libtorrent4j/swig/settings_pack$seed_choking_algorithm_t;->swigName:Ljava/lang/String;

    return-object v0
.end method
