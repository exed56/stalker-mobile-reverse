package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class file_slice_vector extends AbstractList<file_slice> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected file_slice_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(file_slice_vector file_slice_vectorVar) {
        if (file_slice_vectorVar == null) {
            return 0L;
        }
        return file_slice_vectorVar.swigCPtr;
    }

    protected static long swigRelease(file_slice_vector file_slice_vectorVar) {
        if (file_slice_vectorVar == null) {
            return 0L;
        }
        if (!file_slice_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = file_slice_vectorVar.swigCPtr;
        file_slice_vectorVar.swigCMemOwn = false;
        file_slice_vectorVar.delete();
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
                libtorrent_jni.delete_file_slice_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public file_slice_vector(file_slice[] file_sliceVarArr) {
        this();
        doReserve(file_sliceVarArr.length);
        for (file_slice file_sliceVar : file_sliceVarArr) {
            doAdd(file_sliceVar);
        }
    }

    public file_slice_vector(Iterable<file_slice> iterable) {
        this();
        Iterator<file_slice> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public file_slice get(int i) {
        return doGet(i);
    }

    @Override // java.util.AbstractList, java.util.List
    public file_slice set(int i, file_slice file_sliceVar) {
        return doSet(i, file_sliceVar);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(file_slice file_sliceVar) {
        this.modCount++;
        doAdd(file_sliceVar);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, file_slice file_sliceVar) {
        this.modCount++;
        doAdd(i, file_sliceVar);
    }

    @Override // java.util.AbstractList, java.util.List
    public file_slice remove(int i) {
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

    public file_slice_vector() {
        this(libtorrent_jni.new_file_slice_vector__SWIG_0(), true);
    }

    public file_slice_vector(file_slice_vector file_slice_vectorVar) {
        this(libtorrent_jni.new_file_slice_vector__SWIG_1(getCPtr(file_slice_vectorVar), file_slice_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.file_slice_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.file_slice_vector_clear(this.swigCPtr, this);
    }

    public file_slice_vector(int i, file_slice file_sliceVar) {
        this(libtorrent_jni.new_file_slice_vector__SWIG_2(i, file_slice.getCPtr(file_sliceVar), file_sliceVar), true);
    }

    private int doCapacity() {
        return libtorrent_jni.file_slice_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.file_slice_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.file_slice_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(file_slice file_sliceVar) {
        libtorrent_jni.file_slice_vector_doAdd__SWIG_0(this.swigCPtr, this, file_slice.getCPtr(file_sliceVar), file_sliceVar);
    }

    private void doAdd(int i, file_slice file_sliceVar) {
        libtorrent_jni.file_slice_vector_doAdd__SWIG_1(this.swigCPtr, this, i, file_slice.getCPtr(file_sliceVar), file_sliceVar);
    }

    private file_slice doRemove(int i) {
        return new file_slice(libtorrent_jni.file_slice_vector_doRemove(this.swigCPtr, this, i), true);
    }

    private file_slice doGet(int i) {
        return new file_slice(libtorrent_jni.file_slice_vector_doGet(this.swigCPtr, this, i), false);
    }

    private file_slice doSet(int i, file_slice file_sliceVar) {
        return new file_slice(libtorrent_jni.file_slice_vector_doSet(this.swigCPtr, this, i, file_slice.getCPtr(file_sliceVar), file_sliceVar), true);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.file_slice_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
