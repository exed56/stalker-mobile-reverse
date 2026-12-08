package org.libtorrent4j.swig;

import java.util.AbstractMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public class int_string_map extends AbstractMap<Integer, String> {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected int_string_map(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(int_string_map int_string_mapVar) {
        if (int_string_mapVar == null) {
            return 0L;
        }
        return int_string_mapVar.swigCPtr;
    }

    protected static long swigRelease(int_string_map int_string_mapVar) {
        if (int_string_mapVar == null) {
            return 0L;
        }
        if (!int_string_mapVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = int_string_mapVar.swigCPtr;
        int_string_mapVar.swigCMemOwn = false;
        int_string_mapVar.delete();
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
                libtorrent_jni.delete_int_string_map(j);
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
    public String get(Object obj) {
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
    public String put(Integer num, String str) {
        Iterator find = find(num.intValue());
        if (!find.isNot(end())) {
            putUnchecked(num.intValue(), str);
            return null;
        }
        String value = find.getValue();
        find.setValue(str);
        return value;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public String remove(Object obj) {
        if (!(obj instanceof Integer)) {
            return null;
        }
        Iterator find = find(((Integer) obj).intValue());
        if (!find.isNot(end())) {
            return null;
        }
        String value = find.getValue();
        removeUnchecked(find);
        return value;
    }

    /* JADX WARN: Type inference failed for: r3v1, types: [org.libtorrent4j.swig.int_string_map$1] */
    @Override // java.util.AbstractMap, java.util.Map
    public Set<Map.Entry<Integer, String>> entrySet() {
        HashSet hashSet = new HashSet();
        Iterator end = end();
        for (Iterator begin = begin(); begin.isNot(end); begin = begin.getNextUnchecked()) {
            hashSet.add(new Map.Entry<Integer, String>() { // from class: org.libtorrent4j.swig.int_string_map.1
                private Iterator iterator;

                /* JADX INFO: Access modifiers changed from: private */
                public Map.Entry<Integer, String> init(Iterator iterator) {
                    this.iterator = iterator;
                    return this;
                }

                /* JADX WARN: Can't rename method to resolve collision */
                @Override // java.util.Map.Entry
                public Integer getKey() {
                    return Integer.valueOf(this.iterator.getKey());
                }

                @Override // java.util.Map.Entry
                public String getValue() {
                    return this.iterator.getValue();
                }

                @Override // java.util.Map.Entry
                public String setValue(String str) {
                    String value = this.iterator.getValue();
                    this.iterator.setValue(str);
                    return value;
                }
            }.init(begin));
        }
        return hashSet;
    }

    public int_string_map() {
        this(libtorrent_jni.new_int_string_map__SWIG_0(), true);
    }

    public int_string_map(int_string_map int_string_mapVar) {
        this(libtorrent_jni.new_int_string_map__SWIG_1(getCPtr(int_string_mapVar), int_string_mapVar), true);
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
                    libtorrent_jni.delete_int_string_map_Iterator(j);
                }
                this.swigCPtr = 0L;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Iterator getNextUnchecked() {
            return new Iterator(libtorrent_jni.int_string_map_Iterator_getNextUnchecked(this.swigCPtr, this), true);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean isNot(Iterator iterator) {
            return libtorrent_jni.int_string_map_Iterator_isNot(this.swigCPtr, this, getCPtr(iterator), iterator);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public int getKey() {
            return libtorrent_jni.int_string_map_Iterator_getKey(this.swigCPtr, this);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public String getValue() {
            return libtorrent_jni.int_string_map_Iterator_getValue(this.swigCPtr, this);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setValue(String str) {
            libtorrent_jni.int_string_map_Iterator_setValue(this.swigCPtr, this, str);
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public boolean isEmpty() {
        return libtorrent_jni.int_string_map_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public void clear() {
        libtorrent_jni.int_string_map_clear(this.swigCPtr, this);
    }

    private Iterator find(int i) {
        return new Iterator(libtorrent_jni.int_string_map_find(this.swigCPtr, this, i), true);
    }

    private Iterator begin() {
        return new Iterator(libtorrent_jni.int_string_map_begin(this.swigCPtr, this), true);
    }

    private Iterator end() {
        return new Iterator(libtorrent_jni.int_string_map_end(this.swigCPtr, this), true);
    }

    private int sizeImpl() {
        return libtorrent_jni.int_string_map_sizeImpl(this.swigCPtr, this);
    }

    private boolean containsImpl(int i) {
        return libtorrent_jni.int_string_map_containsImpl(this.swigCPtr, this, i);
    }

    private void putUnchecked(int i, String str) {
        libtorrent_jni.int_string_map_putUnchecked(this.swigCPtr, this, i, str);
    }

    private void removeUnchecked(Iterator iterator) {
        libtorrent_jni.int_string_map_removeUnchecked(this.swigCPtr, this, Iterator.getCPtr(iterator), iterator);
    }
}
