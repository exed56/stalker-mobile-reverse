package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class int_vector extends AbstractList<Integer> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected int_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(int_vector int_vectorVar) {
        if (int_vectorVar == null) {
            return 0L;
        }
        return int_vectorVar.swigCPtr;
    }

    protected static long swigRelease(int_vector int_vectorVar) {
        if (int_vectorVar == null) {
            return 0L;
        }
        if (!int_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = int_vectorVar.swigCPtr;
        int_vectorVar.swigCMemOwn = false;
        int_vectorVar.delete();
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
                libtorrent_jni.delete_int_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public int_vector(int[] iArr) {
        this();
        doReserve(iArr.length);
        for (int i : iArr) {
            doAdd(i);
        }
    }

    public int_vector(Iterable<Integer> iterable) {
        this();
        Iterator<Integer> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next().intValue());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public Integer get(int i) {
        return Integer.valueOf(doGet(i));
    }

    @Override // java.util.AbstractList, java.util.List
    public Integer set(int i, Integer num) {
        return Integer.valueOf(doSet(i, num.intValue()));
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(Integer num) {
        this.modCount++;
        doAdd(num.intValue());
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, Integer num) {
        this.modCount++;
        doAdd(i, num.intValue());
    }

    @Override // java.util.AbstractList, java.util.List
    public Integer remove(int i) {
        this.modCount++;
        return Integer.valueOf(doRemove(i));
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

    public int_vector() {
        this(libtorrent_jni.new_int_vector__SWIG_0(), true);
    }

    public int_vector(int_vector int_vectorVar) {
        this(libtorrent_jni.new_int_vector__SWIG_1(getCPtr(int_vectorVar), int_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.int_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.int_vector_clear(this.swigCPtr, this);
    }

    public int_vector(int i, int i2) {
        this(libtorrent_jni.new_int_vector__SWIG_2(i, i2), true);
    }

    private int doCapacity() {
        return libtorrent_jni.int_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.int_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.int_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(int i) {
        libtorrent_jni.int_vector_doAdd__SWIG_0(this.swigCPtr, this, i);
    }

    private void doAdd(int i, int i2) {
        libtorrent_jni.int_vector_doAdd__SWIG_1(this.swigCPtr, this, i, i2);
    }

    private int doRemove(int i) {
        return libtorrent_jni.int_vector_doRemove(this.swigCPtr, this, i);
    }

    private int doGet(int i) {
        return libtorrent_jni.int_vector_doGet(this.swigCPtr, this, i);
    }

    private int doSet(int i, int i2) {
        return libtorrent_jni.int_vector_doSet(this.swigCPtr, this, i, i2);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.int_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
