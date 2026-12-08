.class public final Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;
.super Ljava/lang/Object;
.source "settings_pack.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/swig/settings_pack;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "choking_algorithm_t"
.end annotation


# static fields
.field public static final fixed_slots_choker:Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

.field public static final rate_based_choker:Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

.field private static swigNext:I

.field private static swigValues:[Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 4

    .line 590
    new-instance v0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

    const-string v1, "fixed_slots_choker"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->settings_pack_fixed_slots_choker_get()I

    move-result v2

    invoke-direct {v0, v1, v2}, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->fixed_slots_choker:Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

    .line 591
    new-instance v1, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

    const-string v2, "rate_based_choker"

    invoke-static {}, Lorg/libtorrent4j/swig/libtorrent_jni;->settings_pack_rate_based_choker_get()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->rate_based_choker:Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

    .line 627
    filled-new-array {v0, v1}, [Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigValues:[Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

    const/4 v0, 0x0

    .line 628
    sput v0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 610
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 611
    iput-object p1, p0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigName:Ljava/lang/String;

    .line 612
    sget p1, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigNext:I

    iput p1, p0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigValue:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 615
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 616
    iput-object p1, p0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigName:Ljava/lang/String;

    .line 617
    iput p2, p0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigValue:I

    add-int/lit8 p2, p2, 0x1

    .line 618
    sput p2, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;)V
    .locals 0

    .line 621
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 622
    iput-object p1, p0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigName:Ljava/lang/String;

    .line 623
    iget p1, p2, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigValue:I

    iput p1, p0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    .line 624
    sput p1, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigNext:I

    return-void
.end method

.method public static swigToEnum(I)Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;
    .locals 3

    .line 602
    sget-object v0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigValues:[Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    if-ltz p0, :cond_0

    aget-object v0, v0, p0

    iget v1, v0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigValue:I

    if-ne v1, p0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 604
    :goto_0
    sget-object v1, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigValues:[Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 605
    aget-object v1, v1, v0

    iget v2, v1, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigValue:I

    if-ne v2, p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 607
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No enum "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;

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

    .line 594
    iget v0, p0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 598
    iget-object v0, p0, Lorg/libtorrent4j/swig/settings_pack$choking_algorithm_t;->swigName:Ljava/lang/String;

    return-object v0
.end method
