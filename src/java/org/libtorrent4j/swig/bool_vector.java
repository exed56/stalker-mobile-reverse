package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class bool_vector extends AbstractList<Boolean> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected bool_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(bool_vector bool_vectorVar) {
        if (bool_vectorVar == null) {
            return 0L;
        }
        return bool_vectorVar.swigCPtr;
    }

    protected static long swigRelease(bool_vector bool_vectorVar) {
        if (bool_vectorVar == null) {
            return 0L;
        }
        if (!bool_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = bool_vectorVar.swigCPtr;
        bool_vectorVar.swigCMemOwn = false;
        bool_vectorVar.delete();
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
                libtorrent_jni.delete_bool_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public bool_vector(boolean[] zArr) {
        this();
        doReserve(zArr.length);
        for (boolean z : zArr) {
            doAdd(z);
        }
    }

    public bool_vector(Iterable<Boolean> iterable) {
        this();
        Iterator<Boolean> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next().booleanValue());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public Boolean get(int i) {
        return Boolean.valueOf(doGet(i));
    }

    @Override // java.util.AbstractList, java.util.List
    public Boolean set(int i, Boolean bool) {
        return Boolean.valueOf(doSet(i, bool.booleanValue()));
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(Boolean bool) {
        this.modCount++;
        doAdd(bool.booleanValue());
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, Boolean bool) {
        this.modCount++;
        doAdd(i, bool.booleanValue());
    }

    @Override // java.util.AbstractList, java.util.List
    public Boolean remove(int i) {
        this.modCount++;
        return Boolean.valueOf(doRemove(i));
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

    public bool_vector() {
        this(libtorrent_jni.new_bool_vector__SWIG_0(), true);
    }

    public bool_vector(bool_vector bool_vectorVar) {
        this(libtorrent_jni.new_bool_vector__SWIG_1(getCPtr(bool_vectorVar), bool_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.bool_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.bool_vector_clear(this.swigCPtr, this);
    }

    public bool_vector(int i, boolean z) {
        this(libtorrent_jni.new_bool_vector__SWIG_2(i, z), true);
    }

    private int doCapacity() {
        return libtorrent_jni.bool_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.bool_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.bool_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(boolean z) {
        libtorrent_jni.bool_vector_doAdd__SWIG_0(this.swigCPtr, this, z);
    }

    private void doAdd(int i, boolean z) {
        libtorrent_jni.bool_vector_doAdd__SWIG_1(this.swigCPtr, this, i, z);
    }

    private boolean doRemove(int i) {
        return libtorrent_jni.bool_vector_doRemove(this.swigCPtr, this, i);
    }

    private boolean doGet(int i) {
        return libtorrent_jni.bool_vector_doGet(this.swigCPtr, this, i);
    }

    private boolean doSet(int i, boolean z) {
        return libtorrent_jni.bool_vector_doSet(this.swigCPtr, this, i, z);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.bool_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
