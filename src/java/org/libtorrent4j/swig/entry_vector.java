package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class entry_vector extends AbstractList<entry> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected entry_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(entry_vector entry_vectorVar) {
        if (entry_vectorVar == null) {
            return 0L;
        }
        return entry_vectorVar.swigCPtr;
    }

    protected static long swigRelease(entry_vector entry_vectorVar) {
        if (entry_vectorVar == null) {
            return 0L;
        }
        if (!entry_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = entry_vectorVar.swigCPtr;
        entry_vectorVar.swigCMemOwn = false;
        entry_vectorVar.delete();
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
                libtorrent_jni.delete_entry_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public entry_vector(entry[] entryVarArr) {
        this();
        doReserve(entryVarArr.length);
        for (entry entryVar : entryVarArr) {
            doAdd(entryVar);
        }
    }

    public entry_vector(Iterable<entry> iterable) {
        this();
        Iterator<entry> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public entry get(int i) {
        return doGet(i);
    }

    @Override // java.util.AbstractList, java.util.List
    public entry set(int i, entry entryVar) {
        return doSet(i, entryVar);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(entry entryVar) {
        this.modCount++;
        doAdd(entryVar);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, entry entryVar) {
        this.modCount++;
        doAdd(i, entryVar);
    }

    @Override // java.util.AbstractList, java.util.List
    public entry remove(int i) {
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

    public entry_vector() {
        this(libtorrent_jni.new_entry_vector__SWIG_0(), true);
    }

    public entry_vector(entry_vector entry_vectorVar) {
        this(libtorrent_jni.new_entry_vector__SWIG_1(getCPtr(entry_vectorVar), entry_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.entry_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.entry_vector_clear(this.swigCPtr, this);
    }

    public entry_vector(int i, entry entryVar) {
        this(libtorrent_jni.new_entry_vector__SWIG_2(i, entry.getCPtr(entryVar), entryVar), true);
    }

    private int doCapacity() {
        return libtorrent_jni.entry_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.entry_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.entry_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(entry entryVar) {
        libtorrent_jni.entry_vector_doAdd__SWIG_0(this.swigCPtr, this, entry.getCPtr(entryVar), entryVar);
    }

    private void doAdd(int i, entry entryVar) {
        libtorrent_jni.entry_vector_doAdd__SWIG_1(this.swigCPtr, this, i, entry.getCPtr(entryVar), entryVar);
    }

    private entry doRemove(int i) {
        return new entry(libtorrent_jni.entry_vector_doRemove(this.swigCPtr, this, i), true);
    }

    private entry doGet(int i) {
        return new entry(libtorrent_jni.entry_vector_doGet(this.swigCPtr, this, i), false);
    }

    private entry doSet(int i, entry entryVar) {
        return new entry(libtorrent_jni.entry_vector_doSet(this.swigCPtr, this, i, entry.getCPtr(entryVar), entryVar), true);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.entry_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
