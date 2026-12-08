package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class tcp_endpoint_vector extends AbstractList<tcp_endpoint> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected tcp_endpoint_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(tcp_endpoint_vector tcp_endpoint_vectorVar) {
        if (tcp_endpoint_vectorVar == null) {
            return 0L;
        }
        return tcp_endpoint_vectorVar.swigCPtr;
    }

    protected static long swigRelease(tcp_endpoint_vector tcp_endpoint_vectorVar) {
        if (tcp_endpoint_vectorVar == null) {
            return 0L;
        }
        if (!tcp_endpoint_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = tcp_endpoint_vectorVar.swigCPtr;
        tcp_endpoint_vectorVar.swigCMemOwn = false;
        tcp_endpoint_vectorVar.delete();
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
                libtorrent_jni.delete_tcp_endpoint_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public tcp_endpoint_vector(tcp_endpoint[] tcp_endpointVarArr) {
        this();
        doReserve(tcp_endpointVarArr.length);
        for (tcp_endpoint tcp_endpointVar : tcp_endpointVarArr) {
            doAdd(tcp_endpointVar);
        }
    }

    public tcp_endpoint_vector(Iterable<tcp_endpoint> iterable) {
        this();
        Iterator<tcp_endpoint> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public tcp_endpoint get(int i) {
        return doGet(i);
    }

    @Override // java.util.AbstractList, java.util.List
    public tcp_endpoint set(int i, tcp_endpoint tcp_endpointVar) {
        return doSet(i, tcp_endpointVar);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(tcp_endpoint tcp_endpointVar) {
        this.modCount++;
        doAdd(tcp_endpointVar);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, tcp_endpoint tcp_endpointVar) {
        this.modCount++;
        doAdd(i, tcp_endpointVar);
    }

    @Override // java.util.AbstractList, java.util.List
    public tcp_endpoint remove(int i) {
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

    public tcp_endpoint_vector() {
        this(libtorrent_jni.new_tcp_endpoint_vector__SWIG_0(), true);
    }

    public tcp_endpoint_vector(tcp_endpoint_vector tcp_endpoint_vectorVar) {
        this(libtorrent_jni.new_tcp_endpoint_vector__SWIG_1(getCPtr(tcp_endpoint_vectorVar), tcp_endpoint_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.tcp_endpoint_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.tcp_endpoint_vector_clear(this.swigCPtr, this);
    }

    public tcp_endpoint_vector(int i, tcp_endpoint tcp_endpointVar) {
        this(libtorrent_jni.new_tcp_endpoint_vector__SWIG_2(i, tcp_endpoint.getCPtr(tcp_endpointVar), tcp_endpointVar), true);
    }

    private int doCapacity() {
        return libtorrent_jni.tcp_endpoint_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.tcp_endpoint_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.tcp_endpoint_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(tcp_endpoint tcp_endpointVar) {
        libtorrent_jni.tcp_endpoint_vector_doAdd__SWIG_0(this.swigCPtr, this, tcp_endpoint.getCPtr(tcp_endpointVar), tcp_endpointVar);
    }

    private void doAdd(int i, tcp_endpoint tcp_endpointVar) {
        libtorrent_jni.tcp_endpoint_vector_doAdd__SWIG_1(this.swigCPtr, this, i, tcp_endpoint.getCPtr(tcp_endpointVar), tcp_endpointVar);
    }

    private tcp_endpoint doRemove(int i) {
        return new tcp_endpoint(libtorrent_jni.tcp_endpoint_vector_doRemove(this.swigCPtr, this, i), true);
    }

    private tcp_endpoint doGet(int i) {
        return new tcp_endpoint(libtorrent_jni.tcp_endpoint_vector_doGet(this.swigCPtr, this, i), false);
    }

    private tcp_endpoint doSet(int i, tcp_endpoint tcp_endpointVar) {
        return new tcp_endpoint(libtorrent_jni.tcp_endpoint_vector_doSet(this.swigCPtr, this, i, tcp_endpoint.getCPtr(tcp_endpointVar), tcp_endpointVar), true);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.tcp_endpoint_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
