package org.libtorrent4j.swig;

import java.util.AbstractMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public class int_bitfield_map extends AbstractMap<Integer, bitfield> {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected int_bitfield_map(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(int_bitfield_map int_bitfield_mapVar) {
        if (int_bitfield_mapVar == null) {
            return 0L;
        }
        return int_bitfield_mapVar.swigCPtr;
    }

    protected static long swigRelease(int_bitfield_map int_bitfield_mapVar) {
        if (int_bitfield_mapVar == null) {
            return 0L;
        }
        if (!int_bitfield_mapVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = int_bitfield_mapVar.swigCPtr;
        int_bitfield_mapVar.swigCMemOwn = false;
        int_bitfield_mapVar.delete();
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
                libtorrent_jni.delete_int_bitfield_map(j);
            }
            this.swigCPtr = 0L;
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public int size() {
        return sizeImpl();
    }

    @Override // java.util.AbstractMap, java.util.Map
    public boolean containsKey(Object obj) {
        if (obj instanceof Integer) {
            return containsImpl(((Integer) obj).intValue());
        }
        return false;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public bitfield get(Object obj) {
        if (!(obj instanceof Integer)) {
            return null;
        }
        Iterator find = find(((Integer) obj).intValue());
        if (find.isNot(end())) {
            return find.getValue();
        }
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public bitfield put(Integer num, bitfield bitfieldVar) {
        Iterator find = find(num.intValue());
        if (!find.isNot(end())) {
            putUnchecked(num.intValue(), bitfieldVar);
            return null;
        }
        bitfield value = find.getValue();
        find.setValue(bitfieldVar);
        return value;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public bitfield remove(Object obj) {
        if (!(obj instanceof Integer)) {
            return null;
        }
        Iterator find = find(((Integer) obj).intValue());
        if (!find.isNot(end())) {
            return null;
        }
        bitfield value = find.getValue();
        removeUnchecked(find);
        return value;
    }

    /* JADX WARN: Type inference failed for: r3v1, types: [org.libtorrent4j.swig.int_bitfield_map$1] */
    @Override // java.util.AbstractMap, java.util.Map
    public Set<Map.Entry<Integer, bitfield>> entrySet() {
        HashSet hashSet = new HashSet();
        Iterator end = end();
        for (Iterator begin = begin(); begin.isNot(end); begin = begin.getNextUnchecked()) {
            hashSet.add(new Map.Entry<Integer, bitfield>() { // from class: org.libtorrent4j.swig.int_bitfield_map.1
                private Iterator iterator;

                /* JADX INFO: Access modifiers changed from: private */
                public Map.Entry<Integer, bitfield> init(Iterator iterator) {
                    this.iterator = iterator;
                    return this;
                }

                /* JADX WARN: Can't rename method to resolve collision */
                @Override // java.util.Map.Entry
                public Integer getKey() {
                    return Integer.valueOf(this.iterator.getKey());
                }

                @Override // java.util.Map.Entry
                public bitfield getValue() {
                    return this.iterator.getValue();
                }

                @Override // java.util.Map.Entry
                public bitfield setValue(bitfield bitfieldVar) {
                    bitfield value = this.iterator.getValue();
                    this.iterator.setValue(bitfieldVar);
                    return value;
                }
            }.init(begin));
        }
        return hashSet;
    }

    public int_bitfield_map() {
        this(libtorrent_jni.new_int_bitfield_map__SWIG_0(), true);
    }

    public int_bitfield_map(int_bitfield_map int_bitfield_mapVar) {
        this(libtorrent_jni.new_int_bitfield_map__SWIG_1(getCPtr(int_bitfield_mapVar), int_bitfield_mapVar), true);
    }

    public static class Iterator {
        protected transient boolean swigCMemOwn;
        private transient long swigCPtr;

        protected Iterator(long j, boolean z) {
            this.swigCMemOwn = z;
            this.swigCPtr = j;
        }

        protected static long getCPtr(Iterator iterator) {
            if (iterator == null) {
                return 0L;
            }
            return iterator.swigCPtr;
        }

        protected static long swigRelease(Iterator iterator) {
            if (iterator == null) {
                return 0L;
            }
            if (!iterator.swigCMemOwn) {
                throw new RuntimeException("Cannot release ownership as memory is not owned");
            }
            long j = iterator.swigCPtr;
            iterator.swigCMemOwn = false;
            iterator.delete();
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
                    libtorrent_jni.delete_int_bitfield_map_Iterator(j);
                }
                this.swigCPtr = 0L;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Iterator getNextUnchecked() {
            return new Iterator(libtorrent_jni.int_bitfield_map_Iterator_getNextUnchecked(this.swigCPtr, this), true);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean isNot(Iterator iterator) {
            return libtorrent_jni.int_bitfield_map_Iterator_isNot(this.swigCPtr, this, getCPtr(iterator), iterator);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public int getKey() {
            return libtorrent_jni.int_bitfield_map_Iterator_getKey(this.swigCPtr, this);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public bitfield getValue() {
            return new bitfield(libtorrent_jni.int_bitfield_map_Iterator_getValue(this.swigCPtr, this), true);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setValue(bitfield bitfieldVar) {
            libtorrent_jni.int_bitfield_map_Iterator_setValue(this.swigCPtr, this, bitfield.getCPtr(bitfieldVar), bitfieldVar);
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public boolean isEmpty() {
        return libtorrent_jni.int_bitfield_map_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public void clear() {
        libtorrent_jni.int_bitfield_map_clear(this.swigCPtr, this);
    }

    private Iterator find(int i) {
        return new Iterator(libtorrent_jni.int_bitfield_map_find(this.swigCPtr, this, i), true);
    }

    private Iterator begin() {
        return new Iterator(libtorrent_jni.int_bitfield_map_begin(this.swigCPtr, this), true);
    }

    private Iterator end() {
        return new Iterator(libtorrent_jni.int_bitfield_map_end(this.swigCPtr, this), true);
    }

    private int sizeImpl() {
        return libtorrent_jni.int_bitfield_map_sizeImpl(this.swigCPtr, this);
    }

    private boolean containsImpl(int i) {
        return libtorrent_jni.int_bitfield_map_containsImpl(this.swigCPtr, this, i);
    }

    private void putUnchecked(int i, bitfield bitfieldVar) {
        libtorrent_jni.int_bitfield_map_putUnchecked(this.swigCPtr, this, i, bitfield.getCPtr(bitfieldVar), bitfieldVar);
    }

    private void removeUnchecked(Iterator iterator) {
        libtorrent_jni.int_bitfield_map_removeUnchecked(this.swigCPtr, this, Iterator.getCPtr(iterator), iterator);
    }
}
