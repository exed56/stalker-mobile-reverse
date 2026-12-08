.class final Lorg/libtorrent4j/Entry$EntryList;
.super Ljava/util/AbstractList;
.source "Entry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/Entry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EntryList"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractList<",
        "Lorg/libtorrent4j/Entry;",
        ">;"
    }
.end annotation


# instance fields
.field private final v:Lorg/libtorrent4j/swig/entry_vector;


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/entry_vector;)V
    .locals 0

    .line 141
    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    .line 142
    iput-object p1, p0, Lorg/libtorrent4j/Entry$EntryList;->v:Lorg/libtorrent4j/swig/entry_vector;

    return-void
.end method


# virtual methods
.method public bridge synthetic add(Ljava/lang/Object;)Z
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 137
    check-cast p1, Lorg/libtorrent4j/Entry;

    invoke-virtual {p0, p1}, Lorg/libtorrent4j/Entry$EntryList;->add(Lorg/libtorrent4j/Entry;)Z

    move-result p1

    return p1
.end method

.method public add(Lorg/libtorrent4j/Entry;)Z
    .locals 1

    .line 152
    iget-object v0, p0, Lorg/libtorrent4j/Entry$EntryList;->v:Lorg/libtorrent4j/swig/entry_vector;

    invoke-virtual {p1}, Lorg/libtorrent4j/Entry;->swig()Lorg/libtorrent4j/swig/entry;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/entry_vector;->add(Lorg/libtorrent4j/swig/entry;)Z

    const/4 p1, 0x1

    return p1
.end method

.method public clear()V
    .locals 1

    .line 163
    iget-object v0, p0, Lorg/libtorrent4j/Entry$EntryList;->v:Lorg/libtorrent4j/swig/entry_vector;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/entry_vector;->clear()V

    return-void
.end method

.method public bridge synthetic get(I)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 137
    invoke-virtual {p0, p1}, Lorg/libtorrent4j/Entry$EntryList;->get(I)Lorg/libtorrent4j/Entry;

    move-result-object p1

    return-object p1
.end method

.method public get(I)Lorg/libtorrent4j/Entry;
    .locals 2

    .line 147
    new-instance v0, Lorg/libtorrent4j/Entry;

    iget-object v1, p0, Lorg/libtorrent4j/Entry$EntryList;->v:Lorg/libtorrent4j/swig/entry_vector;

    invoke-virtual {v1, p1}, Lorg/libtorrent4j/swig/entry_vector;->get(I)Lorg/libtorrent4j/swig/entry;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/libtorrent4j/Entry;-><init>(Lorg/libtorrent4j/swig/entry;)V

    return-object v0
.end method

.method public isEmpty()Z
    .locals 1

    .line 168
    iget-object v0, p0, Lorg/libtorrent4j/Entry$EntryList;->v:Lorg/libtorrent4j/swig/entry_vector;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/entry_vector;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public size()I
    .locals 1

    .line 158
    iget-object v0, p0, Lorg/libtorrent4j/Entry$EntryList;->v:Lorg/libtorrent4j/swig/entry_vector;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/entry_vector;->size()I

    move-result v0

    return v0
.end method
