package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class int_byte_pair {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected int_byte_pair(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(int_byte_pair int_byte_pairVar) {
        if (int_byte_pairVar == null) {
            return 0L;
        }
        return int_byte_pairVar.swigCPtr;
    }

    protected static long swigRelease(int_byte_pair int_byte_pairVar) {
        if (int_byte_pairVar == null) {
            return 0L;
        }
        if (!int_byte_pairVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = int_byte_pairVar.swigCPtr;
        int_byte_pairVar.swigCMemOwn = false;
        int_byte_pairVar.delete();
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
                libtorrent_jni.delete_int_byte_pair(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public int_byte_pair() {
        this(libtorrent_jni.new_int_byte_pair__SWIG_0(), true);
    }

    public int_byte_pair(int i, byte b) {
        this(libtorrent_jni.new_int_byte_pair__SWIG_1(i, b), true);
    }

    public int_byte_pair(int_byte_pair int_byte_pairVar) {
        this(libtorrent_jni.new_int_byte_pair__SWIG_2(getCPtr(int_byte_pairVar), int_byte_pairVar), true);
    }

    public void setFirst(int i) {
        libtorrent_jni.int_byte_pair_first_set(this.swigCPtr, this, i);
    }

    public int getFirst() {
        return libtorrent_jni.int_byte_pair_first_get(this.swigCPtr, this);
    }

    public void setSecond(byte b) {
        libtorrent_jni.int_byte_pair_second_set(this.swigCPtr, this, b);
    }

    public byte getSecond() {
        return libtorrent_jni.int_byte_pair_second_get(this.swigCPtr, this);
    }
}
