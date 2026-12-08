package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class tracker_error_alert extends tracker_alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.tracker_error_alert_priority_get());
    public static final int alert_type = libtorrent_jni.tracker_error_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.tracker_error_alert_static_category_get(), false);

    protected tracker_error_alert(long j, boolean z) {
        super(libtorrent_jni.tracker_error_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(tracker_error_alert tracker_error_alertVar) {
        if (tracker_error_alertVar == null) {
            return 0L;
        }
        return tracker_error_alertVar.swigCPtr;
    }

    protected static long swigRelease(tracker_error_alert tracker_error_alertVar) {
        if (tracker_error_alertVar == null) {
            return 0L;
        }
        if (!tracker_error_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = tracker_error_alertVar.swigCPtr;
        tracker_error_alertVar.swigCMemOwn = false;
        tracker_error_alertVar.delete();
        return j;
    }

    @Override // org.libtorrent4j.swig.tracker_alert, org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    protected void finalize() {
        delete();
    }

    @Override // org.libtorrent4j.swig.tracker_alert, org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public synchronized void delete() {
        if (this.swigCPtr != 0) {
            if (this.swigCMemOwn) {
                this.swigCMemOwn = false;
                libtorrent_jni.delete_tracker_error_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.tracker_error_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.tracker_error_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.tracker_error_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.tracker_alert, org.libtorrent4j.swig.torrent_alert, org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.tracker_error_alert_message(this.swigCPtr, this);
    }

    public int getTimes_in_row() {
        return libtorrent_jni.tracker_error_alert_times_in_row_get(this.swigCPtr, this);
    }

    public error_code getError() {
        long tracker_error_alert_error_get = libtorrent_jni.tracker_error_alert_error_get(this.swigCPtr, this);
        if (tracker_error_alert_error_get == 0) {
            return null;
        }
        return new error_code(tracker_error_alert_error_get, false);
    }

    public void setOp(operation_t operation_tVar) {
        libtorrent_jni.tracker_error_alert_op_set(this.swigCPtr, this, operation_tVar.swigValue());
    }

    public operation_t getOp() {
        return operation_t.swigToEnum(libtorrent_jni.tracker_error_alert_op_get(this.swigCPtr, this));
    }

    public String failure_reason() {
        return libtorrent_jni.tracker_error_alert_failure_reason(this.swigCPtr, this);
    }

    public String error_message() {
        return libtorrent_jni.tracker_error_alert_error_message(this.swigCPtr, this);
    }
}
