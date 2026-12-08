package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class dht_lookup_vector extends AbstractList<dht_lookup> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected dht_lookup_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(dht_lookup_vector dht_lookup_vectorVar) {
        if (dht_lookup_vectorVar == null) {
            return 0L;
        }
        return dht_lookup_vectorVar.swigCPtr;
    }

    protected static long swigRelease(dht_lookup_vector dht_lookup_vectorVar) {
        if (dht_lookup_vectorVar == null) {
            return 0L;
        }
        if (!dht_lookup_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = dht_lookup_vectorVar.swigCPtr;
        dht_lookup_vectorVar.swigCMemOwn = false;
        dht_lookup_vectorVar.delete();
        return j;
    }

    protected void finalize() {
        delete();
    }

    public synchronized void delete() {
        long j = this.swigCPtr;
        if (j != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_dht_lookup_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public dht_lookup_vector(dht_lookup[] dht_lookupVarArr) {
        this();
        doReserve(dht_lookupVarArr.length);
        for (dht_lookup dht_lookupVar : dht_lookupVarArr) {
            doAdd(dht_lookupVar);
        }
    }

    public dht_lookup_vector(Iterable<dht_lookup> iterable) {
        this();
        Iterator<dht_lookup> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public dht_lookup get(int i) {
        return doGet(i);
    }

    @Override // java.util.AbstractList, java.util.List
    public dht_lookup set(int i, dht_lookup dht_lookupVar) {
        return doSet(i, dht_lookupVar);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(dht_lookup dht_lookupVar) {
        this.modCount++;
        doAdd(dht_lookupVar);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, dht_lookup dht_lookupVar) {
        this.modCount++;
        doAdd(i, dht_lookupVar);
    }

    @Override // java.util.AbstractList, java.util.List
    public dht_lookup remove(int i) {
        this.modCount++;
        return doRemove(i);
    }

    @Override // java.util.AbstractList
    protected void removeRange(int i, int i2) {
        this.modCount++;
        doRemoveRange(i, i2);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public int size() {
        return doSize();
    }

    public int capacity() {
        return doCapacity();
    }

    public void reserve(int i) {
        doReserve(i);
    }

    public dht_lookup_vector() {
        this(libtorrent_jni.new_dht_lookup_vector__SWIG_0(), true);
    }

    public dht_lookup_vector(dht_lookup_vector dht_lookup_vectorVar) {
        this(libtorrent_jni.new_dht_lookup_vector__SWIG_1(getCPtr(dht_lookup_vectorVar), dht_lookup_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.dht_lookup_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.dht_lookup_vector_clear(this.swigCPtr, this);
    }

    public dht_lookup_vector(int i, dht_lookup dht_lookupVar) {
        this(libtorrent_jni.new_dht_lookup_vector__SWIG_2(i, dht_lookup.getCPtr(dht_lookupVar), dht_lookupVar), true);
    }

    private int doCapacity() {
        return libtorrent_jni.dht_lookup_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.dht_lookup_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.dht_lookup_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(dht_lookup dht_lookupVar) {
        libtorrent_jni.dht_lookup_vector_doAdd__SWIG_0(this.swigCPtr, this, dht_lookup.getCPtr(dht_lookupVar), dht_lookupVar);
    }

    private void doAdd(int i, dht_lookup dht_lookupVar) {
        libtorrent_jni.dht_lookup_vector_doAdd__SWIG_1(this.swigCPtr, this, i, dht_lookup.getCPtr(dht_lookupVar), dht_lookupVar);
    }

    private dht_lookup doRemove(int i) {
        return new dht_lookup(libtorrent_jni.dht_lookup_vector_doRemove(this.swigCPtr, this, i), true);
    }

    private dht_lookup doGet(int i) {
        return new dht_lookup(libtorrent_jni.dht_lookup_vector_doGet(this.swigCPtr, this, i), false);
    }

    private dht_lookup doSet(int i, dht_lookup dht_lookupVar) {
        return new dht_lookup(libtorrent_jni.dht_lookup_vector_doSet(this.swigCPtr, this, i, dht_lookup.getCPtr(dht_lookupVar), dht_lookupVar), true);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.dht_lookup_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
