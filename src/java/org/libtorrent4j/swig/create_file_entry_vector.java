package org.libtorrent4j.swig;

import java.util.AbstractList;
import java.util.Iterator;
import java.util.RandomAccess;

/* loaded from: classes.dex */
public class create_file_entry_vector extends AbstractList<create_file_entry> implements RandomAccess {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected create_file_entry_vector(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(create_file_entry_vector create_file_entry_vectorVar) {
        if (create_file_entry_vectorVar == null) {
            return 0L;
        }
        return create_file_entry_vectorVar.swigCPtr;
    }

    protected static long swigRelease(create_file_entry_vector create_file_entry_vectorVar) {
        if (create_file_entry_vectorVar == null) {
            return 0L;
        }
        if (!create_file_entry_vectorVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = create_file_entry_vectorVar.swigCPtr;
        create_file_entry_vectorVar.swigCMemOwn = false;
        create_file_entry_vectorVar.delete();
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
                libtorrent_jni.delete_create_file_entry_vector(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public create_file_entry_vector(create_file_entry[] create_file_entryVarArr) {
        this();
        doReserve(create_file_entryVarArr.length);
        for (create_file_entry create_file_entryVar : create_file_entryVarArr) {
            doAdd(create_file_entryVar);
        }
    }

    public create_file_entry_vector(Iterable<create_file_entry> iterable) {
        this();
        Iterator<create_file_entry> it = iterable.iterator();
        while (it.hasNext()) {
            doAdd(it.next());
        }
    }

    @Override // java.util.AbstractList, java.util.List
    public create_file_entry get(int i) {
        return doGet(i);
    }

    @Override // java.util.AbstractList, java.util.List
    public create_file_entry set(int i, create_file_entry create_file_entryVar) {
        return doSet(i, create_file_entryVar);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean add(create_file_entry create_file_entryVar) {
        this.modCount++;
        doAdd(create_file_entryVar);
        return true;
    }

    @Override // java.util.AbstractList, java.util.List
    public void add(int i, create_file_entry create_file_entryVar) {
        this.modCount++;
        doAdd(i, create_file_entryVar);
    }

    @Override // java.util.AbstractList, java.util.List
    public create_file_entry remove(int i) {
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

    public create_file_entry_vector() {
        this(libtorrent_jni.new_create_file_entry_vector__SWIG_0(), true);
    }

    public create_file_entry_vector(create_file_entry_vector create_file_entry_vectorVar) {
        this(libtorrent_jni.new_create_file_entry_vector__SWIG_1(getCPtr(create_file_entry_vectorVar), create_file_entry_vectorVar), true);
    }

    @Override // java.util.AbstractCollection, java.util.Collection, java.util.List
    public boolean isEmpty() {
        return libtorrent_jni.create_file_entry_vector_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractList, java.util.AbstractCollection, java.util.Collection, java.util.List
    public void clear() {
        libtorrent_jni.create_file_entry_vector_clear(this.swigCPtr, this);
    }

    public create_file_entry_vector(int i, create_file_entry create_file_entryVar) {
        this(libtorrent_jni.new_create_file_entry_vector__SWIG_2(i, create_file_entry.getCPtr(create_file_entryVar), create_file_entryVar), true);
    }

    private int doCapacity() {
        return libtorrent_jni.create_file_entry_vector_doCapacity(this.swigCPtr, this);
    }

    private void doReserve(int i) {
        libtorrent_jni.create_file_entry_vector_doReserve(this.swigCPtr, this, i);
    }

    private int doSize() {
        return libtorrent_jni.create_file_entry_vector_doSize(this.swigCPtr, this);
    }

    private void doAdd(create_file_entry create_file_entryVar) {
        libtorrent_jni.create_file_entry_vector_doAdd__SWIG_0(this.swigCPtr, this, create_file_entry.getCPtr(create_file_entryVar), create_file_entryVar);
    }

    private void doAdd(int i, create_file_entry create_file_entryVar) {
        libtorrent_jni.create_file_entry_vector_doAdd__SWIG_1(this.swigCPtr, this, i, create_file_entry.getCPtr(create_file_entryVar), create_file_entryVar);
    }

    private create_file_entry doRemove(int i) {
        return new create_file_entry(libtorrent_jni.create_file_entry_vector_doRemove(this.swigCPtr, this, i), true);
    }

    private create_file_entry doGet(int i) {
        return new create_file_entry(libtorrent_jni.create_file_entry_vector_doGet(this.swigCPtr, this, i), false);
    }

    private create_file_entry doSet(int i, create_file_entry create_file_entryVar) {
        return new create_file_entry(libtorrent_jni.create_file_entry_vector_doSet(this.swigCPtr, this, i, create_file_entry.getCPtr(create_file_entryVar), create_file_entryVar), true);
    }

    private void doRemoveRange(int i, int i2) {
        libtorrent_jni.create_file_entry_vector_doRemoveRange(this.swigCPtr, this, i, i2);
    }
}
