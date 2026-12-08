package org.libtorrent4j.swig;

import java.util.AbstractMap;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;

/* loaded from: classes.dex */
public class string_entry_map extends AbstractMap<String, entry> {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected string_entry_map(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(string_entry_map string_entry_mapVar) {
        if (string_entry_mapVar == null) {
            return 0L;
        }
        return string_entry_mapVar.swigCPtr;
    }

    protected static long swigRelease(string_entry_map string_entry_mapVar) {
        if (string_entry_mapVar == null) {
            return 0L;
        }
        if (!string_entry_mapVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = string_entry_mapVar.swigCPtr;
        string_entry_mapVar.swigCMemOwn = false;
        string_entry_mapVar.delete();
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
                libtorrent_jni.delete_string_entry_map(j);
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
        if (obj instanceof String) {
            return containsImpl((String) obj);
        }
        return false;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public entry get(Object obj) {
        if (!(obj instanceof String)) {
            return null;
        }
        Iterator find = find((String) obj);
        if (find.isNot(end())) {
            return find.getValue();
        }
        return null;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public entry put(String str, entry entryVar) {
        Iterator find = find(str);
        if (!find.isNot(end())) {
            putUnchecked(str, entryVar);
            return null;
        }
        entry value = find.getValue();
        find.setValue(entryVar);
        return value;
    }

    @Override // java.util.AbstractMap, java.util.Map
    public entry remove(Object obj) {
        if (!(obj instanceof String)) {
            return null;
        }
        Iterator find = find((String) obj);
        if (!find.isNot(end())) {
            return null;
        }
        entry value = find.getValue();
        removeUnchecked(find);
        return value;
    }

    /* JADX WARN: Type inference failed for: r3v1, types: [org.libtorrent4j.swig.string_entry_map$1] */
    @Override // java.util.AbstractMap, java.util.Map
    public Set<Map.Entry<String, entry>> entrySet() {
        HashSet hashSet = new HashSet();
        Iterator end = end();
        for (Iterator begin = begin(); begin.isNot(end); begin = begin.getNextUnchecked()) {
            hashSet.add(new Map.Entry<String, entry>() { // from class: org.libtorrent4j.swig.string_entry_map.1
                private Iterator iterator;

                /* JADX INFO: Access modifiers changed from: private */
                public Map.Entry<String, entry> init(Iterator iterator) {
                    this.iterator = iterator;
                    return this;
                }

                @Override // java.util.Map.Entry
                public String getKey() {
                    return this.iterator.getKey();
                }

                @Override // java.util.Map.Entry
                public entry getValue() {
                    return this.iterator.getValue();
                }

                @Override // java.util.Map.Entry
                public entry setValue(entry entryVar) {
                    entry value = this.iterator.getValue();
                    this.iterator.setValue(entryVar);
                    return value;
                }
            }.init(begin));
        }
        return hashSet;
    }

    public string_entry_map() {
        this(libtorrent_jni.new_string_entry_map__SWIG_0(), true);
    }

    public string_entry_map(string_entry_map string_entry_mapVar) {
        this(libtorrent_jni.new_string_entry_map__SWIG_1(getCPtr(string_entry_mapVar), string_entry_mapVar), true);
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
                    libtorrent_jni.delete_string_entry_map_Iterator(j);
                }
                this.swigCPtr = 0L;
            }
        }

        /* JADX INFO: Access modifiers changed from: private */
        public Iterator getNextUnchecked() {
            return new Iterator(libtorrent_jni.string_entry_map_Iterator_getNextUnchecked(this.swigCPtr, this), true);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public boolean isNot(Iterator iterator) {
            return libtorrent_jni.string_entry_map_Iterator_isNot(this.swigCPtr, this, getCPtr(iterator), iterator);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public String getKey() {
            return libtorrent_jni.string_entry_map_Iterator_getKey(this.swigCPtr, this);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public entry getValue() {
            return new entry(libtorrent_jni.string_entry_map_Iterator_getValue(this.swigCPtr, this), true);
        }

        /* JADX INFO: Access modifiers changed from: private */
        public void setValue(entry entryVar) {
            libtorrent_jni.string_entry_map_Iterator_setValue(this.swigCPtr, this, entry.getCPtr(entryVar), entryVar);
        }
    }

    @Override // java.util.AbstractMap, java.util.Map
    public boolean isEmpty() {
        return libtorrent_jni.string_entry_map_isEmpty(this.swigCPtr, this);
    }

    @Override // java.util.AbstractMap, java.util.Map
    public void clear() {
        libtorrent_jni.string_entry_map_clear(this.swigCPtr, this);
    }

    private Iterator find(String str) {
        return new Iterator(libtorrent_jni.string_entry_map_find(this.swigCPtr, this, str), true);
    }

    private Iterator begin() {
        return new Iterator(libtorrent_jni.string_entry_map_begin(this.swigCPtr, this), true);
    }

    private Iterator end() {
        return new Iterator(libtorrent_jni.string_entry_map_end(this.swigCPtr, this), true);
    }

    private int sizeImpl() {
        return libtorrent_jni.string_entry_map_sizeImpl(this.swigCPtr, this);
    }

    private boolean containsImpl(String str) {
        return libtorrent_jni.string_entry_map_containsImpl(this.swigCPtr, this, str);
    }

    private void putUnchecked(String str, entry entryVar) {
        libtorrent_jni.string_entry_map_putUnchecked(this.swigCPtr, this, str, entry.getCPtr(entryVar), entryVar);
    }

    private void removeUnchecked(Iterator iterator) {
        libtorrent_jni.string_entry_map_removeUnchecked(this.swigCPtr, this, Iterator.getCPtr(iterator), iterator);
    }
}
