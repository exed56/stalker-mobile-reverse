package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class byte_array_64 {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected byte_array_64(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(byte_array_64 byte_array_64Var) {
        if (byte_array_64Var == null) {
            return 0L;
        }
        return byte_array_64Var.swigCPtr;
    }

    protected static long swigRelease(byte_array_64 byte_array_64Var) {
        if (byte_array_64Var == null) {
            return 0L;
        }
        if (!byte_array_64Var.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = byte_array_64Var.swigCPtr;
        byte_array_64Var.swigCMemOwn = false;
        byte_array_64Var.delete();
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
                libtorrent_jni.delete_byte_array_64(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public byte_array_64() {
        this(libtorrent_jni.new_byte_array_64__SWIG_0(), true);
    }

    public byte_array_64(byte_array_64 byte_array_64Var) {
        this(libtorrent_jni.new_byte_array_64__SWIG_1(getCPtr(byte_array_64Var), byte_array_64Var), true);
    }

    public boolean isEmpty() {
        return libtorrent_jni.byte_array_64_isEmpty(this.swigCPtr, this);
    }

    public void fill(byte b) {
        libtorrent_jni.byte_array_64_fill(this.swigCPtr, this, b);
    }

    public int size() {
        return libtorrent_jni.byte_array_64_size(this.swigCPtr, this);
    }

    public byte get(int i) {
        return libtorrent_jni.byte_array_64_get(this.swigCPtr, this, i);
    }

    public void set(int i, byte b) {
        libtorrent_jni.byte_array_64_set(this.swigCPtr, this, i, b);
    }
}
