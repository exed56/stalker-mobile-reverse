package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class string_int_pair {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected string_int_pair(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(string_int_pair string_int_pairVar) {
        if (string_int_pairVar == null) {
            return 0L;
        }
        return string_int_pairVar.swigCPtr;
    }

    protected static long swigRelease(string_int_pair string_int_pairVar) {
        if (string_int_pairVar == null) {
            return 0L;
        }
        if (!string_int_pairVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = string_int_pairVar.swigCPtr;
        string_int_pairVar.swigCMemOwn = false;
        string_int_pairVar.delete();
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
                libtorrent_jni.delete_string_int_pair(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public string_int_pair() {
        this(libtorrent_jni.new_string_int_pair__SWIG_0(), true);
    }

    public string_int_pair(String str, int i) {
        this(libtorrent_jni.new_string_int_pair__SWIG_1(str, i), true);
    }

    public string_int_pair(string_int_pair string_int_pairVar) {
        this(libtorrent_jni.new_string_int_pair__SWIG_2(getCPtr(string_int_pairVar), string_int_pairVar), true);
    }

    public void setFirst(String str) {
        libtorrent_jni.string_int_pair_first_set(this.swigCPtr, this, str);
    }

    public String getFirst() {
        return libtorrent_jni.string_int_pair_first_get(this.swigCPtr, this);
    }

    public void setSecond(int i) {
        libtorrent_jni.string_int_pair_second_set(this.swigCPtr, this, i);
    }

    public int getSecond() {
        return libtorrent_jni.string_int_pair_second_get(this.swigCPtr, this);
    }
}
