.class final Lorg/libtorrent4j/Entry$EntryMap;
.super Ljava/util/AbstractMap;
.source "Entry.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/Entry;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "EntryMap"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractMap<",
        "Ljava/lang/String;",
        "Lorg/libtorrent4j/Entry;",
        ">;"
    }
.end annotation


# instance fields
.field private final m:Lorg/libtorrent4j/swig/boost_string_entry_map;


# direct methods
.method public constructor <init>(Lorg/libtorrent4j/swig/boost_string_entry_map;)V
    .locals 0

    .line 176
    invoke-direct {p0}, Ljava/util/AbstractMap;-><init>()V

    .line 177
    iput-object p1, p0, Lorg/libtorrent4j/Entry$EntryMap;->m:Lorg/libtorrent4j/swig/boost_string_entry_map;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    .line 200
    iget-object v0, p0, Lorg/libtorrent4j/Entry$EntryMap;->m:Lorg/libtorrent4j/swig/boost_string_entry_map;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/boost_string_entry_map;->clear()V

    return-void
.end method

.method public containsKey(Ljava/lang/Object;)Z
    .locals 1

    .line 205
    iget-object v0, p0, Lorg/libtorrent4j/Entry$EntryMap;->m:Lorg/libtorrent4j/swig/boost_string_entry_map;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lorg/libtorrent4j/swig/boost_string_entry_map;->contains(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method

.method public entrySet()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "Ljava/lang/String;",
            "Lorg/libtorrent4j/Entry;",
            ">;>;"
        }
    .end annotation

    .line 220
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public bridge synthetic get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000
        }
        names = {
            null
        }
    .end annotation

    .line 172
    invoke-virtual {p0, p1}, Lorg/libtorrent4j/Entry$EntryMap;->get(Ljava/lang/Object;)Lorg/libtorrent4j/Entry;

    move-result-object p1

    return-object p1
.end method

.method public get(Ljava/lang/Object;)Lorg/libtorrent4j/Entry;
    .locals 2

    .line 182
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 183
    iget-object v1, p0, Lorg/libtorrent4j/Entry$EntryMap;->m:Lorg/libtorrent4j/swig/boost_string_entry_map;

    invoke-virtual {v1, v0}, Lorg/libtorrent4j/swig/boost_string_entry_map;->contains(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lorg/libtorrent4j/Entry;

    iget-object v1, p0, Lorg/libtorrent4j/Entry$EntryMap;->m:Lorg/libtorrent4j/swig/boost_string_entry_map;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lorg/libtorrent4j/swig/boost_string_entry_map;->get(Ljava/lang/String;)Lorg/libtorrent4j/swig/entry;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/libtorrent4j/Entry;-><init>(Lorg/libtorrent4j/swig/entry;)V

    return-object v0

    :cond_0
    const/4 p1, 0x0

    return-object p1
.end method

.method public isEmpty()Z
    .locals 1

    .line 210
    iget-object v0, p0, Lorg/libtorrent4j/Entry$EntryMap;->m:Lorg/libtorrent4j/swig/boost_string_entry_map;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/boost_string_entry_map;->empty()Z

    move-result v0

    return v0
.end method

.method public keySet()Ljava/util/Set;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 215
    new-instance v0, Ljava/util/HashSet;

    iget-object v1, p0, Lorg/libtorrent4j/Entry$EntryMap;->m:Lorg/libtorrent4j/swig/boost_string_entry_map;

    invoke-virtual {v1}, Lorg/libtorrent4j/swig/boost_string_entry_map;->keys()Lorg/libtorrent4j/swig/string_vector;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public bridge synthetic put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x1000,
            0x1000
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 172
    check-cast p1, Ljava/lang/String;

    check-cast p2, Lorg/libtorrent4j/Entry;

    invoke-virtual {p0, p1, p2}, Lorg/libtorrent4j/Entry$EntryMap;->put(Ljava/lang/String;Lorg/libtorrent4j/Entry;)Lorg/libtorrent4j/Entry;

    move-result-object p1

    return-object p1
.end method

.method public put(Ljava/lang/String;Lorg/libtorrent4j/Entry;)Lorg/libtorrent4j/Entry;
    .locals 2

    .line 188
    invoke-virtual {p0, p1}, Lorg/libtorrent4j/Entry$EntryMap;->get(Ljava/lang/Object;)Lorg/libtorrent4j/Entry;

    move-result-object v0

    .line 189
    iget-object v1, p0, Lorg/libtorrent4j/Entry$EntryMap;->m:Lorg/libtorrent4j/swig/boost_string_entry_map;

    invoke-virtual {p2}, Lorg/libtorrent4j/Entry;->swig()Lorg/libtorrent4j/swig/entry;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Lorg/libtorrent4j/swig/boost_string_entry_map;->put(Ljava/lang/String;Lorg/libtorrent4j/swig/entry;)V

    return-object v0
.end method

.method public size()I
    .locals 2

    .line 195
    iget-object v0, p0, Lorg/libtorrent4j/Entry$EntryMap;->m:Lorg/libtorrent4j/swig/boost_string_entry_map;

    invoke-virtual {v0}, Lorg/libtorrent4j/swig/boost_string_entry_map;->size()J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method
