package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class sha256_hash_vector extends AbstractList<sha256_hash> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected sha256_hash_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(sha256_hash_vector sha256_hash_vectorVar) {
        if (sha256_hash_vectorVar == null) {
            return 0L;
        }
        return sha256_hash_vectorVar.swigCPtr;
    }

    protected static long swigRelease(sha256_hash_vector sha256_hash_vectorVar) {
        if (sha256_hash_vectorVar == null) {
            return 0L;
        }
        if (!sha256_hash_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = sha256_hash_vectorVar.swigCPtr;
        sha256_hash_vectorVar.swigCMemOwn = false;
        sha256_hash_vectorVar.delete();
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
                libtorrent_jni.delete_sha256_hash_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public sha256_hash_vector(sha256_hash[] sha256_hashVarArr) {
        this();
        doReserve(sha256_hashVarArr.length);
        for (sha256_hash sha256_hashVar : sha256_hashVarArr) {
            doAdd(sha256_hashVar);
        }
    }

    public sha256_hash_vector(Iterable<sha256_hash> iterable) {
        this();
        Iterator<sha256_hash> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public sha256_hash get(int i) {
        return doGet(i);
    }

    @Override // java.util.AbstractList, java.util.List
    public sha256_hash set(int i, sha256_hash sha256_hashVar) {
        return doSet(i, sha256_hashVar);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(sha256_hash sha256_hashVar) {
        this.modCount++;
        doAdd(sha256_hashVar);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, sha256_hash sha256_hashVar) {
        this.modCount++;
        doAdd(i, sha256_hashVar);
    }

    @Override // java.util.AbstractList, java.util.List
    public sha256_hash remove(int i) {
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

    public sha256_hash_vector() {
        this(libtorrent_jni.new_sha256_hash_vector__SWIG_0(), true);
    }

    public sha256_hash_vector(sha256_hash_vector sha256_hash_vectorVar) {
        this(libtorrent_jni.new_sha256_hash_vector__SWIG_1(getCPtr(sha256_hash_vectorVar), sha256_hash_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.sha256_hash_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.sha256_hash_vector_clear(this.swigCPtr, this);
    }

    public sha256_hash_vector(int i, sha256_hash sha256_hashVar) {
        this(libtorrent_jni.new_sha256_hash_vector__SWIG_2(i, sha256_hash.getCPtr(sha256_hashVar), sha256_hashVar), true);
    }

    private int doCapacity() {
        return libtorrent_jni.sha256_hash_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.sha256_hash_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.sha256_hash_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(sha256_hash sha256_hashVar) {
        libtorrent_jni.sha256_hash_vector_doAdd__SWIG_0(this.swigCPtr, this, sha256_hash.getCPtr(sha256_hashVar), sha256_hashVar);
    }

    private void doAdd(int i, sha256_hash sha256_hashVar) {
        libtorrent_jni.sha256_hash_vector_doAdd__SWIG_1(this.swigCPtr, this, i, sha256_hash.getCPtr(sha256_hashVar), sha256_hashVar);
    }

    private sha256_hash doRemove(int i) {
        return new sha256_hash(libtorrent_jni.sha256_hash_vector_doRemove(this.swigCPtr, this, i), true);
    }

    private sha256_hash doGet(int i) {
        return new sha256_hash(libtorrent_jni.sha256_hash_vector_doGet(this.swigCPtr, this, i), false);
    }

    private sha256_hash doSet(int i, sha256_hash sha256_hashVar) {
        return new sha256_hash(libtorrent_jni.sha256_hash_vector_doSet(this.swigCPtr, this, i, sha256_hash.getCPtr(sha256_hashVar), sha256_hashVar), true);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.sha256_hash_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
