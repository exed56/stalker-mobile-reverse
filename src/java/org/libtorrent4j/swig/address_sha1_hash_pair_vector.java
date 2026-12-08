package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class address_sha1_hash_pair_vector extends AbstractList<address_sha1_hash_pair> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected address_sha1_hash_pair_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(address_sha1_hash_pair_vector address_sha1_hash_pair_vectorVar) {
        if (address_sha1_hash_pair_vectorVar == null) {
            return 0L;
        }
        return address_sha1_hash_pair_vectorVar.swigCPtr;
    }

    protected static long swigRelease(address_sha1_hash_pair_vector address_sha1_hash_pair_vectorVar) {
        if (address_sha1_hash_pair_vectorVar == null) {
            return 0L;
        }
        if (!address_sha1_hash_pair_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = address_sha1_hash_pair_vectorVar.swigCPtr;
        address_sha1_hash_pair_vectorVar.swigCMemOwn = false;
        address_sha1_hash_pair_vectorVar.delete();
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
                libtorrent_jni.delete_address_sha1_hash_pair_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public address_sha1_hash_pair_vector(address_sha1_hash_pair[] address_sha1_hash_pairVarArr) {
        this();
        doReserve(address_sha1_hash_pairVarArr.length);
        for (address_sha1_hash_pair address_sha1_hash_pairVar : address_sha1_hash_pairVarArr) {
            doAdd(address_sha1_hash_pairVar);
        }
    }

    public address_sha1_hash_pair_vector(Iterable<address_sha1_hash_pair> iterable) {
        this();
        Iterator<address_sha1_hash_pair> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public address_sha1_hash_pair get(int i) {
        return doGet(i);
    }

    @Override // java.util.AbstractList, java.util.List
    public address_sha1_hash_pair set(int i, address_sha1_hash_pair address_sha1_hash_pairVar) {
        return doSet(i, address_sha1_hash_pairVar);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(address_sha1_hash_pair address_sha1_hash_pairVar) {
        this.modCount++;
        doAdd(address_sha1_hash_pairVar);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, address_sha1_hash_pair address_sha1_hash_pairVar) {
        this.modCount++;
        doAdd(i, address_sha1_hash_pairVar);
    }

    @Override // java.util.AbstractList, java.util.List
    public address_sha1_hash_pair remove(int i) {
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

    public address_sha1_hash_pair_vector() {
        this(libtorrent_jni.new_address_sha1_hash_pair_vector__SWIG_0(), true);
    }

    public address_sha1_hash_pair_vector(address_sha1_hash_pair_vector address_sha1_hash_pair_vectorVar) {
        this(libtorrent_jni.new_address_sha1_hash_pair_vector__SWIG_1(getCPtr(address_sha1_hash_pair_vectorVar), address_sha1_hash_pair_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.address_sha1_hash_pair_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.address_sha1_hash_pair_vector_clear(this.swigCPtr, this);
    }

    public address_sha1_hash_pair_vector(int i, address_sha1_hash_pair address_sha1_hash_pairVar) {
        this(libtorrent_jni.new_address_sha1_hash_pair_vector__SWIG_2(i, address_sha1_hash_pair.getCPtr(address_sha1_hash_pairVar), address_sha1_hash_pairVar), true);
    }

    private int doCapacity() {
        return libtorrent_jni.address_sha1_hash_pair_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.address_sha1_hash_pair_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.address_sha1_hash_pair_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(address_sha1_hash_pair address_sha1_hash_pairVar) {
        libtorrent_jni.address_sha1_hash_pair_vector_doAdd__SWIG_0(this.swigCPtr, this, address_sha1_hash_pair.getCPtr(address_sha1_hash_pairVar), address_sha1_hash_pairVar);
    }

    private void doAdd(int i, address_sha1_hash_pair address_sha1_hash_pairVar) {
        libtorrent_jni.address_sha1_hash_pair_vector_doAdd__SWIG_1(this.swigCPtr, this, i, address_sha1_hash_pair.getCPtr(address_sha1_hash_pairVar), address_sha1_hash_pairVar);
    }

    private address_sha1_hash_pair doRemove(int i) {
        return new address_sha1_hash_pair(libtorrent_jni.address_sha1_hash_pair_vector_doRemove(this.swigCPtr, this, i), true);
    }

    private address_sha1_hash_pair doGet(int i) {
        return new address_sha1_hash_pair(libtorrent_jni.address_sha1_hash_pair_vector_doGet(this.swigCPtr, this, i), false);
    }

    private address_sha1_hash_pair doSet(int i, address_sha1_hash_pair address_sha1_hash_pairVar) {
        return new address_sha1_hash_pair(libtorrent_jni.address_sha1_hash_pair_vector_doSet(this.swigCPtr, this, i, address_sha1_hash_pair.getCPtr(address_sha1_hash_pairVar), address_sha1_hash_pairVar), true);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.address_sha1_hash_pair_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
