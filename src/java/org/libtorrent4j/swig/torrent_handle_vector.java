package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class torrent_handle_vector extends AbstractList<torrent_handle> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected torrent_handle_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(torrent_handle_vector torrent_handle_vectorVar) {
        if (torrent_handle_vectorVar == null) {
            return 0L;
        }
        return torrent_handle_vectorVar.swigCPtr;
    }

    protected static long swigRelease(torrent_handle_vector torrent_handle_vectorVar) {
        if (torrent_handle_vectorVar == null) {
            return 0L;
        }
        if (!torrent_handle_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = torrent_handle_vectorVar.swigCPtr;
        torrent_handle_vectorVar.swigCMemOwn = false;
        torrent_handle_vectorVar.delete();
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
                libtorrent_jni.delete_torrent_handle_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public torrent_handle_vector(torrent_handle[] torrent_handleVarArr) {
        this();
        doReserve(torrent_handleVarArr.length);
        for (torrent_handle torrent_handleVar : torrent_handleVarArr) {
            doAdd(torrent_handleVar);
        }
    }

    public torrent_handle_vector(Iterable<torrent_handle> iterable) {
        this();
        Iterator<torrent_handle> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public torrent_handle get(int i) {
        return doGet(i);
    }

    @Override // java.util.AbstractList, java.util.List
    public torrent_handle set(int i, torrent_handle torrent_handleVar) {
        return doSet(i, torrent_handleVar);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(torrent_handle torrent_handleVar) {
        this.modCount++;
        doAdd(torrent_handleVar);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, torrent_handle torrent_handleVar) {
        this.modCount++;
        doAdd(i, torrent_handleVar);
    }

    @Override // java.util.AbstractList, java.util.List
    public torrent_handle remove(int i) {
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

    public torrent_handle_vector() {
        this(libtorrent_jni.new_torrent_handle_vector__SWIG_0(), true);
    }

    public torrent_handle_vector(torrent_handle_vector torrent_handle_vectorVar) {
        this(libtorrent_jni.new_torrent_handle_vector__SWIG_1(getCPtr(torrent_handle_vectorVar), torrent_handle_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.torrent_handle_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.torrent_handle_vector_clear(this.swigCPtr, this);
    }

    public torrent_handle_vector(int i, torrent_handle torrent_handleVar) {
        this(libtorrent_jni.new_torrent_handle_vector__SWIG_2(i, torrent_handle.getCPtr(torrent_handleVar), torrent_handleVar), true);
    }

    private int doCapacity() {
        return libtorrent_jni.torrent_handle_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.torrent_handle_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.torrent_handle_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(torrent_handle torrent_handleVar) {
        libtorrent_jni.torrent_handle_vector_doAdd__SWIG_0(this.swigCPtr, this, torrent_handle.getCPtr(torrent_handleVar), torrent_handleVar);
    }

    private void doAdd(int i, torrent_handle torrent_handleVar) {
        libtorrent_jni.torrent_handle_vector_doAdd__SWIG_1(this.swigCPtr, this, i, torrent_handle.getCPtr(torrent_handleVar), torrent_handleVar);
    }

    private torrent_handle doRemove(int i) {
        return new torrent_handle(libtorrent_jni.torrent_handle_vector_doRemove(this.swigCPtr, this, i), true);
    }

    private torrent_handle doGet(int i) {
        return new torrent_handle(libtorrent_jni.torrent_handle_vector_doGet(this.swigCPtr, this, i), false);
    }

    private torrent_handle doSet(int i, torrent_handle torrent_handleVar) {
        return new torrent_handle(libtorrent_jni.torrent_handle_vector_doSet(this.swigCPtr, this, i, torrent_handle.getCPtr(torrent_handleVar), torrent_handleVar), true);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.torrent_handle_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
