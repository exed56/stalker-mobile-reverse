.class public final Lorg/libtorrent4j/swig/bdecode_node$type_t;
.super Ljava/lang/Object;
.source "bdecode_node.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/swig/bdecode_node;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "type_t"
.end annotation


# static fields
.field public static final dict_t:Lorg/libtorrent4j/swig/bdecode_node$type_t;

.field public static final int_t:Lorg/libtorrent4j/swig/bdecode_node$type_t;

.field public static final list_t:Lorg/libtorrent4j/swig/bdecode_node$type_t;

.field public static final none_t:Lorg/libtorrent4j/swig/bdecode_node$type_t;

.field public static final string_t:Lorg/libtorrent4j/swig/bdecode_node$type_t;

.field private static swigNext:I

.field private static swigValues:[Lorg/libtorrent4j/swig/bdecode_node$type_t;


# instance fields
.field private final swigName:Ljava/lang/String;

.field private final swigValue:I


# direct methods
.method static constructor <clinit>()V
    .locals 6

    .line 172
    new-instance v0, Lorg/libtorrent4j/swig/bdecode_node$type_t;

    const-string v1, "none_t"

    invoke-direct {v0, v1}, Lorg/libtorrent4j/swig/bdecode_node$type_t;-><init>(Ljava/lang/String;)V

    sput-object v0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->none_t:Lorg/libtorrent4j/swig/bdecode_node$type_t;

    .line 173
    new-instance v1, Lorg/libtorrent4j/swig/bdecode_node$type_t;

    const-string v2, "dict_t"

    invoke-direct {v1, v2}, Lorg/libtorrent4j/swig/bdecode_node$type_t;-><init>(Ljava/lang/String;)V

    sput-object v1, Lorg/libtorrent4j/swig/bdecode_node$type_t;->dict_t:Lorg/libtorrent4j/swig/bdecode_node$type_t;

    .line 174
    new-instance v2, Lorg/libtorrent4j/swig/bdecode_node$type_t;

    const-string v3, "list_t"

    invoke-direct {v2, v3}, Lorg/libtorrent4j/swig/bdecode_node$type_t;-><init>(Ljava/lang/String;)V

    sput-object v2, Lorg/libtorrent4j/swig/bdecode_node$type_t;->list_t:Lorg/libtorrent4j/swig/bdecode_node$type_t;

    .line 175
    new-instance v3, Lorg/libtorrent4j/swig/bdecode_node$type_t;

    const-string v4, "string_t"

    invoke-direct {v3, v4}, Lorg/libtorrent4j/swig/bdecode_node$type_t;-><init>(Ljava/lang/String;)V

    sput-object v3, Lorg/libtorrent4j/swig/bdecode_node$type_t;->string_t:Lorg/libtorrent4j/swig/bdecode_node$type_t;

    .line 176
    new-instance v4, Lorg/libtorrent4j/swig/bdecode_node$type_t;

    const-string v5, "int_t"

    invoke-direct {v4, v5}, Lorg/libtorrent4j/swig/bdecode_node$type_t;-><init>(Ljava/lang/String;)V

    sput-object v4, Lorg/libtorrent4j/swig/bdecode_node$type_t;->int_t:Lorg/libtorrent4j/swig/bdecode_node$type_t;

    .line 212
    filled-new-array {v0, v1, v2, v3, v4}, [Lorg/libtorrent4j/swig/bdecode_node$type_t;

    move-result-object v0

    sput-object v0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigValues:[Lorg/libtorrent4j/swig/bdecode_node$type_t;

    const/4 v0, 0x0

    .line 213
    sput v0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 195
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 196
    iput-object p1, p0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigName:Ljava/lang/String;

    .line 197
    sget p1, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigNext:I

    add-int/lit8 v0, p1, 0x1

    sput v0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigNext:I

    iput p1, p0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigValue:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 201
    iput-object p1, p0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigName:Ljava/lang/String;

    .line 202
    iput p2, p0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigValue:I

    add-int/lit8 p2, p2, 0x1

    .line 203
    sput p2, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigNext:I

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Lorg/libtorrent4j/swig/bdecode_node$type_t;)V
    .locals 0

    .line 206
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 207
    iput-object p1, p0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigName:Ljava/lang/String;

    .line 208
    iget p1, p2, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigValue:I

    iput p1, p0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigValue:I

    add-int/lit8 p1, p1, 0x1

    .line 209
    sput p1, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigNext:I

    return-void
.end method

.method public static swigToEnum(I)Lorg/libtorrent4j/swig/bdecode_node$type_t;
    .locals 3

    .line 187
    sget-object v0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigValues:[Lorg/libtorrent4j/swig/bdecode_node$type_t;

    array-length v1, v0

    if-ge p0, v1, :cond_0

    if-ltz p0, :cond_0

    aget-object v0, v0, p0

    iget v1, v0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigValue:I

    if-ne v1, p0, :cond_0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    .line 189
    :goto_0
    sget-object v1, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigValues:[Lorg/libtorrent4j/swig/bdecode_node$type_t;

    array-length v2, v1

    if-ge v0, v2, :cond_2

    .line 190
    aget-object v1, v1, v0

    iget v2, v1, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigValue:I

    if-ne v2, p0, :cond_1

    return-object v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 192
    :cond_2
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "No enum "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const-class v2, Lorg/libtorrent4j/swig/bdecode_node$type_t;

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

    .line 179
    iget v0, p0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigValue:I

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 1

    .line 183
    iget-object v0, p0, Lorg/libtorrent4j/swig/bdecode_node$type_t;->swigName:Ljava/lang/String;

    return-object v0
.end method
