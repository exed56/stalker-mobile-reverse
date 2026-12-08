package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class int64_vector extends AbstractList<Long> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected int64_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(int64_vector int64_vectorVar) {
        if (int64_vectorVar == null) {
            return 0L;
        }
        return int64_vectorVar.swigCPtr;
    }

    protected static long swigRelease(int64_vector int64_vectorVar) {
        if (int64_vectorVar == null) {
            return 0L;
        }
        if (!int64_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = int64_vectorVar.swigCPtr;
        int64_vectorVar.swigCMemOwn = false;
        int64_vectorVar.delete();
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
                libtorrent_jni.delete_int64_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public int64_vector(long[] jArr) {
        this();
        doReserve(jArr.length);
        for (long j : jArr) {
            doAdd(j);
        }
    }

    public int64_vector(Iterable<Long> iterable) {
        this();
        Iterator<Long> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next().longValue());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public Long get(int i) {
        return Long.valueOf(doGet(i));
    }

    @Override // java.util.AbstractList, java.util.List
    public Long set(int i, Long l) {
        return Long.valueOf(doSet(i, l.longValue()));
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(Long l) {
        this.modCount++;
        doAdd(l.longValue());
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, Long l) {
        this.modCount++;
        doAdd(i, l.longValue());
    }

    @Override // java.util.AbstractList, java.util.List
    public Long remove(int i) {
        this.modCount++;
        return Long.valueOf(doRemove(i));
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

    public int64_vector() {
        this(libtorrent_jni.new_int64_vector__SWIG_0(), true);
    }

    public int64_vector(int64_vector int64_vectorVar) {
        this(libtorrent_jni.new_int64_vector__SWIG_1(getCPtr(int64_vectorVar), int64_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.int64_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.int64_vector_clear(this.swigCPtr, this);
    }

    public int64_vector(int i, long j) {
        this(libtorrent_jni.new_int64_vector__SWIG_2(i, j), true);
    }

    private int doCapacity() {
        return libtorrent_jni.int64_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.int64_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.int64_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(long j) {
        libtorrent_jni.int64_vector_doAdd__SWIG_0(this.swigCPtr, this, j);
    }

    private void doAdd(int i, long j) {
        libtorrent_jni.int64_vector_doAdd__SWIG_1(this.swigCPtr, this, i, j);
    }

    private long doRemove(int i) {
        return libtorrent_jni.int64_vector_doRemove(this.swigCPtr, this, i);
    }

    private long doGet(int i) {
        return libtorrent_jni.int64_vector_doGet(this.swigCPtr, this, i);
    }

    private long doSet(int i, long j) {
        return libtorrent_jni.int64_vector_doSet(this.swigCPtr, this, i, j);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.int64_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
