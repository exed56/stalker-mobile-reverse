package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class partial_piece_info_vector extends AbstractList<partial_piece_info> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected partial_piece_info_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(partial_piece_info_vector partial_piece_info_vectorVar) {
        if (partial_piece_info_vectorVar == null) {
            return 0L;
        }
        return partial_piece_info_vectorVar.swigCPtr;
    }

    protected static long swigRelease(partial_piece_info_vector partial_piece_info_vectorVar) {
        if (partial_piece_info_vectorVar == null) {
            return 0L;
        }
        if (!partial_piece_info_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = partial_piece_info_vectorVar.swigCPtr;
        partial_piece_info_vectorVar.swigCMemOwn = false;
        partial_piece_info_vectorVar.delete();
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
                libtorrent_jni.delete_partial_piece_info_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public partial_piece_info_vector(partial_piece_info[] partial_piece_infoVarArr) {
        this();
        doReserve(partial_piece_infoVarArr.length);
        for (partial_piece_info partial_piece_infoVar : partial_piece_infoVarArr) {
            doAdd(partial_piece_infoVar);
        }
    }

    public partial_piece_info_vector(Iterable<partial_piece_info> iterable) {
        this();
        Iterator<partial_piece_info> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public partial_piece_info get(int i) {
        return doGet(i);
    }

    @Override // java.util.AbstractList, java.util.List
    public partial_piece_info set(int i, partial_piece_info partial_piece_infoVar) {
        return doSet(i, partial_piece_infoVar);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(partial_piece_info partial_piece_infoVar) {
        this.modCount++;
        doAdd(partial_piece_infoVar);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, partial_piece_info partial_piece_infoVar) {
        this.modCount++;
        doAdd(i, partial_piece_infoVar);
    }

    @Override // java.util.AbstractList, java.util.List
    public partial_piece_info remove(int i) {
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

    public partial_piece_info_vector() {
        this(libtorrent_jni.new_partial_piece_info_vector__SWIG_0(), true);
    }

    public partial_piece_info_vector(partial_piece_info_vector partial_piece_info_vectorVar) {
        this(libtorrent_jni.new_partial_piece_info_vector__SWIG_1(getCPtr(partial_piece_info_vectorVar), partial_piece_info_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.partial_piece_info_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.partial_piece_info_vector_clear(this.swigCPtr, this);
    }

    public partial_piece_info_vector(int i, partial_piece_info partial_piece_infoVar) {
        this(libtorrent_jni.new_partial_piece_info_vector__SWIG_2(i, partial_piece_info.getCPtr(partial_piece_infoVar), partial_piece_infoVar), true);
    }

    private int doCapacity() {
        return libtorrent_jni.partial_piece_info_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.partial_piece_info_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.partial_piece_info_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(partial_piece_info partial_piece_infoVar) {
        libtorrent_jni.partial_piece_info_vector_doAdd__SWIG_0(this.swigCPtr, this, partial_piece_info.getCPtr(partial_piece_infoVar), partial_piece_infoVar);
    }

    private void doAdd(int i, partial_piece_info partial_piece_infoVar) {
        libtorrent_jni.partial_piece_info_vector_doAdd__SWIG_1(this.swigCPtr, this, i, partial_piece_info.getCPtr(partial_piece_infoVar), partial_piece_infoVar);
    }

    private partial_piece_info doRemove(int i) {
        return new partial_piece_info(libtorrent_jni.partial_piece_info_vector_doRemove(this.swigCPtr, this, i), true);
    }

    private partial_piece_info doGet(int i) {
        return new partial_piece_info(libtorrent_jni.partial_piece_info_vector_doGet(this.swigCPtr, this, i), false);
    }

    private partial_piece_info doSet(int i, partial_piece_info partial_piece_infoVar) {
        return new partial_piece_info(libtorrent_jni.partial_piece_info_vector_doSet(this.swigCPtr, this, i, partial_piece_info.getCPtr(partial_piece_infoVar), partial_piece_infoVar), true);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.partial_piece_info_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
