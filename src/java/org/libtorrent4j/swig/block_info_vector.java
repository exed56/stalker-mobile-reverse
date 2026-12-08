package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class block_info_vector extends AbstractList<block_info> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected block_info_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(block_info_vector block_info_vectorVar) {
        if (block_info_vectorVar == null) {
            return 0L;
        }
        return block_info_vectorVar.swigCPtr;
    }

    protected static long swigRelease(block_info_vector block_info_vectorVar) {
        if (block_info_vectorVar == null) {
            return 0L;
        }
        if (!block_info_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = block_info_vectorVar.swigCPtr;
        block_info_vectorVar.swigCMemOwn = false;
        block_info_vectorVar.delete();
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
                libtorrent_jni.delete_block_info_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public block_info_vector(block_info[] block_infoVarArr) {
        this();
        doReserve(block_infoVarArr.length);
        for (block_info block_infoVar : block_infoVarArr) {
            doAdd(block_infoVar);
        }
    }

    public block_info_vector(Iterable<block_info> iterable) {
        this();
        Iterator<block_info> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public block_info get(int i) {
        return doGet(i);
    }

    @Override // java.util.AbstractList, java.util.List
    public block_info set(int i, block_info block_infoVar) {
        return doSet(i, block_infoVar);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(block_info block_infoVar) {
        this.modCount++;
        doAdd(block_infoVar);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, block_info block_infoVar) {
        this.modCount++;
        doAdd(i, block_infoVar);
    }

    @Override // java.util.AbstractList, java.util.List
    public block_info remove(int i) {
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

    public block_info_vector() {
        this(libtorrent_jni.new_block_info_vector__SWIG_0(), true);
    }

    public block_info_vector(block_info_vector block_info_vectorVar) {
        this(libtorrent_jni.new_block_info_vector__SWIG_1(getCPtr(block_info_vectorVar), block_info_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.block_info_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.block_info_vector_clear(this.swigCPtr, this);
    }

    public block_info_vector(int i, block_info block_infoVar) {
        this(libtorrent_jni.new_block_info_vector__SWIG_2(i, block_info.getCPtr(block_infoVar), block_infoVar), true);
    }

    private int doCapacity() {
        return libtorrent_jni.block_info_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.block_info_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.block_info_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(block_info block_infoVar) {
        libtorrent_jni.block_info_vector_doAdd__SWIG_0(this.swigCPtr, this, block_info.getCPtr(block_infoVar), block_infoVar);
    }

    private void doAdd(int i, block_info block_infoVar) {
        libtorrent_jni.block_info_vector_doAdd__SWIG_1(this.swigCPtr, this, i, block_info.getCPtr(block_infoVar), block_infoVar);
    }

    private block_info doRemove(int i) {
        return new block_info(libtorrent_jni.block_info_vector_doRemove(this.swigCPtr, this, i), true);
    }

    private block_info doGet(int i) {
        return new block_info(libtorrent_jni.block_info_vector_doGet(this.swigCPtr, this, i), false);
    }

    private block_info doSet(int i, block_info block_infoVar) {
        return new block_info(libtorrent_jni.block_info_vector_doSet(this.swigCPtr, this, i, block_info.getCPtr(block_infoVar), block_infoVar), true);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.block_info_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
