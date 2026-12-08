package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class byte_vector extends AbstractList<Byte> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected byte_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(byte_vector byte_vectorVar) {
        if (byte_vectorVar == null) {
            return 0L;
        }
        return byte_vectorVar.swigCPtr;
    }

    protected static long swigRelease(byte_vector byte_vectorVar) {
        if (byte_vectorVar == null) {
            return 0L;
        }
        if (!byte_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = byte_vectorVar.swigCPtr;
        byte_vectorVar.swigCMemOwn = false;
        byte_vectorVar.delete();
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
                libtorrent_jni.delete_byte_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public byte_vector(byte[] bArr) {
        this();
        doReserve(bArr.length);
        for (byte b : bArr) {
            doAdd(b);
        }
    }

    public byte_vector(Iterable<Byte> iterable) {
        this();
        Iterator<Byte> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next().byteValue());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public Byte get(int i) {
        return Byte.valueOf(doGet(i));
    }

    @Override // java.util.AbstractList, java.util.List
    public Byte set(int i, Byte b) {
        return Byte.valueOf(doSet(i, b.byteValue()));
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(Byte b) {
        this.modCount++;
        doAdd(b.byteValue());
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, Byte b) {
        this.modCount++;
        doAdd(i, b.byteValue());
    }

    @Override // java.util.AbstractList, java.util.List
    public Byte remove(int i) {
        this.modCount++;
        return Byte.valueOf(doRemove(i));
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

    public byte_vector() {
        this(libtorrent_jni.new_byte_vector__SWIG_0(), true);
    }

    public byte_vector(byte_vector byte_vectorVar) {
        this(libtorrent_jni.new_byte_vector__SWIG_1(getCPtr(byte_vectorVar), byte_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.byte_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.byte_vector_clear(this.swigCPtr, this);
    }

    public byte_vector(int i, byte b) {
        this(libtorrent_jni.new_byte_vector__SWIG_2(i, b), true);
    }

    private int doCapacity() {
        return libtorrent_jni.byte_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.byte_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.byte_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(byte b) {
        libtorrent_jni.byte_vector_doAdd__SWIG_0(this.swigCPtr, this, b);
    }

    private void doAdd(int i, byte b) {
        libtorrent_jni.byte_vector_doAdd__SWIG_1(this.swigCPtr, this, i, b);
    }

    private byte doRemove(int i) {
        return libtorrent_jni.byte_vector_doRemove(this.swigCPtr, this, i);
    }

    private byte doGet(int i) {
        return libtorrent_jni.byte_vector_doGet(this.swigCPtr, this, i);
    }

    private byte doSet(int i, byte b) {
        return libtorrent_jni.byte_vector_doSet(this.swigCPtr, this, i, b);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.byte_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
