package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class error_code {
    protected transient boolean swigCMemOwn;
    private transient long swigCPtr;

    protected error_code(long j, boolean z) {
        this.swigCMemOwn = z;
        this.swigCPtr = j;
    }

    protected static long getCPtr(error_code error_codeVar) {
        if (error_codeVar == null) {
            return 0L;
        }
        return error_codeVar.swigCPtr;
    }

    protected static long swigRelease(error_code error_codeVar) {
        if (error_codeVar == null) {
            return 0L;
        }
        if (!error_codeVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = error_codeVar.swigCPtr;
        error_codeVar.swigCMemOwn = false;
        error_codeVar.delete();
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
                libtorrent_jni.delete_error_code(j);
            }
            this.swigCPtr = 0L;
        }
    }

    public error_code() {
        this(libtorrent_jni.new_error_code(), true);
    }

    public void clear() {
        libtorrent_jni.error_code_clear(this.swigCPtr, this);
    }

    public int value() {
        return libtorrent_jni.error_code_value(this.swigCPtr, this);
    }

    public String message() {
        return libtorrent_jni.error_code_message(this.swigCPtr, this);
    }

    public boolean failed() {
        return libtorrent_jni.error_code_failed(this.swigCPtr, this);
    }

    public boolean to_bool() {
        return libtorrent_jni.error_code_to_bool(this.swigCPtr, this);
    }
}
