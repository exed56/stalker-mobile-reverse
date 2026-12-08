package org.libtorrent4j.swig;

/* loaded from: classes.dex */
public class udp_error_alert extends alert {
    private transient long swigCPtr;
    public static final alert_priority priority = alert_priority.swigToEnum(libtorrent_jni.udp_error_alert_priority_get());
    public static final int alert_type = libtorrent_jni.udp_error_alert_alert_type_get();
    public static final alert_category_t static_category = new alert_category_t(libtorrent_jni.udp_error_alert_static_category_get(), false);

    protected udp_error_alert(long j, boolean z) {
        super(libtorrent_jni.udp_error_alert_SWIGUpcast(j), z);
        this.swigCPtr = j;
    }

    protected static long getCPtr(udp_error_alert udp_error_alertVar) {
        if (udp_error_alertVar == null) {
            return 0L;
        }
        return udp_error_alertVar.swigCPtr;
    }

    protected static long swigRelease(udp_error_alert udp_error_alertVar) {
        if (udp_error_alertVar == null) {
            return 0L;
        }
        if (!udp_error_alertVar.swigCMemOwn) {
            throw new RuntimeException("Cannot release ownership as memory is not owned");
        }
        long j = udp_error_alertVar.swigCPtr;
        udp_error_alertVar.swigCMemOwn = false;
        udp_error_alertVar.delete();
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
                libtorrent_jni.delete_udp_error_alert(this.swigCPtr);
            }
            this.swigCPtr = 0L;
        }
        super.delete();
    }

    @Override // org.libtorrent4j.swig.alert
    public int type() {
        return libtorrent_jni.udp_error_alert_type(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public alert_category_t category() {
        return new alert_category_t(libtorrent_jni.udp_error_alert_category(this.swigCPtr, this), true);
    }

    @Override // org.libtorrent4j.swig.alert
    public String what() {
        return libtorrent_jni.udp_error_alert_what(this.swigCPtr, this);
    }

    @Override // org.libtorrent4j.swig.alert
    public String message() {
        return libtorrent_jni.udp_error_alert_message(this.swigCPtr, this);
    }

    public void setOperation(operation_t operation_tVar) {
        libtorrent_jni.udp_error_alert_operation_set(this.swigCPtr, this, operation_tVar.swigValue());
    }

    public operation_t getOperation() {
        return operation_t.swigToEnum(libtorrent_jni.udp_error_alert_operation_get(this.swigCPtr, this));
    }

    public error_code getError() {
        long udp_error_alert_error_get = libtorrent_jni.udp_error_alert_error_get(this.swigCPtr, this);
        if (udp_error_alert_error_get == 0) {
            return null;
        }
        return new error_code(udp_error_alert_error_get, false);
    }

    public udp_endpoint get_endpoint() {
        return new udp_endpoint(libtorrent_jni.udp_error_alert_get_endpoint(this.swigCPtr, this), true);
    }
}
