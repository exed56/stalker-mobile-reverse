package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class i2p_alert extends alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.i2p_alert_priority_get());
    public static final int alert_type = libtorrent_jni.i2p_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.i2p_alert_static_category_get(), false);

    protected i2p_alert(long j, boolean z) {
        super(libtorrent_jni.i2p_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(i2p_alert i2p_alertVar) {
        if (i2p_alertVar == null) {
            return 0L;
        }
        return i2p_alertVar.swigCPtr;
    }

    protected static long swigRelease(i2p_alert i2p_alertVar) {
        if (i2p_alertVar == null) {
            return 0L;
        }
        if (!i2p_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = i2p_alertVar.swigCPtr;
        i2p_alertVar.swigCMemOwn = false;
        i2p_alertVar.delete();
        return j;
    }

    @Override // org.libtorrent4j.swig.alert
    protected void finalize() {
        delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public synchronized void delete() {
        if (this.swigCPtr != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_i2p_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.i2p_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.i2p_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.i2p_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.i2p_alert_message(this.swigCPtr, this);
    }

    public void setError(error_code error_codeVar) {
        libtorrent_jni.i2p_alert_error_set(this.swigCPtr, this, error_code.getCPtr(error_codeVar), error_codeVar);
    }

    public error_code getError() {
        long i2p_alert_error_get = libtorrent_jni.i2p_alert_error_get(this.swigCPtr, this);
        if (i2p_alert_error_get == 0) {
            return null;
        }
        return new error_code(i2p_alert_error_get, false);
    }
}
