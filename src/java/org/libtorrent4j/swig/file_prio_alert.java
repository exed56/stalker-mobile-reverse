package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class file_prio_alert extends torrent_alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.file_prio_alert_priority_get());
    public static final int alert_type = libtorrent_jni.file_prio_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.file_prio_alert_static_category_get(), false);

    protected file_prio_alert(long j, boolean z) {
        super(libtorrent_jni.file_prio_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(file_prio_alert file_prio_alertVar) {
        if (file_prio_alertVar == null) {
            return 0L;
        }
        return file_prio_alertVar.swigCPtr;
    }

    protected static long swigRelease(file_prio_alert file_prio_alertVar) {
        if (file_prio_alertVar == null) {
            return 0L;
        }
        if (!file_prio_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = file_prio_alertVar.swigCPtr;
        file_prio_alertVar.swigCMemOwn = false;
        file_prio_alertVar.delete();
        return j;
    }

    @Override // org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    protected void finalize() {
        delete();
    }

    @Override // org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public synchronized void delete() {
        if (this.swigCPtr != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_file_prio_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.file_prio_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.file_prio_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.file_prio_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.file_prio_alert_message(this.swigCPtr, this);
    }

    public void setError(error_code error_codeVar) {
        libtorrent_jni.file_prio_alert_error_set(this.swigCPtr, this, error_code.getCPtr(error_codeVar), error_codeVar);
    }

    public error_code getError() {
        long file_prio_alert_error_get = libtorrent_jni.file_prio_alert_error_get(this.swigCPtr, this);
        if (file_prio_alert_error_get == 0) {
            return null;
        }
        return new error_code(file_prio_alert_error_get, false);
    }

    public void setOp(operation_t operation_tVar) {
        libtorrent_jni.file_prio_alert_op_set(this.swigCPtr, this, operation_tVar.swigValue());
    }

    public operation_t getOp() {
        return operation_t.swigToEnum(libtorrent_jni.file_prio_alert_op_get(this.swigCPtr, this));
    }
}
